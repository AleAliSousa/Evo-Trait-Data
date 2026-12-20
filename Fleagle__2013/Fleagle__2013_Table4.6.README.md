# Fleagle__2013_Table4.6

**Source.** Fleagle, J. G. (2013). Primate adaptation and evolution (3rd ed.). Academic Press.
Chapter 4, **Table 4.6** — Recently Extinct Malagasy Lemurs (printed p. 74).

**Contents.** 16 species rows of **recently extinct (subfossil) Malagasy lemurs**:
intermembral index and a single unsexed body-mass **estimate** (grams) per taxon,
grouped under family/subfamily headers. This table's schema differs from the
other Fleagle tables (no common names, no sex split) and its analysis CSV
follows that shape. Extinct taxa and groups are marked "(!)" in the book; the
marker is preserved in the as-printed columns. All values are **secondary**
(registry data role: secondary). These are extinct taxa with estimated masses —
weigh that before merging them with extant-species data.

**Files.**
- `Fleagle__2013_Table4.6_snapshot.csv` — frozen transcription of the printed table
  (transcribed from a rendered page image; the PDF text layer was never used
  for values).
- `Fleagle__2013_Table4.6.R` — reader: snapshot → analysis CSV + public TSV.
- `Fleagle__2013_Table4.6.csv` — analysis output.
- Public TSV: `__Public/comparative-data/ISBN%3A9780123786326_Table4.6.tsv`.

**Registration.** The item registry (AddON table) (new lines go in the AddON register).

**Original file.** The publisher's chapter PDF is held in the private
Evo-Trait-Data-sources repository under `Fleagle__2013/`
(ScienceDirect copy, owner's own download).

**Printed anomalies.** Masses print with thousands commas in some rows only
(10,000; 12,800; 14,000) and without in others (85000; 74000) — preserved in
`BodyMass_as_printed`. Three epithets are printed with spellings that differ
from the accepted ones: *Pachylemur julliyi* (accepted *jullyi*), *Megaladapis
granddieri* (accepted *grandidieri*), *Archaeoindris fontoynonti* (accepted
*fontoynontii*); the analysis column uses the accepted spellings and Notes
flag each case.
