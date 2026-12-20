# Evo Trait: walking gait (Wimberly et al. 2021) -> gait.xlsx for the trait table.
# Reads the DOI-coded public TSV, keeps the focal gait-mechanics traits.
# Correlatable side-by-side with locomotion.xlsx (Granatosky 2018) on species_sci.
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
item_name   <- "Wimberly_etal_2021_MammalGait"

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
if (is.na(item_encoded)) item_encoded <- "10.1098%2Frspb.2021.0937_MammalGait"
d <- read.table(paste0("./__Public/comparative-data/", item_encoded, ".tsv"),
                header = TRUE, sep = "\t", stringsAsFactors = FALSE, check.names = FALSE)

out <- d[, c("species_sci", "Species", "Duty_Factor", "Phase", "Gait", "Foot_Posture")]
write_xlsx(out, paste0(folder_path, "gait.xlsx"))
cat("gait.xlsx:", nrow(out), "rows\n")
