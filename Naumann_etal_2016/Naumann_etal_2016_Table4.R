## Table 4 reader: scientific values come only from the frozen item snapshot.
.sp <- local({
  for (i in rev(seq_len(sys.nframe()))) {
    p <- sys.frame(i)$ofile
    if (!is.null(p) && grepl('Table4[.]R$', p)) return(normalizePath(p))
    p <- sys.frame(i)$build_script
    if (!is.null(p) && grepl('Table4[.]R$', p)) return(normalizePath(p))
  }
  args <- grep('^--file=', commandArgs(FALSE), value = TRUE)
  if (length(args)) return(normalizePath(sub('^--file=', '', args[1])))
  stop('Run with Rscript or source the saved item script.')
})
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- dirname(folder)
snap <- utils::read.csv(file.path(folder, paste0(item_name, '_snapshot.csv')),
                 header = FALSE, check.names = FALSE, colClasses = 'character',
                 na.strings = '', fileEncoding = 'UTF-8')
stopifnot(nrow(snap) == 8L, ncol(snap) == 5L,
          snap[1, 1] == 'Table 4', snap[2, 1] == 'Species', snap[8, 1] == 'a')
d <- snap[3:7, , drop = FALSE]
parse_pm <- function(x) {
  parts <- strsplit(x, ' ± ', fixed = TRUE)
  stopifnot(all(lengths(parts) == 2L))
  out <- matrix(as.numeric(unlist(parts)), ncol = 2L, byrow = TRUE)
  stopifnot(!anyNA(out))
  out
}
patches <- parse_pm(d[[2]])
diameters <- parse_pm(d[[3]])
key <- utils::read.csv(file.path(base, '_keys', 'General', 'species_key.csv'),
                stringsAsFactors = FALSE, fileEncoding = 'UTF-8')
key <- key[key$source_publication == sub('_Table4$', '', item_name), ]
idx <- match(d[[1]], key$variant_name)
stopifnot(!anyNA(idx), !anyDuplicated(key$variant_name), nrow(d) == 5L)
final.dataframe <- data.frame(
  source_row = seq_len(nrow(d)), species_as_published = d[[1]],
  Species = key$accepted_name[idx],
  patch_count_per_hemisphere = patches[, 1],
  patch_count_plusminus_as_published = patches[, 2],
  patch_count_printed = d[[2]],
  patch_diameter_um = diameters[, 1],
  patch_diameter_plusminus_um_as_published = diameters[, 2],
  patch_diameter_printed = d[[3]],
  linear_patch_density_per_mm = as.numeric(d[[4]]),
  patch_density_per_mm2 = as.numeric(d[[5]]),
  plusminus_type = 'not specified in Table 4',
  observation_level = 'species summary', source_locator = 'Table 4',
  data_role = 'primary', stringsAsFactors = FALSE)
stopifnot(!anyNA(final.dataframe$linear_patch_density_per_mm),
          !anyNA(final.dataframe$patch_density_per_mm2))
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, '.csv')),
          row.names = FALSE, na = '', fileEncoding = 'UTF-8')
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
filecodes <- evom1_registry_items(table = "main", na_empty = TRUE)
registry_source <- 'item registry (main table)'
if (!item_name %in% filecodes[['Item name']]) {
  filecodes <- evom1_registry_items(table = "addon", na_empty = TRUE)
  registry_source <- 'item registry (AddON table)'
}
rr <- which(!is.na(filecodes[['Item name']]) & filecodes[['Item name']] == item_name)
stopifnot(length(rr) == 1L)
item_encoded <- filecodes[['Item encoded']][rr]
stopifnot(!is.na(item_encoded), nzchar(item_encoded), !grepl('_$', item_encoded))
tsv_dir <- file.path(base, '__Public', 'comparative-data')
stopifnot(dir.exists(tsv_dir))
utils::write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, '.tsv')),
            sep = '\t', row.names = FALSE, na = '', fileEncoding = 'UTF-8')
cat('Registry:', registry_source, '; item:', item_name,
    '; species summaries:', nrow(final.dataframe), '\n')
