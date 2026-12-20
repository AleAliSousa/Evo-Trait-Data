# Sherwood 2003 dissertation Table 5-1: specimen identities and preparation.
# Read only the frozen source transcription. No journal measurements are copied.
arg <- grep('^--file=', commandArgs(FALSE), value = TRUE)
if (length(arg) != 1L) stop('Run with Rscript')
script <- normalizePath(sub('^--file=', '', arg))
folder <- dirname(script)
root <- dirname(folder)
item <- tools::file_path_sans_ext(basename(script))
snap <- read.csv(file.path(folder, paste0(item, '_snapshot.csv')),
                 check.names = FALSE, colClasses = 'character',
                 na.strings = NULL, stringsAsFactors = FALSE)
stopifnot(nrow(snap) == 12L,
          identical(names(snap), c('Species', 'ID', 'Sex', 'Age at Death',
                                   'Fixation', 'Postmortem Interval')),
          !anyDuplicated(paste(snap$Species, snap$ID)),
          all(snap$Sex %in% c('F', 'M')))
age <- suppressWarnings(as.numeric(snap[['Age at Death']]))
age_lt <- ifelse(grepl('^<[0-9]+$', snap[['Age at Death']]),
                 as.numeric(sub('^<', '', snap[['Age at Death']])), NA_real_)
stopifnot(all(!is.na(age) | !is.na(age_lt)),
          all(!is.na(age) != !is.na(age_lt)))
out <- data.frame(
  source_row = seq_len(nrow(snap)),
  taxon_as_published = snap$Species,
  specimen_id_as_published = snap$ID,
  sex_as_published = snap$Sex,
  age_at_death_as_published = snap[['Age at Death']],
  age_at_death_years = age,
  age_less_than_years = age_lt,
  fixation_as_published = snap$Fixation,
  postmortem_interval_as_published = snap[['Postmortem Interval']],
  observation_level = 'individual specimen',
  data_role = 'primary',
  source = item, check.names = FALSE)
write.csv(out, file.path(folder, paste0(item, '.csv')),
          row.names = FALSE, na = '', fileEncoding = 'UTF-8')
registry_paths <- c("main", "addon")
matches <- lapply(registry_paths, function(path) {
  if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
  if (!exists("evom1_item_encoded", mode = "function")) local({
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
    d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
    source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
  })
  tab <- evom1_registry_items(table = path, na_empty = TRUE)
  tab[tab[['Item name']] == item, , drop = FALSE]
})
matches <- matches[vapply(matches, nrow, integer(1)) == 1L]
if (length(matches) != 1L) stop('Expected exactly one master/AddON registry row')
encoded <- as.character(matches[[1]][['Item encoded']][1])
if (is.na(encoded) || !nzchar(encoded) || endsWith(encoded, '_'))
  stop('Invalid Item encoded')
write.table(out, file.path(root, '__Public', 'comparative-data',
                           paste0(encoded, '.tsv')),
            sep = '\t', row.names = FALSE, na = '', fileEncoding = 'UTF-8')
cat(item, ': ', nrow(out), ' specimen rows\n', sep = '')
