# Evo Trait: vocal repertoire size (ManyPrimates 2022) -> vocal_repertoire_manyprimates.xlsx
# Number of vocalization types per primate species (col
# "vocal_repertoire (# vocalization types)"), one row per species with a value.
# Per-species primary reference preserved in the _Source column.
library(readxl); library(writexl)
.evom1_repo <- local({                       # step 44: root of THIS checkout = EVOM1_REPO, else the nearest folder above the script
  d <- Sys.getenv("EVOM1_REPO", "")   # that holds _PUBLIC_ROOT.md; never a fixed path, and no silent fallback
  if (nzchar(d)) d <- path.expand(d) else {
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  }
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md")))
    stop("Cannot locate the Evo-Trait-Data checkout (no _PUBLIC_ROOT.md at or above the script, or at EVOM1_REPO). ",
         "Run the script from inside the repository or set EVOM1_REPO.", call. = FALSE)
  normalizePath(d)
})
setwd(.evom1_repo)
folder_path <- "./____EvoTrait_Table/"

# species resolver (single source of truth = _keys)
key <- read.csv("_keys/Stephan/species_key.csv", stringsAsFactors = FALSE)
ref <- read.csv("_keys/species_reference.csv",   stringsAsFactors = FALSE)$accepted_name
km  <- setNames(key$accepted_name, tolower(trimws(key$variant_name)))
clean_sp <- function(x) trimws(gsub("\\s+", " ", gsub("_", " ", gsub("\\*", "", x))))
resolve <- function(x) { c <- clean_sp(x)
  h <- match(tolower(c), tolower(ref)); if (!is.na(h)) return(ref[h])
  a <- km[tolower(c)]; if (!is.na(a)) return(unname(a)); c }

# registry Item encoded for this row is path-like; use the DOI-coded TSV name.
item_encoded <- "10.26451%2Fabc.09.04.06.2022_speciespredictors"
d <- read.table(paste0("./__Public/comparative-data/", item_encoded, ".tsv"),
                header = TRUE, sep = "\t", stringsAsFactors = FALSE, check.names = FALSE)

d <- d[!is.na(d$vocal_repertoire_types) & nzchar(trimws(d$vocal_repertoire_types)), ]

out <- data.frame(
  species_sci                    = vapply(d$Species, resolve, character(1)),
  Species                        = trimws(d$Species),
  vocal_repertoire_types         = d$vocal_repertoire_types,
  vocal_repertoire_types_Source  = d$vocal_repertoire_source,
  stringsAsFactors = FALSE, check.names = FALSE
)
write_xlsx(out, paste0(folder_path, "vocal_repertoire_manyprimates.xlsx"))
cat("vocal_repertoire_manyprimates.xlsx:", nrow(out), "rows\n")
