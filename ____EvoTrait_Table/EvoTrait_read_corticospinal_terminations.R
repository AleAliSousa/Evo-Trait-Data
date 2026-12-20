# Evo Trait: corticospinal / corticomotoneuronal termination extent (Bortoff & Strick 1993)
#   -> corticospinal_terminations.xlsx
# PRIMARY: the authors' own WGA-HRP anterograde tract tracing from M1 in two New-World
# primates. Only the ordinal 0-2 grade is curatorial:
#   0 absent/virtually absent from ventral horn or lamina IX
#   1 sparse or highly restricted   2 dense and extensive
# CM_monosynaptic is carried but is all-NA by design - the paper is explicit (Discussion
# pp. 5110-5111) that light microscopy settles neither presence nor absence. The authors'
# softer reading stays in CM_connection_inference (likely / against), so an inference is
# never promoted to a fact. Consumed by __merging_behaviour as measure class motor_pathway,
# team Bortoff_Strick. Heffner & Masterton's dexterity scale is a SEPARATE behaviour
# variable and is never used as a substitute for this anatomical grade.
#
# SPECIES NAMES - deliberately NOT re-resolved here. Unlike the sibling readers this one
# carries `species_sci` straight through from the public TSV, because the printed name
# "Cebus apella" is PAPER-SCOPED: species_key.csv holds three different decisions for that
# same variant (MacLeod2003 -> Cebus apella, Reader2011 and Bortoff1993 -> Sapajus apella).
# A flat, unscoped `setNames(key$accepted_name, key$variant_name)` lookup takes the first
# match and would silently return MacLeod's Cebus apella, breaking the join with the merge.
# The token-scoped resolution happens once, in Bortoff_Strick_1993_Table1.R; the check below
# just asserts that the TSV still agrees with the Bortoff1993 key rows.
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
item_name   <- "Bortoff_Strick_1993_Table1"
TOKEN       <- "Bortoff_Strick_1993"

if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(".", "_helpers", "item_registry.R")))) source(file.path(".", "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
d <- read.table(paste0("./__Public/comparative-data/", item_encoded, ".tsv"),
                header = TRUE, sep = "\t", stringsAsFactors = FALSE, check.names = FALSE)

# paper-scoped guard: the TSV's species_sci must equal the Bortoff1993 key decision
key <- read.csv("_keys/Stephan/species_key.csv", stringsAsFactors = FALSE)
key <- key[trimws(key$source_publication) == TOKEN, ]
km  <- setNames(key$accepted_name, tolower(trimws(key$variant_name)))
expected <- unname(km[tolower(trimws(d$Species_printed))])
if (any(is.na(expected)) || !all(expected == d$species_sci))
  stop("species_sci in the TSV disagrees with the ", TOKEN,
       " rows of species_key.csv - re-run Bortoff_Strick_1993_Table1.R")

out <- data.frame(
  species_sci             = d$species_sci,
  Species                 = d$species_sci,
  Species_printed         = trimws(d$Species_printed),
  CST_termination_grade   = d$CST_termination_grade,
  CM_monosynaptic         = d$CM_monosynaptic,
  CM_connection_inference = d$CM_connection_inference,
  Source                  = d$Source,
  DOI                     = d$DOI,
  Source_location         = d$Source_location,
  stringsAsFactors = FALSE, check.names = FALSE
)
stopifnot(all(out$CST_termination_grade %in% 0:2))
write_xlsx(out, paste0(folder_path, "corticospinal_terminations.xlsx"))
cat("corticospinal_terminations.xlsx:", nrow(out), "rows; grades",
    paste(sort(unique(out$CST_termination_grade)), collapse = ", "), "\n")
