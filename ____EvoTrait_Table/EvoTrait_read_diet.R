# Evo Trait: diet & foraging (Wilman et al. 2014, EltonTraits) -> diet_foraging.xlsx.
# Reads the DOI-coded public TSV, subsets to project species (the ~200 in the
# species reference), keeps the focal diet / foraging-stratum / activity traits.
# Body mass is NOT carried here (secondary; compiled in the volume/cell-count merges).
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
item_name   <- "Wilman_etal_2014_MamFuncDat"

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
filecodes    <- tryCatch(evom1_registry_items(table = "main", na_empty = TRUE), error = function(e) NULL)
item_encoded <- if (!is.null(filecodes))
  filecodes$"Item encoded"[match(item_name, filecodes$"Item name")] else NA
if (is.na(item_encoded)) item_encoded <- "10.1890%2F13-1917.1_MamFuncDat"

d <- read.table(paste0("./__Public/comparative-data/", item_encoded, ".tsv"),
                header = TRUE, sep = "\t", stringsAsFactors = FALSE, check.names = FALSE)

# subset to the project's accepted species so the trait table stays correlatable
ref <- read.csv("./_keys/species_reference.csv", stringsAsFactors = FALSE)$accepted_name
d   <- d[d$species_sci %in% ref, ]

keep <- c("species_sci", "Species",
          "Diet_Inv","Diet_Vend","Diet_Vect","Diet_Vfish","Diet_Vunk",
          "Diet_Scav","Diet_Fruit","Diet_Nect","Diet_Seed","Diet_PlantO",
          "Diet_dominant","Diet_breadth","Trophic_guild",
          "ForStrat_stratum","Activity_pattern")
out <- d[, keep]
write_xlsx(out, paste0(folder_path, "diet_foraging.xlsx"))
cat("diet_foraging.xlsx:", nrow(out), "rows\n")
