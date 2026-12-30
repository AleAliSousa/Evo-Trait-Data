#!/usr/bin/env python3
"""assemble_registry.py - check the per-item registry records; write the reading workbook on request.

Since step 52 (17 December 2026) the registry of this repository is held in small text records:

  <item directory>/reference_tables/<stem>_registry.csv     one record per item (two columns: field,value)
  _SOURCE_DISPOSITION/registry_source_disposition.csv        the rows that are not items (one table)

Since step 52c (December 2026) the registry has NO generated file in git: the two registry workbooks and the text
snapshot left the repository. Scripts read the records through _helpers/item_registry.R and _helpers/item_registry.py.
For a person who wants to read the registry as one table, this tool writes a READING WORKBOOK on request:

  __Registry_view.xlsx   at the repository root; ignored by git; never committed; never read by a script
      Sheet1                     every item (main and addon): the 42 registry columns, then the column registry_table
      SOURCE_DISPOSITION         the rows that are not items
      AUTO_Public_TSV_FileList   the names of the public TSV files

Edit a record (or use apply_edits.py / new_record.py in this folder); never edit the reading workbook: it is a copy.

Usage (Python 3.8 or later, standard library only):
  python3 _tools/registry/assemble_registry.py            validate the records; write nothing
  python3 _tools/registry/assemble_registry.py --export   validate, then write __Registry_view.xlsx at the root
  python3 _tools/registry/assemble_registry.py --check    write nothing; validate, and compare the public TSV files
                                                          with the records (see below); exit 1 on any error
  options: --root DIR (default: the repository that holds this file)   --outdir DIR (write the reading workbook into
           DIR instead; the repository is not touched)   --quiet

The check of the public TSV files (--check only; it is not part of the plain validation, because a new record exists
before its item is built): every file __Public/comparative-data/*.tsv is named by the 'Item encoded' of a record, and
every record with an 'Item encoded' has its public file: the TSV named <Item encoded>.tsv, or (since step 52d) a
file of that folder named exactly <Item encoded> (an item whose public file is not a table, for example a tree
whose 'Item encoded' ends in .nex). A difference is an error unless it is listed in
_tools/registry/public_tsv_known_differences.csv (columns kind,name,reason; kind is tsv_without_record with the file
name, or record_without_tsv with the Item name). A listed line that no longer applies is reported: delete it.

The file names (since step 54, 27 December 2026). The files of an item carry its Item name with exact letter case:
the stem of the record file is the Item name, and no file beside the record carries the Item name in another letter
case. The README of an item is <Item name>.README.md (not <Item name>.md, not <Item name>_README.md). The definitions
file of an item is reference_tables/<Item name>_definitions.csv (not beside the script). The written exceptions are
the lines of _tools/registry/file_name_exceptions.csv (columns kind,path,item_name,file_stem,reason; kind is stem
with the path of a record whose files keep another stem, or file with the path of one file that keeps its name).
Every line has a reason. A line that no longer applies is an error: delete it.

All or nothing: every record is read and validated first. On any error nothing is written and the exit status is 1.
Deterministic: the same records and the same list of public TSV files give a byte-identical workbook (no dates, fixed
order, zip members stored without compression).
Exit status: 0 done; 1 validation error or a difference that is not listed; 2 wrong call or the files cannot be read.
"""
import sys
sys.dont_write_bytecode = True
import os, re, struct, time, unicodedata, zlib

RECORD_VERSION = '1'
TABLES = ('main', 'addon')
READING_WORKBOOK = '__Registry_view.xlsx'       # written on request at the root; ignored by git; never committed
H_TABLE = 'registry_table'                      # the last column of Sheet1 of the reading workbook: main or addon
TSV_KNOWN = '_tools/registry/public_tsv_known_differences.csv'
TSV_KNOWN_COLUMNS = ('kind', 'name', 'reason')
TSV_KINDS = ('tsv_without_record', 'record_without_tsv')
DISPOSITION = '_SOURCE_DISPOSITION/registry_source_disposition.csv'
LEGACY = '_tools/registry/legacy_name_rule_exceptions.csv'
NAME_EXCEPTIONS = '_tools/registry/file_name_exceptions.csv'
NAME_EXCEPTION_COLUMNS = ('kind', 'path', 'item_name', 'file_stem', 'reason')
NAME_EXCEPTION_KINDS = ('stem', 'file')
PUBLIC_TSV_DIR = '__Public/comparative-data'
RECORD_SUFFIX = '_registry.csv'
RECORD_DIR = 'reference_tables'
AUTO_SHEET = 'AUTO_Public_TSV_FileList'

# The 42 header texts of the registry, in the order of the registry columns (A to AP in Sheet1 of the reading
# workbook), exactly as in its header row.
HEADERS = (
    'Citation (APA 7th-Annotated)',
    'sequence',
    'DOI if different from article or doi Alt',
    'Item number',
    '1st Author',
    'other author(s)',
    'year',
    'Publication name',
    'DOI (or Alt)',
    'Item name',
    'Item encoded',
    'Public TSV match from AUTO_Public_TSV_FileList (generated by _tools/file_list.R; do not edit manually)',
    'DOI URL',
    'Item full original title',
    'Source format (table, figure, text; legibility notes)',
    'Source filetype (pdf, xlsx, csv\u2026)',
    'N.B.',
    'Progress stage',
    'Snapshot frozen date (script is frozen OR no script / manual)',
    'Snashot locked',
    'Snapshot filename (only if not <Item name>_snapshot)',
    'Snapshot filetype (csv, xlsx, tsv\u2026)',
    'Source URL (if not DOI URL)',
    'Flags pre-addressed',
    'Flags possible',
    'Flags active (skips)',
    'Topic',
    'Taxon',
    'Main Trait(s)',
    'Other Trait(s)',
    'Material type (e.g. histological, MRI)',
    'Method',
    'Measure type',
    'Team',
    'Collection',
    'Data role (primary/secondary/both)',
    'Source (if secondary)',
    'recommendation',
    'Human visual check of snapshot',
    'Data series',
    'Series role',
    'role other than data (metadata, internal check, cross-check)',
)
H_CITATION, H_SEQUENCE, H_DOI_OVERRIDE, H_ITEM_NUMBER = HEADERS[0:4]
H_FIRST, H_OTHER, H_YEAR, H_PUB, H_DOI, H_NAME, H_ENC, H_MATCH, H_DOI_URL = HEADERS[4:13]
STORED_HEADERS = tuple(h for h in HEADERS if h != H_MATCH)      # column L is computed, never stored in a record
# (The text of header L is kept as it was in the workbooks; the tool _tools/file_list.R that it names is retired.)
RECORD_FIELDS = ('record_version', 'registry_table') + STORED_HEADERS
LEGACY_COLUMNS = ('item_name', 'registry_table', 'kind', 'stored_publication_name', 'stored_item_name',
                  'stored_item_encoded', 'rule_publication_name', 'rule_item_name', 'rule_item_encoded',
                  'reason', 'status')

# The legacy list (legacy_name_rule_exceptions.csv) is empty since step 54 (27 December 2026): the 24 names that
# differed from the rule were renamed (old and new names: __compiled/item_renames.csv). The list may only shrink,
# so it stays empty: a line for any item is an error. The file is kept with its header.
LEGACY_AT_MIGRATION = frozenset()

# Files that count as "the item's files" when a record is checked against its place (see check_placement).
ITEM_FILE_ENDINGS = ('.R', '.py', '.csv', '.README.md', '.README.txt')
ITEM_SNAPSHOT_EXT = ('csv', 'xlsx', 'xls', 'tsv', 'txt', 'doc', 'docx', 'nex', 'R', 'py')


class RegistryError(Exception):
    """A file cannot be read as a record, a table or a list."""


def nfc(s):
    return unicodedata.normalize('NFC', s)


def sort_key(s):
    # by code point (the order of R's order(method = "radix")), the same on every machine
    return s.encode('utf-8')


def normalise_text(s):
    """Cell text as the registry holds it: line breaks are LF, leading and trailing blanks are removed."""
    return s.replace('\r\n', '\n').replace('\r', '\n').strip(' \t\n')


# ---------------------------------------------------------------------------------------------------------------
# CSV: RFC 4180 with LF line ends, written and read by this code only (no dependence on a library's defaults)
# ---------------------------------------------------------------------------------------------------------------
def csv_field(s, always=False):
    if always or ',' in s or '"' in s or '\n' in s or '\r' in s:
        return '"' + s.replace('"', '""') + '"'
    return s


def csv_text(rows, always=False):
    return ''.join(','.join(csv_field(v, always) for v in row) + '\n' for row in rows)


def csv_parse(text, what):
    """Strict reader. -> list of rows. Raises RegistryError."""
    if '\r' in text:
        raise RegistryError('%s: holds a CR character; line ends must be LF' % what)
    if text and not text.endswith('\n'):
        raise RegistryError('%s: the last line has no final newline' % what)
    rows, row, i, n = [], [], 0, len(text)
    while i < n:
        if text[i] == '"':
            j, parts = i + 1, []
            while True:
                k = text.find('"', j)
                if k < 0:
                    raise RegistryError('%s: a quoted value is not closed (line %d)' % (what, len(rows) + 1))
                parts.append(text[j:k])
                if text[k + 1:k + 2] == '"':
                    parts.append('"'); j = k + 2
                else:
                    i = k + 1; break
            row.append(''.join(parts))
            if i < n and text[i] not in ',\n':
                raise RegistryError('%s: text after a closing quote (line %d)' % (what, len(rows) + 1))
        else:
            j = i
            while j < n and text[j] not in ',\n':
                if text[j] == '"':
                    raise RegistryError('%s: a quote inside an unquoted value (line %d)' % (what, len(rows) + 1))
                j += 1
            row.append(text[i:j]); i = j
        if text[i] == ',':                         # the text ends with a newline, so i < n here
            i += 1
        else:                                      # '\n': the row is complete
            rows.append(row); row = []; i += 1
            continue
        if text[i] == '\n':                        # a comma at the end of a line: one more, empty, value
            row.append(''); rows.append(row); row = []; i += 1
    return rows


def decode(data, what):
    if data.startswith(b'\xef\xbb\xbf'):
        raise RegistryError('%s: starts with a byte-order mark; save it as UTF-8 without BOM' % what)
    try:
        return data.decode('utf-8')
    except UnicodeDecodeError:
        raise RegistryError('%s: is not UTF-8 text' % what)


# ---------------------------------------------------------------------------------------------------------------
# Records
# ---------------------------------------------------------------------------------------------------------------
def record_bytes(table, values):
    """The one canonical form of a record. values: {header text: text} for the 41 stored headers."""
    rows = [('field', 'value'), ('record_version', RECORD_VERSION), ('registry_table', table)]
    rows += [(h, values[h]) for h in STORED_HEADERS]
    return csv_text(rows).encode('utf-8')


def parse_record(data, what):
    """-> (table, {header: text}). Raises RegistryError with every problem found."""
    rows = csv_parse(decode(data, what), what)
    problems = []
    if not rows or rows[0] != ['field', 'value']:
        raise RegistryError('%s: the first line must be field,value' % what)
    body = rows[1:]
    for k, r in enumerate(body, start=2):
        if len(r) != 2:
            raise RegistryError('%s: line %d has %d values, not 2' % (what, k, len(r)))
    got = [r[0] for r in body]
    for f in RECORD_FIELDS:
        if got.count(f) == 0:
            problems.append('missing field line: %s' % f)
        elif got.count(f) > 1:
            problems.append('field line given %d times: %s' % (got.count(f), f))
    for f in got:
        if f not in RECORD_FIELDS:
            problems.append('unknown field line: %s' % f)
    if not problems and tuple(got) != RECORD_FIELDS:
        problems.append('the field lines are not in the registry order')
    if problems:
        raise RegistryError('%s: %s' % (what, '; '.join(problems)))
    d = dict(body)
    if d['record_version'] != RECORD_VERSION:
        raise RegistryError('%s: record_version is %r, this tool reads version %s' % (what, d['record_version'], RECORD_VERSION))
    if d['registry_table'] not in TABLES:
        raise RegistryError('%s: registry_table is %r, not main or addon' % (what, d['registry_table']))
    values = dict((h, d[h]) for h in STORED_HEADERS)
    for h in STORED_HEADERS:
        if values[h] != normalise_text(values[h]):
            problems.append('value of %r has leading or trailing blanks' % h)
    if problems:
        raise RegistryError('%s: %s' % (what, '; '.join(problems)))
    if record_bytes(d['registry_table'], values) != data:
        raise RegistryError('%s: is not written in the record form (quotes only where a value holds a comma, '
                            'a quote or a line break)' % what)
    return d['registry_table'], values


# ---------------------------------------------------------------------------------------------------------------
# The name rule: a port of derive_formula_values() of _tools/file_list.R WITHOUT its paper-specific cases
# (owner, 17 December 2026: no exceptions. Since step 54, 27 December 2026, the legacy list is empty: every item
# follows the rule.)
# ---------------------------------------------------------------------------------------------------------------
def _before(x, d):
    p = x.find(d)
    return '' if p < 0 else x[:p]


def _after(x, d):
    p = x.find(d)
    return '' if p < 0 else x[p + len(d):]


def derive_names(citation, sequence, doi_override, item_number):
    """-> dict with the nine derived texts, keyed by header text (column L is not derived here)."""
    year = _before(_after(citation, '('), ')')
    authors = _before(citation, ' (' + year + ')')
    first = re.sub('[- ]', '', _before(citation, ','))
    other = ''
    if '\u2026' in authors or 'et al' in authors:
        other = 'etal'
    elif '&' in authors:
        if _before(authors, '&').count(',') > 2:
            other = 'etal'
        else:
            other = _before(_after(authors, '& '), ',').strip(' \t\r\n').replace('-', '')
    pub = first + ('_' + other.replace(' ', '') if other else '_') + ('_' + year if year else '_') \
        + ('_' + sequence if sequence else '')
    pub = pub.replace("'", '').replace('\u2019', '')
    doi = doi_override if doi_override else _after(citation, 'https://doi.org/')
    doi = doi.replace('/', '%2F').replace(':', '%3A').replace('<', '%3C').replace('>', '%3E')
    item = item_number.replace('\u00a0', '').replace(' ', '').replace('_', '')
    if doi_override.startswith('10.'):
        url = 'https://doi.org/' + doi_override
    else:
        p = citation.find('https://doi.org/')
        url = citation[p:] if p >= 0 else ''
    return {H_FIRST: first, H_OTHER: other, H_YEAR: year, H_PUB: pub, H_DOI: doi,
            H_NAME: pub + '_' + item, H_ENC: doi + '_' + item, H_DOI_URL: url}


def public_tsv_match(item_encoded, tsv_names):
    """Column L, by the rule of _tools/file_list.R: the TSV named <Item encoded>.tsv if it is on disk, else notfound."""
    if not item_encoded:
        return 'notfound'
    f = item_encoded if item_encoded.lower().endswith('.tsv') else item_encoded + '.tsv'
    return f if f in tsv_names else 'notfound'


# ---------------------------------------------------------------------------------------------------------------
# Reading the tree
# ---------------------------------------------------------------------------------------------------------------
class Registry(object):
    """Everything the views are made from. Built by collect() from disk; a caller may also fill it in memory."""
    def __init__(self, root):
        self.root = root
        self.records = []        # dicts: path (NFC, '/' separators, relative to root), table, values
        self.disposition = []    # dicts {header: text}, the 42 headers, in file order
        self.legacy = {}         # item name -> dict of LEGACY_COLUMNS
        self.name_exceptions = {}      # path -> dict of NAME_EXCEPTION_COLUMNS (file_name_exceptions.csv)
        self.name_exceptions_used = set()
        self.tsv = []            # names of the public TSV files, sorted
        self.public_files = frozenset()   # names of all files of the public folder (see record_public_file)
        self.tsv_known = {}      # (kind, name) -> reason, from public_tsv_known_differences.csv (may be absent)
        self.errors = []         # problems found while reading
        self._listing = {}

    def listdir(self, rel):
        if rel not in self._listing:
            try:
                self._listing[rel] = frozenset(nfc(n) for n in os.listdir(disk_path(self.root, rel)))
            except OSError:
                self._listing[rel] = frozenset()
        return self._listing[rel]


def _read(root, rel):
    with open(disk_path(root, rel), 'rb') as fh:
        return fh.read()


def disk_path(root, rel):
    """The path on disk of a repository path given in NFC. A folder or file that exists under another Unicode form
    (macOS and OneDrive can hold decomposed names) is used as it is; what does not exist yet is named in NFC."""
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


def write_files(root, files):
    """Write {NFC relative path: bytes}, all or nothing: on a failure everything already written is put back.
    New folders are made as needed. -> list of the paths whose content changed."""
    plan = []
    for rel in sorted(files, key=sort_key):
        full = disk_path(root, rel)
        old = None
        if os.path.lexists(full):
            with open(full, 'rb') as fh:
                old = fh.read()
        if old != files[rel]:
            plan.append((rel, full, old))
    done, made = [], []
    try:
        for rel, full, old in plan:
            d = os.path.dirname(full)
            missing = []
            while not os.path.isdir(d):
                missing.append(d); d = os.path.dirname(d)
            for m in reversed(missing):
                os.mkdir(m); made.append(m)
            tmp = full + '.registry.tmp'
            with open(tmp, 'wb') as fh:
                fh.write(files[rel])
            if old is not None:
                os.chmod(tmp, os.stat(full).st_mode & 0o7777)
            os.replace(tmp, full)
            done.append((full, old))
    except Exception:
        for full, old in reversed(done):
            if old is None:
                os.remove(full)
            else:
                with open(full, 'wb') as fh:
                    fh.write(old)
        for rel, full, old in plan:
            if os.path.exists(full + '.registry.tmp'):
                os.remove(full + '.registry.tmp')
        for m in reversed(made):
            try:
                os.rmdir(m)
            except OSError:
                pass
        raise
    return [rel for rel, _, _ in plan]


def find_record_files(root):
    """-> sorted list of (NFC relative path, path on disk) of every <dir>/reference_tables/*_registry.csv.
    Top-level names that start with '_' or '.' (infrastructure folders, .git) are not searched."""
    out = []
    for top in sorted(os.listdir(root)):
        if top.startswith('_') or top.startswith('.'):
            continue
        start = os.path.join(root, top)
        if not os.path.isdir(start) or os.path.islink(start):
            continue
        for cur, dirs, names in os.walk(start):
            dirs[:] = sorted(d for d in dirs if not d.startswith('.') and not os.path.islink(os.path.join(cur, d)))
            if os.path.basename(cur) == RECORD_DIR:
                dirs[:] = []
                for n in names:
                    if nfc(n).endswith(RECORD_SUFFIX):
                        full = os.path.join(cur, n)
                        rel = nfc(os.path.relpath(full, root).replace(os.sep, '/'))
                        out.append((rel, full))
    out.sort(key=lambda t: sort_key(t[0]))
    return out


def parse_disposition(data):
    rows = csv_parse(decode(data, DISPOSITION), DISPOSITION)
    if not rows or tuple(rows[0]) != HEADERS:
        raise RegistryError('%s: the header line is not the 42 registry headers' % DISPOSITION)
    out = []
    for k, r in enumerate(rows[1:], start=2):
        if len(r) != len(HEADERS):
            raise RegistryError('%s: line %d has %d values, not %d' % (DISPOSITION, k, len(r), len(HEADERS)))
        if any(v != normalise_text(v) for v in r):
            raise RegistryError('%s: row %d has a value with leading or trailing blanks' % (DISPOSITION, k))
        out.append(dict(zip(HEADERS, r)))
    if csv_text([HEADERS] + [[d[h] for h in HEADERS] for d in out]).encode('utf-8') != data:
        raise RegistryError('%s: is not written in the table form (quotes only where needed)' % DISPOSITION)
    return out


def disposition_bytes(rows):
    return csv_text([HEADERS] + [[d[h] for h in HEADERS] for d in rows]).encode('utf-8')


def parse_legacy(data):
    rows = csv_parse(decode(data, LEGACY), LEGACY)
    if not rows or tuple(rows[0]) != LEGACY_COLUMNS:
        raise RegistryError('%s: the header line must be %s' % (LEGACY, ','.join(LEGACY_COLUMNS)))
    out = {}
    for k, r in enumerate(rows[1:], start=2):
        if len(r) != len(LEGACY_COLUMNS):
            raise RegistryError('%s: line %d has %d values, not %d' % (LEGACY, k, len(r), len(LEGACY_COLUMNS)))
        d = dict(zip(LEGACY_COLUMNS, r))
        if d['item_name'] in out:
            raise RegistryError('%s: %s is listed twice' % (LEGACY, d['item_name']))
        out[d['item_name']] = d
    return out


def legacy_bytes(legacy):
    rows = [LEGACY_COLUMNS] + [[legacy[k][c] for c in LEGACY_COLUMNS] for k in sorted(legacy, key=sort_key)]
    return csv_text(rows).encode('utf-8')


def parse_name_exceptions(data):
    """_tools/registry/file_name_exceptions.csv -> {path: dict}. The written exceptions of the file-name checks
    (step 54): kind stem = a record whose files keep a stem that is not the Item name; kind file = one file that
    keeps a name outside the rule."""
    rows = csv_parse(decode(data, NAME_EXCEPTIONS), NAME_EXCEPTIONS)
    if not rows or tuple(rows[0]) != NAME_EXCEPTION_COLUMNS:
        raise RegistryError('%s: the header line must be %s' % (NAME_EXCEPTIONS, ','.join(NAME_EXCEPTION_COLUMNS)))
    out = {}
    for k, r in enumerate(rows[1:], start=2):
        if len(r) != len(NAME_EXCEPTION_COLUMNS):
            raise RegistryError('%s: line %d has %d values, not %d'
                                % (NAME_EXCEPTIONS, k, len(r), len(NAME_EXCEPTION_COLUMNS)))
        d = dict(zip(NAME_EXCEPTION_COLUMNS, r))
        if d['kind'] not in NAME_EXCEPTION_KINDS:
            raise RegistryError('%s: line %d: kind is %r, not %s'
                                % (NAME_EXCEPTIONS, k, d['kind'], ' or '.join(NAME_EXCEPTION_KINDS)))
        if not d['path'] or not d['item_name'] or not d['reason'].strip():
            raise RegistryError('%s: line %d: path, item_name or reason is empty' % (NAME_EXCEPTIONS, k))
        if (d['kind'] == 'stem') != bool(d['file_stem']):
            raise RegistryError('%s: line %d: file_stem is filled for kind stem and empty for kind file'
                                % (NAME_EXCEPTIONS, k))
        if nfc(d['path']) in out:
            raise RegistryError('%s: %s is listed twice' % (NAME_EXCEPTIONS, d['path']))
        out[nfc(d['path'])] = d
    return out


def name_exceptions_bytes(exceptions):
    """The one written form of the list: by kind (file, then stem), then by path."""
    keys = sorted(exceptions, key=lambda k: (exceptions[k]['kind'], sort_key(k)))
    rows = [NAME_EXCEPTION_COLUMNS] + [[exceptions[k][c] for c in NAME_EXCEPTION_COLUMNS] for k in keys]
    return csv_text(rows).encode('utf-8')


def parse_tsv_known(data):
    """_tools/registry/public_tsv_known_differences.csv -> {(kind, name): reason}."""
    rows = csv_parse(decode(data, TSV_KNOWN), TSV_KNOWN)
    if not rows or tuple(rows[0]) != TSV_KNOWN_COLUMNS:
        raise RegistryError('%s: the header line must be %s' % (TSV_KNOWN, ','.join(TSV_KNOWN_COLUMNS)))
    out = {}
    for k, r in enumerate(rows[1:], start=2):
        if len(r) != len(TSV_KNOWN_COLUMNS):
            raise RegistryError('%s: line %d has %d values, not %d' % (TSV_KNOWN, k, len(r), len(TSV_KNOWN_COLUMNS)))
        kind, name, reason = r
        if kind not in TSV_KINDS:
            raise RegistryError('%s: line %d: kind is %r, not %s' % (TSV_KNOWN, k, kind, ' or '.join(TSV_KINDS)))
        if not name or not reason.strip():
            raise RegistryError('%s: line %d: name or reason is empty' % (TSV_KNOWN, k))
        if (kind, name) in out:
            raise RegistryError('%s: %s / %s is listed twice' % (TSV_KNOWN, kind, name))
        out[(kind, name)] = reason
    return out


def tsv_known_bytes(known):
    """The one written form of the list: by kind (in the order of TSV_KINDS), then by name."""
    keys = sorted(known, key=lambda key: (TSV_KINDS.index(key[0]), sort_key(key[1])))
    return csv_text([TSV_KNOWN_COLUMNS] + [[kind, name, known[(kind, name)]] for kind, name in keys]).encode('utf-8')


def list_public_tsv(root):
    d = disk_path(root, PUBLIC_TSV_DIR)
    if not os.path.isdir(d):
        return []
    names = [nfc(n) for n in os.listdir(d) if n.lower().endswith('.tsv') and os.path.isfile(os.path.join(d, n))]
    return sorted(set(names), key=sort_key)


def list_public_files(root):
    """The names (NFC) of all files of the public folder, the TSV files among them."""
    d = disk_path(root, PUBLIC_TSV_DIR)
    if not os.path.isdir(d):
        return frozenset()
    return frozenset(nfc(n) for n in os.listdir(d) if os.path.isfile(os.path.join(d, n)))


def collect(root):
    reg = Registry(root)
    for rel, full in find_record_files(root):
        try:
            with open(full, 'rb') as fh:
                table, values = parse_record(fh.read(), rel)
            reg.records.append({'path': rel, 'table': table, 'values': values})
        except RegistryError as e:
            reg.errors.append(str(e))
    for rel, parser, target, required in ((DISPOSITION, parse_disposition, 'disposition', True),
                                          (LEGACY, parse_legacy, 'legacy', True),
                                          (TSV_KNOWN, parse_tsv_known, 'tsv_known', False),
                                          (NAME_EXCEPTIONS, parse_name_exceptions, 'name_exceptions', False)):
        if not os.path.isfile(disk_path(root, rel)):
            if required:
                reg.errors.append('%s: the file is missing' % rel)
            continue
        try:
            setattr(reg, target, parser(_read(root, rel)))
        except RegistryError as e:
            reg.errors.append(str(e))
    reg.tsv = list_public_tsv(root)
    reg.public_files = list_public_files(root)
    return reg


# ---------------------------------------------------------------------------------------------------------------
# Validation
# ---------------------------------------------------------------------------------------------------------------
def _loose(s):
    return nfc(s).replace('_', '').casefold()


def _fold(s):
    return unicodedata.normalize('NFKC', s).casefold()


def check_placement(reg, rec):
    """The placement rule: <item directory>/reference_tables/<stem>_registry.csv, where <stem> is the stem of the
    item's files in <item directory>; where the item has no file, <stem> is the Item name and <item directory> the
    folder named like the Publication name. Since step 54 <stem> is the Item name with exact letter case, unless
    the record is listed in file_name_exceptions.csv (kind stem). -> list of problems."""
    path, v = rec['path'], rec['values']
    parts = path.split('/')
    if len(parts) < 3 or parts[-2] != RECORD_DIR or not parts[-1].endswith(RECORD_SUFFIX):
        return ['%s: a record must be at <item directory>/%s/<stem>%s' % (path, RECORD_DIR, RECORD_SUFFIX)]
    stem = parts[-1][:-len(RECORD_SUFFIX)]
    item_dir = '/'.join(parts[:-2])
    top = parts[0]
    name, pub = v[H_NAME], v[H_PUB]
    names_in_dir = reg.listdir(item_dir)
    names_in_ref = reg.listdir(item_dir + '/' + RECORD_DIR)
    has_files = any(stem + e in names_in_dir for e in ITEM_FILE_ENDINGS) \
        or any(stem + '_snapshot.' + e in names_in_dir for e in ITEM_SNAPSHOT_EXT) \
        or (stem + '_definitions.csv') in names_in_ref
    if not has_files:
        if stem != name or item_dir != pub:
            return ['%s: no item file named %s.* is in %s/; a record of an item without files must be '
                    '%s/%s/%s%s' % (path, stem, item_dir, pub, RECORD_DIR, name, RECORD_SUFFIX)]
        return []
    item_part = name[len(pub) + 1:] if name.startswith(pub + '_') else None
    if (stem == name and top == pub) or (item_part is not None and stem == top + '_' + item_part):
        return []          # exact; the second form: the item's files carry the folder's name where it differs
                           # from the Publication name
    if (_loose(stem) == _loose(name) and top == pub) or \
            (item_part is not None and _loose(stem) == _loose(top + '_' + item_part)):
        listed = reg.name_exceptions.get(path)
        if listed is not None and listed['kind'] == 'stem' and listed['item_name'] == name \
                and listed['file_stem'] == stem:
            reg.name_exceptions_used.add(path)
            return []
        return ['%s: FILE STEM: the files are named %s, the Item name is %s (letter case or underscores differ). '
                'Rename the files to the Item name, or list the record in %s (kind stem) with a reason'
                % (path, stem, name, NAME_EXCEPTIONS)]
    return ['%s: the file name does not fit the record inside it (Item name %s, Publication name %s)' % (path, name, pub)]


def _starts(file_name, name, fold):
    a, b = (file_name.casefold(), name.casefold()) if fold else (file_name, name)
    return a.startswith(b) and (len(a) == len(b) or a[len(b)] in '._')


def check_file_names(reg):
    """Step 54: the names of the files beside a record. -> list of problems.
      FILE CASE          no file of the item directory, of its reference_tables/ or of its internal_checks/ carries
                         the Item name in another letter case;
      README FORM        the README of an item is <Item name>.README.md: a file <Item name>.md or
                         <Item name>_README.md in the item directory is an error;
      DEFINITIONS PLACE  the definitions file of an item is reference_tables/<Item name>_definitions.csv: a file
                         <Item name>_definitions.csv in the item directory is an error.
    A file that starts with the Item name of a record of the same directory, or with the listed file stem of an
    exception of kind stem, has the right letter case. A file listed in file_name_exceptions.csv (kind file) is
    in order for the two other checks."""
    by_dir = {}
    for rec in reg.records:
        parts = rec['path'].split('/')
        if len(parts) < 3 or not rec['values'].get(H_NAME):
            continue
        entry = by_dir.setdefault('/'.join(parts[:-2]), {'names': [], 'stems': []})
        entry['names'].append(rec['values'][H_NAME])
        listed = reg.name_exceptions.get(rec['path'])
        if listed is not None and listed['kind'] == 'stem':
            entry['stems'].append(listed['file_stem'])
    problems = []
    for item_dir in sorted(by_dir, key=sort_key):
        names, stems = by_dir[item_dir]['names'], by_dir[item_dir]['stems']
        for sub in ('', '/' + RECORD_DIR, '/internal_checks'):
            for f in sorted(reg.listdir(item_dir + sub), key=sort_key):
                if not any(_starts(f, n, False) for n in names + stems):
                    hits = [n for n in names if _starts(f, n, True)]
                    if hits:
                        problems.append('%s%s/%s: FILE CASE: the file carries the Item name %s in another letter '
                                        'case; rename the file' % (item_dir, sub, f, max(hits, key=len)))
                    continue
                if sub:
                    continue
                what = None
                for n in names + stems:
                    if f == n + '.md' or f == n + '_README.md':
                        what = 'README FORM: the README of an item is named %s.README.md' % n
                    elif f == n + '_definitions.csv':
                        what = ('DEFINITIONS PLACE: the definitions file of an item belongs in %s/%s_definitions.csv'
                                % (RECORD_DIR, n))
                if what:
                    path = item_dir + '/' + f
                    listed = reg.name_exceptions.get(path)
                    if listed is not None and listed['kind'] == 'file':
                        reg.name_exceptions_used.add(path)
                    else:
                        problems.append('%s: %s; rename or move the file, or list it in %s (kind file) with a reason'
                                        % (path, what, NAME_EXCEPTIONS))
    return problems


def validate(reg):
    """-> (errors, notices). Nothing is written when errors is not empty."""
    errors, notices = list(reg.errors), []
    by_name, by_enc, by_fold_name, by_fold_enc = {}, {}, {}, {}
    exempt = []
    for name in sorted(reg.legacy, key=sort_key):
        if name not in LEGACY_AT_MIGRATION:
            errors.append('%s: %s: the legacy list is empty since step 54 and stays empty; a new item follows '
                          'the name rule' % (LEGACY, name))
    folder_named = []
    for rec in reg.records:
        path, v = rec['path'], rec['values']
        name, enc = v[H_NAME], v[H_ENC]
        if not name:
            errors.append('%s: Item name is empty' % path)
            continue
        by_name.setdefault(name, []).append(path)
        by_fold_name.setdefault(_fold(name), set()).add(name)
        if enc:
            by_enc.setdefault(enc, []).append(path)
            by_fold_enc.setdefault(_fold(enc), set()).add(enc)
        problems = check_placement(reg, rec)
        errors.extend(problems)
        if not problems and (path.split('/')[0] != v[H_PUB]):
            folder_named.append(path)
        # the name rule
        want = derive_names(v[H_CITATION], v[H_SEQUENCE], v[H_DOI_OVERRIDE], v[H_ITEM_NUMBER])
        ok = (name == want[H_NAME] and enc == want[H_ENC])
        listed = reg.legacy.get(name)
        if ok:
            if listed is not None:
                notices.append('%s is on the legacy list but now follows the name rule: delete its line in %s' % (name, LEGACY))
            other = [h for h in (H_FIRST, H_OTHER, H_YEAR, H_PUB, H_DOI, H_DOI_URL) if v[h] != want[h]]
            if other:
                notices.append('%s: derived helper field(s) differ from the rule: %s' % (path, ', '.join(other)))
        elif listed is not None and listed['stored_item_name'] == name and listed['stored_item_encoded'] == enc:
            exempt.append(name)
        else:
            what = []
            if name != want[H_NAME]:
                what.append('Item name is %r, the rule gives %r' % (name, want[H_NAME]))
            if enc != want[H_ENC]:
                what.append('Item encoded is %r, the rule gives %r' % (enc, want[H_ENC]))
            if listed is not None:
                what.append('the legacy list holds other stored names for this item')
            errors.append('%s: NAME RULE: %s' % (path, '; '.join(what)))
        if not enc and listed is None:
            errors.append('%s: Item encoded is empty' % path)
    for label, table in (('Item name', by_name), ('Item encoded', by_enc)):
        for value in sorted(table, key=sort_key):
            if len(table[value]) > 1:
                errors.append('duplicate %s %r in: %s' % (label, value, ', '.join(table[value])))
    for label, table in (('Item name', by_fold_name), ('Item encoded', by_fold_enc)):
        for key in sorted(table, key=sort_key):
            if len(table[key]) > 1:
                errors.append('two %ss are equal when case and Unicode form are ignored: %s'
                              % (label, ' / '.join(sorted(table[key], key=sort_key))))
    errors.extend(check_file_names(reg))
    for path in sorted(reg.name_exceptions, key=sort_key):
        if path not in reg.name_exceptions_used:
            errors.append('%s: %s is listed, but the line no longer applies (the record or the file is gone, the '
                          'name follows the rule now, or the line names another Item name or stem): delete or '
                          'correct the line' % (NAME_EXCEPTIONS, path))
    if reg.name_exceptions:
        n_stem = sum(1 for d in reg.name_exceptions.values() if d['kind'] == 'stem')
        notices.append('%d record(s) keep a file stem that is not the Item name and %d file(s) keep a name outside '
                       'the rule (listed in %s)' % (n_stem, len(reg.name_exceptions) - n_stem, NAME_EXCEPTIONS))
    for name in sorted(reg.legacy, key=sort_key):
        if name not in by_name:
            notices.append('%s is on the legacy list but has no record: delete its line in %s' % (name, LEGACY))
    if exempt:
        notices.append('%d item(s) keep a name that differs from the rule (legacy list)' % len(exempt))
    if folder_named:
        notices.append('%d record(s) sit beside files in a folder that is not named like their Publication name: %s'
                       % (len(folder_named), ', '.join(folder_named)))
    return errors, notices


# ---------------------------------------------------------------------------------------------------------------
# Views
# ---------------------------------------------------------------------------------------------------------------
_RE_LITERAL_ESCAPE = re.compile(r'_x[0-9A-Fa-f]{4}_')
_RE_XML_FORBIDDEN = re.compile('[\x00-\x08\x0b\x0c\x0d\x0e-\x1f\ufffe\uffff]')


def _xml_text(s):
    s = _RE_LITERAL_ESCAPE.sub(lambda m: '_x005F' + m.group(0), s)
    s = _RE_XML_FORBIDDEN.sub(lambda m: '_x%04X_' % ord(m.group(0)), s)
    return s.replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;')


def _col_letters(n):
    s = ''
    while n:
        n, r = divmod(n - 1, 26)
        s = chr(65 + r) + s
    return s


_XML_HEAD = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>\n'
_NS_MAIN = 'http://schemas.openxmlformats.org/spreadsheetml/2006/main'
_NS_REL = 'http://schemas.openxmlformats.org/officeDocument/2006/relationships'
_NS_PKG = 'http://schemas.openxmlformats.org/package/2006/relationships'
_CT = 'application/vnd.openxmlformats-officedocument.spreadsheetml.'


def _zip_stored(members):
    """A zip file with the members stored (no compression), date 1 January 1980, in the given order."""
    out, central, offset = [], [], 0
    for name, data in members:
        nm = name.encode('ascii')
        crc = zlib.crc32(data) & 0xffffffff
        local = struct.pack('<IHHHHHIIIHH', 0x04034b50, 20, 0, 0, 0, 0x0021, crc, len(data), len(data), len(nm), 0) + nm
        central.append(struct.pack('<IHHHHHHIIIHHHHHII', 0x02014b50, 20, 20, 0, 0, 0, 0x0021, crc, len(data), len(data),
                                   len(nm), 0, 0, 0, 0, 0, offset) + nm)
        out.append(local); out.append(data)
        offset += len(local) + len(data)
    cd = b''.join(central)
    end = struct.pack('<IHHHHIIH', 0x06054b50, 0, 0, len(members), len(members), len(cd), offset, 0)
    return b''.join(out) + cd + end


def xlsx_bytes(sheets):
    """sheets: list of (sheet name, rows); rows: list of lists of text ('' = no cell). Values only, every cell text."""
    strings, index = [], {}
    sheet_xml = []
    for name, rows in sheets:
        ncol = max([len(r) for r in rows] + [1])
        parts = [_XML_HEAD, '<worksheet xmlns="%s"><dimension ref="A1:%s%d"/><sheetData>'
                 % (_NS_MAIN, _col_letters(ncol), max(len(rows), 1))]
        for i, row in enumerate(rows, start=1):
            cells = []
            for j, v in enumerate(row, start=1):
                if v == '':
                    continue
                k = index.get(v)
                if k is None:
                    k = index[v] = len(strings)
                    strings.append(v)
                cells.append('<c r="%s%d" t="s"><v>%d</v></c>' % (_col_letters(j), i, k))
            if cells:
                parts.append('<row r="%d">%s</row>' % (i, ''.join(cells)))
        parts.append('</sheetData></worksheet>')
        sheet_xml.append(''.join(parts))
    n = len(sheets)
    total = sum(1 for _, rows in sheets for r in rows for v in r if v != '')
    sst = _XML_HEAD + '<sst xmlns="%s" count="%d" uniqueCount="%d">%s</sst>' % (
        _NS_MAIN, total, len(strings),
        ''.join('<si><t xml:space="preserve">%s</t></si>' % _xml_text(s) for s in strings))
    content_types = _XML_HEAD + (
        '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
        '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
        '<Default Extension="xml" ContentType="application/xml"/>'
        '<Override PartName="/xl/workbook.xml" ContentType="%ssheet.main+xml"/>' % _CT
        + ''.join('<Override PartName="/xl/worksheets/sheet%d.xml" ContentType="%sworksheet+xml"/>' % (k, _CT)
                  for k in range(1, n + 1))
        + '<Override PartName="/xl/styles.xml" ContentType="%sstyles+xml"/>' % _CT
        + '<Override PartName="/xl/sharedStrings.xml" ContentType="%ssharedStrings+xml"/>' % _CT
        + '</Types>')
    root_rels = _XML_HEAD + ('<Relationships xmlns="%s"><Relationship Id="rId1" Type="%s/officeDocument" '
                             'Target="xl/workbook.xml"/></Relationships>' % (_NS_PKG, _NS_REL))
    workbook = _XML_HEAD + '<workbook xmlns="%s" xmlns:r="%s"><sheets>%s</sheets></workbook>' % (
        _NS_MAIN, _NS_REL,
        ''.join('<sheet name="%s" sheetId="%d" r:id="rId%d"/>' % (_xml_text(name).replace('"', '&quot;'), k, k)
                for k, (name, _) in enumerate(sheets, start=1)))
    wb_rels = _XML_HEAD + '<Relationships xmlns="%s">%s%s%s</Relationships>' % (
        _NS_PKG,
        ''.join('<Relationship Id="rId%d" Type="%s/worksheet" Target="worksheets/sheet%d.xml"/>' % (k, _NS_REL, k)
                for k in range(1, n + 1)),
        '<Relationship Id="rId%d" Type="%s/styles" Target="styles.xml"/>' % (n + 1, _NS_REL),
        '<Relationship Id="rId%d" Type="%s/sharedStrings" Target="sharedStrings.xml"/>' % (n + 2, _NS_REL))
    styles = _XML_HEAD + (
        '<styleSheet xmlns="%s">'
        '<fonts count="1"><font><sz val="11"/><name val="Calibri"/><family val="2"/></font></fonts>'
        '<fills count="2"><fill><patternFill patternType="none"/></fill><fill><patternFill patternType="gray125"/></fill></fills>'
        '<borders count="1"><border><left/><right/><top/><bottom/><diagonal/></border></borders>'
        '<cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs>'
        '<cellXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/></cellXfs>'
        '<cellStyles count="1"><cellStyle name="Normal" xfId="0" builtinId="0"/></cellStyles>'
        '</styleSheet>' % _NS_MAIN)
    members = [('[Content_Types].xml', content_types), ('_rels/.rels', root_rels), ('xl/workbook.xml', workbook),
               ('xl/_rels/workbook.xml.rels', wb_rels), ('xl/styles.xml', styles), ('xl/sharedStrings.xml', sst)]
    members += [('xl/worksheets/sheet%d.xml' % k, x) for k, x in enumerate(sheet_xml, start=1)]
    return _zip_stored([(name, text.encode('utf-8')) for name, text in members])


def all_rows(reg):
    """The item rows of both tables as lists of 43 texts: the 42 registry columns (column L computed), then the
    registry_table of the item. Sorted by Item name (ties by citation)."""
    tsv = frozenset(reg.tsv)
    rows = []
    for rec in reg.records:
        v = rec['values']
        rows.append([public_tsv_match(v[H_ENC], tsv) if h == H_MATCH else v[h] for h in HEADERS] + [rec['table']])
    j, a = HEADERS.index(H_NAME), HEADERS.index(H_CITATION)
    rows.sort(key=lambda r: (sort_key(r[j]), sort_key(r[a])))
    return rows


def disposition_rows(reg):
    rows = [[d[h] for h in HEADERS] for d in reg.disposition]
    j, a = HEADERS.index(H_NAME), HEADERS.index(H_CITATION)
    order = sorted(range(len(rows)), key=lambda k: (sort_key(rows[k][j]), sort_key(rows[k][a]), k))
    return [rows[k] for k in order]


def record_public_file(item_encoded, tsv_names, public_files):
    """The public file of a record: the TSV named <Item encoded>.tsv; where that TSV is not there, a file of the
    public folder named exactly <Item encoded> (step 52d: an item whose public file is not a table, for example a
    tree whose 'Item encoded' ends in .nex). -> the file name, or '' when the record has no public file."""
    f = item_encoded if item_encoded.lower().endswith('.tsv') else item_encoded + '.tsv'
    if f in tsv_names:
        return f
    return item_encoded if item_encoded in public_files else ''


def tsv_differences(reg):
    """-> (the public TSV file names that no record names, the Item names of the records that have an
    'Item encoded' and no public file: see record_public_file). Both sorted."""
    tsv = frozenset(reg.tsv)
    public_files = frozenset(getattr(reg, 'public_files', ()))
    named = {}
    for rec in reg.records:
        enc = rec['values'][H_ENC]
        if enc:
            named[enc if enc.lower().endswith('.tsv') else enc + '.tsv'] = (rec['values'][H_NAME], enc)
    without_record = sorted((t for t in tsv if t not in named), key=sort_key)
    without_tsv = sorted((name for name, enc in named.values() if not record_public_file(enc, tsv, public_files)),
                         key=sort_key)
    return without_record, without_tsv


def check_public_tsv(reg):
    """The check 'every public TSV has a record, and every record with a code has its public file' (the TSV, or a
    file named exactly like the code: record_public_file). -> (errors, notes).
    It is kept apart from validate(): a record is written before its item is built, so new_record.py, apply_edits.py
    and the plain run of this tool do not ask for the TSV. --check (the owner's build, and a session's last check) does."""
    without_record, without_tsv = tsv_differences(reg)
    found = [(TSV_KINDS[0], n) for n in without_record] + [(TSV_KINDS[1], n) for n in without_tsv]
    errors, notes, listed = [], [], 0
    for kind, name in found:
        if (kind, name) in reg.tsv_known:
            listed += 1
        elif kind == TSV_KINDS[0]:
            errors.append('PUBLIC TSV: %s/%s is named by no record (no record has this Item encoded)' % (PUBLIC_TSV_DIR, name))
        else:
            errors.append('PUBLIC TSV: the record of %s has an Item encoded, and neither its TSV nor a file named '
                          'exactly like the Item encoded is in %s/' % (name, PUBLIC_TSV_DIR))
    if errors:
        errors.append('PUBLIC TSV: %d difference(s) are not listed. Build or register the item; or, if the difference is '
                      'meant, add a line to %s' % (len(errors), TSV_KNOWN))
    still = frozenset(found)
    for kind, name in sorted(reg.tsv_known, key=lambda key: (TSV_KINDS.index(key[0]), sort_key(key[1]))):
        if (kind, name) not in still:
            notes.append('%s / %s is listed in %s and no longer applies: delete its line' % (kind, name, TSV_KNOWN))
    with_code = sum(1 for rec in reg.records if rec['values'][H_ENC])
    notes.insert(0, 'public TSV check: %d TSV files; %d records with an Item encoded, %d without; differences: %d listed '
                    'in %s, %d not listed' % (len(reg.tsv), with_code, len(reg.records) - with_code, listed, TSV_KNOWN,
                                              len(found) - listed))
    tsv, public_files = frozenset(reg.tsv), frozenset(getattr(reg, 'public_files', ()))
    exact = sorted((rec['values'][H_ENC] for rec in reg.records
                    if rec['values'][H_ENC] and not rec['values'][H_ENC].lower().endswith('.tsv')
                    and record_public_file(rec['values'][H_ENC], tsv, public_files) == rec['values'][H_ENC]), key=sort_key)
    if exact:
        notes.insert(1, 'public TSV check: %d record(s) have a public file that is not a TSV, named exactly like the '
                        'Item encoded: %s' % (len(exact), ', '.join(exact)))
    return errors, notes


def build(reg):
    """-> ({relative path: bytes} of the reading workbook, notes). Call validate() first."""
    rows = all_rows(reg)
    head = list(HEADERS)
    views = {
        READING_WORKBOOK: xlsx_bytes([('Sheet1', [head + [H_TABLE]] + rows),
                                      ('SOURCE_DISPOSITION', [head] + disposition_rows(reg)),
                                      (AUTO_SHEET, [[n] for n in reg.tsv])]),
    }
    n_main = sum(1 for r in rows if r[-1] == 'main')
    notes = ['records: %d main, %d addon; disposition rows: %d; public TSV files: %d'
             % (n_main, len(rows) - n_main, len(reg.disposition), len(reg.tsv))]
    return views, notes


def write_views(root, views):
    """Write the reading workbook (all, or nothing). -> list of changed paths."""
    return write_files(root, views)


def default_root():
    return os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def main(argv):
    root, outdir, check, export, quiet = None, None, False, False, False
    args = list(argv)
    while args:
        a = args.pop(0)
        if a == '--check':
            check = True
        elif a == '--export':
            export = True
        elif a == '--quiet':
            quiet = True
        elif a in ('--root', '--outdir') and args:
            if a == '--root':
                root = args.pop(0)
            else:
                outdir = args.pop(0)
        elif a in ('-h', '--help'):
            print(__doc__); return 0
        else:
            sys.stderr.write('assemble_registry: unknown argument %r (see --help)\n' % a); return 2
    if check and (export or outdir):
        sys.stderr.write('assemble_registry: --check writes nothing; do not give --export or --outdir with it\n'); return 2
    root = os.path.abspath(root or default_root())
    if not os.path.isdir(root):
        sys.stderr.write('assemble_registry: %s is not a folder\n' % root); return 2
    say = (lambda s: None) if quiet else (lambda s: sys.stdout.write(s + '\n'))
    t0 = time.time()
    reg = collect(root)
    errors, notices = validate(reg)
    for n in notices:
        say('note: ' + n)
    if check and not errors:
        errors, notes = check_public_tsv(reg)
        for n in notes:
            say('note: ' + n)
    if errors:
        for e in errors:
            sys.stderr.write('ERROR: ' + e + '\n')
        sys.stderr.write('assemble_registry: %d error(s); nothing was written.\n' % len(errors))
        return 1
    views, notes = build(reg)
    for n in notes:
        say('note: ' + n)
    if check:
        full = disk_path(root, READING_WORKBOOK)
        if os.path.isfile(full):
            with open(full, 'rb') as fh:
                if fh.read() != views[READING_WORKBOOK]:
                    say('note: %s in this folder is not what the records give now. It is a reading copy, not tracked: '
                        'write it again with --export when you want to read it.' % READING_WORKBOOK)
        say('assemble_registry --check: the %d records are valid and the public TSV files agree with them (%.2f s).'
            % (len(reg.records), time.time() - t0))
        return 0
    if outdir:
        outdir = os.path.abspath(outdir)
        os.makedirs(outdir, exist_ok=True)
        with open(os.path.join(outdir, READING_WORKBOOK), 'wb') as fh:
            fh.write(views[READING_WORKBOOK])
        say('assemble_registry: the reading workbook %s was written to %s (%.2f s); the repository was not touched.'
            % (READING_WORKBOOK, outdir, time.time() - t0))
        return 0
    if not export:
        say('assemble_registry: the %d records are valid (%.2f s). Nothing was written: the registry has no generated '
            'file. For a workbook to read, give --export.' % (len(reg.records), time.time() - t0))
        return 0
    changed = write_views(root, views)
    say('%s  %s   (a reading copy; ignored by git; never commit it)'
        % ('written  ' if READING_WORKBOOK in changed else 'unchanged', READING_WORKBOOK))
    say('assemble_registry: done (%.2f s).' % (time.time() - t0))
    return 0


if __name__ == '__main__':
    try:
        sys.exit(main(sys.argv[1:]))
    except RegistryError as e:
        sys.stderr.write('assemble_registry: %s\n' % e)
        sys.exit(2)
