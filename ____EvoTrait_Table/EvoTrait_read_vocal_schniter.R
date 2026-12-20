# Evo Trait: vocal repertoire size (Schniter & Penaherrera-Aguirre 2026)
#        -> vocal_repertoire_schniter.xlsx
# Number of vocalization types per primate species. Two columns:
#   vocal_repertoire_size_MS2005  (original McComb & Semple 2005 values)
#   vocal_repertoire_size_updated (contemporary update; per-species reference)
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
## Registry Item name. Column F of the item registry now strips hyphens from the second
## author, so the name is PenaherreraAguirre (was "Schniter_Penaherrera-Aguirre_2026_data").
item_name   <- "Schniter_PenaherreraAguirre_2026_data"
MS_REF <- "McComb, K., & Semple, S. (2005). Coevolution of vocal communication and sociality in primates. Biology Letters, 1(4), 381-385."

# species resolver (single source of truth = _keys)
key <- read.csv("_keys/Stephan/species_key.csv", stringsAsFactors = FALSE)
ref <- read.csv("_keys/species_reference.csv",   stringsAsFactors = FALSE)$accepted_name
km  <- setNames(key$accepted_name, tolower(trimws(key$variant_name)))
clean_sp <- function(x) trimws(gsub("\\s+", " ", gsub("_", " ", gsub("\\*", "", x))))
resolve <- function(x) { c <- clean_sp(x)
  h <- match(tolower(c), tolower(ref)); if (!is.na(h)) return(ref[h])
  a <- km[tolower(c)]; if (!is.na(a)) return(unname(a)); c }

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
## Without this guard an unmatched name read __Public/comparative-data/NA.tsv -- an
## unrelated stale table -- and failed later with "differing number of rows: 0, 1".
if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded))
  stop("No 'Item encoded' in the item registry for Item name '", item_name, "'", call. = FALSE)
d <- read.table(paste0("./__Public/comparative-data/", item_encoded, ".tsv"),
                header = TRUE, sep = "\t", stringsAsFactors = FALSE, check.names = FALSE)

need <- c("Species", "vocal_repertoire_size_MS2005", "vocal_repertoire_size_updated",
          "repertoire_update_reference")
if (!all(need %in% names(d)) || !nrow(d))
  stop(item_encoded, ".tsv is not the Schniter & Penaherrera-Aguirre table (missing: ",
       paste(setdiff(need, names(d)), collapse = ", "), ")", call. = FALSE)

upd_src <- ifelse(is.na(d$repertoire_update_reference) |
                    !nzchar(trimws(d$repertoire_update_reference)),
                  MS_REF, d$repertoire_update_reference)

out <- data.frame(
  species_sci                          = vapply(d$Species, resolve, character(1)),
  Species                              = trimws(d$Species),
  vocal_repertoire_size_MS2005         = d$vocal_repertoire_size_MS2005,
  vocal_repertoire_size_MS2005_Source  = MS_REF,
  vocal_repertoire_size_updated        = d$vocal_repertoire_size_updated,
  vocal_repertoire_size_updated_Source = upd_src,
  stringsAsFactors = FALSE, check.names = FALSE
)
write_xlsx(out, paste0(folder_path, "vocal_repertoire_schniter.xlsx"))
cat("vocal_repertoire_schniter.xlsx:", nrow(out), "rows\n")
