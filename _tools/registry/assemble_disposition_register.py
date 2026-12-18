#!/usr/bin/env python3
"""assemble_disposition_register.py - write _SOURCE_DISPOSITION_REGISTER.md from the disposition records (step 52b).

Since step 52b every entry of the source disposition register is one small record file, and the register itself is a
GENERATED VIEW: this tool writes it from the records and one hand-written frame. Nobody edits the register by hand.

  frame          _SOURCE_DISPOSITION/register_frame.md       title, rules, vocabulary, section titles, table headers;
                                                             one marker line '<!-- disposition records: BLOCK -->'
                                                             where each block of records goes (edited by the owner)
  decision       <item directory>/reference_tables/<stem>_disposition.csv           an entry about one item
  records        <paper folder>/reference_tables/<Paper>_source_disposition.csv     an entry about a whole source
                 _SOURCE_DISPOSITION/decisions_without_folder/<key>_disposition.csv, <key>_source_disposition.csv
                                                             an entry whose source has no paper folder
  history notes  _SOURCE_DISPOSITION/decision_history/<date>_<label>.csv
  view           _SOURCE_DISPOSITION_REGISTER.md             written by this tool only

A record has two columns, field,value (UTF-8 without byte-order mark, LF line ends, a final newline, quotes only where
a value holds a comma or a double quote). Lines, in this order:
  record_version   1
  record_kind      decision | history
  block            the marker of the frame where the entry goes
  position         the place among the entries that step 52b migrated (a whole number); EMPTY in a new record
  added            the date a NEW record was written (YYYY-MM-DD); empty in a migrated record
  form             'table row' or 'paragraph'
  then, for a table row: one line per column of the block's table, the field being the column title of the frame;
  for a paragraph (history notes only): blank_line_before (yes|no), date (YYYY-MM-DD), label, text.
Order inside a block: migrated records by position; new records after them, by 'added' and then by file path.

Usage (Python 3.8 or later, standard library only):
  python3 _tools/registry/assemble_disposition_register.py           validate, then write the register
  python3 _tools/registry/assemble_disposition_register.py --check   write nothing; exit 1 if the register differs from
                                                                     what the records give, or validation fails
  options: --root DIR (default: the repository that holds this file)   --outdir DIR (write the register there instead;
           the repository is not touched)   --quiet

The tool also PRINTS (it does not fail on) the whole sources that have a record here and no whole-source row in
_SOURCE_DISPOSITION/registry_source_disposition.csv, and the reverse. That table is read only, never written.
All or nothing: on any error nothing is written. Exit status: 0 done / the register is current; 1 validation error or
the register differs; 2 wrong call or the files cannot be read.
"""
import sys
sys.dont_write_bytecode = True
import datetime, os, re, time, unicodedata

RECORD_VERSION = '1'
REGISTER = '_SOURCE_DISPOSITION_REGISTER.md'
FRAME = '_SOURCE_DISPOSITION/register_frame.md'
HISTORY_DIR = '_SOURCE_DISPOSITION/decision_history'
NO_FOLDER_DIR = '_SOURCE_DISPOSITION/decisions_without_folder'
SOURCE_TABLE = '_SOURCE_DISPOSITION/registry_source_disposition.csv'
RECORD_DIR = 'reference_tables'
SUFFIX = '_disposition.csv'
SOURCE_SUFFIX = '_source_disposition.csv'
MARK = '<!-- disposition records: %s -->'
MARK_RE = re.compile(r'^<!-- disposition records: ([a-z0-9_]+) -->$')
SEP_RE = re.compile(r'^\|(\s*:?-+:?\s*\|)+\s*$')
DATE_RE = re.compile(r'^\d{4}-\d\d-\d\d$')
HEAD_FIELDS = ('record_version', 'record_kind', 'block', 'position', 'added', 'form')
PARAGRAPH_FIELDS = ('blank_line_before', 'date', 'label', 'text')
KINDS = ('decision', 'history')
FORMS = ('table row', 'paragraph')
HISTORY_NAME_RE = re.compile(r'^(\d{4}-\d\d-\d\d)_[A-Za-z0-9_\-]+\.csv$')
NO_FOLDER_NAME_RE = re.compile(r'^[\w\-]+_disposition\.csv$')
# What a NEW record must not hold (owner, 17 December 2026): its own pull request number, a workbook row number.
PULL_REQUEST_RE = re.compile(r'(?i)\bPR\s*#?\s*\d+\b|\bpull[ -]requests?\s*#?\s*\d+|/pull/\d+')
WORKBOOK_ROW_RE = re.compile(r'(?i)(?:__ReadMe(?:AddON)?\.xlsx|\bSheet1\b|\bAddON\b|\bworkbook\b|\bregistry\b|\bsheet\b)'
                             r'[^.;|]{0,60}?\brows?\s*\d+')


class RecordError(Exception):
    pass


def nfc(s):
    return unicodedata.normalize('NFC', s)


def sort_key(s):
    return s.encode('utf-8')                      # by code point: the same order on every machine


def fold(s):
    """A name without case, accents, blanks and punctuation (to see that two spellings mean the same source)."""
    s = unicodedata.normalize('NFKD', s)
    return ''.join(c for c in s.lower() if c.isalnum() and not unicodedata.combining(c))


# ---------------------------------------------------------------------------------------------------------------
# CSV with LF line ends, quotes only where needed; read and written by this code only
# ---------------------------------------------------------------------------------------------------------------
def csv_field(s):
    if ',' in s or '"' in s or '\n' in s or '\r' in s:
        return '"' + s.replace('"', '""') + '"'
    return s


def csv_text(rows):
    return ''.join(','.join(csv_field(v) for v in row) + '\n' for row in rows)


def csv_parse(text, what):
    """Strict reader -> list of rows. Raises RecordError."""
    if '\r' in text:
        raise RecordError('%s: holds a CR character; line ends must be LF' % what)
    if not text.endswith('\n'):
        raise RecordError('%s: the last line has no final newline' % what)
    rows, row, i, n = [], [], 0, len(text)
    while i < n:
        if text[i] == '"':
            j, buf = i + 1, []
            while True:
                k = text.find('"', j)
                if k < 0:
                    raise RecordError('%s: a quoted value is not closed (line %d)' % (what, len(rows) + 1))
                buf.append(text[j:k])
                if text.startswith('""', k):
                    buf.append('"')
                    j = k + 2
                else:
                    i = k + 1
                    break
            if text[i] not in ',\n':
                raise RecordError('%s: text after a closing quote (line %d)' % (what, len(rows) + 1))
            row.append(''.join(buf))
        else:
            j = i
            while text[j] not in ',\n':
                if text[j] == '"':
                    raise RecordError('%s: a quote inside an unquoted value (line %d)' % (what, len(rows) + 1))
                j += 1
            row.append(text[i:j])
            i = j
        if text[i] == '\n':
            rows.append(row)
            row = []
        elif i + 1 < n and text[i + 1] == '\n':   # a comma at the end of a line: one more, empty, value
            row.append('')
            rows.append(row)
            row = []
            i += 1
        i += 1
    return rows


def decode(data, what):
    if data.startswith(b'\xef\xbb\xbf'):
        raise RecordError('%s: starts with a byte-order mark; save it as UTF-8 without BOM' % what)
    try:
        return data.decode('utf-8')
    except UnicodeDecodeError:
        raise RecordError('%s: is not UTF-8 text' % what)


def record_bytes(pairs):
    """pairs = [(field, value), ...] -> the bytes of the record file."""
    return csv_text([['field', 'value']] + [[f, v] for f, v in pairs]).encode('utf-8')


def parse_record(data, what):
    """-> [(field, value), ...]. The file must be written exactly as record_bytes writes it."""
    rows = csv_parse(decode(data, what), what)
    if not rows or rows[0] != ['field', 'value']:
        raise RecordError('%s: the first line must be field,value' % what)
    pairs, seen = [], set()
    for k, r in enumerate(rows[1:], 2):
        if len(r) != 2:
            raise RecordError('%s: line %d has %d values, not 2' % (what, k, len(r)))
        if r[0] in seen:
            raise RecordError('%s: the field %r stands twice' % (what, r[0]))
        seen.add(r[0])
        pairs.append((r[0], r[1]))
    if record_bytes(pairs) != data:
        raise RecordError('%s: is not written in the record form (quotes only where a value needs them)' % what)
    return pairs


# ---------------------------------------------------------------------------------------------------------------
# Lines of the register
# ---------------------------------------------------------------------------------------------------------------
def cells_of(line):
    """The cells of a Markdown table row ('\\|' inside a cell is not a column border)."""
    parts = re.split(r'(?<!\\)\|', line)
    return [p.strip() for p in parts[1:-1]]


def row_line(cells):
    return '| ' + ' | '.join(cells) + ' |'


def paragraph_line(date, label, text):
    return date + (' (%s)' % label if label else '') + ': ' + text


def content_pairs(pairs):
    return [(f, v) for f, v in pairs if f not in HEAD_FIELDS and f != 'blank_line_before']


def render(pairs):
    """The line of the register that a record gives."""
    d = dict(pairs)
    if d.get('form') == 'paragraph':
        return paragraph_line(d['date'], d['label'], d['text'])
    return row_line([v for f, v in content_pairs(pairs)])


def valid_date(s):
    if not DATE_RE.match(s):
        return False
    try:
        datetime.date(int(s[:4]), int(s[5:7]), int(s[8:10]))
    except ValueError:
        return False
    return True


def parse_frame(text):
    """-> (lines, blocks, errors); blocks = {id: {'index': line index, 'header': column titles or None,
    'section': title of the section, 'order': n}}. The column titles are those of the nearest table header row
    above the marker in the same section."""
    errors = []
    if '\r' in text:
        errors.append('%s: holds a CR character; line ends must be LF' % FRAME)
    if not text.endswith('\n'):
        errors.append('%s: the last line has no final newline' % FRAME)
        text += '\n'
    lines = text[:-1].split('\n')
    blocks, section, header = {}, '', None
    for i, l in enumerate(lines):
        if l.startswith('#'):
            section, header = l.lstrip('#').strip(), None
        m = MARK_RE.match(l)
        if m:
            if m.group(1) in blocks:
                errors.append('%s: the marker %s stands twice' % (FRAME, m.group(1)))
            blocks[m.group(1)] = {'index': i, 'header': header, 'section': section, 'order': len(blocks) + 1}
        elif 'disposition records:' in l:
            errors.append('%s line %d: looks like a marker but is not written exactly as one' % (FRAME, i + 1))
        elif l.startswith('|') and not SEP_RE.match(l) and i + 1 < len(lines) and SEP_RE.match(lines[i + 1]):
            header = tuple(cells_of(l))
    return lines, blocks, errors


def location_class(rel):
    """-> 'history', 'no_folder', 'beside' or None for a repository path."""
    d, name = os.path.split(rel)
    if d == HISTORY_DIR:
        return 'history' if name.endswith('.csv') else None
    if d == NO_FOLDER_DIR:
        return 'no_folder' if name.endswith(SUFFIX) else None
    if os.path.basename(d) == RECORD_DIR and name.endswith(SUFFIX):
        return 'beside'
    return None


def new_record_findings(pairs):
    """What a NEW record must not hold -> list of messages."""
    out = []
    for f, v in content_pairs(pairs):
        m = PULL_REQUEST_RE.search(v)
        if m:
            out.append('the field %r names a pull request number (%r); a new record carries none' % (f, m.group(0)))
        m = WORKBOOK_ROW_RE.search(v)
        if m:
            out.append('the field %r names a workbook row number (%r); a new record carries none: rows move'
                       % (f, m.group(0)))
    return out


def check_record(rel, pairs, blocks):
    """-> list of error messages for one record."""
    e = []
    fields = [f for f, _ in pairs]
    d = dict(pairs)
    if tuple(fields[:len(HEAD_FIELDS)]) != HEAD_FIELDS:
        return ['%s: the first lines must be %s, in this order' % (rel, ', '.join(HEAD_FIELDS))]
    if d['record_version'] != RECORD_VERSION:
        e.append('%s: record_version must be %s' % (rel, RECORD_VERSION))
    if d['record_kind'] not in KINDS:
        e.append('%s: record_kind must be decision or history' % rel)
    if d['form'] not in FORMS:
        return e + ['%s: form must be \'table row\' or \'paragraph\'' % rel]
    cls = location_class(rel)
    if (cls == 'history') != (d['record_kind'] == 'history'):
        e.append('%s: a history note lives in %s and nowhere else; a decision record never there' % (rel, HISTORY_DIR))
    block = blocks.get(d['block'])
    if block is None:
        return e + ['%s: the frame has no marker for the block %r' % (rel, d['block'])]
    pos, added = d['position'], d['added']
    if pos and added:
        e.append('%s: position and added are both set; a migrated record has a position, a new one a date' % rel)
    elif pos:
        if not re.match(r'^[1-9]\d*$', pos):
            e.append('%s: position must be a whole number from 1' % rel)
    elif not valid_date(added):
        e.append('%s: a new record needs added = the date it was written (YYYY-MM-DD)' % rel)
    for f, v in pairs:
        if '\n' in v or '\r' in v:
            e.append('%s: the field %r holds a line break' % (rel, f))
        if v != v.strip(' \t') and not (pos and f == 'text' and v == v.lstrip(' \t')):
            e.append('%s: the field %r has a blank at its start or end' % (rel, f))   # kept only at the end of a migrated note
    name = os.path.basename(rel)
    if d['form'] == 'paragraph':
        if d['record_kind'] != 'history':
            e.append('%s: only a history note can be a paragraph' % rel)
        if tuple(fields[len(HEAD_FIELDS):]) != PARAGRAPH_FIELDS:
            return e + ['%s: after form a paragraph has the lines %s' % (rel, ', '.join(PARAGRAPH_FIELDS))]
        if d['blank_line_before'] not in ('yes', 'no'):
            e.append('%s: blank_line_before must be yes or no' % rel)
        if not valid_date(d['date']):
            e.append('%s: date must be a date written YYYY-MM-DD' % rel)
        if '(' in d['label'] or ')' in d['label']:
            e.append('%s: the label must not hold a bracket' % rel)
        if not d['text']:
            e.append('%s: the text is empty' % rel)
        if not pos and d['blank_line_before'] != 'yes':
            e.append('%s: a new history note has blank_line_before = yes' % rel)
        row_date = d['date']
    else:
        header = block['header']
        if header is None:
            return e + ['%s: the block %s is not below a table header in the frame; a table row cannot go there'
                        % (rel, d['block'])]
        if tuple(fields[len(HEAD_FIELDS):]) != tuple(header):
            return e + ['%s: after form the lines must be the columns of the table: %s' % (rel, ', '.join(header))]
        cells = [v for f, v in content_pairs(pairs)]
        if not cells[0]:
            e.append('%s: the first column is empty' % rel)
        for f, v in content_pairs(pairs):
            if re.search(r'(?<!\\)\|', v):
                e.append('%s: the field %r holds a | that is not written \\| (it would split the table row)' % (rel, f))
        if cells and cells_of(row_line(cells)) != cells:
            e.append('%s: the cells do not give one table row back' % rel)
        row_date = cells[0] if d['record_kind'] == 'history' else None
        if d['record_kind'] == 'history' and not valid_date(cells[0]):
            e.append('%s: the first column of a history row must be a date written YYYY-MM-DD' % rel)
    if cls == 'history':
        m = HISTORY_NAME_RE.match(name)
        if not m:
            e.append('%s: a history note is named <date>_<label>.csv (letters, digits, _ and - only)' % rel)
        elif row_date and m.group(1) != row_date:
            e.append('%s: the date in the file name is not the date of the note (%s)' % (rel, row_date))
    elif cls == 'no_folder':
        if not NO_FOLDER_NAME_RE.match(name):
            e.append('%s: the file name must be <key>_disposition.csv or <key>_source_disposition.csv' % rel)
    elif cls == 'beside' and name.endswith(SOURCE_SUFFIX):
        paper = os.path.basename(os.path.dirname(os.path.dirname(rel)))
        stem = name[:-len(SOURCE_SUFFIX)]
        if not (stem == paper or re.match(r'^' + re.escape(paper) + r'_\d+$', stem)):
            e.append('%s: a whole-source record is named like its paper folder: %s%s' % (rel, paper, SOURCE_SUFFIX))
    if not pos:
        e.extend('%s: %s' % (rel, m) for m in new_record_findings(pairs))
    return e


# ---------------------------------------------------------------------------------------------------------------
# Files
# ---------------------------------------------------------------------------------------------------------------
def disk_path(root, rel):
    """The path on disk of a repository path given in NFC (macOS and OneDrive can hold decomposed names)."""
    cur = root
    for part in rel.split('/'):
        cand = os.path.join(cur, part)
        if not os.path.lexists(cand) and os.path.isdir(cur):
            for n in os.listdir(cur):
                if nfc(n) == nfc(part):
                    cand = os.path.join(cur, n)
                    break
        cur = cand
    return cur


def find_record_files(root):
    """-> sorted list of (NFC repository path, path on disk): every *_disposition.csv in a reference_tables folder or
    in decisions_without_folder, and every *.csv in decision_history. Folders whose name starts with '.' are skipped."""
    out = []
    for cur, dirs, names in os.walk(root):
        dirs[:] = sorted(d for d in dirs if not d.startswith('.') and not os.path.islink(os.path.join(cur, d)))
        rel_dir = nfc(os.path.relpath(cur, root).replace(os.sep, '/'))
        special = rel_dir in (HISTORY_DIR, NO_FOLDER_DIR)
        if special or os.path.basename(cur) == RECORD_DIR:
            dirs[:] = []
            for n in names:
                rel = rel_dir + '/' + nfc(n)
                if location_class(rel):
                    out.append((rel, os.path.join(cur, n)))
    out.sort(key=lambda t: sort_key(t[0]))
    return out


def collect(root):
    """-> {NFC repository path: bytes} of the frame, every record and (if it is there) the whole-source table."""
    files = {}
    for rel in (FRAME, SOURCE_TABLE):
        full = disk_path(root, rel)
        if os.path.isfile(full):
            with open(full, 'rb') as fh:
                files[rel] = fh.read()
    for rel, full in find_record_files(root):
        with open(full, 'rb') as fh:
            files[rel] = fh.read()
    return files


def order_key(item):
    rel, pairs = item
    d = dict(pairs)
    if d['position']:
        return (0, int(d['position']), '', b'')
    return (1, 0, d['added'], sort_key(rel))


def source_report(files, records):
    """Whole sources here and in registry_source_disposition.csv -> list of lines to print (never an error)."""
    here = {}
    for rel, pairs in records:
        name = os.path.basename(rel)
        if not name.endswith(SOURCE_SUFFIX):
            continue
        if location_class(rel) == 'no_folder':
            src = name[:-len(SOURCE_SUFFIX)]
        else:
            src = os.path.basename(os.path.dirname(os.path.dirname(rel)))
        here.setdefault(src, rel)
    if SOURCE_TABLE not in files:
        return ['whole sources: %s is not there; nothing to compare' % SOURCE_TABLE]
    try:
        rows = csv_parse(decode(files[SOURCE_TABLE], SOURCE_TABLE), SOURCE_TABLE)
        head = rows[0]
        i_pub, i_num = head.index('Publication name'), head.index('Item number')
    except (RecordError, ValueError, IndexError):
        return ['whole sources: %s could not be read as the 42-column table; nothing compared' % SOURCE_TABLE]
    there, unnamed = set(), 0
    for r in rows[1:]:
        if len(r) != len(head) or r[i_num] not in ('', 'NoDatasetItem'):
            continue
        if r[i_pub]:
            there.add(r[i_pub])
        else:
            unnamed += 1
    both = set(here) & there
    only_here, only_there = sorted(set(here) - both, key=sort_key), sorted(there - both, key=sort_key)
    f_there = {}
    for t in only_there:
        f_there.setdefault(fold(t), []).append(t)
    spelled = [(h, f_there[fold(h)]) for h in only_here if fold(h) in f_there]
    s_here = set(h for h, _ in spelled)
    s_there = set(t for _, ts in spelled for t in ts)
    only_here = [h for h in only_here if h not in s_here]
    only_there = [t for t in only_there if t not in s_there]
    out = ['whole sources: %d have a record here, %d have a named whole-source row in %s (%d more rows there have no '
           'Publication name); %d are in both under the same name'
           % (len(here), len(there), SOURCE_TABLE, unnamed, len(both))]
    short = lambda s: s if len(s) <= 48 else s[:45] + '...'
    out.append('whole sources in both, spelled differently (%d): %s'
               % (len(spelled), '; '.join('%s / %s' % (h, ', '.join(short(t) for t in ts)) for h, ts in spelled) or '-'))
    out.append('whole sources with a record here and no row in the table (%d): %s'
               % (len(only_here), ', '.join(short(h) for h in only_here) or '-'))
    out.append('whole sources with a row in the table and no record here (%d): %s'
               % (len(only_there), ', '.join(short(t) for t in only_there) or '-'))
    return out


def build(files):
    """files = {NFC repository path: bytes}. Validate everything, then assemble.
    -> (errors, notes, register bytes or None, records) ; records = [(path, pairs), ...] of the valid record files."""
    errors, notes, records = [], [], []
    if FRAME not in files:
        return (['%s is missing' % FRAME], notes, None, records)
    try:
        frame_text = decode(files[FRAME], FRAME)
    except RecordError as x:
        return ([str(x)], notes, None, records)
    lines, blocks, ferr = parse_frame(frame_text)
    errors.extend(ferr)
    seen_ci = {}
    for rel in sorted(files, key=sort_key):
        if rel in (FRAME, SOURCE_TABLE):
            continue
        if not location_class(rel):
            errors.append('%s: is not at a place where a disposition record can be' % rel)
            continue
        ci = nfc(rel).casefold()
        if ci in seen_ci:
            errors.append('%s and %s: the same name, ignoring case or Unicode form' % (seen_ci[ci], rel))
        seen_ci[ci] = rel
        try:
            pairs = parse_record(files[rel], rel)
        except RecordError as x:
            errors.append(str(x))
            continue
        e = check_record(rel, pairs, blocks)
        if e:
            errors.extend(e)
        else:
            records.append((rel, pairs))
    by_block = {}
    for rel, pairs in records:
        by_block.setdefault(dict(pairs)['block'], []).append((rel, pairs))
    for b, items in sorted(by_block.items()):
        forms = sorted(set(dict(p)['form'] for _, p in items))
        if len(forms) > 1:
            errors.append('block %s holds table rows and paragraphs; one block has one form' % b)
        seen = {}
        for rel, pairs in items:
            p = dict(pairs)['position']
            if p:
                if p in seen:
                    errors.append('%s and %s: the same position %s in block %s' % (seen[p], rel, p, b))
                seen[p] = rel
    if errors:
        return (errors, notes, None, records)
    out = []
    for l in lines:
        m = MARK_RE.match(l)
        if not m:
            out.append(l)
            continue
        for k, (rel, pairs) in enumerate(sorted(by_block.get(m.group(1), []), key=order_key)):
            if k > 0 and dict(pairs).get('blank_line_before') == 'yes':
                out.append('')
            out.append(render(pairs))
    n_new = sum(1 for _, p in records if not dict(p)['position'])
    notes.append('records: %d decision, %d history (%d migrated, %d new); blocks in the frame: %d'
                 % (sum(1 for _, p in records if dict(p)['record_kind'] == 'decision'),
                    sum(1 for _, p in records if dict(p)['record_kind'] == 'history'),
                    len(records) - n_new, n_new, len(blocks)))
    notes.extend(source_report(files, records))
    return (errors, notes, ('\n'.join(out) + '\n').encode('utf-8'), records)


def write_file(full, data):
    tmp = full + '.disposition.tmp'
    with open(tmp, 'wb') as fh:
        fh.write(data)
    if os.path.lexists(full):
        os.chmod(tmp, os.stat(full).st_mode & 0o7777)
    os.replace(tmp, full)


def default_root():
    return os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def main(argv):
    root, outdir, check, quiet = None, None, False, False
    args = list(argv)
    while args:
        a = args.pop(0)
        if a == '--check':
            check = True
        elif a == '--quiet':
            quiet = True
        elif a == '--root' and args:
            root = args.pop(0)
        elif a == '--outdir' and args:
            outdir = args.pop(0)
        elif a in ('-h', '--help'):
            print(__doc__)
            return 0
        else:
            sys.stderr.write('assemble_disposition_register: unknown argument %r (see --help)\n' % a)
            return 2
    root = os.path.abspath(root or default_root())
    if not os.path.isdir(root):
        sys.stderr.write('assemble_disposition_register: %s is not a folder\n' % root)
        return 2
    say = (lambda s: None) if quiet else (lambda s: sys.stdout.write(s + '\n'))
    t0 = time.time()
    try:
        files = collect(root)
    except (OSError, IOError) as x:
        sys.stderr.write('assemble_disposition_register: cannot read: %s\n' % x)
        return 2
    errors, notes, data, records = build(files)
    for n in notes:
        say('note: ' + n)
    if errors:
        for e in errors:
            sys.stderr.write('ERROR: ' + e + '\n')
        sys.stderr.write('assemble_disposition_register: %d error(s); nothing was written.\n' % len(errors))
        return 1
    full = disk_path(root, REGISTER)
    if check:
        if not os.path.isfile(full):
            sys.stderr.write('DIFFERENT: %s is missing\n' % REGISTER)
            return 1
        with open(full, 'rb') as fh:
            if fh.read() != data:
                sys.stderr.write('DIFFERENT: %s differs from what the records give. The register must not be edited '
                                 'by hand: edit the record (or the frame) and run assemble_disposition_register.py.\n'
                                 % REGISTER)
                return 1
        say('assemble_disposition_register --check: the register is what the records give (%.2f s).'
            % (time.time() - t0))
        return 0
    if outdir:
        outdir = os.path.abspath(outdir)
        os.makedirs(outdir, exist_ok=True)
        with open(os.path.join(outdir, REGISTER), 'wb') as fh:
            fh.write(data)
        say('assemble_disposition_register: the register was written to %s (%.2f s); the repository was not touched.'
            % (outdir, time.time() - t0))
        return 0
    old = None
    if os.path.isfile(full):
        with open(full, 'rb') as fh:
            old = fh.read()
    if old != data:
        write_file(full, data)
    say('%s  %s' % ('unchanged' if old == data else 'written  ', REGISTER))
    say('assemble_disposition_register: done (%.2f s).' % (time.time() - t0))
    return 0


if __name__ == '__main__':
    try:
        sys.exit(main(sys.argv[1:]))
    except (OSError, IOError) as x:
        sys.stderr.write('assemble_disposition_register: %s\n' % x)
        sys.exit(2)
