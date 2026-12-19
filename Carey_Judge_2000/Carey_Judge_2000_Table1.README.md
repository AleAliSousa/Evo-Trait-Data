# Carey_Judge_2000_Table1

Carey, J. R., & Judge, D. S. (2000). *Longevity records: Life spans of mammals,
birds, amphibians, reptiles, and fish*. Odense University Press. (Monographs on
Population Aging, 8). ISBN 8778385393.

Table 1, "Record Life Spans of Mammals": one printed row per published record
life span, with the record's origin (Wild / Capt., in years), the sex of the
record animal where the source distinguished it (M/F), and the numbered
references behind each record.

## Source

The book's complete online edition at the Max Planck Institute for
Demographic Research (https://www.demogr.mpg.de/books/odense/6/), downloaded
2026-12-19. The edition is HTML only — no PDF exists there. The mammal table
is its file `0203.htm`; the numbered reference list is `0204.htm`; the text
pages (0101–0105, 0201–0204, 0301–0304, 0401–0404, 0501–0504), the front
matter (titlepage.htm, toc.htm, preface.htm, authors.htm), the index pages
(index.htm, index1.htm, index2.htm), the script (lr.js) and the images
(figure1.jpg, odense8.jpg) complete the capture. This is a database-style release of the book's tables,
so the item keeps the source's field names and record structure as printed.

The edition's contents page prints "ISBN 87-7838-479-6" in one line; the
title page (titlepage.htm) gives ISBN 87-7838-539-3, which is the book's ISBN and
the one this item is registered under.

## Snapshot — the sources lodge

The captured HTML is a publisher-origin **web capture**: under the
repository's rules it belongs in the private repository
`Evo-Trait-Data-sources`, and no copy of it is held in this repository. The
lodge was made on 2026-12-19 (sources commit `3f5b8d1`):

- The captured files are held in `Evo-Trait-Data-sources` under
  `Carey_Judge_2000/html/`: the full capture — 31 files: the front matter
  (`titlepage.htm`, `toc.htm`, `preface.htm`, `authors.htm`); the numbered
  pages `0101.htm`–`0105.htm`, `0201.htm`–`0204.htm`, `0301.htm`–`0304.htm`,
  `0401.htm`–`0404.htm` and `0501.htm`–`0504.htm`; the index pages
  (`index.htm`, `index1.htm`, `index2.htm`); the script `lr.js`; and the
  images `figure1.jpg` and `odense8.jpg` — of which the build reads two:
  `html/0203.htm` (the
  table) and `html/0204.htm` (the references). The capture is the one
  downloaded 2026-12-19 and described in the acquisition note
  (`SOURCE.md`, held with the registry-scope working papers); `0203.htm`
  SHA-256 `71d01ac8eccf48085d7e3fdf2d091c41284f9baacb6dd5df67713593d2aa6b3c`,
  `0204.htm` SHA-256 `a5b56f2f9526328a1c79c80a484c9cf6bdbb269834001c95337133ab31334214`.
  Note `0203.htm` is Windows-1252 encoded (typographic quotes); the scripts
  read it through a windows-1252 connection and write UTF-8.

The snapshot and build runs were completed and validated on 2026-12-19
against a byte-identical local working copy of that capture (same files, by
SHA-256): 1,519 data rows, a references table of 336 rows, audit PASS and
validate all PASS. Where the private repository is not mounted, both scripts
stop with the sanctioned message and write nothing:

```
Error: PRIVATE SOURCE NOT MOUNTED: Carey_Judge_2000/html/0203.htm
  The private repository Evo-Trait-Data-sources is not reachable ...
```

- `Carey_Judge_2000_Table1_snapshot.R` reads `html/0203.htm` through
  `evom1_source_file()` and freezes `Carey_Judge_2000_Table1_snapshot.csv`:
  the printed table 1:1 under its printed column names — 1,562 table rows =
  1 header + 21 order-heading rows + 21 blank separator rows + 1,519 data
  rows. (In the HTML the headings and separators are single cells spanning
  the table; in the snapshot the heading text stands in the Order/Family
  column.) The script refuses to overwrite a snapshot that differs.
- `Carey_Judge_2000_Table1.R` then builds the analysis CSV, the public TSV
  (`ISBN%3A8778385393_Table1.tsv`, the `Item encoded` taken from this item's
  registry record through `_helpers/item_registry.R`) and
  `reference_tables/Carey_Judge_2000_Table1_references.csv` from
  `html/0204.htm`. The registry record carries
  `Not applicable: tabulated and digital already` for the human visual
  check: there is no transcription to inspect, the extraction being scripted
  end to end.

## Build state and verification (2026-12-19)

The item is **registered, scripted and built**. The capture was lodged in
`Evo-Trait-Data-sources` on 2026-12-19 under `Carey_Judge_2000/html/`
(sources commit `3f5b8d1`), and the snapshot and build runs were completed
and validated on 2026-12-19 against a byte-identical local working copy of
that capture (same files, by SHA-256): 1,519 data rows, a references table
of 336 rows, audit PASS and validate all PASS. The reader who prepared the
item is the build session of 2026-12-19 (AI assistant, base R 4.3.3). The
counts the build produced:

- 1,519 data rows; 928 distinct printed name strings (86 genus-level `spp.`
  strings; 46 rows carry a printed `(= ...)` synonym annotation).
- Wild values on 681 rows, Capt. on 942 (1,623 value cells; every row has at
  least one). M/F: `x` 1,243, `f` 154, `m` 112, blank 10. 290 records carry
  the `(+)` still-alive marker.
- References: the list runs [1]–[336] (336 entries); the table cites 333
  distinct keys, all resolving; the uncited entries are [53], [302] and
  [315] (noted in the references table). (The page's JavaScript holds a
  stray `[0]`; it is not an entry, and the table cites no `[0]`.)

One discrepancy is recorded, not resolved: the acquisition note for the
capture gives 1,477 data rows and 896 distinct names. Neither figure can be
reproduced from the files — the table's own census is 1,519 data rows and
the build counts 928 distinct name strings — so the note's figures are not
used anywhere in the item.

## Trait mapping

The Wild and Capt. columns are record (maximum) life spans in years: the
database's maximum-longevity variable (Structure = Longevity, Measure =
Time.yrs, Stat = max; compare AnAge's `Maximum_longevity_yrs` and Weigl
2005), carried as two columns by the record's origin —
`Wild_max_longevity_yrs` and `Capt_max_longevity_yrs` — and never merged
into a single number. The M/F column stands as its own column
(`Sex_of_record_holder`): it does not say which of the two values it belongs
to where both are printed. The `(+)` marker is split out of the common name
into `still_alive_at_publication` (1 = the animal was still alive when the
book closed, so the printed span is a lower bound). Definitions:
`reference_tables/Carey_Judge_2000_Table1_definitions.csv`.

## Notes

- The printed order headings stand as printed, including `Hyraccoidea`
  [sic] and `Xenarthra (= Edentata)`. Families are printed in the first
  column on the first row of each family and carried down (123 families);
  every data row resolves to an order and a family.
- Data role is **secondary**: the book compiles record life spans from 336
  numbered sources, tabulated in the references table. This compilation is
  itself a cited source of held items — PanTHERIA's longevity values and
  AnAge entries rest on it in part.
- Outstanding: only the owner's registry build. The sources lodge, the
  snapshot run and the item run are all done (2026-12-19; see above).
  Nothing else is missing: record, definitions and both scripts are in
  place.
