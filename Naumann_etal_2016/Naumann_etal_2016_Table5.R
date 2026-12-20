## Analysis reader: only the frozen item snapshot supplies values.
me <- "Naumann_etal_2016_Table5.R"
a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
if (!length(a)) stop("Run with Rscript")
folder <- dirname(normalizePath(sub("^--file=", "", a[1])))
item_name <- tools::file_path_sans_ext(me)
root <- dirname(folder)
snap <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")),
                        check.names = FALSE, colClasses = "character", na.strings = NULL)
key <- utils::read.csv(file.path(root, "_keys", "General", "species_key.csv"),
                       stringsAsFactors = FALSE)
key <- key[key$source_publication == "Naumann_etal_2016", ]
match_species <- function(x) {
 idx <- match(x, key$variant_name)
 if (anyNA(idx)) stop("Unresolved species label in snapshot")
 key$accepted_name[idx]
}
order_for <- function(x) {
 out <- c("Shrew"="Eulipotyphla", "Mouse"="Rodentia", "Rat"="Rodentia",
          "Egyptian fruit bat"="Chiroptera", "Human"="Primata")[x]
 if (anyNA(out)) stop("Unresolved order")
 unname(out)
}
stopifnot(nrow(snap) == 3L, ncol(snap) == 3L)
scales <- c("Scale 1", "Scale 2")
classes <- c("hexagonal", "rectangular", "none")
res <- list(); n <- 0L
for (i in seq_len(nrow(snap))) for (j in 2:3) {
 vals <- as.integer(strsplit(snap[[j]][i], "/", fixed = TRUE)[[1]])
 stopifnot(length(vals) == 3L, !anyNA(vals))
 for (k in 1:3) {
  n <- n + 1L
  res[[n]] <- data.frame(source_row=i, species_as_published=snap[[1]][i],
    Species=match_species(snap[[1]][i]), Order=order_for(snap[[1]][i]),
    scale=scales[j-1L], periodicity_class=classes[k], regions=vals[k],
    observation_level="species x scale x periodicity class", data_role="primary")
 }
}
final.dataframe <- do.call(rbind, res)
stopifnot(nrow(final.dataframe) == 18L)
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
