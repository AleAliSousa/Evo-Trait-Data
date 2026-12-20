#!/usr/bin/env python3
"""apply_edits.py - apply a list of edits to the per-item registry records, all or nothing.

The list is a CSV in the format of the existing change lists (registry_changes_*.csv):

  action,item_name,column,value,note
  edit,Smith_etal_2020_Table1,Progress stage,Built and checked,any remark (ignored)

  action     edit        (a line with action new is refused: a new item is registered with new_record.py)
  item_name  the Item name of an existing record (main or AddON table)
  column     the registry header text, exactly (for example: Progress stage)
  value      the new text of that field (empty = empty the field)
  note       free text, ignored (the column may be absent)

Usage (Python 3.8 or later, standard library only):
  python3 _tools/registry/apply_edits.py <edits.csv>              apply to the records
  python3 _tools/registry/apply_edits.py <edits.csv> --dry-run    say what would change, write nothing
  python3 _tools/registry/apply_edits.py <edits.csv> --assemble   apply, then write the reading workbook as well
  option: --root DIR (default: the repository that holds this file)

All or nothing: every line is checked and the whole registry is validated with the edits in place (the same checks as
assemble_registry.py, the name rule among them) before any record is written. On any problem nothing is written and
the exit status is 1. The column 'Public TSV match ...' cannot be edited: the assembler computes it.
The registry has no generated file in git. The reading workbook (__Registry_view.xlsx at the root; ignored by git)
is written only when --assemble is given, or by: python3 _tools/registry/assemble_registry.py --export
Exit status: 0 done; 1 refused (nothing written); 2 wrong call or unreadable file.
"""
import sys
sys.dont_write_bytecode = True
import csv, io, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import assemble_registry as A


def read_edits(path):
    with open(path, 'rb') as fh:
        data = fh.read()
    try:
        text = data.decode('utf-8-sig')
    except UnicodeDecodeError:
        raise A.RegistryError('%s is not UTF-8 text' % path)
    rows = list(csv.reader(io.StringIO(text, newline='')))
    rows = [r for r in rows if any(v.strip() for v in r)]
    if not rows:
        raise A.RegistryError('%s is empty' % path)
    head = [h.strip() for h in rows[0]]
    for need in ('action', 'item_name', 'column', 'value'):
        if need not in head:
            raise A.RegistryError('%s: the header line must have the columns action,item_name,column,value[,note]' % path)
    out = []
    for k, r in enumerate(rows[1:], start=2):
        r = list(r) + [''] * (len(head) - len(r))
        d = dict(zip(head, r))
        out.append((k, d['action'].strip(), d['item_name'].strip(), d['column'].strip(), A.normalise_text(d['value'])))
    return out


def plan_edits(reg, edits):
    """-> (problems, changes, n_same). changes: list of (record, column, old, new). Records are changed in memory."""
    by_name = {}
    for rec in reg.records:
        by_name.setdefault(rec['values'][A.H_NAME], []).append(rec)
    problems, wanted = [], {}
    for line, action, item, column, value in edits:
        where = 'line %d' % line
        if action.lower() == 'new':
            problems.append('%s: action new is not applied here; register a new item with _tools/registry/new_record.py' % where)
            continue
        if action.lower() != 'edit':
            problems.append('%s: unknown action %r (only edit)' % (where, action)); continue
        if item not in by_name:
            problems.append('%s: no record has the Item name %r' % (where, item)); continue
        if len(by_name[item]) > 1:
            problems.append('%s: %d records have the Item name %r' % (where, len(by_name[item]), item)); continue
        if column == A.H_MATCH:
            problems.append('%s: the column %r is computed by the assembler and cannot be edited' % (where, column)); continue
        if column not in A.STORED_HEADERS:
            problems.append('%s: %r is not a registry header' % (where, column)); continue
        key = (item, column)
        if key in wanted and wanted[key][1] != value:
            problems.append('%s: %s / %s is given two different values in this list' % (where, item, column)); continue
        wanted[key] = (by_name[item][0], value)
    changes, same = [], 0
    if not problems:
        for (item, column), (rec, value) in wanted.items():
            old = rec['values'][column]
            if old == value:
                same += 1
            else:
                changes.append((rec, column, old, value))
        for rec, column, old, value in changes:
            rec['values'][column] = value
    return problems, changes, same


def main(argv):
    args, root, dry, assemble, files = list(argv), None, False, False, []
    while args:
        a = args.pop(0)
        if a == '--dry-run':
            dry = True
        elif a == '--assemble':
            assemble = True
        elif a == '--root' and args:
            root = args.pop(0)
        elif a in ('-h', '--help'):
            print(__doc__); return 0
        elif a.startswith('--'):
            sys.stderr.write('apply_edits: unknown argument %r (see --help)\n' % a); return 2
        else:
            files.append(a)
    if len(files) != 1:
        sys.stderr.write('apply_edits: give exactly one edits CSV (see --help)\n'); return 2
    root = os.path.abspath(root or A.default_root())
    try:
        edits = read_edits(files[0])
    except (OSError, A.RegistryError) as e:
        sys.stderr.write('apply_edits: %s\n' % e); return 2
    reg = A.collect(root)
    errors, _ = A.validate(reg)
    if errors:
        for e in errors:
            sys.stderr.write('ERROR: ' + e + '\n')
        sys.stderr.write('apply_edits: the registry does not validate as it is (%d error(s)); nothing was written.\n' % len(errors))
        return 1
    problems, changes, same = plan_edits(reg, edits)
    if not problems:
        errors, _ = A.validate(reg)
        problems = ['with the edits in place: ' + e for e in errors]
    if problems:
        for p in problems:
            sys.stderr.write('REFUSED: ' + p + '\n')
        sys.stderr.write('apply_edits: %d problem(s); nothing was written.\n' % len(problems))
        return 1
    touched = {}
    for rec, column, old, value in changes:
        touched[rec['path']] = A.record_bytes(rec['table'], rec['values'])
    for rec, column, old, value in sorted(changes, key=lambda c: (A.sort_key(c[0]['path']), c[1])):
        print('%s  %s / %s' % ('would set' if dry else 'set', rec['values'][A.H_NAME], column))
    print('apply_edits: %d line(s) read; %d field(s) %s in %d record(s); %d already held the value.'
          % (len(edits), len(changes), 'would change' if dry else 'changed', len(touched), same))
    if dry:
        print('apply_edits: dry run, nothing was written.')
        return 0
    files_out = dict(touched)
    if assemble:
        views, _ = A.build(reg)
        files_out.update(views)
    written = A.write_files(root, files_out)
    if assemble:
        print('apply_edits: %d file(s) written (records and the reading workbook).' % len(written))
    elif touched:
        print('apply_edits: the records are changed. For a workbook to read:  '
              'python3 _tools/registry/assemble_registry.py --export')
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
