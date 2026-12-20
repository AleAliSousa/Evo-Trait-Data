#!/usr/bin/env python3
"""new_record.py - write the registry record of a NEW item, computing its names by the name rule.

Usage (Python 3.8 or later, standard library only):
  python3 _tools/registry/new_record.py --table main \
          --citation "Smith, J., & Jones, K. (2020). Title. Journal, 1, 2-3. https://doi.org/10.1000/xyz" \
          --item-number "Table 1" [--sequence a] [--doi "10.1000/other"] \
          [--set "Progress stage=Built"] [--set "Taxon=Primates"] ... [--fields-csv FILE] \
          [--dir ITEM_DIR] [--stem STEM] [--expect-item-name NAME] [--expect-item-encoded CODE] [--dry-run] [--root DIR]

  --table         main or addon: the value of the field registry_table (until step 52c the two tables were the two
                  workbooks; the reading workbook shows the table of each item in its last column)
  --citation      the full citation (column 'Citation (APA 7th-Annotated)')
  --item-number   for example "Table 1", "Figure 3A" (column 'Item number')
  --sequence      the a/b/c letter of papers with the same authors and year (column 'sequence'); usually absent
  --doi           the DOI, or another identifier (ISBN, handle) when the paper has no DOI. It is stored in the column
                  'DOI if different from article or doi Alt' unless it is the DOI already at the end of the citation.
  --set           a descriptive field, as "Header text=value" (may be repeated)
  --fields-csv    descriptive fields from a file with the two columns field,value
  --dir, --stem   where the record goes: <dir>/reference_tables/<stem>_registry.csv. Default: the folder named like
                  the Publication name, and the Item name. Give them when the item's files have another stem or sit in
                  a sub-folder (for example --dir Nowak__1999/Primates --stem Nowak_1999_Aotus).
  --expect-item-name, --expect-item-encoded
                  the names the caller expects. If the rule gives other names, the record is REFUSED.

The tool computes '1st Author', 'other author(s)', 'year', 'Publication name', 'DOI (or Alt)', 'Item name',
'Item encoded' and 'DOI URL' by the rule (assemble_registry.derive_names). These fields cannot be set by hand.
All or nothing: the record is checked together with every existing record (duplicate names, placement, name rule)
before it is written. On any problem nothing is written and the exit status is 1. One file is written; no other file
is touched. The registry has no generated file: the helper _helpers/item_registry sees the new record at once.
(python3 _tools/registry/assemble_registry.py --export writes a workbook to read; it is never committed.)
Exit status: 0 done; 1 refused (nothing written); 2 wrong call or unreadable file.
"""
import sys
sys.dont_write_bytecode = True
import csv, io, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import assemble_registry as A

DERIVED = (A.H_FIRST, A.H_OTHER, A.H_YEAR, A.H_PUB, A.H_DOI, A.H_NAME, A.H_ENC, A.H_DOI_URL)
GIVEN = (A.H_CITATION, A.H_SEQUENCE, A.H_DOI_OVERRIDE, A.H_ITEM_NUMBER)


def main(argv):
    opt = {'--table': None, '--citation': None, '--item-number': None, '--sequence': '', '--doi': '',
           '--dir': None, '--stem': None, '--expect-item-name': None, '--expect-item-encoded': None,
           '--root': None, '--fields-csv': None}
    sets, dry, args = [], False, list(argv)
    while args:
        a = args.pop(0)
        if a == '--dry-run':
            dry = True
        elif a == '--set' and args:
            sets.append(args.pop(0))
        elif a in opt and args:
            opt[a] = args.pop(0)
        elif a in ('-h', '--help'):
            print(__doc__); return 0
        else:
            sys.stderr.write('new_record: unknown or incomplete argument %r (see --help)\n' % a); return 2
    for need in ('--table', '--citation', '--item-number'):
        if not opt[need]:
            sys.stderr.write('new_record: %s is required (see --help)\n' % need); return 2
    if opt['--table'] not in A.TABLES:
        sys.stderr.write('new_record: --table must be main or addon\n'); return 2
    root = os.path.abspath(opt['--root'] or A.default_root())
    problems = []
    values = dict((h, '') for h in A.STORED_HEADERS)
    pairs = []
    if opt['--fields-csv']:
        try:
            with open(opt['--fields-csv'], 'rb') as fh:
                rows = list(csv.reader(io.StringIO(fh.read().decode('utf-8-sig'), newline='')))
        except (OSError, UnicodeDecodeError) as e:
            sys.stderr.write('new_record: cannot read %s: %s\n' % (opt['--fields-csv'], e)); return 2
        rows = [r for r in rows if any(v.strip() for v in r)]
        if not rows or [h.strip() for h in rows[0][:2]] != ['field', 'value']:
            sys.stderr.write('new_record: %s must start with the line field,value\n' % opt['--fields-csv']); return 2
        pairs += [(r[0].strip(), r[1] if len(r) > 1 else '') for r in rows[1:]]
    for s in sets:
        if '=' not in s:
            problems.append('--set %r is not of the form "Header text=value"' % s); continue
        pairs.append((s.split('=', 1)[0].strip(), s.split('=', 1)[1]))
    for h, v in pairs:
        if h in DERIVED or h == A.H_MATCH:
            problems.append('%r is computed and cannot be set' % h)
        elif h in GIVEN:
            problems.append('%r is given by its own option, not by --set' % h)
        elif h not in A.STORED_HEADERS:
            problems.append('%r is not a registry header' % h)
        else:
            values[h] = A.normalise_text(v)
    citation = A.normalise_text(opt['--citation'])
    doi = A.normalise_text(opt['--doi'])
    if doi.lower().startswith('https://doi.org/'):
        doi = doi[len('https://doi.org/'):]
    if doi and doi == A._after(citation, 'https://doi.org/'):
        doi = ''                                   # the citation already carries it
    values[A.H_CITATION] = citation
    values[A.H_SEQUENCE] = A.normalise_text(opt['--sequence'])
    values[A.H_DOI_OVERRIDE] = doi
    values[A.H_ITEM_NUMBER] = A.normalise_text(opt['--item-number'])
    names = A.derive_names(values[A.H_CITATION], values[A.H_SEQUENCE], values[A.H_DOI_OVERRIDE], values[A.H_ITEM_NUMBER])
    values.update(names)
    name, enc, pub = names[A.H_NAME], names[A.H_ENC], names[A.H_PUB]
    if not names[A.H_FIRST] or not names[A.H_YEAR]:
        problems.append('the citation does not give a first author and a year ("Author, A. (2020). ...")')
    if not names[A.H_DOI]:
        problems.append('no identifier: the citation has no https://doi.org/ address and --doi is not given')
    if not values[A.H_ITEM_NUMBER]:
        problems.append('--item-number is empty')
    for label, want, got in (('Item name', opt['--expect-item-name'], name),
                             ('Item encoded', opt['--expect-item-encoded'], enc)):
        if want is not None and want != got:
            problems.append('WRONG %s: expected %r, but the name rule gives %r' % (label.upper(), want, got))
    for ch in '/\\:*?"<>|':
        if ch in name:
            problems.append('the Item name %r holds %r, which a file name cannot hold' % (name, ch))
    item_dir = (opt['--dir'] or pub).strip('/')
    stem = opt['--stem'] or name
    rel = A.nfc('%s/%s/%s%s' % (item_dir, A.RECORD_DIR, stem, A.RECORD_SUFFIX))
    if not problems:
        if os.path.lexists(A.disk_path(root, rel)):
            problems.append('%s exists already' % rel)
        reg = A.collect(root)
        errors, _ = A.validate(reg)
        if errors:
            problems.append('the registry does not validate as it is (%d error(s)); run assemble_registry.py --check' % len(errors))
        else:
            reg.records.append({'path': rel, 'table': opt['--table'], 'values': values})
            errors, _ = A.validate(reg)
            problems += errors
    if problems:
        for p in problems:
            sys.stderr.write('REFUSED: ' + p + '\n')
        sys.stderr.write('new_record: %d problem(s); nothing was written.\n' % len(problems))
        return 1
    print('Item name     %s' % name)
    print('Item encoded  %s' % enc)
    print('public TSV    %s/%s.tsv' % (A.PUBLIC_TSV_DIR, enc))
    print('record        %s' % rel)
    if dry:
        print('new_record: dry run, nothing was written.')
        return 0
    A.write_files(root, {rel: A.record_bytes(opt['--table'], values)})
    print('new_record: record written. Scripts see it at once (_helpers/item_registry). For a workbook to read:  '
          'python3 _tools/registry/assemble_registry.py --export')
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
