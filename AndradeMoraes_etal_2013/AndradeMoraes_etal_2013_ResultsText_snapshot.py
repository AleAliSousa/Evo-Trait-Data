#!/usr/bin/env python3
"""AndradeMoraes_etal_2013_ResultsText_snapshot.py -- write the PUBLIC (redacted) twin of the
Results Text snapshot.

Andrade-Moraes et al. (2013), Brain 136(12):3738-3752, doi:10.1093/brain/awt273.
Item: Results Text -- the group values and percent comparisons printed in the Results prose
(journal pp. 3742-3747), as a constructed text snapshot (104 records).

WHY PYTHON: the frozen input of this item is a constructed snapshot typed by hand (snapshot
HOWTO method 5); what this script does is derive its public twin by hashing the verbatim
wording column. The build R on this machine has base packages only and no SHA-256, so the
redaction step is Python; the item reader itself is R.

SOURCE OF THE WORDING: the unredacted snapshot is a verbatim-class file. It lives in the
private repository Evo-Trait-Data-sources at the same relative path and is reached ONLY through
evom1_verbatim_file() (_helpers/sources_root.py); where the private repository is not mounted
the script stops with PRIVATE SOURCE NOT MOUNTED. The public twin keeps every extracted value,
page reference and qualifier, and replaces each source_wording cell with
`sha256:<first 16 hex digits of the SHA-256 of the cell text, UTF-8>` -- the repository's
redaction token (see _tools/registry/add_redaction_row.py).

Every wording cell of the private snapshot was verified against the publisher PDF's text
(token-sequence containment per journal page) when the snapshot was constructed.

The script refuses to overwrite a public snapshot that differs from what it computes: a
difference means the frozen snapshot moved, which is a human decision.
"""
import csv
import hashlib
import io
import sys
from pathlib import Path

PAPER = "AndradeMoraes_etal_2013"
NAME = "AndradeMoraes_etal_2013_ResultsText_snapshot.csv"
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
    from sources_root import evom1_verbatim_file  # noqa: E402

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
            digest = hashlib.sha256(cell.encode("utf-8")).hexdigest()[:16]
            r[wi] = "sha256:" + digest
            n_tokens += 1
        out_rows.append(r)

    buf = io.StringIO()
    w = csv.writer(buf, lineterminator="\n")
    w.writerows(out_rows)
    content = buf.getvalue()

    target = Path(__file__).resolve().parent / NAME
    if target.exists():
        existing = target.read_text(encoding="utf-8")
        if existing == content:
            print("Public snapshot already identical; nothing written: " + str(target))
            return
        sys.exit("Public snapshot exists and DIFFERS from the redaction of the private "
                 "snapshot; refusing to overwrite a frozen file: " + str(target))
    target.write_text(content, encoding="utf-8", newline="")
    print("Wrote public redacted snapshot: %s (%d records, %d wording cells hashed)"
          % (target, len(out_rows) - 1, n_tokens))


if __name__ == "__main__":
    main()
