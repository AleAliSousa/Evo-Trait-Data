# Wimberly et al. 2021 — mammal walking-gait dataset -> analysis CSV + public TSV
# Reformat: frozen snapshot -> focal gait traits, species harmonised.
# House pipeline: snapshot (frozen) -> clean here -> CSV + DOI-coded TSV.
# Item token = "MammalGait" (registry strips spaces/underscores from Item number "Mammal Gait").
# Mirrors Granatosky__2018_TableS1.R.

library(readxl)

repo <- local({                       # step 44: root of THIS checkout = EVOM1_REPO, else the nearest folder above the script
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
setwd(repo)
folder    <- "Wimberly_etal_2021"
item_name <- "Wimberly_etal_2021_MammalGait"

# ---- species resolver (single source of truth = _keys) ----------------------
key <- read.csv("_keys/Stephan/species_key.csv", stringsAsFactors = FALSE)
ref <- read.csv("_keys/species_reference.csv",   stringsAsFactors = FALSE)$accepted_name
km  <- setNames(key$accepted_name, tolower(trimws(key$variant_name)))
clean_sp <- function(x) trimws(gsub("\\s+", " ", gsub("_", " ", gsub("\\*", "", x))))
resolve <- function(x) {
  c <- clean_sp(x)
  hit <- match(tolower(c), tolower(ref)); if (!is.na(hit)) return(ref[hit])
  a <- km[tolower(c)]; if (!is.na(a)) return(unname(a))
  c
}

# ---- read frozen snapshot ---------------------------------------------------
snap <- read_excel(file.path(folder, paste0(item_name, "_snapshot.xlsx")),
                   sheet = "MammalGait_snapshot", .name_repair = "minimal")
snap <- as.data.frame(snap, check.names = FALSE)
names(snap)[1] <- "Species_printed"  # source's first column header is blank
snap <- snap[!is.na(snap$Species_printed) & nzchar(trimws(snap$Species_printed)), ]

numify <- function(v) suppressWarnings(as.numeric(v))
fp <- trimws(as.character(snap$Foot_Posture)); fp[fp == ""] <- NA

df <- data.frame(
  species_sci        = vapply(snap$Species_printed, resolve, character(1)),
  Species            = clean_sp(snap$Species_printed),
  Order              = snap$Order,
  Habitat            = snap$Habitat,
  Duty_Factor        = numify(snap$Duty_Factor),
  Phase              = numify(snap$Phase),
  Gait               = snap$Gait,
  Foot_Posture       = fp,
  Hindlimb_Length.mm = numify(snap[["Hindlimb_Length_.mm."]]),
  Body_Mass.g        = numify(snap[["Body_Mass_.g."]]),
  stringsAsFactors = FALSE, check.names = FALSE
)

# ---- write analysis CSV + DOI-coded public TSV ------------------------------
write.csv(df, file.path(folder, paste0(item_name, ".csv")),
          row.names = FALSE, fileEncoding = "UTF-8")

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
if (is.na(item_encoded)) {
  item_encoded <- "10.1098%2Frspb.2021.0937_MammalGait"  # fallback until registry recalculated
  warning("Item not yet in the item registry cache; using known encoded name.")
}
tsv_dir <- "__Public/comparative-data/"
if (dir.exists(tsv_dir))
  write.table(df, paste0(tsv_dir, item_encoded, ".tsv"),
              sep = "\t", row.names = FALSE, quote = TRUE, fileEncoding = "UTF-8")

cat("Wimberly MammalGait:", nrow(df), "species written\n")
