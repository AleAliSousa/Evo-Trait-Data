#!/usr/bin/env python3
"""Mortensen_etal_2014_ResultsText_snapshot.py -- write PUBLIC redacted twin.

Mortensen, H. S., Pakkenberg, B., Dam, M., Dietz, R., Sonne, C., Mikkelsen, B., & Eriksen, N. (2014). Quantitative relationships in delphinid neocortex. Frontiers in Neuroanatomy, 8, 132. https://doi.org/10.3389/fnana.2014.00132
Constructed text snapshot (20 records). Python because R base has no SHA-256.
Private unredacted twin in Evo-Trait-Data-sources at same relative path, reached only
through evom1_verbatim_file(); public source_wording cells are sha256:<16 hex>.
Refuses to overwrite a differing public snapshot.
"""
import csv
import hashlib
import io
import sys
from pathlib import Path

PAPER = "Mortensen_etal_2014"
NAME = "Mortensen_etal_2014_ResultsText_snapshot.csv"
WORDING_COLUMN = "source_wording"


def public_root() -> Path:
    d = Path(__file__).resolve().parent
    while d != d.parent and not (d / "_PUBLIC_ROOT.md").exists():
        d = d.parent
    if not (d / "_PUBLIC_ROOT.md").exists():
        sys.exit("No _PUBLIC_ROOT.md found above " + str(Path(__file__).resolve().parent))
    return d


def main() -> None:
    root = public_root()
    sys.path.insert(0, str(root / "_helpers"))
    from sources_root import evom1_verbatim_file

    private_path = evom1_verbatim_file(PAPER, NAME)
    with open(private_path, encoding="utf-8", newline="") as fh:
        rows = list(csv.reader(fh))
    if not rows:
        sys.exit("Private snapshot is empty: " + str(private_path))
    header = rows[0]
    if WORDING_COLUMN not in header:
        sys.exit("Private snapshot has no %s column" % WORDING_COLUMN)
    wi = header.index(WORDING_COLUMN)
    out_rows = [header]
    n_tokens = 0
    for r in rows[1:]:
        r = list(r)
        cell = r[wi]
        if cell:
            r[wi] = "sha256:" + hashlib.sha256(cell.encode("utf-8")).hexdigest()[:16]
            n_tokens += 1
        out_rows.append(r)
    buf = io.StringIO()
    csv.writer(buf, lineterminator="\n").writerows(out_rows)
    content = buf.getvalue()
    target = Path(__file__).resolve().parent / NAME
    if target.exists() and target.stat().st_size > 0:
        if target.read_text(encoding="utf-8") == content:
            print("Public snapshot already identical; nothing written: " + str(target))
            return
        sys.exit("Public snapshot exists and DIFFERS from the redaction of the "
                 "private snapshot; refusing to overwrite a frozen file: " + str(target))
    target.write_text(content, encoding="utf-8", newline="")
    print("Wrote public redacted snapshot: %s (%d records, %d wording cells hashed)"
          % (target, len(out_rows) - 1, n_tokens))


if __name__ == "__main__":
    main()
