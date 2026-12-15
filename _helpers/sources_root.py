"""_helpers/sources_root.py -- Python twin of _helpers/source_files.R (resolve the PRIVATE source repository).

Publisher-origin files (article and book PDFs, journal supplements, web captures, EBRAINS and Ecological
Archives downloads) are not kept in this public repository. They live in the private repository
Evo-Trait-Data-sources, under the same `<paper folder>/<file>` relative paths. This module is the ONE
sanctioned way for a public Python script to read the sources root (`_REPO_BOUNDARY.md`, invariant I2).
The served route (`__compiled/`) and the apps never do.

    from sources_root import evom1_source_file            # with _helpers on sys.path
    pdf = evom1_source_file("Baron_etal_1996", "baron_etal_1996 book Comparative Neurobiology.pdf")

`evom1_source_file` returns a pathlib.Path. Same resolution order as the R helper:
  1. the file in THIS public tree (so the same script runs before and after the move, and for the frozen
     inputs that stay public);
  2. the file in the sources root, found through the environment variable EVOM1_SOURCES, else the sibling
     <parent of this repo>/Evo-Trait-Data-sources (no other location is tried); a candidate is
     accepted only if it holds the marker file `_SOURCES_ROOT.md`.
If the file is in neither place the call raises SystemExit whose message BEGINS with exactly
    PRIVATE SOURCE NOT MOUNTED: <paper>/<name>
so `_run_all_scripts_v2.R` and `_run_all_scripts_v3.py` log the script as SKIPPED, not FAILED.
"""
import os
import sys
import warnings
from pathlib import Path

MARKER = "_SOURCES_ROOT.md"
NOT_MOUNTED = "PRIVATE SOURCE NOT MOUNTED: "
SOURCES_DIRNAME = "Evo-Trait-Data-sources"


class PrivateSourceNotMounted(SystemExit):
    """Raised (as a SystemExit, so a script stops with the message) when a source file is not reachable."""


def evom1_public_root():
    """Root of this public repository (the parent of `_helpers/`)."""
    return Path(__file__).resolve().parents[1]


def evom1_sources(quiet=False):
    """The sources root as a Path, or None (with a warning unless quiet) when it is not mounted."""
    def is_src(p):
        return p is not None and (Path(p) / MARKER).is_file()

    env = os.environ.get("EVOM1_SOURCES", "")
    if env:
        p = Path(os.path.expanduser(env))
        if is_src(p):
            return p.resolve()
        if not quiet:
            warnings.warn("EVOM1_SOURCES is set to '%s' but no %s is there." % (env, MARKER))
    here = evom1_public_root()
    for cand in (here.parent / SOURCES_DIRNAME,):     # the sibling only; no other layout is tried
        if is_src(cand):
            return cand.resolve()
    if not quiet:
        warnings.warn("The private repo %s is not mounted (looked for %s); set EVOM1_SOURCES or clone it beside this one."
                      % (SOURCES_DIRNAME, here.parent / SOURCES_DIRNAME))
    return None


def _rel(paper, name, more):
    return "/".join(str(x) for x in (paper, name) + tuple(more) if str(x) != "")


def _not_mounted(rel, root):
    if root is None:
        detail = ("  The private repository %s is not reachable (looked for %s).\n"
                  "  Set EVOM1_SOURCES=/path/to/%s." % (SOURCES_DIRNAME, evom1_public_root().parent / SOURCES_DIRNAME,
                                                        SOURCES_DIRNAME))
    else:
        detail = "  Not in the sources root either: %s" % (root / rel)
    raise PrivateSourceNotMounted(NOT_MOUNTED + rel + "\n" + detail)


def evom1_source_file(paper, name, *more, must_exist=True):
    """Path of a source file: the public tree first, then the sources root.

    must_exist=True (default): raise SystemExit('PRIVATE SOURCE NOT MOUNTED: <paper>/<name>...') if neither has it.
    must_exist=False: never stops; returns the path that exists, else the public-tree path (which does not exist,
    so a caller's own exists() guard keeps working)."""
    rel = _rel(paper, name, more)
    p_pub = evom1_public_root() / rel
    if p_pub.exists():
        return p_pub
    root = evom1_sources(quiet=True)
    if root is not None and (root / rel).exists():
        return root / rel
    if not must_exist:
        return p_pub
    _not_mounted(rel, root)


def evom1_source_dir(paper, *more, must_exist=True):
    """A source DIRECTORY (a downloaded tree). The sources root first when it holds the directory, else the
    public tree. Use only for a directory whose files all moved together.
    must_exist=False: never stops; when neither place has the directory it returns the sources-root path if the
    root is mounted (so a downloader creates the tree there), else the public path."""
    rel = _rel(paper, "", more) if more else str(paper)
    root = evom1_sources(quiet=True)
    if root is not None and (root / rel).is_dir():
        return root / rel
    p_pub = evom1_public_root() / rel
    if p_pub.is_dir():
        return p_pub
    if not must_exist:
        return (root / rel) if root is not None else p_pub   # a downloader writes into the sources root
    _not_mounted(rel, root)


REGISTER_REL = "_SOURCE_DISPOSITION/private_source_register.csv"


def evom1_register(public_root=None):
    """Rows (dicts with path, bytes, sha256, tier) of the central public register of the files held in the private
    source repository; [] when the register is not in this tree. Paths are NFC-normalised, '/'-separated."""
    import csv
    import unicodedata
    root = Path(public_root) if public_root is not None else evom1_public_root()
    p = root / REGISTER_REL
    if not p.is_file():
        return []
    with p.open(encoding="utf-8-sig", newline="") as fh:
        rows = list(csv.DictReader(fh))
    for r in rows:
        r["path"] = unicodedata.normalize("NFC", r["path"])
    return rows


def evom1_source_glob(paper, pattern, *more, must_exist=False):
    """Path.glob over both places: the union of the public folder and the sources-root folder (a name present
    in both is listed once, the public one). `pattern` is a pathlib glob such as '*.pdf'.
    must_exist=True: raise SystemExit('PRIVATE SOURCE NOT MOUNTED: <paper>/<files matching pattern>') when nothing matches."""
    rel = _rel(paper, "", more) if more else str(paper)
    out, seen = [], set()
    roots = [evom1_public_root()]
    sroot = evom1_sources(quiet=True)
    if sroot is not None:
        roots.append(sroot)
    for r in roots:
        d = r / rel
        if not d.is_dir():
            continue
        for p in sorted(d.glob(pattern)):
            key = p.relative_to(d).as_posix()
            if key not in seen:
                seen.add(key)
                out.append(p)
    if must_exist and not out:
        _not_mounted(rel + "/<files matching " + pattern + ">", sroot)
    return out


# ---------------------------------------------------------------------------------------------------------------
# Verbatim-class files (step 48, owner's decisions of 15 December 2026)
# ---------------------------------------------------------------------------------------------------------------
# Text printed in a publication and copied word for word (the Nowak 1999 snapshots and page transcriptions, the
# Hayssen `line_verbatim` lines, the other source-wording columns, figure crops) is private. The file that must keep
# its rows and keys in the public tree is a REDACTED twin at the same relative path: every redacted cell is
# `sha256:<16 hex>` (Nowak snapshots add `|private:<path>#<key>`), listed in
# _SOURCE_DISPOSITION/verbatim_redaction_register.csv. The unredacted original is in the sources root, same path.
#
# evom1_verbatim_file(paper, name, *more, must_exist=True) resolves in the REVERSE order of evom1_source_file():
#   1. the file in the sources root (the verbatim text);
#   2. the file in the public tree, only if it is not a redacted twin (so one script runs before and after the move).
# A redacted twin is never returned. If no unredacted copy is reachable it raises SystemExit whose message BEGINS with
# exactly `PRIVATE SOURCE NOT MOUNTED: <paper>/<name>`. must_exist=False never stops: it returns the path of an
# unredacted copy, else None.
VERBATIM_REGISTER_REL = "_SOURCE_DISPOSITION/verbatim_redaction_register.csv"
_TOKEN_BYTES = None


def evom1_verbatim_register(public_root=None):
    """Rows (dicts) of the public verbatim register (twins whose text is private); [] when there is none.
    Paths are NFC-normalised, '/'-separated."""
    import csv
    import unicodedata
    root = Path(public_root) if public_root is not None else evom1_public_root()
    p = root / VERBATIM_REGISTER_REL
    if not p.is_file():
        return []
    with p.open(encoding="utf-8-sig", newline="") as fh:
        rows = list(csv.DictReader(fh))
    for r in rows:
        r["path"] = unicodedata.normalize("NFC", r["path"])
    return rows


def is_redacted(path, rel=None):
    """True when the public file `path` (relative path `rel`) is a redacted twin: listed in the verbatim register,
    or carrying a `sha256:<16 hex>` token in its first 200000 bytes."""
    import re
    import unicodedata
    global _TOKEN_BYTES
    if rel is not None:
        key = unicodedata.normalize("NFC", str(rel))
        if any(r["path"] == key for r in evom1_verbatim_register()):
            return True
    if _TOKEN_BYTES is None:
        _TOKEN_BYTES = re.compile(rb'sha256:[0-9a-f]{16}(?:[|",\t\r\n]|$)')
    try:
        with open(path, "rb") as fh:
            head = fh.read(200000)
    except OSError:
        return False
    return _TOKEN_BYTES.search(head) is not None


def _verbatim_not_mounted(rel, root):
    env = os.environ.get("EVOM1_SOURCES", "")
    detail = ("  The copy of this file in the public repository is REDACTED (sha256 tokens); the verbatim text is in the "
              "private repository %s.\n" % SOURCES_DIRNAME)
    if root is None:
        detail += "  The private repository is not reachable (looked for %s).\n" % (evom1_public_root().parent / SOURCES_DIRNAME)
        if env:
            detail += "  EVOM1_SOURCES is set to '%s' but no %s is there.\n" % (env, MARKER)
        detail += "  Set EVOM1_SOURCES=/path/to/%s." % SOURCES_DIRNAME
    else:
        detail += "  Not in the sources root either: %s" % (root / rel)
    raise PrivateSourceNotMounted(NOT_MOUNTED + rel + "\n" + detail)


def evom1_verbatim_file(paper, name, *more, must_exist=True):
    """Path of a verbatim-class file: the sources root first, then the public tree if the file there is not redacted."""
    rel = _rel(paper, name, more)
    root = evom1_sources(quiet=True)
    if root is not None and (root / rel).exists():
        return root / rel
    p_pub = evom1_public_root() / rel
    if p_pub.exists() and not is_redacted(p_pub, rel):
        return p_pub
    if not must_exist:
        return None
    _verbatim_not_mounted(rel, root)
