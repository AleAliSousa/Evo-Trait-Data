# Nowak_1999_Chiroptera_snapshot.R
#
# Snapshot for item Nowak_1999_Chiroptera: the CHIROPTERA
# order text of Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press (vol. 1, printed pp. 260-488),
# assembled from the 192 per-genus frozen snapshots, each genus's sections
# kept intact under its own locators.
# ASSEMBLY (per-order filing, FILING_PLAN.md SS2 steps 3-4): this item is
# assembled from the verified per-genus builds, which stay on disk as the
# audit layer. It does not re-extract from the book: the per-genus readers
# remain the extraction record, and this script concatenates their outputs
# in the book's printed order and re-checks them at order level.
#
# Printed order: the 192 genus builds in the order their accounts stand
# in the book (vol. 1, printed pp. 260-488), by heading page from the
# builds' own README and transcription layout records. Many genera
# share a heading page with the next genus; every such tie was resolved
# from an explicit before/after layout record in one of the two builds
# (e.g. Pteralopex before Styloctenium before Dobsonia, p. 273;
# Penthetor before Haplonycteris, p. 292; Philetor before
# Hesperoptenus, p. 433; Platymops before Molossops, p. 474). The
# full tie list is recorded in the revision staging notes.
#
# Assembly normalisations (values, qualifiers and citations untouched):
# all 192 builds stand in the standard 11-column layout, so no by-name
# projection fires. DECIDED standardisation (FILING_PLAN.md SS6.3):
# GroupSize -> SocialGroupSize during concatenation -- 198 rows in 95
# genera counted from the builds (Myotis 14, Tadarida 10, Chalinolobus
# 5, Eptesicus 5, Hipposideros 5, Pteropus 5, Emballonura 4, Furipterus
# 4, Glauconycteris 4, Taphozous 4, 3 each in 11 further genera, 2 each
# in 31 and 1 each in 43); the per-genus audit builds keep their
# as-built form. (The original filing's headline said 43 rows in 19
# genera; its own per-genus list sums to 44, and the filed genera's
# builds carry 44 -- the revision counts from the builds throughout.)
# No tally adjustment arises in this order: the 36 filed builds
# reconcile exactly with the Dec 12, 2026 tally (345 rows), and the
# 156 builds folded in on 2026-12-17 add 1,304 rows (1,649 rows).
# REVISION (2026-12-17): the order's remaining 156 genus builds
# -- the 154 Wave A genera of the Dec 17, 2026 gap audit plus
# Hipposideros and Rhinonycteris -- were folded in by this
# re-assembly, each at its printed place. The item now covers
# 192 genera and 1,649 rows. The original filing of this item
# (36 genera, 345 rows) is PR #15 (2026-12-16); correction
# PR #16 touched register text only. This revision supersedes
# the Dec 17, 2026 two-genus staging that folded in
# Rhinonycteris alone (37 genera, 355 rows).
# All 192 builds carry the standard (section, locator,
# section_text) snapshot layout.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Chiroptera")

genera  <- c("Eidolon", "Rousettus", "Boneia", "Myonycteris", "Pteropus", "Acerodon", "Neopteryx", "Pteralopex", "Styloctenium", "Dobsonia", "Aproteles", "Harpyionycteris", "Plerotes", "Hypsignathus", "Epomops", "Epomophorus", "Micropteropus", "Nanonycteris", "Scotonycteris", "Casinycteris", "Cynopterus", "Megaerops", "Ptenochirus", "Dyacopterus", "Chironax", "Thoopterus", "Sphaerias", "Balionycteris", "Aethalops", "Penthetor", "Haplonycteris", "Otopteropus", "Alionycteris", "Latidens", "Nyctimene", "Paranyctimene", "Eonycteris", "Megaloglossus", "Macroglossus", "Syconycteris", "Melonycteris", "Notopteris", "Rhinopoma", "Taphozous", "Saccolaimus", "Mosia", "Emballonura", "Coleura", "Rhynchonycteris", "Centronycteris", "Balantiopteryx", "Saccopteryx", "Cormura", "Peropteryx", "Cyttarops", "Diclidurus", "Craseonycteris", "Nycteris", "Macroderma", "Cardioderma", "Megaderma", "Lavia", "Rhinolophus", "Hipposideros", "Asellia", "Anthops", "Aselliscus", "Rhinonycteris", "Triaenops", "Cloeotis", "Coelops", "Paracoelops", "Pteronotus", "Mormoops", "Noctilio", "Desmodus", "Diaemus", "Diphylla", "Macrotus", "Micronycteris", "Vampyrum", "Trachops", "Chrotopterus", "Phylloderma", "Phyllostomus", "Tonatia", "Mimon", "Lonchorhina", "Macrophyllum", "Glossophaga", "Monophyllus", "Leptonycteris", "Lonchophylla", "Lionycteris", "Anoura", "Scleronycteris", "Lichonycteris", "Hylonycteris", "Choeroniscus", "Choeronycteris", "Musonycteris", "Platalina", "Brachyphylla", "Erophylla", "Phyllonycteris", "Carollia", "Rhinophylla", "Sturnira", "Uroderma", "Platyrrhinus", "Vampyrodes", "Vampyressa", "Mesophylla", "Chiroderma", "Ectophylla", "Enchisthenes", "Dermanura", "Koopmania", "Artibeus", "Ardops", "Phyllops", "Ariteus", "Stenoderma", "Pygoderma", "Ametrida", "Sphaeronycteris", "Centurio", "Mystacina", "Natalus", "Furipterus", "Amorphochilus", "Thyroptera", "Myzopoda", "Cistugo", "Myotis", "Lasionycteris", "Eudiscopus", "Pipistrellus", "Scotozous", "Nyctalus", "Glischropus", "Laephotis", "Philetor", "Hesperoptenus", "Chalinolobus", "Glauconycteris", "Nycticeius", "Nycticeinops", "Scoteanax", "Scotorepens", "Scotoecus", "Eptesicus", "Ia", "Vespertilio", "Histiotus", "Tylonycteris", "Mimetillus", "Rhogeessa", "Scotomanes", "Scotophilus", "Lasiurus", "Otonycteris", "Barbastella", "Plecotus", "Corynorhinus", "Idionycteris", "Euderma", "Antrozous", "Bauerus", "Miniopterus", "Murina", "Harpiocephalus", "Kerivoula", "Nyctophilus", "Pharotis", "Tomopeas", "Mormopterus", "Sauromys", "Platymops", "Molossops", "Neoplatymops", "Cabreramops", "Myopterus", "Tadarida", "Chaerephon", "Mops", "Otomops", "Nyctinomops", "Eumops", "Promops", "Molossus", "Cheiromeles")
folders <- c("eidolon", "rousettus", "boneia", "myonycteris", "pteropus", "acerodon", "neopteryx", "pteralopex", "styloctenium", "dobsonia", "aproteles", "harpyionycteris", "plerotes", "hypsignathus", "epomops", "epomophorus", "micropteropus", "nanonycteris", "scotonycteris", "casinycteris", "cynopterus", "megaerops", "ptenochirus", "dyacopterus", "chironax", "thoopterus", "sphaerias", "balionycteris", "aethalops", "penthetor", "haplonycteris", "otopteropus", "alionycteris", "latidens", "nyctimene", "paranyctimene", "eonycteris", "megaloglossus", "macroglossus", "syconycteris", "melonycteris", "notopteris", "rhinopoma", "taphozous", "saccolaimus", "mosia", "emballonura", "coleura", "rhynchonycteris", "centronycteris", "balantiopteryx", "saccopteryx", "cormura", "peropteryx", "cyttarops", "diclidurus", "craseonycteris", "nycteris", "macroderma", "cardioderma", "megaderma", "lavia", "rhinolophus", "hipposideros", "asellia", "anthops", "aselliscus", "rhinonycteris", "triaenops", "cloeotis", "coelops", "paracoelops", "pteronotus", "mormoops", "noctilio", "desmodus", "diaemus", "diphylla", "macrotus", "micronycteris", "vampyrum", "trachops", "chrotopterus", "phylloderma", "phyllostomus", "tonatia", "mimon", "lonchorhina", "macrophyllum", "glossophaga", "monophyllus", "leptonycteris", "lonchophylla", "lionycteris", "anoura", "scleronycteris", "lichonycteris", "hylonycteris", "choeroniscus", "choeronycteris", "musonycteris", "platalina", "brachyphylla", "erophylla", "phyllonycteris", "carollia", "rhinophylla", "sturnira", "uroderma", "platyrrhinus", "vampyrodes", "vampyressa", "mesophylla", "chiroderma", "ectophylla", "enchisthenes", "dermanura", "koopmania", "artibeus", "ardops", "phyllops", "ariteus", "stenoderma", "pygoderma", "ametrida", "sphaeronycteris", "centurio", "mystacina", "natalus", "furipterus", "amorphochilus", "thyroptera", "myzopoda", "cistugo", "myotis", "lasionycteris", "eudiscopus", "pipistrellus", "scotozous", "nyctalus", "glischropus", "laephotis", "philetor", "hesperoptenus", "chalinolobus", "glauconycteris", "nycticeius", "nycticeinops", "scoteanax", "scotorepens", "scotoecus", "eptesicus", "ia", "vespertilio", "histiotus", "tylonycteris", "mimetillus", "rhogeessa", "scotomanes", "scotophilus", "lasiurus", "otonycteris", "barbastella", "plecotus", "corynorhinus", "idionycteris", "euderma", "antrozous", "bauerus", "miniopterus", "murina", "harpiocephalus", "kerivoula", "nyctophilus", "pharotis", "tomopeas", "mormopterus", "sauromys", "platymops", "molossops", "neoplatymops", "cabreramops", "myopterus", "tadarida", "chaerephon", "mops", "otomops", "nyctinomops", "eumops", "promops", "molossus", "cheiromeles")

# Repo writing convention: LF endings, character fields quoted, numeric
# fields and NA unquoted, UTF-8 BOM.
.fmt <- function(df, numeric_cols = character(0)) {
  esc <- function(x) paste0("\"", gsub("\"", "\"\"", x), "\"")
  num <- grepl("^-?[0-9]+(\\.[0-9]+)?$", df[[1]]) # placeholder, replaced per column below
  lines <- paste(vapply(names(df), function(n) paste0("\"", n, "\""), character(1)), collapse = ",")
  body <- character(0)
  for (i in seq_len(nrow(df))) {
    cells <- character(ncol(df))
    for (j in seq_along(df)) {
      v <- df[[j]][i]
      if (names(df)[j] %in% numeric_cols && (grepl("^-?[0-9]+(\\.[0-9]+)?$", v) || identical(v, "NA"))) cells[j] <- v else cells[j] <- esc(v)
    }
    body <- c(body, paste(cells, collapse = ","))
  }
  paste(c(lines, body), collapse = "\n")
}
.write_bom <- function(text, path) {
  con <- file(path, open = "wb")
  writeBin(as.raw(c(0xEF, 0xBB, 0xBF)), con)
  writeBin(charToRaw(enc2utf8(paste0(text, "\n"))), con)
  close(con)
}
.read_txt_csv <- function(path) {
  read.csv(path, colClasses = "character", na.strings = character(0),
           fileEncoding = "UTF-8-BOM", check.names = FALSE, quote = "\"")
}

parts <- vector("list", length(genera))
for (k in seq_along(genera)) {
  p <- file.path(genus_dir(folders[k]), paste0("Nowak_1999_", genera[k], "_snapshot.csv"))
  d <- .read_txt_csv(p)
  if (!"locator" %in% names(d)) d$locator <- if ("source_locator" %in% names(d)) d$source_locator else ""
  if (!"section_text" %in% names(d)) d$section_text <- d$text
  parts[[k]] <- d[, c("section", "locator", "section_text")]
}
snap <- do.call(rbind, parts)
rownames(snap) <- NULL
out <- file.path(item_dir, "Nowak_1999_Chiroptera_snapshot.csv")
if (file.exists(out)) {
  old <- .read_txt_csv(out)
  if (identical(old$section, snap$section) && identical(old$locator, snap$locator) &&
      identical(old$section_text, snap$section_text)) {
    cat("Nowak_1999_Chiroptera_snapshot.csv unchanged (", nrow(snap), " sections)\n", sep = "")
  } else {
    .write_bom(.fmt(snap), out)
    cat("Nowak_1999_Chiroptera_snapshot.csv REWRITTEN (", nrow(snap), " sections) - differs from frozen copy\n", sep = "")
  }
} else {
  .write_bom(.fmt(snap), out)
  cat("Nowak_1999_Chiroptera_snapshot.csv written (", nrow(snap), " sections)\n", sep = "")
}
