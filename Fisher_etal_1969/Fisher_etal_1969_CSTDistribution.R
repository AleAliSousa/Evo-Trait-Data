# Locate this reader for Rscript, source() and the repository dataset builder.
expected <- "Fisher_etal_1969_CSTDistribution.R"
script <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value=TRUE)[1])
for (frame in rev(sys.frames())) {
  candidates <- c(character(), if (is.character(frame$ofile)) frame$ofile, if (is.character(frame$file)) frame$file)
  paths <- candidates[stringi::stri_trans_nfc(basename(candidates)) == expected]
  if (length(paths)) {
    script <- paths[1]
    break
  }
}
script <- normalizePath(script, mustWork = TRUE)
folder <- dirname(script)
root <- dirname(folder)
item_name <- tools::file_path_sans_ext(basename(script))
s <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), check.names=FALSE,
              colClasses="character", na.strings=NULL, fileEncoding="UTF-8")
passages <- utils::read.csv(file.path(folder, "reference_tables",
  paste0(item_name, "_source_passages.csv")), colClasses = "character", fileEncoding = "UTF-8")
stopifnot(!anyDuplicated(passages$passage_id), !anyDuplicated(s$source_id),
          all(unlist(strsplit(s$passage_ids, "|", fixed = TRUE)) %in% passages$passage_id))
observations <- list()
emit <- function(i, j, species, condition, measure, value, unit, statistic,
                 error=NA_real_, error_type="", n=NA_integer_, state="", ref="") {
  observations[[length(observations)+1L]] <<- data.frame(
    Species_as_printed=species, condition=condition, measure=measure,
    value=as.numeric(value), state=state, unit=unit, statistic=statistic,
    uncertainty=as.numeric(error), uncertainty_type=error_type, n=as.integer(n),
    source_record=i, source_column=names(s)[j], as_printed=s[i,j], ref_key=ref,
    data_role="primary", stringsAsFactors=FALSE)
}

for (i in seq_len(nrow(s))) emit(i, 3, "nine-banded armadillo", s[i,1], "Corticospinal distribution", NA_real_, "", "qualitative finding", state=s[i,3])
final.dataframe <- do.call(rbind, observations)
final.dataframe$Species <- "Dasypus novemcinctus"
rows <- final.dataframe$source_record
final.dataframe$source_id <- s$source_id[rows]
final.dataframe$source_locator <- s$source_locator[rows]
final.dataframe$passage_ids <- s$passage_ids[rows]
final.dataframe$observation_level <- "author-reported lesion-series finding"
final.dataframe$selected_series_n <- as.integer(s[["Selected operated animals"]][rows])
final.dataframe$lesion_group_n <- as.integer(s[["Lesion subgroup n"]][rows])
final.dataframe$as_printed <- s[["Source wording"]][rows]
final.dataframe$source_column <- "Source wording"
final.dataframe$preparation <- "cortical lesions, histological tracing of degenerating fibers"
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
stopifnot(!is.na(item_encoded))
stopifnot(!is.na(item_encoded), nzchar(item_encoded))
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
          row.names=FALSE, na="", fileEncoding="UTF-8")
utils::write.table(final.dataframe, file.path(root, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
            sep="\t", row.names=FALSE, quote=TRUE, na="", fileEncoding="UTF-8")
