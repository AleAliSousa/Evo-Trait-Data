#!/usr/bin/env python3
"""assemble_redaction_register.py - build the redaction register from its per-item pieces (step 52b).

The register of redacted twins is held as small pieces beside the items. This tool is the ONLY writer of
    _SOURCE_DISPOSITION/verbatim_redaction_register.csv        (a generated view; never edit it by hand)

Usage (Python 3.8 or later, standard library only; run it from anywhere):
    python3 _tools/registry/assemble_redaction_register.py                 # validate, then write the register
    python3 _tools/registry/assemble_redaction_register.py --check         # write nothing; exit 1 if the register differs
                                                                           # from what the pieces give, or validation fails
    python3 _tools/registry/assemble_redaction_register.py --private DIR   # also verify bytes_private and sha256_private
                                                                           # against the files in the sources folder DIR
    options: --root DIR (the repository; default: two folders above this file), --no-git (list files by a folder walk)

Pieces (each has the register's header line and its 11 columns; UTF-8, LF, final newline, rows sorted by path):
    <item directory>/reference_tables/<stem>_redaction.csv     the twins of one item: files of that directory whose name
                                                               starts with <stem> (the stem of the item's registry record),
                                                               and the item's public TSV (named by its Item encoded)
    <folder>/reference_tables/<folder name>_redaction.csv      twins of that folder that fit no single item
    _SOURCE_DISPOSITION/verbatim_redaction_other.csv           twins that are in no paper folder (kept by the owner)
Listed exceptions: _tools/registry/redaction_exceptions.csv (columns path, exception, piece, reason):
    exception = placement   the row of `path` is kept in `piece` although the rule gives no home for it
    exception = not_a_twin  the file `path` holds a sha256 token and is not a redacted twin (it needs no row)

Validation (before anything is written; on any problem nothing is written and the exit status is 1):
  form       every piece is UTF-8 without a byte-order mark, LF line ends, no blank line, a final newline, the header
             line of the register, 11 fields in every row, at least one row, rows sorted by path, written as the csv
             module writes them (quotes only where needed);
  rows       path not empty, Unicode NFC, relative; each path once in all pieces; class not empty; private_path equal
             to path; sha256_public and sha256_private are 64 lower-case hex digits; bytes_public and bytes_private are
             whole numbers; n_cells_redacted and n_cells_partial are empty or whole numbers; partial_rule and
             n_cells_partial are both filled or both empty;
  placement  a piece is named after a registry record of its directory or after its folder; it holds only files of
             that directory (a record piece: files whose name starts with the stem; and the public TSV named by the
             record's Item encoded); the other-table holds only files that are in no paper folder;
  files      the public file exists and has the size bytes_public and the SHA-256 sha256_public; in a .csv or .tsv
             twin every non-empty cell of the columns named in redacted_columns is a token sha256:<16 hex> (optionally
             followed by |private:<private_path>#<key>) and their count is n_cells_redacted; a script twin (.R, .py)
             with n_cells_redacted above 0 holds a token;
  no orphan  every file of the repository (tracked, or untracked and not ignored) that holds a sha256:<16 hex> token
             has a row, unless it is listed as not_a_twin;
  private    with --private DIR: the private file DIR/<private_path> exists with bytes_private and sha256_private.
Then the register is written: the header and all rows sorted by the UTF-8 bytes of `path`. All or nothing.
Exit status: 0 written / consistent; 1 a problem (nothing written); 2 wrong call.
The view is committed only by the owner's build on main. A pull request holds pieces, never the view.
"""
import sys
sys.dont_write_bytecode = True
import csv, hashlib, io, os, re, subprocess, unicodedata

VIEW = '_SOURCE_DISPOSITION/verbatim_redaction_register.csv'
OTHER = '_SOURCE_DISPOSITION/verbatim_redaction_other.csv'
EXCEPTIONS = '_tools/registry/redaction_exceptions.csv'
HEADER = ['path', 'class', 'redacted_columns', 'n_cells_redacted', 'bytes_private', 'sha256_private',
          'bytes_public', 'sha256_public', 'private_path', 'partial_rule', 'n_cells_partial']
EXC_HEADER = ['path', 'exception', 'piece', 'reason']
EXC_KINDS = ('placement', 'not_a_twin')
PIECE_SUFFIX = '_redaction.csv'
RECORD_SUFFIX = '_registry.csv'
RT = 'reference_tables'
PUBLIC_TSV_DIR = '__Public/comparative-data/'
H_ENCODED = 'Item encoded'
HEX64 = re.compile(r'[0-9a-f]{64}')
WHOLE = re.compile(r'0|[1-9][0-9]*')
CELL_TOKEN = re.compile(r'sha256:[0-9a-f]{16}(?:\|private:([^#]+)#.+)?')
ANY_TOKEN = re.compile(rb'sha256:[0-9a-f]{16}(?![0-9a-f])')

csv.field_size_limit(min(sys.maxsize, 2 ** 31 - 1))


def nfc(s):
    return unicodedata.normalize('NFC', s)


def sha256_file(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(1 << 20), b''):
            h.update(chunk)
    return h.hexdigest()


def path_key(row):
    return row[0].encode('utf-8')


def table_bytes(header, rows):
    """A table as this tool writes it: UTF-8, LF, quotes only where a field needs them."""
    buf = io.StringIO(newline='')
    w = csv.writer(buf, lineterminator='\n', quoting=csv.QUOTE_MINIMAL)
    w.writerow(header)
    for r in rows:
        w.writerow(r)
    return buf.getvalue().encode('utf-8')


def parse_table(data, header, what):
    """bytes -> (rows, problems). Strict form: no byte-order mark, LF only, no blank line, final newline, the header."""
    bad = []
    if data[:3] == b'\xef\xbb\xbf':
        bad.append('%s: starts with a byte-order mark' % what)
    if b'\r' in data:
        bad.append('%s: holds a carriage return (line ends must be LF)' % what)
    if not data.endswith(b'\n'):
        bad.append('%s: has no final newline' % what)
    if data.startswith(b'\n') or b'\n\n' in data:
        bad.append('%s: holds a blank line' % what)
    try:
        text = data.decode('utf-8')
    except UnicodeDecodeError:
        return [], bad + ['%s: is not UTF-8' % what]
    try:
        rows = list(csv.reader(io.StringIO(text, newline='')))
    except csv.Error as e:
        return [], bad + ['%s: cannot be read as CSV (%s)' % (what, e)]
    if not rows or rows[0] != header:
        return [], bad + ['%s: the header line is not %s' % (what, ','.join(header))]
    out = []
    for i, r in enumerate(rows[1:], 2):
        if len(r) != len(header):
            bad.append('%s line %d: %d fields, not %d' % (what, i, len(r), len(header)))
        else:
            out.append(r)
    if not bad and table_bytes(header, out) != data:
        bad.append('%s: is not written as the csv module writes it (quotes only where needed)' % what)
    return out, bad


def _git(root, *args):
    env = dict(os.environ, GIT_CONFIG_GLOBAL=os.devnull, GIT_CONFIG_NOSYSTEM='1')
    try:
        return subprocess.run(['git', '-c', 'safe.directory=*', '-c', 'core.quotepath=off', '-C', root] + list(args),
                              stdout=subprocess.PIPE, stderr=subprocess.PIPE, env=env)
    except OSError:
        return None


class Tree(object):
    """The files of the repository. files: {NFC relative path: path on disk}; dirs likewise.
    With git: the tracked files and the untracked files that are not ignored. Without: every file found by a walk."""

    def __init__(self, root, use_git=True):
        self.root = os.path.abspath(root)
        self.files, self.dirs = {}, {'': self.root}
        for d, dn, fn in os.walk(self.root):
            dn[:] = [x for x in dn if x != '.git']
            rel_d = nfc(os.path.relpath(d, self.root).replace(os.sep, '/'))
            rel_d = '' if rel_d == '.' else rel_d
            self.dirs[rel_d] = d
            for f in fn:
                self.files[nfc((rel_d + '/' if rel_d else '') + f)] = os.path.join(d, f)
        self.how = 'folder walk (%d files)' % len(self.files)
        if use_git and os.path.exists(os.path.join(self.root, '.git')):
            a = _git(self.root, 'ls-files', '-z')
            b = _git(self.root, 'ls-files', '-z', '--others', '--exclude-standard')
            if a is not None and b is not None and a.returncode == 0 and b.returncode == 0:
                tracked = set(nfc(p) for p in a.stdout.decode('utf-8').split('\0') if p)
                addable = set(nfc(p) for p in b.stdout.decode('utf-8').split('\0') if p)
                keep = tracked | addable
                self.files = dict((p, q) for p, q in self.files.items() if p in keep)
                self.how = 'git ls-files (%d tracked, %d untracked not ignored; %d on disk)' % (
                    len(tracked), len(addable), len(self.files))
        self.stems = {}                 # item directory -> set of record stems
        for p in self.files:
            parts = p.split('/')
            if len(parts) >= 3 and parts[-2] == RT and parts[-1].endswith(RECORD_SUFFIX):
                self.stems.setdefault('/'.join(parts[:-2]), set()).add(parts[-1][:-len(RECORD_SUFFIX)])
        self._encoded = None

    def record_path(self, d, stem):
        return '%s/%s/%s%s' % (d, RT, stem, RECORD_SUFFIX)

    def encoded_of(self, d, stem):
        """The 'Item encoded' value of a registry record ('' when it has none or cannot be read)."""
        p = self.files.get(self.record_path(d, stem))
        if p is None:
            return ''
        try:
            with open(p, newline='', encoding='utf-8') as f:
                for r in csv.reader(f):
                    if len(r) == 2 and r[0] == H_ENCODED:
                        return r[1]
        except (OSError, UnicodeDecodeError, csv.Error):
            pass
        return ''

    def encoded_map(self):
        """{Item encoded: [(item directory, stem), ...]} of all registry records."""
        if self._encoded is None:
            self._encoded = {}
            for d in sorted(self.stems):
                for s in sorted(self.stems[d]):
                    e = self.encoded_of(d, s)
                    if e:
                        self._encoded.setdefault(e, []).append((d, s))
        return self._encoded

    def deepest_item_dir(self, path):
        parts = path.split('/')[:-1]
        while parts:
            d = '/'.join(parts)
            if d in self.stems:
                return d
            parts.pop()
        return None

    def piece_disk_path(self, piece):
        """Where a piece is written: beside the registry record or in the folder, in the spelling the disk uses."""
        if piece in self.files:
            return self.files[piece]
        if piece == OTHER:
            return os.path.join(self.dirs.get('_SOURCE_DISPOSITION', os.path.join(self.root, '_SOURCE_DISPOSITION')),
                                OTHER.split('/')[-1])
        d, name = split_piece(piece)
        rec = self.files.get(self.record_path(d, name))
        if rec is not None:
            return rec[:-len(RECORD_SUFFIX)] + PIECE_SUFFIX
        d_disk = self.dirs.get(d, os.path.join(self.root, *d.split('/')))
        rt_disk = self.dirs.get(d + '/' + RT, os.path.join(d_disk, RT))
        return os.path.join(rt_disk, os.path.basename(d_disk) + PIECE_SUFFIX)


def split_piece(piece):
    """'<D>/reference_tables/<name>_redaction.csv' -> (D, name); None for any other path."""
    parts = piece.split('/')
    if len(parts) >= 3 and parts[-2] == RT and parts[-1].endswith(PIECE_SUFFIX) and len(parts[-1]) > len(PIECE_SUFFIX):
        return '/'.join(parts[:-2]), parts[-1][:-len(PIECE_SUFFIX)]
    return None


def is_piece_path(p):
    return p == OTHER or split_piece(p) is not None


def stem_fits(base, stem):
    return base.startswith(stem) and (len(base) == len(stem) or base[len(stem)] in '_.')


def is_public_tsv(path):
    return path.startswith(PUBLIC_TSV_DIR) and path.endswith('.tsv') and '/' not in path[len(PUBLIC_TSV_DIR):]


def is_paper_folder_path(path):
    top = path.split('/', 1)[0]
    return '/' in path and not top.startswith('_') and not top.startswith('.')


def read_exceptions(data):
    """bytes of the exceptions table -> ({path: piece}, set of not_a_twin paths, problems)."""
    rows, bad = parse_table(data, EXC_HEADER, EXCEPTIONS)
    placement, not_twin, seen = {}, set(), set()
    for r in rows:
        p, kind, piece, reason = r
        if not p or p != nfc(p):
            bad.append('%s: empty path or path not NFC: %s' % (EXCEPTIONS, p))
        if p in seen:
            bad.append('%s: path twice: %s' % (EXCEPTIONS, p))
        seen.add(p)
        if kind not in EXC_KINDS:
            bad.append('%s: unknown exception %r for %s' % (EXCEPTIONS, kind, p))
        if not reason.strip():
            bad.append('%s: no reason given for %s' % (EXCEPTIONS, p))
        if kind == 'placement':
            if not is_piece_path(piece):
                bad.append('%s: the piece named for %s is not a piece path' % (EXCEPTIONS, p))
            placement[p] = piece
        elif kind == 'not_a_twin':
            if piece:
                bad.append('%s: a not_a_twin line names no piece: %s' % (EXCEPTIONS, p))
            not_twin.add(p)
    return placement, not_twin, bad


def preferred_home(tree, path, placement):
    """The piece in which the row of `path` is written. Returns (piece, rule, problem)."""
    if path in placement:
        return placement[path], 'listed exception', None
    if is_public_tsv(path):
        enc = path[len(PUBLIC_TSV_DIR):-4]
        c = tree.encoded_map().get(enc, [])
        if len(c) == 1:
            return '%s/%s/%s%s' % (c[0][0], RT, c[0][1], PIECE_SUFFIX), 'public TSV of the record', None
        return None, None, ('%s: %s registry record has this Item encoded; the owner lists a placement in %s'
                            % (path, 'no' if not c else 'more than one', EXCEPTIONS))
    d = tree.deepest_item_dir(path)
    if d is not None:
        base = path.rsplit('/', 1)[-1]
        c = [s for s in tree.stems[d] if stem_fits(base, s)]
        if c:
            return '%s/%s/%s%s' % (d, RT, max(c, key=len), PIECE_SUFFIX), 'record', None
        return '%s/%s/%s%s' % (d, RT, d.rsplit('/', 1)[-1], PIECE_SUFFIX), 'folder', None
    if is_paper_folder_path(path):
        top = path.split('/', 1)[0]
        return '%s/%s/%s%s' % (top, RT, top, PIECE_SUFFIX), 'folder', None
    return OTHER, 'other-table', None


def piece_name_problem(tree, piece):
    """None when the piece is named after a record of its directory or after its folder."""
    if piece == OTHER:
        return None
    d, name = split_piece(piece)
    if name in tree.stems.get(d, ()):
        return None
    if name == d.rsplit('/', 1)[-1] and (d in tree.stems or ('/' not in d and is_paper_folder_path(d + '/x'))):
        return None
    return '%s: named after no registry record of %s and not after the folder' % (piece, d or 'the root')


def placement_problem(tree, piece, path, placement):
    """None when `piece` may hold the row of `path`."""
    if path in placement:
        return None if placement[path] == piece else '%s: %s is listed for the piece %s' % (piece, path, placement[path])
    if piece == OTHER:
        if is_public_tsv(path) or is_paper_folder_path(path):
            return '%s: %s belongs to an item folder, not to the other-table' % (piece, path)
        return None
    d, name = split_piece(piece)
    is_record = name in tree.stems.get(d, ())
    if is_public_tsv(path):
        if is_record and tree.encoded_of(d, name) == path[len(PUBLIC_TSV_DIR):-4]:
            return None
        return '%s: the public TSV %s is not named by the Item encoded of this record' % (piece, path)
    if not path.startswith(d + '/'):
        return '%s: %s is not a file of %s/' % (piece, path, d)
    if name == d.rsplit('/', 1)[-1]:
        return None
    if is_record and stem_fits(path.rsplit('/', 1)[-1], name):
        return None
    return '%s: the name of %s does not start with %s' % (piece, path, name)


def cell_problems(disk_path, ext, row):
    """The rule for redacted cells (as rule R10 of _checks/check_no_publisher_files.py). Returns problem texts."""
    path, bad = row['path'], []
    cols = [c.strip() for c in row['redacted_columns'].split(';') if c.strip()]
    stated = int(row['n_cells_redacted']) if WHOLE.fullmatch(row['n_cells_redacted']) else None
    if ext in ('.r', '.py'):
        if stated:
            with open(disk_path, 'rb') as f:
                if not ANY_TOKEN.search(f.read()):
                    bad.append('%s: a script twin with n_cells_redacted=%d holds no sha256 token' % (path, stated))
        return bad
    if not cols:
        return bad
    if ext not in ('.csv', '.tsv'):
        return ['%s: redacted_columns names columns of a file that is not .csv or .tsv' % path]
    n, wrong = 0, 0
    try:
        with open(disk_path, newline='', encoding='utf-8-sig') as f:
            rd = csv.reader(f, delimiter='\t' if ext == '.tsv' else ',')
            head = next(rd, None) or []
            idx = [head.index(c) for c in cols if c in head]
            for c in cols:
                if c not in head:
                    bad.append('%s: the column %s is not in the header' % (path, c))
            for r in rd:
                for i in idx:
                    if i < len(r) and r[i] != '':
                        n += 1
                        m = CELL_TOKEN.fullmatch(r[i])
                        if not m or (m.group(1) is not None and m.group(1) != row['private_path']):
                            wrong += 1
    except (UnicodeDecodeError, csv.Error) as e:
        return bad + ['%s: cannot be read as a table (%s)' % (path, e)]
    if wrong:
        bad.append('%s: %d cell(s) of the redacted columns are not a sha256 token (or point to another file)' % (path, wrong))
    if stated is not None and stated != n:
        bad.append('%s: n_cells_redacted says %d, the file has %d non-empty cells in the redacted columns' % (path, stated, n))
    return bad


def build(root, private=None, use_git=True, pieces=None, exceptions=None):
    """Validate everything and build the view.
    pieces / exceptions: {piece path: bytes} and bytes used IN PLACE of the files on disk (for a caller that has not
    written them yet). Returns a dict: problems, notes, view (bytes or None), rows, pieces, how."""
    tree = Tree(root, use_git)
    bad, notes = [], []
    if pieces is None:
        pieces = {}
        for p in sorted(tree.files):
            if is_piece_path(p):
                with open(tree.files[p], 'rb') as f:
                    pieces[p] = f.read()
    if exceptions is None:
        q = tree.files.get(EXCEPTIONS)
        if q is None:
            bad.append('%s does not exist' % EXCEPTIONS)
            exceptions = table_bytes(EXC_HEADER, [])
        else:
            with open(q, 'rb') as f:
                exceptions = f.read()
    placement, not_twin, b = read_exceptions(exceptions)
    bad += b
    if not pieces:
        bad.append('no piece found (no %s/*%s, no %s)' % (RT, PIECE_SUFFIX, OTHER))
    rows, seen = [], {}
    for piece in sorted(pieces):
        prs, b = parse_table(pieces[piece], HEADER, piece)
        bad += b
        if b:
            continue
        w = piece_name_problem(tree, piece)
        if w:
            bad.append(w)
        if not prs:
            bad.append('%s: holds no row' % piece)
        if prs != sorted(prs, key=path_key):
            bad.append('%s: the rows are not sorted by path' % piece)
        for r in prs:
            row = dict(zip(HEADER, r))
            p = row['path']
            if not p:
                bad.append('%s: a row has an empty path' % piece)
                continue
            if p != nfc(p) or p.startswith('/') or '\\' in p or '..' in p.split('/') or '' in p.split('/'):
                bad.append('%s: the path is not a relative NFC path: %s' % (piece, p))
                continue
            if p in seen:
                bad.append('path in two rows: %s (%s and %s)' % (p, seen[p], piece))
                continue
            seen[p] = piece
            rows.append(r)
            if not row['class']:
                bad.append('%s: empty class: %s' % (piece, p))
            if row['private_path'] != p:
                bad.append('%s: private_path differs from path: %s' % (piece, p))
            for k in ('sha256_public', 'sha256_private'):
                if not HEX64.fullmatch(row[k]):
                    bad.append('%s: %s is not 64 lower-case hex digits: %s' % (piece, k, p))
            for k in ('bytes_public', 'bytes_private'):
                if not WHOLE.fullmatch(row[k]):
                    bad.append('%s: %s is not a whole number: %s' % (piece, k, p))
            for k in ('n_cells_redacted', 'n_cells_partial'):
                if row[k] and not WHOLE.fullmatch(row[k]):
                    bad.append('%s: %s is not empty and not a whole number: %s' % (piece, k, p))
            if bool(row['partial_rule']) != bool(row['n_cells_partial']):
                bad.append('%s: partial_rule and n_cells_partial must both be filled or both be empty: %s' % (piece, p))
            if not w:
                q = placement_problem(tree, piece, p, placement)
                if q:
                    bad.append(q)
            disk = tree.files.get(p)
            if disk is None or not os.path.isfile(disk):
                bad.append('%s: the public file does not exist: %s' % (piece, p))
            else:
                if WHOLE.fullmatch(row['bytes_public']) and os.path.getsize(disk) != int(row['bytes_public']):
                    bad.append('%s: the size of the public file differs from bytes_public: %s' % (piece, p))
                if sha256_file(disk) != row['sha256_public']:
                    bad.append('%s: the SHA-256 of the public file differs from sha256_public (the twin was edited or '
                               'made again): %s' % (piece, p))
                bad += ['%s: %s' % (piece, x) for x in cell_problems(disk, os.path.splitext(p)[1].lower(), row)]
            if private:
                pq = os.path.join(private, *row['private_path'].split('/'))
                if not os.path.isfile(pq):
                    bad.append('%s: the private copy does not exist in the sources folder: %s' % (piece, p))
                elif (WHOLE.fullmatch(row['bytes_private']) and os.path.getsize(pq) != int(row['bytes_private'])) \
                        or sha256_file(pq) != row['sha256_private']:
                    bad.append('%s: the private copy differs (size or SHA-256): %s' % (piece, p))
    for p in sorted(placement):
        if p not in seen:
            notes.append('listed placement without a row (the line can be removed): %s' % p)
    for p in sorted(not_twin):
        if p in seen:
            bad.append('%s: listed as not_a_twin and has a row: %s' % (EXCEPTIONS, p))
    # no orphan: a file that holds a token has a row
    own = set(pieces) | set([VIEW, OTHER, EXCEPTIONS])
    for p in sorted(tree.files):
        if p in seen or p in not_twin or p in own:
            continue
        try:
            if os.path.getsize(tree.files[p]) < 23:
                continue
            with open(tree.files[p], 'rb') as f:
                hit = ANY_TOKEN.search(f.read()) is not None
        except OSError:
            continue
        if hit:
            bad.append('a file holds a sha256 token and has no row in any piece: %s (write its row with '
                       'add_redaction_row.py; a file that is not a twin is listed by the owner in %s)' % (p, EXCEPTIONS))
    rows.sort(key=path_key)
    return {'problems': bad, 'notes': notes, 'view': None if bad else table_bytes(HEADER, rows),
            'rows': len(rows), 'pieces': len(pieces), 'how': tree.how, 'tree': tree}


def main(argv):
    opt = {'--root': None, '--private': None}
    check, use_git, args = False, True, list(argv)
    while args:
        a = args.pop(0)
        if a == '--check':
            check = True
        elif a == '--no-git':
            use_git = False
        elif a in opt and args:
            opt[a] = args.pop(0)
        elif a in ('-h', '--help'):
            print(__doc__)
            return 0
        else:
            sys.stderr.write('assemble_redaction_register: unknown or incomplete argument %r (see --help)\n' % a)
            return 2
    root = os.path.abspath(opt['--root'] or os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
    if not os.path.isfile(os.path.join(root, '_PUBLIC_ROOT.md')):     # step 52c: the root marker file
        sys.stderr.write('assemble_redaction_register: %s is not the data repository (no _PUBLIC_ROOT.md)\n' % root)
        return 2
    private = os.path.abspath(os.path.expanduser(opt['--private'])) if opt['--private'] else None
    if private and not os.path.isdir(private):
        sys.stderr.write('assemble_redaction_register: --private %s is not a folder\n' % private)
        return 2
    res = build(root, private, use_git)
    print('note: files listed by %s' % res['how'])
    for n in res['notes']:
        print('note: ' + n)
    if res['problems']:
        for b in res['problems'][:60]:
            print('FAIL ' + b)
        if len(res['problems']) > 60:
            print('... and %d more' % (len(res['problems']) - 60))
        print('assemble_redaction_register: %d problem(s); nothing written.' % len(res['problems']))
        return 1
    tail = '; private copies verified' if private else ''
    view_path = res['tree'].files.get(VIEW) or os.path.join(root, *VIEW.split('/'))
    cur = None
    if os.path.isfile(view_path):
        with open(view_path, 'rb') as f:
            cur = f.read()
    if check:
        if cur != res['view']:
            print('FAIL %s differs from what the %d pieces give (%d rows). It was edited by hand, or a piece has not '
                  'been assembled yet.' % (VIEW, res['pieces'], res['rows']))
            return 1
        print('assemble_redaction_register --check: the register is what the %d pieces give (%d rows)%s.'
              % (res['pieces'], res['rows'], tail))
        return 0
    if cur == res['view']:
        print('assemble_redaction_register: the register is already what the %d pieces give (%d rows)%s; not rewritten.'
              % (res['pieces'], res['rows'], tail))
        return 0
    tmp = view_path + '.tmp_assemble'
    with open(tmp, 'wb') as f:
        f.write(res['view'])
    os.replace(tmp, view_path)
    print('assemble_redaction_register: wrote %s (%d rows from %d pieces)%s.' % (VIEW, res['rows'], res['pieces'], tail))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
