# Nowak_1999_Chiroptera.R
#
# Reader for item Nowak_1999_Chiroptera (Nowak 1999,
# CHIROPTERA, vol. 1, printed pp. 260-488; 192 genera, 1,649 rows expected).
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
# Table checks are in-memory only (programme rule): they print their
# results and stop the run on a hard mismatch; nothing is written but
# the built item CSV.

.args <- commandArgs(trailingOnly = FALSE)
.file <- sub("^--file=", "", .args[grepl("^--file=", .args)])
item_dir <- if (length(.file) == 1L) dirname(normalizePath(.file)) else getwd()
build_root <- normalizePath(file.path(item_dir, "..", "..", ".."))
genus_dir <- function(folder) file.path(build_root, folder, "root", "Nowak__1999", "Chiroptera")

genera   <- c("Eidolon", "Rousettus", "Boneia", "Myonycteris", "Pteropus", "Acerodon", "Neopteryx", "Pteralopex", "Styloctenium", "Dobsonia", "Aproteles", "Harpyionycteris", "Plerotes", "Hypsignathus", "Epomops", "Epomophorus", "Micropteropus", "Nanonycteris", "Scotonycteris", "Casinycteris", "Cynopterus", "Megaerops", "Ptenochirus", "Dyacopterus", "Chironax", "Thoopterus", "Sphaerias", "Balionycteris", "Aethalops", "Penthetor", "Haplonycteris", "Otopteropus", "Alionycteris", "Latidens", "Nyctimene", "Paranyctimene", "Eonycteris", "Megaloglossus", "Macroglossus", "Syconycteris", "Melonycteris", "Notopteris", "Rhinopoma", "Taphozous", "Saccolaimus", "Mosia", "Emballonura", "Coleura", "Rhynchonycteris", "Centronycteris", "Balantiopteryx", "Saccopteryx", "Cormura", "Peropteryx", "Cyttarops", "Diclidurus", "Craseonycteris", "Nycteris", "Macroderma", "Cardioderma", "Megaderma", "Lavia", "Rhinolophus", "Hipposideros", "Asellia", "Anthops", "Aselliscus", "Rhinonycteris", "Triaenops", "Cloeotis", "Coelops", "Paracoelops", "Pteronotus", "Mormoops", "Noctilio", "Desmodus", "Diaemus", "Diphylla", "Macrotus", "Micronycteris", "Vampyrum", "Trachops", "Chrotopterus", "Phylloderma", "Phyllostomus", "Tonatia", "Mimon", "Lonchorhina", "Macrophyllum", "Glossophaga", "Monophyllus", "Leptonycteris", "Lonchophylla", "Lionycteris", "Anoura", "Scleronycteris", "Lichonycteris", "Hylonycteris", "Choeroniscus", "Choeronycteris", "Musonycteris", "Platalina", "Brachyphylla", "Erophylla", "Phyllonycteris", "Carollia", "Rhinophylla", "Sturnira", "Uroderma", "Platyrrhinus", "Vampyrodes", "Vampyressa", "Mesophylla", "Chiroderma", "Ectophylla", "Enchisthenes", "Dermanura", "Koopmania", "Artibeus", "Ardops", "Phyllops", "Ariteus", "Stenoderma", "Pygoderma", "Ametrida", "Sphaeronycteris", "Centurio", "Mystacina", "Natalus", "Furipterus", "Amorphochilus", "Thyroptera", "Myzopoda", "Cistugo", "Myotis", "Lasionycteris", "Eudiscopus", "Pipistrellus", "Scotozous", "Nyctalus", "Glischropus", "Laephotis", "Philetor", "Hesperoptenus", "Chalinolobus", "Glauconycteris", "Nycticeius", "Nycticeinops", "Scoteanax", "Scotorepens", "Scotoecus", "Eptesicus", "Ia", "Vespertilio", "Histiotus", "Tylonycteris", "Mimetillus", "Rhogeessa", "Scotomanes", "Scotophilus", "Lasiurus", "Otonycteris", "Barbastella", "Plecotus", "Corynorhinus", "Idionycteris", "Euderma", "Antrozous", "Bauerus", "Miniopterus", "Murina", "Harpiocephalus", "Kerivoula", "Nyctophilus", "Pharotis", "Tomopeas", "Mormopterus", "Sauromys", "Platymops", "Molossops", "Neoplatymops", "Cabreramops", "Myopterus", "Tadarida", "Chaerephon", "Mops", "Otomops", "Nyctinomops", "Eumops", "Promops", "Molossus", "Cheiromeles")
folders  <- c("eidolon", "rousettus", "boneia", "myonycteris", "pteropus", "acerodon", "neopteryx", "pteralopex", "styloctenium", "dobsonia", "aproteles", "harpyionycteris", "plerotes", "hypsignathus", "epomops", "epomophorus", "micropteropus", "nanonycteris", "scotonycteris", "casinycteris", "cynopterus", "megaerops", "ptenochirus", "dyacopterus", "chironax", "thoopterus", "sphaerias", "balionycteris", "aethalops", "penthetor", "haplonycteris", "otopteropus", "alionycteris", "latidens", "nyctimene", "paranyctimene", "eonycteris", "megaloglossus", "macroglossus", "syconycteris", "melonycteris", "notopteris", "rhinopoma", "taphozous", "saccolaimus", "mosia", "emballonura", "coleura", "rhynchonycteris", "centronycteris", "balantiopteryx", "saccopteryx", "cormura", "peropteryx", "cyttarops", "diclidurus", "craseonycteris", "nycteris", "macroderma", "cardioderma", "megaderma", "lavia", "rhinolophus", "hipposideros", "asellia", "anthops", "aselliscus", "rhinonycteris", "triaenops", "cloeotis", "coelops", "paracoelops", "pteronotus", "mormoops", "noctilio", "desmodus", "diaemus", "diphylla", "macrotus", "micronycteris", "vampyrum", "trachops", "chrotopterus", "phylloderma", "phyllostomus", "tonatia", "mimon", "lonchorhina", "macrophyllum", "glossophaga", "monophyllus", "leptonycteris", "lonchophylla", "lionycteris", "anoura", "scleronycteris", "lichonycteris", "hylonycteris", "choeroniscus", "choeronycteris", "musonycteris", "platalina", "brachyphylla", "erophylla", "phyllonycteris", "carollia", "rhinophylla", "sturnira", "uroderma", "platyrrhinus", "vampyrodes", "vampyressa", "mesophylla", "chiroderma", "ectophylla", "enchisthenes", "dermanura", "koopmania", "artibeus", "ardops", "phyllops", "ariteus", "stenoderma", "pygoderma", "ametrida", "sphaeronycteris", "centurio", "mystacina", "natalus", "furipterus", "amorphochilus", "thyroptera", "myzopoda", "cistugo", "myotis", "lasionycteris", "eudiscopus", "pipistrellus", "scotozous", "nyctalus", "glischropus", "laephotis", "philetor", "hesperoptenus", "chalinolobus", "glauconycteris", "nycticeius", "nycticeinops", "scoteanax", "scotorepens", "scotoecus", "eptesicus", "ia", "vespertilio", "histiotus", "tylonycteris", "mimetillus", "rhogeessa", "scotomanes", "scotophilus", "lasiurus", "otonycteris", "barbastella", "plecotus", "corynorhinus", "idionycteris", "euderma", "antrozous", "bauerus", "miniopterus", "murina", "harpiocephalus", "kerivoula", "nyctophilus", "pharotis", "tomopeas", "mormopterus", "sauromys", "platymops", "molossops", "neoplatymops", "cabreramops", "myopterus", "tadarida", "chaerephon", "mops", "otomops", "nyctinomops", "eumops", "promops", "molossus", "cheiromeles")
expected <- c(12L, 25L, 4L, 6L, 29L, 8L, 5L, 6L, 3L, 10L, 4L, 9L, 4L, 4L, 12L, 10L, 11L, 3L, 8L, 4L, 19L, 3L, 13L, 4L, 5L, 4L, 3L, 4L, 4L, 5L, 14L, 4L, 3L, 2L, 11L, 6L, 8L, 6L, 8L, 11L, 3L, 10L, 18L, 23L, 12L, 5L, 10L, 10L, 11L, 4L, 12L, 22L, 5L, 20L, 4L, 12L, 7L, 15L, 9L, 11L, 13L, 9L, 21L, 29L, 10L, 3L, 7L, 10L, 4L, 5L, 7L, 3L, 13L, 8L, 15L, 15L, 4L, 9L, 8L, 7L, 6L, 6L, 8L, 5L, 14L, 6L, 8L, 7L, 6L, 11L, 6L, 5L, 5L, 6L, 14L, 3L, 4L, 8L, 7L, 7L, 3L, 6L, 8L, 6L, 7L, 13L, 4L, 13L, 8L, 14L, 4L, 7L, 5L, 9L, 5L, 4L, 5L, 7L, 20L, 3L, 3L, 3L, 3L, 7L, 4L, 3L, 6L, 12L, 7L, 8L, 4L, 15L, 3L, 3L, 40L, 10L, 3L, 12L, 3L, 13L, 4L, 5L, 5L, 6L, 16L, 12L, 10L, 5L, 5L, 7L, 5L, 22L, 3L, 11L, 7L, 11L, 6L, 6L, 3L, 15L, 12L, 7L, 7L, 10L, 14L, 6L, 5L, 13L, 4L, 13L, 8L, 4L, 12L, 11L, 3L, 4L, 7L, 5L, 4L, 11L, 10L, 3L, 4L, 31L, 20L, 7L, 6L, 11L, 15L, 8L, 11L, 7L)
names(expected) <- genera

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

item_hdr <- c("species_as_printed", "scope", "variable", "value_as_printed", "value_low",
              "value_high", "unit", "qualifier", "source_page", "nowak_source", "data_role")
parts <- vector("list", length(genera))
for (k in seq_along(genera)) {
  p <- file.path(genus_dir(folders[k]), paste0("Nowak_1999_", genera[k], ".csv"))
  d <- .read_txt_csv(p)
  if ("taxonomic_scope" %in% names(d)) names(d)[names(d) == "taxonomic_scope"] <- "scope"
  if ("nowak_page" %in% names(d)) names(d)[names(d) == "nowak_page"] <- "source_page"
  if ("unit_as_printed" %in% names(d)) names(d)[names(d) == "unit_as_printed"] <- "unit"
  d <- d[, item_hdr]
  d$variable[d$variable == "GroupSize"] <- "SocialGroupSize"
  d$variable[d$variable == "GroupSize_max"] <- "SocialGroupSize_max"
  parts[[k]] <- d
}
counts <- vapply(parts, nrow, integer(1))
names(counts) <- genera

# --- in-memory table checks (order level) ---
cat("check 1: per-genus row counts vs the verified build counts\n")
bad <- genera[counts != expected]
if (length(bad)) stop("row-count mismatch in: ", paste(bad, collapse = ", "))
cat("  PASS - all 192 genera match; total ", sum(counts), " rows\n", sep = "")

item <- do.call(rbind, parts)
rownames(item) <- NULL

cat("check 2: population-form qualifier prefix on every row\n")
nfail <- sum(!startsWith(item$qualifier, "population form:"))
if (nfail) stop(nfail, " rows lack the population-form prefix")
cat("  PASS - all ", nrow(item), " rows carry the prefix\n", sep = "")

cat("check 3: cross-genus duplicate (species, variable, value, unit) tuples\n")
key <- paste(item$species_as_printed, item$variable, item$value_low, item$value_high, item$unit, sep = " | ")
genus_of_row <- rep(genera, counts)
sp <- split(genus_of_row, key)
bad <- names(sp)[vapply(sp, function(x) length(unique(x)) > 1, logical(1))]
if (length(bad)) stop("tuples duplicated across genera: ", paste(bad, collapse = "; "))
cat("  PASS - no tuple is duplicated across genera\n")

out <- file.path(item_dir, "Nowak_1999_Chiroptera.csv")
.write_bom(.fmt(item, numeric_cols = c("value_low", "value_high", "source_page")), out)
cat("built ", nrow(item), " rows -> ", out, "\n", sep = "")
