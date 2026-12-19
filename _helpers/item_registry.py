"""_helpers/item_registry.py -- read the item registry (step 52c, 18 December 2026).

Python twin of _helpers/item_registry.R. The item registry is one record file per item:
    <item directory>/reference_tables/<stem>_registry.csv        (two columns: field,value)
This module is the ONE way for a Python script to read the registry. It reads the record files themselves.
It does not read a registry workbook or any other generated view, and it does not need the
private repositories. Standard library only (Python 3.8 or later).

    evom1_repo_root()                root of this repository (pathlib.Path)
    evom1_item_encoded(item_name)    'Item encoded' of one item (str); a list of names gives a list
    evom1_item_record(item_name)     the whole record of ONE item (dict, field -> text, in record order)
    evom1_registry_items()           the table of all items (list of dicts, sorted by 'Item name')

LOADING LINES for a script (the script does not need to know the root):

    import sys
    from pathlib import Path
    for _d in Path(__file__).resolve().parents:
        if (_d / "_helpers" / "item_registry.py").is_file():
            sys.path.insert(0, str(_d / "_helpers"))
            break
    from item_registry import evom1_repo_root, evom1_item_encoded

WHAT HAPPENS WHEN SOMETHING IS WRONG
    no record has the Item name            must_exist=True (default): stop.   must_exist=False: None
    the record has an empty Item encoded   must_exist=True (default): stop.   must_exist=False: None
    more than one record has the name      stop (the message lists the record files) whenever the helper reads more
                                           than one record to answer: a lookup that scans a folder or the tree, and
                                           always evom1_registry_items(). A lookup that the path rule answers reads
                                           one file and does not search for a second record. The guards against two
                                           records with one name are _tools/registry/new_record.py and
                                           assemble_registry.py.
A stop is a SystemExit with the message (class RegistryItemProblem), so a script ends with the message.
must_exist=False gives what the old lookup in the workbook gave for an item that was not registered or whose cell was
empty (no value). A script that was written for the workbook keeps its own lines after the lookup and behaves as
before. A new script uses the default.

HOW A RECORD IS FOUND (fast rule first)
    1. the path rule: <paper folder>/reference_tables/<Item name>_registry.csv, where <paper folder> is the longest
       top-level folder F such that the Item name is F or starts with F_ (one small file is read);
    2. the records of that paper folder, any depth, matched on the field 'Item name';
    3. the records of the whole tree, matched on the field 'Item name' (read once per call).
A new record is seen at once: nothing has to be assembled first.
"""
import csv
import os
import unicodedata
from pathlib import Path

ROOT_MARKER = "_PUBLIC_ROOT.md"          # the file that marks the root of this repository
RECORD_DIR = "reference_tables"
RECORD_SUFFIX = "_registry.csv"


class RegistryItemProblem(SystemExit):
    """Raised (as a SystemExit, so a script stops with the message) when an item cannot be looked up."""


def _nfc(s):
    return unicodedata.normalize("NFC", s)


def _up(d):
    if not d:
        return None
    d = Path(d).resolve()
    for cand in (d,) + tuple(d.parents):
        if (cand / ROOT_MARKER).is_file():
            return cand
    return None


def evom1_repo_root(start=None, must_exist=True):
    """Root of this repository (a Path). Order: `start` (a folder inside the repository); the parent of `_helpers/`
    (this file's own place); the working directory; the environment variable EVOM1_REPO. From each of these the
    nearest folder at or above it that holds the marker file _PUBLIC_ROOT.md is taken."""
    for d in (start, Path(__file__).resolve().parent, os.getcwd(), os.environ.get("EVOM1_REPO", "")):
        r = _up(d)
        if r is not None:
            return r
    if must_exist:
        raise RegistryItemProblem("Repository root not found: no folder at or above this helper or the working "
                                  "directory holds %s (and EVOM1_REPO is not set to such a folder)." % ROOT_MARKER)
    return None


def _read_record(path):
    """One record file -> dict (field -> value, in file order). RFC 4180, UTF-8, LF; a value may hold line breaks."""
    with open(path, newline="", encoding="utf-8") as fh:
        rows = list(csv.reader(fh))
    if not rows or rows[0] != ["field", "value"] or any(len(r) != 2 for r in rows):
        raise RegistryItemProblem("Not a registry record (the first line must be field,value; two values in each "
                                  "line): %s" % path)
    return dict(rows[1:])


def _record_files(root, within=None):
    """Every record file of the tree, or of one top-level folder (`within`), by the rule of
    _tools/registry/assemble_registry.py: top-level folders whose name does not start with '_' or '.', any depth,
    the files <dir>/reference_tables/*_registry.csv."""
    root = str(root)
    tops = [within] if within else sorted(os.listdir(root))
    out = []
    for top in tops:
        if top.startswith("_") or top.startswith("."):
            continue
        start = os.path.join(root, top)
        if not os.path.isdir(start) or os.path.islink(start):
            continue
        for cur, dirs, names in os.walk(start):
            dirs[:] = sorted(d for d in dirs if not d.startswith(".") and not os.path.islink(os.path.join(cur, d)))
            if os.path.basename(cur) == RECORD_DIR:
                dirs[:] = []
                out.extend(os.path.join(cur, n) for n in names if _nfc(n).endswith(RECORD_SUFFIX))
    return sorted(out)


def _item_folder(root, item_name):
    """The paper folder of an item name: the longest existing top-level folder F with name == F or F_ a prefix."""
    parts = item_name.split("_")
    for k in range(len(parts), 0, -1):
        f = "_".join(parts[:k])
        if not f or f.startswith("_") or f.startswith("."):
            continue
        if os.path.isdir(os.path.join(str(root), f)):
            return f
    return None


def _item_name_of(path):
    try:
        return _nfc(_read_record(path).get("Item name", ""))
    except (SystemExit, OSError, UnicodeDecodeError, csv.Error):
        return None


def _rel(root, path):
    return _nfc(os.path.relpath(path, str(root)).replace(os.sep, "/"))


def _find_record(root, item_name, cache=None):
    """-> (path, how) or (None, None). `cache` (a dict) keeps the index of the whole tree for the other names of
    the same call."""
    item_name = want = _nfc(item_name)                 # git holds file names in NFC

    def one(hits, how):
        if len(hits) > 1:
            raise RegistryItemProblem("More than one registry record has the Item name %r:\n  %s\n  An Item name must "
                                      "be in one record only. Correct the records, then run again."
                                      % (item_name, "\n  ".join(_rel(root, h) for h in hits)))
        return (hits[0], how) if hits else (None, None)

    folder = _item_folder(root, item_name)
    if folder:
        p = os.path.join(str(root), folder, RECORD_DIR, item_name + RECORD_SUFFIX)
        if os.path.isfile(p) and _item_name_of(p) == want:
            return p, "path rule"
        hit = one([c for c in _record_files(root, within=folder) if _item_name_of(c) == want], "folder scan")
        if hit[0]:
            return hit
    index = cache.get("index") if cache is not None else None
    if index is None:
        index = [(f, _item_name_of(f)) for f in _record_files(root)]
        if cache is not None:
            cache["index"] = index
    return one([f for f, n in index if n == want], "tree scan")


def evom1_item_record(item_name, root=None, must_exist=True, with_path=False, _cache=None):
    """The whole record of ONE item: dict field -> text ('' for an empty value), the fields in record order
    ('record_version', 'registry_table', then the registry headers exactly as in the registry).
    with_path=True adds the keys 'record_path' (relative to the root) and 'found_by'.
    must_exist=False: None when there is no record."""
    if not isinstance(item_name, str) or not item_name:
        raise RegistryItemProblem("evom1_item_record: give ONE item name (a text that is not empty).")
    root = Path(root) if root else evom1_repo_root()
    p, how = _find_record(root, item_name, _cache)
    if p is None:
        if must_exist:
            raise RegistryItemProblem(
                "No registry record has the Item name %r.\n"
                "  The record of an item is the file <item folder>/reference_tables/<stem>_registry.csv.\n"
                "  Write it with:  python3 _tools/registry/new_record.py   (see _tools/registry/README.md)." % item_name)
        return None
    rec = _read_record(p)
    if with_path:
        rec["record_path"] = _rel(root, p)
        rec["found_by"] = how
    return rec


def evom1_item_encoded(item_name, root=None, must_exist=True):
    """'Item encoded' of one item (str). A list or tuple of names gives a list in the same order.
    must_exist=True (default): stop when an item has no record, or when its 'Item encoded' is empty.
    must_exist=False: None for such an item. More than one record with the same Item name: stop, when the lookup
    had to scan (see the top of this file)."""
    root = Path(root) if root else evom1_repo_root()
    cache = {}

    def one(name):
        if not isinstance(name, str) or not name:
            if must_exist:
                raise RegistryItemProblem("evom1_item_encoded: an item name is empty or is not text.")
            return None
        rec = evom1_item_record(name, root=root, must_exist=must_exist, with_path=True, _cache=cache)
        if rec is None:
            return None
        enc = rec.get("Item encoded", "")
        if not enc:
            if must_exist:
                raise RegistryItemProblem(
                    "The registry record of %r has an empty 'Item encoded' (%s).\n"
                    "  The public TSV of an item is named by its 'Item encoded', so this item has no public TSV name."
                    % (name, rec["record_path"]))
            return None
        return enc

    if isinstance(item_name, (list, tuple)):
        return [one(n) for n in item_name]
    return one(item_name)


def evom1_registry_items(root=None, table="all"):
    """The table of all items: a list of dicts (field -> text, plus 'record_path' relative to the root), sorted by
    'Item name' (by byte, as the assembler sorts). table = 'all' (default), 'main' or 'addon' selects on the field
    'registry_table'. Two records with the same Item name: stop."""
    if table not in ("all", "main", "addon"):
        raise ValueError("table must be 'all', 'main' or 'addon'")
    root = Path(root) if root else evom1_repo_root()
    files = _record_files(root)
    if not files:
        raise RegistryItemProblem("No registry record (reference_tables/*_registry.csv) was found under %s" % root)
    out = []
    for p in files:
        rec = _read_record(p)
        rec["record_path"] = _rel(root, p)
        out.append(rec)
    out.sort(key=lambda r: r.get("Item name", "").encode("utf-8"))
    seen, dup = set(), []
    for r in out:
        n = r.get("Item name", "")
        if n in seen and n not in dup:
            dup.append(n)
        seen.add(n)
    if dup:
        raise RegistryItemProblem("More than one registry record has the same Item name: %s. Records: %s" % (
            "; ".join(dup), "; ".join(r["record_path"] for r in out if r.get("Item name", "") in dup)))
    return out if table == "all" else [r for r in out if r.get("registry_table") == table]
