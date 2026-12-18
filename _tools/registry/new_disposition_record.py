#!/usr/bin/env python3
"""new_disposition_record.py - write ONE new record of the source disposition register (step 52b).

A session or the owner uses it to add a decision (a row of one of the register's tables) or a history note.
It writes one record file and touches nothing else. Run assemble_disposition_register.py afterwards to refresh
_SOURCE_DISPOSITION_REGISTER.md in your working copy (do not commit the register in a pull request).

Usage (Python 3.8 or later, standard library only):
  python3 _tools/registry/new_disposition_record.py --list-blocks
        prints every block of the frame: its name, its section, its form and its columns

  a decision (a table row):
  python3 _tools/registry/new_disposition_record.py --block BLOCK WHERE --set "column=value" [--set ...]
        WHERE is one of
          --beside PATH            PATH = the item's registry record (<dir>/reference_tables/<stem>_registry.csv);
                                   the record becomes <dir>/reference_tables/<stem>_disposition.csv
          --paper-folder DIR --stem STEM
                                   an item without a registry record, or an entry about several items of one paper:
                                   DIR/reference_tables/STEM_disposition.csv (STEM starts with the name of the paper
                                   folder, for example --paper-folder Nowak__1999/Primates --stem Nowak_1999_Aotus)
          --source-of DIR          a decision about the whole source whose paper folder is DIR:
                                   DIR/reference_tables/<folder name>_source_disposition.csv
          --without-folder KEY [--whole-source]
                                   the source has no paper folder: _SOURCE_DISPOSITION/decisions_without_folder/
                                   KEY_disposition.csv, or KEY_source_disposition.csv with --whole-source
        --set must be given once for every column of the block's table (see --list-blocks).

  a history note (a paragraph; write one only when a disposition changes):
  python3 _tools/registry/new_disposition_record.py --block BLOCK --date YYYY-MM-DD --label "short label" --text "..."
        the record becomes _SOURCE_DISPOSITION/decision_history/<date>_<label>.csv

  options: --added YYYY-MM-DD (default: today)   --dry-run (print the record, write nothing)   --root DIR

A new record is placed after the migrated entries of its block, by its 'added' date and then by its file path.
REFUSED (nothing written): a record file that exists already; a block the frame does not have; a missing or unknown
column; a value with a line break, a blank at its start or end, or a | that is not written \\|; a pull request number
or a workbook row number in any value (a new record carries neither); any other rule of the assembler. The new record
is checked together with every existing record before it is written.
Exit status: 0 done; 1 refused (nothing written); 2 wrong call or unreadable files.
"""
import sys
sys.dont_write_bytecode = True
import datetime, os, re, unicodedata
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import assemble_disposition_register as A


def label_slug(s):
    s = unicodedata.normalize('NFKD', s)
    s = ''.join(c for c in s if not unicodedata.combining(c))
    return re.sub(r'[^A-Za-z0-9]+', '_', s).strip('_')[:60].strip('_')


def rel_of(root, path):
    """A path given by the caller -> NFC repository path, or None when it is outside the repository."""
    full = os.path.abspath(path if os.path.isabs(path) else os.path.join(root, path))
    r = os.path.relpath(full, root).replace(os.sep, '/')
    if r == '..' or r.startswith('../'):
        return None
    return A.nfc(r)


def main(argv):
    opt = {'--block': None, '--beside': None, '--paper-folder': None, '--stem': None, '--source-of': None,
           '--without-folder': None, '--date': None, '--label': None, '--text': None, '--added': None, '--root': None}
    sets, dry, listing, whole, args = [], False, False, False, list(argv)
    while args:
        a = args.pop(0)
        if a == '--dry-run':
            dry = True
        elif a == '--list-blocks':
            listing = True
        elif a == '--whole-source':
            whole = True
        elif a == '--set' and args:
            sets.append(args.pop(0))
        elif a in opt and args:
            opt[a] = args.pop(0)
        elif a in ('-h', '--help'):
            print(__doc__)
            return 0
        else:
            sys.stderr.write('new_disposition_record: unknown or incomplete argument %r (see --help)\n' % a)
            return 2
    root = os.path.abspath(opt['--root'] or A.default_root())
    try:
        files = A.collect(root)
    except (OSError, IOError) as x:
        sys.stderr.write('new_disposition_record: cannot read: %s\n' % x)
        return 2
    if A.FRAME not in files:
        sys.stderr.write('new_disposition_record: %s is missing in %s\n' % (A.FRAME, root))
        return 2
    try:
        lines, blocks, ferr = A.parse_frame(A.decode(files[A.FRAME], A.FRAME))
    except A.RecordError as x:
        sys.stderr.write('new_disposition_record: %s\n' % x)
        return 2
    errors0, _, _, records0 = A.build(files)
    if listing:
        count, form = {}, {}
        for rel, pairs in records0:
            d = dict(pairs)
            count[d['block']] = count.get(d['block'], 0) + 1
            form[d['block']] = d['form']
        for b in sorted(blocks, key=lambda k: blocks[k]['order']):
            h = blocks[b]['header']
            print('%s\n    section: %s\n    form: %s; records now: %d\n    columns: %s'
                  % (b, blocks[b]['section'], form.get(b, 'table row' if h else 'paragraph'), count.get(b, 0),
                     ' | '.join(h) if h and form.get(b) != 'paragraph' else '(a paragraph: --date --label --text)'))
        return 0
    if errors0:
        for e in errors0:
            sys.stderr.write('ERROR: ' + e + '\n')
        sys.stderr.write('new_disposition_record: the existing records do not pass; nothing was written.\n')
        return 1
    b = opt['--block']
    if not b:
        sys.stderr.write('new_disposition_record: --block is needed (see --list-blocks)\n')
        return 2
    if b not in blocks:
        sys.stderr.write('REFUSED: the frame has no block %r (see --list-blocks)\n' % b)
        return 1
    added = opt['--added'] or datetime.date.today().isoformat()
    forms = set(dict(p)['form'] for _, p in records0 if dict(p)['block'] == b)
    is_note = opt['--date'] is not None or opt['--label'] is not None or opt['--text'] is not None
    where = [k for k in ('--beside', '--paper-folder', '--source-of', '--without-folder') if opt[k] is not None]
    head = [('record_version', A.RECORD_VERSION), ('record_kind', 'history' if is_note else 'decision'), ('block', b),
            ('position', ''), ('added', added)]
    if is_note:
        if sets or where or whole or opt['--stem']:
            sys.stderr.write('new_disposition_record: a history note takes --date, --label and --text only\n')
            return 2
        if opt['--date'] is None or opt['--text'] is None:
            sys.stderr.write('new_disposition_record: a history note needs --date and --text (and usually --label)\n')
            return 2
        if forms and forms != set(['paragraph']):
            sys.stderr.write('REFUSED: the block %s holds table rows; a history note is a paragraph and goes to a '
                             'paragraph block (see --list-blocks)\n' % b)
            return 1
        label = opt['--label'] or ''
        words = label or ' '.join(opt['--text'].split()[:6])
        if not label_slug(words):
            sys.stderr.write('REFUSED: the label gives no file name\n')
            return 1
        rel = '%s/%s_%s.csv' % (A.HISTORY_DIR, opt['--date'], label_slug(words))
        pairs = head + [('form', 'paragraph'), ('blank_line_before', 'yes'), ('date', opt['--date']),
                        ('label', label), ('text', opt['--text'])]
    else:
        if len(where) != 1:
            sys.stderr.write('new_disposition_record: give exactly one of --beside, --paper-folder, --source-of, '
                             '--without-folder (see --help)\n')
            return 2
        header = blocks[b]['header']
        if header is None or forms == set(['paragraph']):
            sys.stderr.write('REFUSED: the block %s is not a table; a decision is a table row\n' % b)
            return 1
        given = {}
        for s in sets:
            if '=' not in s:
                sys.stderr.write('new_disposition_record: --set needs "column=value", got %r\n' % s)
                return 2
            k, v = s.split('=', 1)
            if k in given:
                sys.stderr.write('new_disposition_record: the column %r is set twice\n' % k)
                return 2
            given[k] = v
        unknown = [k for k in given if k not in header]
        missing = [k for k in header if k not in given]
        if unknown or missing:
            sys.stderr.write('REFUSED: the columns of block %s are: %s.%s%s\n'
                             % (b, ' | '.join(header),
                                ' Unknown: %s.' % ', '.join(unknown) if unknown else '',
                                ' Missing: %s.' % ', '.join(missing) if missing else ''))
            return 1
        w = where[0]
        if w == '--beside':
            r = rel_of(root, opt[w])
            if r is None or not r.endswith('_registry.csv') or os.path.basename(os.path.dirname(r)) != A.RECORD_DIR \
                    or not os.path.isfile(A.disk_path(root, r)):
                sys.stderr.write('REFUSED: --beside needs an existing registry record '
                                 '<dir>/reference_tables/<stem>_registry.csv inside the repository\n')
                return 1
            rel = r[:-len('_registry.csv')] + A.SUFFIX
        elif w in ('--paper-folder', '--source-of'):
            r = rel_of(root, opt[w])
            if r is None or r in ('.', '') or not os.path.isdir(A.disk_path(root, r)):
                sys.stderr.write('REFUSED: %s needs an existing folder inside the repository\n' % w)
                return 1
            r = r.rstrip('/')
            paper = os.path.basename(r)
            if w == '--source-of':
                rel = '%s/%s/%s%s' % (r, A.RECORD_DIR, paper, A.SOURCE_SUFFIX)
            else:
                stem = opt['--stem'] or ''
                owners = [x for x in r.split('/') if x != '_SOURCE_DISPOSITION']
                if not any(A.fold(stem).startswith(A.fold(x)) for x in owners) or '/' in stem \
                        or not re.match(r'^[\w.()\-]+$', stem) or stem.endswith('_source'):
                    sys.stderr.write('REFUSED: --stem must start with the name of the paper folder (one of: %s), hold '
                                     'no blank, and not end with _source\n' % ', '.join(owners))
                    return 1
                rel = '%s/%s/%s%s' % (r, A.RECORD_DIR, A.nfc(stem), A.SUFFIX)
        else:
            key = A.nfc(opt[w])
            if not re.match(r'^[\w\-]+$', key) or key.endswith('_source'):
                sys.stderr.write('REFUSED: the key must be letters, digits, _ and - only (and not end with _source)\n')
                return 1
            rel = '%s/%s%s' % (A.NO_FOLDER_DIR, key, A.SOURCE_SUFFIX if whole else A.SUFFIX)
        if w != '--without-folder' and whole:
            sys.stderr.write('new_disposition_record: --whole-source goes with --without-folder only\n')
            return 2
        if w != '--paper-folder' and opt['--stem']:
            sys.stderr.write('new_disposition_record: --stem goes with --paper-folder only\n')
            return 2
        pairs = head + [('form', 'table row')] + [(k, given[k]) for k in header]
    for old in files:
        if A.nfc(old).casefold() == rel.casefold():
            sys.stderr.write('REFUSED: %s exists already (as %s). To change an entry, edit its record.\n' % (rel, old))
            return 1
    if os.path.lexists(A.disk_path(root, rel)):
        sys.stderr.write('REFUSED: %s exists already\n' % rel)
        return 1
    data = A.record_bytes(pairs)
    trial = dict(files)
    trial[rel] = data
    errors, _, _, _ = A.build(trial)
    if errors:
        for e in errors:
            sys.stderr.write('ERROR: ' + e + '\n')
        sys.stderr.write('REFUSED: the record does not pass the rules; nothing was written.\n')
        return 1
    if dry:
        sys.stdout.write('would write %s:\n%s' % (rel, data.decode('utf-8')))
        return 0
    full = A.disk_path(root, rel)
    d = os.path.dirname(full)
    if not os.path.isdir(d):
        os.makedirs(d)
    with open(full, 'xb') as fh:
        fh.write(data)
    print('written  %s' % rel)
    print('next: python3 _tools/registry/assemble_disposition_register.py   (then commit the record, not the register)')
    return 0


if __name__ == '__main__':
    try:
        sys.exit(main(sys.argv[1:]))
    except (OSError, IOError) as x:
        sys.stderr.write('new_disposition_record: %s\n' % x)
        sys.exit(2)
