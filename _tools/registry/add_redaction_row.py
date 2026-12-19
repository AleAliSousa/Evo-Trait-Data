#!/usr/bin/env python3
"""add_redaction_row.py - write the register row of ONE new redacted twin into the piece of its item (step 52b).

A redacted twin is a public file in which printed text was replaced by sha256 tokens. Its unredacted original
is in the private repository Evo-Trait-Data-sources at the same relative path. This tool computes the facts of
the row from the two files and writes the row into the right piece. It never opens the register itself.

Usage (Python 3.8 or later, standard library only):
  python3 _tools/registry/add_redaction_row.py --path <public file, relative to the repository> --class CLASS
          (--private-file <the unredacted original> | --private <sources folder>)
          [--redacted-columns "col_a;col_b"] [--partial-rule "text of the rule"] [--update] [--dry-run] [--root DIR]

  --path              the twin, for example Example_Sample_2099/Example_Sample_2099_Text_snapshot.csv
  --class             the class of the row (capital letters, digits, underscore): the class that rows of the same
                      kind have in the register, for example WORDING_COLUMNS
  --private-file      the unredacted original of this one file (it may lie anywhere; only this file is read), or
  --private           the sources folder; the original is then <folder>/<path>
  --redacted-columns  for a .csv or .tsv twin: the columns in which every filled cell is a token
  --partial-rule      for a .csv or .tsv twin: the rule by which cells OUTSIDE those columns were shortened or hashed
  --update            the row exists already and the twin was made again: compute its facts again (class,
                      redacted_columns and partial_rule are kept unless given)
  --dry-run           print the row; write nothing

What is computed (and what stops the tool; then nothing is written and the exit status is 1):
  bytes_public, sha256_public, bytes_private, sha256_private   from the two files; private_path = path.
  .csv / .tsv   both files must have the same header, the same number of rows and of cells in every row.
                In a redacted column a filled public cell must be a token and the private cell must differ; an empty
                public cell needs an empty private cell. n_cells_redacted = the filled cells of the redacted columns.
                n_cells_partial = the cells outside those columns that differ; they need --partial-rule (with the
                rule and no such cell, n_cells_partial is 0). At least one cell must differ.
  .R / .py      the public script must hold at least one token and the original none.
                n_cells_redacted = the number of tokens. No columns, no partial rule.
  other files   (.md, .xlsx ...) the facts cannot be computed: REFUSED. The owner writes such a row.
  always        the two files differ; the original holds no token; the path has no row yet (or, with --update,
                has one); the new state of all pieces passes the validation of assemble_redaction_register.py.
The row goes to <item directory>/reference_tables/<stem>_redaction.csv when the file name starts with the stem of
a registry record of its directory (write the record first), or is the record's public TSV; otherwise to the
piece of the folder. One file is written. Run assemble_redaction_register.py afterwards; do not commit the register.
Exit status: 0 done; 1 refused (nothing written); 2 wrong call.
"""
import sys
sys.dont_write_bytecode = True
import csv, hashlib, os, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import assemble_redaction_register as A

CLASS_FORM = re.compile(r'[A-Z][A-Z0-9_]*')


def read_table(path, delimiter):
    with open(path, newline='', encoding='utf-8-sig') as f:
        return list(csv.reader(f, delimiter=delimiter))


def compute_row(public, private, path, klass, columns, partial_rule):
    """-> (row as a list, problems, notes). The facts of one twin from its public file and its private original."""
    bad, notes = [], []
    with open(public, 'rb') as f:
        pub = f.read()
    with open(private, 'rb') as f:
        prv = f.read()
    if pub == prv:
        return None, ['the public file and the original are the same bytes: this is not a redacted twin'], notes
    if A.ANY_TOKEN.search(prv):
        return None, ['the file given as the original holds a sha256 token: it is a twin, not the original'], notes
    ext = os.path.splitext(path)[1].lower()
    cols = sorted(set(c.strip() for c in columns.split(';') if c.strip()))
    n_red, n_par = '', ''
    if ext in ('.csv', '.tsv'):
        d = '\t' if ext == '.tsv' else ','
        try:
            a, b = read_table(public, d), read_table(private, d)
        except (UnicodeDecodeError, csv.Error) as e:
            return None, ['a file cannot be read as a table (%s)' % e], notes
        if not a or not b or a[0] != b[0]:
            return None, ['the two files do not have the same header line'], notes
        if len(a) != len(b) or any(len(x) != len(y) for x, y in zip(a, b)):
            return None, ['the two files do not have the same number of rows and of cells in every row'], notes
        head = a[0]
        for c in cols:
            if c not in head:
                bad.append('the column %s is not in the header' % c)
        if bad:
            return None, bad, notes
        named = set(head.index(c) for c in cols)
        filled = outside = text = same = dropped = other_hash = 0
        for x, y in zip(a[1:], b[1:]):
            for i, (u, v) in enumerate(zip(x, y)):
                if i in named:
                    if u == '':
                        dropped += (v != '')
                        continue
                    filled += 1
                    m = A.CELL_TOKEN.fullmatch(u)
                    if not m or (m.group(1) is not None and m.group(1) != path):
                        text += 1
                    elif u == v:
                        same += 1
                    elif hashlib.sha256(v.encode('utf-8')).hexdigest()[:16] != u[7:23]:
                        other_hash += 1
                elif u != v:
                    outside += 1
        if text:
            bad.append('%d filled cell(s) of the redacted columns are not a sha256 token (or point to another file)' % text)
        if same:
            bad.append('%d cell(s) of the redacted columns are the same in the original: nothing was redacted there' % same)
        if dropped:
            bad.append('%d cell(s) of the redacted columns are empty in the public file and filled in the original' % dropped)
        if outside and not partial_rule:
            bad.append('%d cell(s) outside the redacted columns differ from the original: name their columns in '
                       '--redacted-columns, or give --partial-rule' % outside)
        if not filled and not outside:
            bad.append('no cell differs between the two files in a way this tool can count')
        if other_hash:
            notes.append('%d token(s) are not the first 16 hex digits of the SHA-256 of the original cell' % other_hash)
        n_red = str(filled) if cols else ''
        n_par = str(outside) if partial_rule else ''
    elif ext in ('.r', '.py'):
        if cols or partial_rule:
            bad.append('a script twin has no redacted columns and no partial rule')
        n = len(A.ANY_TOKEN.findall(pub))
        if not n:
            bad.append('the public script holds no sha256 token')
        n_red = str(n)
    else:
        bad.append('the facts of a %s file cannot be computed by this tool (only .csv, .tsv, .R, .py); the owner '
                   'writes this row' % (ext or 'file without extension'))
    if bad:
        return None, bad, notes
    row = [path, klass, ';'.join(cols), n_red, str(len(prv)), hashlib.sha256(prv).hexdigest(),
           str(len(pub)), hashlib.sha256(pub).hexdigest(), path, partial_rule, n_par]
    return row, [], notes


def main(argv):
    opt = {'--path': None, '--class': None, '--private-file': None, '--private': None,
           '--redacted-columns': None, '--partial-rule': None, '--root': None}
    dry, update, args = False, False, list(argv)
    while args:
        a = args.pop(0)
        if a == '--dry-run':
            dry = True
        elif a == '--update':
            update = True
        elif a in opt and args:
            opt[a] = args.pop(0)
        elif a in ('-h', '--help'):
            print(__doc__)
            return 0
        else:
            sys.stderr.write('add_redaction_row: unknown or incomplete argument %r (see --help)\n' % a)
            return 2
    if not opt['--path'] or bool(opt['--private-file']) == bool(opt['--private']) or (not update and not opt['--class']):
        sys.stderr.write('add_redaction_row: give --path, --class and exactly one of --private-file, --private (see --help)\n')
        return 2
    root = os.path.abspath(opt['--root'] or os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
    if not os.path.isfile(os.path.join(root, '_PUBLIC_ROOT.md')):     # step 52c: the root marker file
        sys.stderr.write('add_redaction_row: %s is not the data repository (no _PUBLIC_ROOT.md)\n' % root)
        return 2
    path = A.nfc(opt['--path'].replace(os.sep, '/'))
    while path.startswith('./'):
        path = path[2:]

    def refuse(lines):
        for b in lines[:40]:
            print('REFUSED: ' + b)
        if len(lines) > 40:
            print('... and %d more' % (len(lines) - 40))
        print('add_redaction_row: nothing written.')
        return 1

    tree = A.Tree(root, use_git=False)
    public = tree.files.get(path)
    if public is None:
        return refuse(['the public file does not exist: %s' % path])
    if A.is_piece_path(path) or path in (A.VIEW, A.EXCEPTIONS):
        return refuse(['%s is a file of the register itself' % path])
    private = opt['--private-file'] or os.path.join(opt['--private'], *path.split('/'))
    private = os.path.abspath(os.path.expanduser(private))
    if not os.path.isfile(private):
        return refuse(['the unredacted original does not exist: %s' % private])
    # the pieces as they are
    pieces, old = {}, None
    for p in sorted(tree.files):
        if A.is_piece_path(p):
            with open(tree.files[p], 'rb') as f:
                pieces[p] = f.read()
            rows, bad = A.parse_table(pieces[p], A.HEADER, p)
            if bad:
                return refuse(bad)
            for r in rows:
                if r[0] == path:
                    old = (p, r)
    if old and not update:
        return refuse(['%s has a row already, in %s (use --update when the twin was made again)' % (path, old[0])])
    if update and not old:
        return refuse(['--update: %s has no row yet' % path])
    klass = opt['--class'] if opt['--class'] is not None else old[1][1]
    columns = opt['--redacted-columns'] if opt['--redacted-columns'] is not None else (old[1][2] if old else '')
    rule = opt['--partial-rule'] if opt['--partial-rule'] is not None else (old[1][9] if old else '')
    rule = ' '.join(rule.split())
    if not CLASS_FORM.fullmatch(klass):
        return refuse(['the class must be capital letters, digits and underscores: %r' % klass])
    row, bad, notes = compute_row(public, private, path, klass, columns, rule)
    if bad:
        return refuse(bad)
    exc = tree.files.get(A.EXCEPTIONS)
    if exc is None:
        return refuse(['%s does not exist' % A.EXCEPTIONS])
    with open(exc, 'rb') as f:
        placement, _not_twin, bad = A.read_exceptions(f.read())
    if bad:
        return refuse(bad)
    if old:
        home = old[0]
    else:
        home, _rule, problem = A.preferred_home(tree, path, placement)
        if problem:
            return refuse([problem])
    rows = A.parse_table(pieces[home], A.HEADER, home)[0] if home in pieces else []
    rows = [r for r in rows if r[0] != path] + [row]
    rows.sort(key=A.path_key)
    pieces[home] = A.table_bytes(A.HEADER, rows)
    res = A.build(root, None, False, pieces=pieces)
    if res['problems']:
        return refuse(res['problems'])
    known = set(r[1] for p in pieces for r in A.parse_table(pieces[p], A.HEADER, p)[0] if r[0] != path)
    if klass not in known:
        notes.append('the class %s is new: no other row has it' % klass)
    for n in notes:
        print('note: ' + n)
    print('row: ' + A.table_bytes(A.HEADER, [row]).decode('utf-8').split('\n')[1])
    if dry:
        print('add_redaction_row: dry run; the row would go to %s; nothing written.' % home)
        return 0
    disk = tree.piece_disk_path(home)
    made_dir = None
    if not os.path.isdir(os.path.dirname(disk)):
        made_dir = os.path.dirname(disk)
        os.makedirs(made_dir)
    tmp = disk + '.tmp_add'
    with open(tmp, 'wb') as f:
        f.write(pieces[home])
    os.replace(tmp, disk)
    print('add_redaction_row: %s %s (%d row(s) in the piece).' % ('updated the row in' if old else 'wrote the row to', home, len(rows)))
    print('Next: python3 _tools/registry/assemble_redaction_register.py ; commit the piece, never the register.')
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
