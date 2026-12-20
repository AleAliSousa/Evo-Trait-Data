.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

## snapshot: printed Table 3 "Grey-level index in area 10" (mean +/- SD, overall and by
## layer group), one right hemisphere per species, transcribed from semendeferi_etal_2001.pdf
raw <- readr::read_csv("Semendeferi_etal_2001_TABLE3_snapshot.csv",
                       skip = 3, col_names = c('Species', 'Cortical_Mean', 'StDev', 'Layers', 'Layer_Mean', 'Layer_StDev'),
                       show_col_types = FALSE)

species_map <- c(Human="Homo sapiens", Chimpanzee="Pan troglodytes", Bonobo="Pan paniscus",
                  Gorilla="Gorilla gorilla", Orangutan="Pongo pygmaeus", Gibbon="Hylobates lar",
                  Macaque="Macaca mulatta")

wide <- do.call(rbind, lapply(split(raw, cumsum(!is.na(raw$Cortical_Mean))), function(g) {
  sp <- g$Species[1]
  data.frame(
    Species = species_map[[sp]],
    species_as_published = tolower(sp),
    specimen_as_published = tolower(sp),
    area_as_published = "area10",
    n_specimens = 1L,
    GLI_pct_mean_all_layers   = g$Cortical_Mean[1],
    GLI_pct_mean_supragranular = g$Layer_Mean[g$Layers == "II, III"],
    GLI_pct_mean_granular      = g$Layer_Mean[g$Layers == "IV"],
    GLI_pct_mean_infragranular = g$Layer_Mean[g$Layers == "V, VI"],
    source_location = 'Table 3 ("Grey-level index in area 10"); one right hemisphere per species, multiple measurement locations',
    data_role = "primary"
  )
}))

readr::write_csv(wide, "Semendeferi_etal_2001_TABLE3.csv", na = "")
message(item_name, ": ", nrow(wide), " rows written")

tsv_dir <- file.path(base, "__Public", "comparative-data")
item_encoded <- if (!is.na(base) && file.exists(file.path(base, "_PUBLIC_ROOT.md"))) {
  if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
  if (!exists("evom1_item_encoded", mode = "function")) local({
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
    d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
    source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
  })
  unname(evom1_item_encoded(item_name, must_exist = FALSE))[1]
} else NA_character_
if (length(item_encoded) == 0 || is.na(item_encoded) || !nzchar(item_encoded)) {
  warning("No 'Item encoded' for '", item_name, "'; TSV skipped.")
} else if (dir.exists(path.expand(tsv_dir))) {
  write.table(wide, file.path(path.expand(tsv_dir), paste0(item_encoded, ".tsv")), sep = "\t", row.names = FALSE)
  message("Wrote TSV: ", item_encoded)
}
