## Reader for frozen printed Table 1; source values are not hardcoded here.
me <- "Bjugn_Gundersen_1993_Table1.R"
a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
if (!length(a)) stop("Run with Rscript")
folder <- dirname(normalizePath(sub("^--file=", "", a[1])))
item_name <- tools::file_path_sans_ext(me)
root <- dirname(folder)
snap <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")),
                        check.names = FALSE, colClasses = "character", na.strings = NULL)
number <- function(x) suppressWarnings(as.numeric(gsub(",", "", x, fixed = TRUE)))
stopifnot(nrow(snap) == 8L, ncol(snap) == 5L)
measured <- snap[1:5,,drop=FALSE]
mean_row <- snap[6,,drop=FALSE]
for (j in 2:5)
 stopifnot(abs(mean(number(measured[[j]])) - number(mean_row[[j]])) <= 0.05)
final.dataframe <- data.frame(
 source_row=seq_len(nrow(snap)), animal_as_published=snap[[1]],
 Species="Rattus norvegicus", Order="Rodentia",
 animal_weight_g=number(snap[[2]]), spinal_cord_length_mm=number(snap[[3]]),
 white_matter_volume_mm3=number(snap[[4]]), gray_matter_volume_mm3=number(snap[[5]]),
 statistic=ifelse(snap[[1]] %in% c("Mean","SD","CV"),snap[[1]],"individual"),
 data_role=ifelse(snap[[1]] %in% c("Mean","SD","CV"),"source summary","primary individual"),
 stringsAsFactors=FALSE)
stopifnot(nrow(final.dataframe) == 8L)
options(scipen = 999)
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- as.character(unname(evom1_item_encoded(item_name, must_exist = FALSE)))
if (is.na(item_encoded)) stop("Expected one AddON registry row")
if (!nzchar(item_encoded) || endsWith(item_encoded, "_")) stop("Invalid Item encoded")
utils::write.table(final.dataframe,
  file.path(root, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
  sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
cat(item_name, ": ", nrow(final.dataframe), " rows\n", sep = "")
