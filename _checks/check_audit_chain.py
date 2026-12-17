#!/usr/bin/env python3
"""Hash chain of the audit records: pair every sha256 cell with the path cell of its row.

Step 51c (17 December 2026). Read-only. For every CSV and JSON file below the records folder
(default `_audits/figure_snapshot_2026-12/`; the old folder name `____TODO/` is accepted for a
checkout from before the split) each 64-hex cell is one TUPLE. A tuple is paired with the
path-like cells of its CSV row / JSON object (a cell, or the parts of a `;` or `|` separated cell,
that contains `/` or ends in a file extension; `http(s)://` and `sha256:` cells are not paths).
A path cell counts only if it names a file of this repository (relative to the repository root).

    match         some path cell resolves to a file whose sha256 equals the cell
    stale         a path cell resolves, but no resolved file has that sha256 (an older state of the
                  file, or a redacted twin whose recorded hash is that of the private original)
    unresolvable  no path cell resolves here (private file, missing file, or no path in the row)

This is a heuristic. Its definition, not any claim about the files, is what is pinned: the counts and
the per-file table below were measured on the tree of the split and must stay equal. A move or a
rewrite that breaks a recorded path, or changes a hashed file, changes them.

    python3 _checks/check_audit_chain.py                 # report to the temp folder, check the baseline
    python3 _checks/check_audit_chain.py --folder ____TODO   # tree before the split
    python3 _checks/check_audit_chain.py --write-report  # also writes _checks/audit_chain_report.csv

It never writes inside the repository unless --write-report is given (or --out names a file there
together with --write-report). Python, standard library only. Exit 0: all counts equal the baseline.
"""
import argparse
import csv
import hashlib
import io
import json
import os
import re
import sys
import tempfile
import unicodedata
from collections import Counter, defaultdict
from pathlib import Path

NEW_FOLDER = '_audits/figure_snapshot_2026-12'
OLD_FOLDER = '____TODO'
REPORT_NAME = 'audit_chain_report.csv'

# folder name -> {'total': (tuples, match, stale, unresolvable), 'files': {path below the folder: (match, stale, unresolvable)}}
BASELINES = {'____TODO': {'total': [1630, 1028, 370, 232], 'files': {'figure_ARO_and_source_retrievals_2026-11-30.csv': [0, 0, 32], 'figure_ARO_followup_unchanged_inputs.csv': [0, 12, 0], 'figure_BC_thesis_before_inputs.csv': [13, 0, 0], 'figure_BC_thesis_source_retrievals_2026-12-01.csv': [0, 0, 9], 'figure_PET2014_before_inputs.csv': [12, 0, 0], 'figure_PET2014_source_retrievals_2026-11-30.csv': [0, 0, 19], 'figure_format_before_inputs.csv': [192, 0, 0], 'figure_infant_before_inputs.csv': [6, 0, 0], 'figure_infant_source_retrievals_2026-12-01.json': [0, 0, 8], 'figure_matrix_format_execution_checks.csv': [0, 128, 0], 'figure_metadata_before_inputs.csv': [366, 6, 0], 'figure_metadata_preexisting_inputs.json': [14, 34, 5], 'figure_metadata_replot_checks.json': [9, 18, 0], 'figure_remaining6_source_attempts_2026-11-30.csv': [0, 0, 11], 'figure_remaining6_unchanged_inputs.csv': [0, 4, 0], 'figure_snapshot_audit_verification.json': [0, 0, 33], 'figure_source_assets_followup_2026-11-30.csv': [0, 0, 9], 'figure_source_geometry_inputs.csv': [60, 0, 26], 'figure_supplement_followup_unchanged_inputs.csv': [6, 14, 0], 'figure_supplement_followup_verification.json': [0, 0, 1], 'figure_supplement_source_retrievals_2026-12-01.json': [0, 0, 25], 'figure_unmatched_before_inputs.csv': [12, 0, 0], 'figure_unmatched_source_retrievals_2026-12-01.csv': [0, 0, 17], 'figure_wayback_sources_2026-12-01.json': [0, 0, 8], 'reference_captures/ballesteros_strokes_2026-12-02/manifest.csv': [13, 0, 0], 'reference_captures/figure_metadata_before/369_figure_source_geometry_inputs.csv': [50, 9, 26], 'reference_captures/figure_temporal_ring_before/manifest.csv': [10, 0, 0], 'reference_captures/heffner_provenance_2026-12-02/manifest.csv': [8, 0, 0], 'reference_captures/koay_overlap_2026-12-02/manifest.csv': [10, 0, 0], 'reference_sources/figure_supplement_followup_2026-12-01/local_source_reviews.json': [3, 0, 0], 'reference_sources/heffner_wayback_2005/exact_url_archive_queries.json': [0, 0, 3], 'text_snapshot_audit_ledger.csv': [202, 107, 0], 'text_snapshot_output_diff.csv': [42, 38, 0]}}, '_audits/figure_snapshot_2026-12': {'total': [1630, 1028, 369, 233], 'files': {'figure_ARO_and_source_retrievals_2026-11-30.csv': [0, 0, 32], 'figure_ARO_followup_unchanged_inputs.csv': [0, 12, 0], 'figure_BC_thesis_before_inputs.csv': [13, 0, 0], 'figure_BC_thesis_source_retrievals_2026-12-01.csv': [0, 0, 9], 'figure_PET2014_before_inputs.csv': [12, 0, 0], 'figure_PET2014_source_retrievals_2026-11-30.csv': [0, 0, 19], 'figure_format_before_inputs.csv': [192, 0, 0], 'figure_infant_before_inputs.csv': [6, 0, 0], 'figure_infant_source_retrievals_2026-12-01.json': [0, 0, 8], 'figure_matrix_format_execution_checks.csv': [0, 128, 0], 'figure_metadata_before_inputs.csv': [366, 6, 0], 'figure_metadata_preexisting_inputs.json': [14, 34, 5], 'figure_metadata_replot_checks.json': [9, 18, 0], 'figure_remaining6_source_attempts_2026-11-30.csv': [0, 0, 11], 'figure_remaining6_unchanged_inputs.csv': [0, 4, 0], 'figure_snapshot_audit_verification.json': [0, 0, 33], 'figure_source_assets_followup_2026-11-30.csv': [0, 0, 9], 'figure_source_geometry_inputs.csv': [60, 0, 26], 'figure_supplement_followup_unchanged_inputs.csv': [6, 14, 0], 'figure_supplement_followup_verification.json': [0, 0, 1], 'figure_supplement_source_retrievals_2026-12-01.json': [0, 0, 25], 'figure_unmatched_before_inputs.csv': [12, 0, 0], 'figure_unmatched_source_retrievals_2026-12-01.csv': [0, 0, 17], 'figure_wayback_sources_2026-12-01.json': [0, 0, 8], 'reference_captures/ballesteros_strokes_2026-12-02/manifest.csv': [13, 0, 0], 'reference_captures/figure_metadata_before/369_figure_source_geometry_inputs.csv': [50, 8, 27], 'reference_captures/figure_temporal_ring_before/manifest.csv': [10, 0, 0], 'reference_captures/heffner_provenance_2026-12-02/manifest.csv': [8, 0, 0], 'reference_captures/koay_overlap_2026-12-02/manifest.csv': [10, 0, 0], 'reference_sources/figure_supplement_followup_2026-12-01/local_source_reviews.json': [3, 0, 0], 'reference_sources/heffner_wayback_2005/exact_url_archive_queries.json': [0, 0, 3], 'text_snapshot_audit_ledger.csv': [202, 107, 0], 'text_snapshot_output_diff.csv': [42, 38, 0]}}}

HEX = re.compile(r'^[0-9a-f]{64}$')
PATHLIKE = re.compile(r'(/|\.[A-Za-z0-9]{1,5}$)')


def sha256_file(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(1 << 20), b''):
            h.update(chunk)
    return h.hexdigest()


def resolve(root, rel):
    """File below root for a repo-relative path (also tries NFC/NFD spellings); None if absent."""
    for form in (rel, unicodedata.normalize('NFC', rel), unicodedata.normalize('NFD', rel)):
        p = os.path.join(root, form)
        if os.path.isfile(p):
            return p
    return None


def path_cells(value, root):
    whole = value.strip()
    if whole and resolve(root, whole):
        return [whole]
    out = []
    for part in re.split(r'[;|]', value):
        part = part.strip()
        if not part or HEX.match(part) or part.startswith(('http://', 'https://', 'sha256:')):
            continue
        if ' ' in part and '/' not in part:
            continue
        if PATHLIKE.search(part):
            out.append(part)
    return out


def records(path):
    """Yield (record number, [(column or key, text), ...]) for each CSV row / JSON object."""
    raw = Path(path).read_bytes()
    if str(path).endswith('.csv'):
        rows = list(csv.reader(io.StringIO(raw.decode('utf-8-sig'), newline='')))
        head = rows[0] if rows else []
        for n, row in enumerate(rows[1:], 2):
            yield n, [(head[i] if i < len(head) else str(i), c) for i, c in enumerate(row)]
    else:
        counter = [0]

        def walk(x):
            if isinstance(x, dict):
                counter[0] += 1
                leaf = [(k, str(v)) for k, v in x.items() if isinstance(v, (str, int, float)) and not isinstance(v, bool)]
                yield counter[0], leaf
                for v in x.values():
                    yield from walk(v)
            elif isinstance(x, list):
                for v in x:
                    yield from walk(v)
        yield from walk(json.loads(raw.decode('utf-8-sig')))


def scan(root, folder):
    base = os.path.join(root, folder)
    files = []
    for dp, dn, fn in os.walk(base):
        dn.sort()
        for name in sorted(fn):
            if name.endswith(('.csv', '.json')):
                files.append(os.path.relpath(os.path.join(dp, name), base).replace(os.sep, '/'))
    rows, cache = [], {}
    for rel in sorted(files, key=lambda s: unicodedata.normalize('NFC', s)):
        for n, rec in records(os.path.join(base, rel)):
            for col, value in rec:
                if not HEX.match(value):
                    continue
                cands = [(k, p) for k, v in rec for p in path_cells(v, root)]
                resolved = []
                for k, p in cands:
                    fp = resolve(root, p)
                    if fp:
                        if fp not in cache:
                            cache[fp] = sha256_file(fp)
                        resolved.append((k, p, cache[fp]))
                hit = next(((k, p, h) for k, p, h in resolved if h == value), None)
                if hit:
                    status, k, p, actual = 'match', hit[0], hit[1], hit[2]
                elif resolved:
                    status, (k, p, actual) = 'stale', resolved[0]
                else:
                    status, k, p, actual = 'unresolvable', (cands[0][0] if cands else ''), (cands[0][1] if cands else ''), ''
                rows.append({'recorder': unicodedata.normalize('NFC', rel), 'record': n, 'hash_column': col, 'sha256': value,
                             'path_column': k, 'path': p, 'status': status, 'actual_sha256': actual})
    return rows


def summarise(rows):
    per = defaultdict(lambda: [0, 0, 0])
    idx = {'match': 0, 'stale': 1, 'unresolvable': 2}
    for r in rows:
        per[r['recorder']][idx[r['status']]] += 1
    tot = [sum(v[i] for v in per.values()) for i in range(3)]
    return (len(rows), *tot), {k: tuple(v) for k, v in sorted(per.items())}


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--root', help='repository root (default: the parent of this script\'s folder)')
    ap.add_argument('--folder', help='records folder below the root (default: %s, else %s)' % (NEW_FOLDER, OLD_FOLDER))
    ap.add_argument('--out', help='CSV report path (default: a file in the temp folder; inside the repository only with --write-report)')
    ap.add_argument('--write-report', action='store_true', help='allow writing the report inside the repository (default _checks/%s)' % REPORT_NAME)
    ap.add_argument('--no-baseline', action='store_true', help='print the counts only; do not compare with the baseline')
    a = ap.parse_args(argv)
    root = os.path.realpath(a.root) if a.root else str(Path(__file__).resolve().parents[1])
    folder = a.folder
    if not folder:
        folder = NEW_FOLDER if os.path.isdir(os.path.join(root, NEW_FOLDER)) else OLD_FOLDER
    folder = folder.strip('/')
    if not os.path.isdir(os.path.join(root, folder)):
        print('FAIL no records folder %s below %s' % (folder, root))
        return 2
    if a.out:
        out = os.path.realpath(a.out)
    elif a.write_report:
        out = os.path.join(root, '_checks', REPORT_NAME)
    else:
        out = os.path.join(tempfile.gettempdir(), REPORT_NAME)
    if (out + os.sep).startswith(root + os.sep) and not a.write_report:
        print('FAIL refusing to write %s inside the repository without --write-report' % out)
        return 2
    rows = scan(root, folder)
    total, per = summarise(rows)
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()) if rows else ['recorder'])
        w.writeheader()
        w.writerows(rows)
    print('records folder: %s   tuples %d = match %d + stale %d + unresolvable %d   (%d recorder files)' % (folder, *total, len(per)))
    print('report: %s' % out)
    if a.no_baseline:
        return 0
    base = BASELINES.get(folder if folder in BASELINES else (OLD_FOLDER if folder.startswith(OLD_FOLDER) else NEW_FOLDER))
    ok = True
    if tuple(base['total']) == total:
        print('PASS totals equal the baseline: tuples %d, match %d, stale %d, unresolvable %d' % total)
    else:
        ok = False
        print('FAIL totals %s differ from the baseline %s (tuples, match, stale, unresolvable)' % (total, tuple(base['total'])))
    bf = {k: tuple(v) for k, v in base['files'].items()}
    diffs = [(k, bf.get(k), per.get(k)) for k in sorted(set(bf) | set(per)) if bf.get(k) != per.get(k)]
    if not diffs:
        print('PASS per-file table equal to the baseline (%d recorder files)' % len(per))
    else:
        ok = False
        for k, b, c in diffs:
            print('FAIL %s: baseline %s, now %s (match, stale, unresolvable)' % (k, b, c))
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
