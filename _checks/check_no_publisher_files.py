#!/usr/bin/env python3
"""
_checks/check_no_publisher_files.py   (data repository step 42, item 8: publisher-origin files live in the private source repository)

Fails when a publisher-origin file is tracked, or would be added by `git add -A`, in the PUBLIC repository. Reads only; writes nothing.

Usage (from the repository root, or give --root):
    python3 _checks/check_no_publisher_files.py                    # git ls-files when --root is a git checkout, else a folder walk
    python3 _checks/check_no_publisher_files.py --root DIR
    python3 _checks/check_no_publisher_files.py --private DIR      # also verify that every register row exists in the sources
                                                                   # repository DIR (same relative path, same size and SHA-256);
                                                                   # also the private copies of the verbatim twins (step 48)
    python3 _checks/check_no_publisher_files.py --abs-paths        # also list public text files that name an absolute /Users/ path

Rules
  R1 FAIL  a .pdf (any case) other than the PDF_EXCEPTIONS below (none since step 43).
  R2 FAIL  a path listed in _SOURCE_DISPOSITION/private_source_register.csv (column `path`): a file that moved; or no register.
  R3 WARN  a publisher-style download name (MOESM*_ESM, -mmcN, 1-s2.0-, .sdNN., NIHMS, pnas.<n>si/sd) with an office, archive or
           html extension that is not on _SOURCE_DISPOSITION/public_source_native_allowlist.csv (frozen inputs the owner keeps public).
           A warning, not a failure: the owner keeps adding source-native downloads as frozen inputs.
  R4 FAIL  the root .gitignore lacks the rules that keep PDFs out (`*.pdf`, `*.PDF`, one `!` line per exception); in a git checkout
           also tested with `git check-ignore`: a probe PDF must be ignored and each exception must not be.
  R5 WARN  (--abs-paths) a public text file names an absolute /Users/ path.
  R6 FAIL  (--private DIR) a register row has no file in DIR, or another size or SHA-256; DIR lacks _SOURCES_ROOT.md.
  R7 FAIL  a file that git tracks is matched by an ignore rule and is not working-state junk (a forced `git add -f`, or an exception
           PDF the rules would hide). Tracked working-state junk (.Rproj.user, .idea, __pycache__, .pyc ...) is a WARN.
  R8 FAIL  the register is malformed: a missing column (path, bytes, sha256, tier), a repeated path, a sha256 that is not 64 hex digits.
  R9 FAIL  (step 48) a path in _SOURCE_DISPOSITION/verbatim_redaction_register.csv (verbatim published text that stays here as a REDACTED
           twin) whose public file is missing or has another sha256 than `sha256_public` (the twin was edited by hand, or regenerated
           differently); a register without the columns path, redacted_columns, sha256_public; the register missing while
           Nowak__1999/VERBATIM_INDEX.csv exists; a twin that is also in private_source_register.csv.
  R10 FAIL (step 48) in a registered twin, a cell of a column named in `redacted_columns` that is not empty and not exactly
           sha256:<16 hex> (optionally |private:<the file's private path>#<key>); a named column missing from the header; a stated
           n_cells_redacted that differs from the count found.
  R11 FAIL (step 48) a file under Nowak__1999/_capture_transcriptions/ (other than the owner's own logs capture_inventory.csv,
           STEP0_INVENTORY.md, README.md) or Nowak__1999/_references/lit_cited_* that is tracked or addable; or the root .gitignore lacks
           the two rules that keep them out.
  R6 also (step 48, --private DIR): every verbatim-register row has its private copy in DIR (size bytes_private, sha256_private), and
           every row of Nowak__1999/VERBATIM_INDEX.csv matches the private file (size, first 16 hex of the sha256).
Exit status 0 = pass (warnings allowed), 1 = at least one FAIL, 2 = could not run.
"""
import argparse, csv, hashlib, os, re, subprocess, sys, unicodedata

nfc = lambda s: unicodedata.normalize('NFC', s)

# No PDF stays public (owner, 12 December 2026, step 43: the two documentation PDFs of open deposits moved to the private sources repository).
# A PDF that must stay public would be listed here and needs a `!` line in .gitignore.
PDF_EXCEPTIONS = ()
REGISTER = '_SOURCE_DISPOSITION/private_source_register.csv'
ALLOWLIST = '_SOURCE_DISPOSITION/public_source_native_allowlist.csv'
REGISTER_COLUMNS = ('path', 'bytes', 'sha256', 'tier')
NAME_PAT = re.compile(r'(MOESM\d+_ESM|-mmc\d+|1-s2\.0-|\.sd\d+\.|NIHMS\d+|pnas\.\d+(si|sd)|_ESM\.)', re.I)
NAME_EXT = ('.xls', '.xlsx', '.doc', '.docx', '.zip', '.html', '.htm')
JUNK = re.compile(r'(^|/)(\.Rproj\.user|\.idea|__pycache__)(/|$)|\.(pyc|pper)$|(^|/)(\.Rapp\.history|\.Rhistory|\.DS_Store)$|\.Rproj$|\.RData$|(^|/)\.fuse_hidden')
TEXT_EXT = ('.md', '.txt', '.csv', '.tsv', '.r', '.py')
# step 48 (owner, 15 December 2026): verbatim published text is private. A file that must keep its rows and keys here is a
# REDACTED twin listed in the verbatim register; the files that left without a twin (the Nowak transcriptions) are in
# private_source_register.csv and indexed in Nowak__1999/VERBATIM_INDEX.csv.
VERBATIM_REGISTER = '_SOURCE_DISPOSITION/verbatim_redaction_register.csv'
VERBATIM_COLUMNS = ('path', 'redacted_columns', 'sha256_public')
VERBATIM_INDEX = 'Nowak__1999/VERBATIM_INDEX.csv'
INDEX_COLUMNS = ('path', 'bytes', 'sha256_16')
TOKEN_RE = re.compile(r'sha256:[0-9a-f]{16}(?:\|private:([^#]+)#.+)?')
NOWAK_CAPTURE_DIR = 'Nowak__1999/_capture_transcriptions/'
NOWAK_CAPTURE_OWN = ('capture_inventory.csv', 'STEP0_INVENTORY.md', 'README.md')   # the owner's own logs, not book text
NOWAK_LITCITED_PREFIX = 'Nowak__1999/_references/lit_cited_'
SCRIPT_TOKEN = re.compile(rb'sha256:[0-9a-f]{16}')
GITIGNORE_VERBATIM = ('/Nowak__1999/_capture_transcriptions/*', '/Nowak__1999/_references/lit_cited_*')


def parse_args(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[1].strip())
    ap.add_argument('--root', default=os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    ap.add_argument('--private', default=None, metavar='DIR', help='the private sources repository: verify every register row (size, SHA-256)')
    ap.add_argument('--abs-paths', action='store_true', help='also list public text files that name an absolute /Users/ path (R5)')
    return ap.parse_args(argv)


def git(root, *args):
    env = dict(os.environ, GIT_CONFIG_GLOBAL='/dev/null', GIT_CONFIG_NOSYSTEM='1')
    return subprocess.run(['git', '-c', 'safe.directory=*', '-c', 'core.quotepath=off', '-C', root] + list(args),
                          capture_output=True, env=env)


def listing(root):
    """(paths that count, tracked paths or None, how). Counting = tracked + untracked-not-ignored (what `git add -A` adds)."""
    if os.path.exists(os.path.join(root, '.git')):
        out = git(root, 'ls-files', '-z')
        if out.returncode == 0:
            tracked = [nfc(p) for p in out.stdout.decode('utf8').split('\0') if p]
            oth = git(root, 'ls-files', '-z', '--others', '--exclude-standard')
            extra = [nfc(p) for p in oth.stdout.decode('utf8').split('\0') if p] if oth.returncode == 0 else []
            return sorted(set(tracked) | set(extra)), tracked, 'git ls-files (%d tracked, %d untracked not ignored)' % (len(tracked), len(extra))
    paths = []
    for d, dn, fn in os.walk(root):
        dn[:] = [x for x in dn if x != '.git']
        for f in fn:
            paths.append(nfc(os.path.relpath(os.path.join(d, f), root)))
    return sorted(paths), None, 'folder walk (%d files; no git index)' % len(paths)


def read_rows(root, rel):
    p = os.path.join(root, rel)
    if not os.path.exists(p): return None
    with open(p, newline='', encoding='utf-8-sig') as f:
        rd = csv.DictReader(f)
        return list(rd.fieldnames or []), list(rd)


def sha256_of(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(1 << 20), b''):
            h.update(chunk)
    return h.hexdigest()


# ---- step 48: verbatim published text (R9, R10, R11) ----------------------------------------------------------------
def scan_columns(path, delimiter, cols, expect_private):
    """Read a redacted CSV/TSV and test every non-empty cell of the named columns against the token grammar.
    Returns (missing columns, cells tested, [(record line, column, problem)])."""
    csv.field_size_limit(min(sys.maxsize, 2 ** 31 - 1))
    bad, n = [], 0
    with open(path, newline='', encoding='utf-8-sig') as f:
        rd = csv.reader(f, delimiter=delimiter)
        header = next(rd, None) or []
        idx = {c: header.index(c) for c in cols if c in header}
        missing = [c for c in cols if c not in idx]
        for row in rd:
            for c, i in idx.items():
                if i < len(row) and row[i] != '':
                    n += 1
                    v = row[i]
                    m = TOKEN_RE.fullmatch(v)
                    if not m:
                        bad.append((rd.line_num, c, 'not a token (%d characters)' % len(v)))
                    elif m.group(1) is not None and m.group(1) != expect_private:
                        bad.append((rd.line_num, c, 'pointer names another file'))
    return missing, n, bad


def check_verbatim(root, pset, regpaths):
    """R9, R10, R11. Returns (fails, warns, counts)."""
    fails, warns, counts = [], [], []
    # ---- R9, R10: the redacted twins
    vr = read_rows(root, VERBATIM_REGISTER)
    if vr is None:
        if VERBATIM_INDEX in pset:
            fails.append(('R9', 'the verbatim register %s does not exist, but %s does' % (VERBATIM_REGISTER, VERBATIM_INDEX), []))
        counts.append('verbatim register: none (tree from before step 48; R9 and R10 not applicable)')
    else:
        cols, rows = vr
        bad9, bad10, seen, ncells = [], [], set(), 0
        miss = [c for c in VERBATIM_COLUMNS if c not in cols]
        if miss: bad9.append('missing column(s): ' + ', '.join(miss))
        else:
            for i, r in enumerate(rows, 2):
                q = nfc(r.get('path') or '')
                if not q: bad9.append('line %d: empty path' % i); continue
                if q in seen: bad9.append('line %d: path repeated: %s' % (i, q)); continue
                seen.add(q)
                if not re.fullmatch(r'[0-9a-f]{64}', (r.get('sha256_public') or '').lower()):
                    bad9.append('line %d: sha256_public is not 64 hex digits: %s' % (i, q)); continue
                if q in regpaths: bad9.append('%s  (in both registers: a twin is not in private_source_register.csv)' % q)
                fp = os.path.join(root, q)
                if q not in pset or not os.path.isfile(fp): bad9.append('%s  (twin missing)' % q); continue
                if r.get('bytes_public') and str(os.path.getsize(fp)) != str(r['bytes_public']): bad9.append('%s  (size differs from bytes_public)' % q)
                if sha256_of(fp) != r['sha256_public'].lower(): bad9.append('%s  (SHA-256 differs from sha256_public: the twin was edited or regenerated)' % q)
                rc = [c.strip() for c in (r.get('redacted_columns') or '').split(';') if c.strip()]
                ext = os.path.splitext(q)[1].lower()
                if ext in ('.r', '.py'):
                    # a script twin: its text literals were replaced by tokens; there are no columns to scan, but when cells were
                    # redacted (n_cells_redacted > 0) at least one token must be in the script
                    if (r.get('n_cells_redacted') or '').strip().isdigit() and int(r['n_cells_redacted']) > 0 and not SCRIPT_TOKEN.search(open(fp, 'rb').read()):
                        bad10.append('%s  (script twin with n_cells_redacted=%s holds no sha256 token)' % (q, r['n_cells_redacted']))
                elif rc:
                    if ext not in ('.csv', '.tsv'): bad10.append('%s  (redacted_columns names columns of a %s file)' % (q, ext or 'file without extension')); continue
                    ptr = (r.get('private_path') or q).strip() or q
                    m, n, bad = scan_columns(fp, '\t' if ext == '.tsv' else ',', rc, ptr)
                    ncells += n
                    for c in m: bad10.append('%s  (column %s not in the header)' % (q, c))
                    for ln, c, why in bad[:3]: bad10.append('%s  (record %d, column %s: %s)' % (q, ln, c, why))
                    if len(bad) > 3: bad10.append('%s  (... %d more cell(s))' % (q, len(bad) - 3))
                    if (r.get('n_cells_redacted') or '').strip().isdigit() and int(r['n_cells_redacted']) != n:
                        bad10.append('%s  (n_cells_redacted says %s, found %d non-empty cells)' % (q, r['n_cells_redacted'], n))
        counts.append('verbatim register rows %d, twins checked %d, redacted cells tested %d' % (len(rows), len(seen), ncells))
        if bad9: fails.append(('R9', 'the verbatim register or a redacted twin is wrong (%d problem(s))' % len(bad9), bad9))
        if bad10: fails.append(('R10', 'a registered redacted column holds text, a wrong pointer or is missing (%d problem(s))' % len(bad10), bad10))
    # ---- R11: no transcription tracked or addable
    leak = []
    for p in sorted(pset):
        if p.startswith(NOWAK_CAPTURE_DIR):
            if p[len(NOWAK_CAPTURE_DIR):] not in NOWAK_CAPTURE_OWN: leak.append(p)
        elif p.startswith(NOWAK_LITCITED_PREFIX):
            leak.append(p)
    counts.append('Nowak transcription / Literature Cited files tracked or addable %d' % len(leak))
    if leak: fails.append(('R11', '%d Nowak transcription or Literature Cited file(s) in the public tree (they live in the sources repository)' % len(leak), leak))
    gi = os.path.join(root, '.gitignore')
    lines = [l.strip() for l in (open(gi, encoding='utf8', errors='replace').read() if os.path.exists(gi) else '').split('\n')]
    lack = [n for n in GITIGNORE_VERBATIM if n not in lines]
    if lack: fails.append(('R11', 'root .gitignore lacks %d required rule(s) that keep Nowak transcriptions out' % len(lack), lack))
    return fails, warns, counts


def check_verbatim_private(root, pr):
    """--private DIR: the unredacted copies match the verbatim register and VERBATIM_INDEX.csv. Returns (fails, counts)."""
    fails, counts, bad = [], [], []
    vr = read_rows(root, VERBATIM_REGISTER); nv = 0
    if vr:
        for r in vr[1]:
            q = os.path.join(pr, r.get('private_path') or r['path'])
            nv += 1
            if not os.path.isfile(q): bad.append(r['path'] + '  (private copy missing)'); continue
            if r.get('bytes_private') and str(os.path.getsize(q)) != str(r['bytes_private']): bad.append(r['path'] + '  (private size differs)'); continue
            if not r.get('sha256_private') or sha256_of(q) != r['sha256_private'].lower(): bad.append(r['path'] + '  (private SHA-256 differs)')
    ix = read_rows(root, VERBATIM_INDEX); ni = 0
    if ix:
        miss = [c for c in INDEX_COLUMNS if c not in ix[0]]
        if miss: bad.append('%s lacks column(s): %s' % (VERBATIM_INDEX, ', '.join(miss)))
        else:
            for r in ix[1]:
                ni += 1
                q = os.path.join(pr, r['path'])
                if not os.path.isfile(q): bad.append(r['path'] + '  (index row: private copy missing)'); continue
                if str(os.path.getsize(q)) != str(r['bytes']): bad.append(r['path'] + '  (index row: size differs)'); continue
                if sha256_of(q)[:16] != r['sha256_16'].lower(): bad.append(r['path'] + '  (index row: SHA-256 differs)')
    counts.append('verbatim register rows %d and index rows %d verified against %s: problems %d' % (nv, ni, pr, len(bad)))
    if bad: fails.append(('R6', '%d problem(s) in the private copies of verbatim files' % len(bad), bad))
    return fails, counts


def main(argv=None):
    a = parse_args(argv); root = os.path.abspath(a.root)
    if not os.path.exists(os.path.join(root, '_PUBLIC_ROOT.md')):     # step 52c: the root marker file
        print('check_no_publisher_files: %s is not the data repository (no _PUBLIC_ROOT.md)' % root); return 2
    paths, tracked, how = listing(root); pset = set(paths)
    fails, warns, counts = [], [], []

    # R1
    pdfs = [p for p in paths if p.lower().endswith('.pdf') and p not in PDF_EXCEPTIONS]
    counts.append('PDFs present %d (exceptions allowed: %d, present: %d)' % (len(pdfs), len(PDF_EXCEPTIONS), sum(e in pset for e in PDF_EXCEPTIONS)))
    if pdfs: fails.append(('R1', '%d PDF file(s) that are not an exception' % len(pdfs), pdfs))

    # R2, R8
    reg = read_rows(root, REGISTER); regpaths = set()
    if reg is None:
        fails.append(('R2', 'the register %s does not exist (step 42 not applied?)' % REGISTER, []))
        counts.append('register rows 0 (no register)')
    else:
        cols, rows = reg
        bad = []
        miss = [c for c in REGISTER_COLUMNS if c not in cols]
        if miss: bad.append('missing column(s): ' + ', '.join(miss))
        seen = set()
        for i, r in enumerate(rows, 2):
            q = nfc(r.get('path') or '')
            if not q: bad.append('line %d: empty path' % i); continue
            if q in seen: bad.append('line %d: path repeated: %s' % (i, q))
            seen.add(q)
            if not re.fullmatch(r'[0-9a-f]{64}', (r.get('sha256') or '').lower()): bad.append('line %d: sha256 is not 64 hex digits: %s' % (i, q))
            if not str(r.get('bytes') or '').isdigit(): bad.append('line %d: bytes is not an integer: %s' % (i, q))
            if q.lower().endswith('.pdf') and q in PDF_EXCEPTIONS: bad.append('line %d: a PDF exception is in the register: %s' % (i, q))
        regpaths = seen
        counts.append('register rows %d' % len(rows))
        if bad: fails.append(('R8', 'the register is malformed (%d problem(s))' % len(bad), bad))
        present = sorted(regpaths & pset)
        counts.append('register paths present in the repository %d' % len(present))
        if present: fails.append(('R2', '%d file(s) of the move register are present' % len(present), present))

    # R3
    al = read_rows(root, ALLOWLIST); allow = {nfc(r['path']) for r in al[1] if r.get('path')} if al else set()
    r3 = sorted(p for p in paths if p.lower().endswith(NAME_EXT) and NAME_PAT.search(os.path.basename(p)) and p not in allow
                and p not in regpaths and '_snapshot' not in p and 'registry_row' not in p)
    counts.append('publisher-style names not on the allow-list %d (allow-list rows %d)' % (len(r3), len(allow)))
    if r3: warns.append(('R3', '%d publisher-style download name(s) not on %s (a frozen input? add it there; else it should move)' % (len(r3), ALLOWLIST), r3))

    # R4
    gi = os.path.join(root, '.gitignore')
    txt = open(gi, encoding='utf8', errors='replace').read() if os.path.exists(gi) else ''
    lines = [l.strip() for l in txt.split('\n')]
    need = ['*.pdf', '*.PDF'] + ['!' + e for e in PDF_EXCEPTIONS]
    lack = [n for n in need if n not in lines]
    if lack: fails.append(('R4', 'root .gitignore lacks %d required rule(s)' % len(lack), lack))
    if tracked is not None and not lack:
        probe = git(root, 'check-ignore', '-q', '--no-index', '_probe_check_no_publisher_files/x.pdf')
        if probe.returncode != 0: fails.append(('R4', 'git does not ignore a probe PDF (rules overridden by a later line?)', []))
        for e in PDF_EXCEPTIONS:
            if git(root, 'check-ignore', '-q', '--no-index', e).returncode == 0:
                fails.append(('R4', 'git ignores the exception PDF %s' % e, []))

    # R7 (git only)
    if tracked is not None:
        ign = git(root, 'ls-files', '-z', '-c', '-i', '--exclude-standard')
        if ign.returncode == 0:
            ti = [nfc(p) for p in ign.stdout.decode('utf8').split('\0') if p]
            junk = [p for p in ti if JUNK.search(p)]; other = [p for p in ti if not JUNK.search(p)]
            counts.append('tracked files matched by an ignore rule %d (working-state junk %d, other %d)' % (len(ti), len(junk), len(other)))
            if other: fails.append(('R7', '%d tracked file(s) are matched by an ignore rule and are not working-state junk' % len(other), other))
            if junk: warns.append(('R7', '%d tracked working-state junk file(s) (git rm --cached them)' % len(junk), junk))

    # R5
    if a.abs_paths:
        hits = []
        for p in paths:
            if p.lower().endswith(TEXT_EXT) and not p.startswith('_checks/'):
                fp = os.path.join(root, p)
                try:
                    if os.path.isfile(fp) and os.path.getsize(fp) <= 5_000_000 and b'/Users/' in open(fp, 'rb').read(): hits.append(p)
                except OSError: pass
        counts.append('text files naming an absolute /Users/ path %d' % len(hits))
        if hits: warns.append(('R5', '%d public text file(s) name an absolute /Users/ path' % len(hits), hits))

    # R9, R10, R11 (step 48)
    f9, w9, c9 = check_verbatim(root, pset, regpaths)
    fails += f9; warns += w9; counts += c9

    # R6
    if a.private:
        pr = os.path.abspath(os.path.expanduser(a.private)); bad = []
        if not os.path.exists(os.path.join(pr, '_SOURCES_ROOT.md')): bad.append('%s has no _SOURCES_ROOT.md' % pr)
        if reg:
            for r in reg[1]:
                q = os.path.join(pr, r['path'])
                if not os.path.isfile(q): bad.append(r['path'] + '  (missing)'); continue
                if str(os.path.getsize(q)) != str(r['bytes']): bad.append(r['path'] + '  (size differs)'); continue
                if sha256_of(q) != r['sha256'].lower(): bad.append(r['path'] + '  (SHA-256 differs)')
            counts.append('register rows verified against %s: %d, problems %d' % (pr, len(reg[1]), len(bad)))
        if bad: fails.append(('R6', '%d problem(s) in the private sources repository' % len(bad), bad))
        fv, cv = check_verbatim_private(root, pr)    # step 48: the unredacted copies of the verbatim twins
        fails += fv; counts += cv

    print('check_no_publisher_files: root=%s (%s)' % (root, how))
    for c in counts: print('  ' + c)
    for tag, group in (('FAIL', fails), ('WARN', warns)):
        for code, msg, items in group:
            print('%s %s: %s' % (tag, code, msg))
            for it in items[:10]: print('     ', it)
            if len(items) > 10: print('      ... and %d more' % (len(items) - 10))
    if not fails: print('OK: no publisher-origin file is tracked or addable%s' % (' (%d warning(s))' % len(warns) if warns else ''))
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())
