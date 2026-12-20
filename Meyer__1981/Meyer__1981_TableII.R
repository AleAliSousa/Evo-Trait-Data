# Frozen published source -> analysis CSV -> registered public TSV.
# Extracted by Codex, 2026-10-26. See the item README and definitions.
options(scipen = 999)
.sp <- local({
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly=TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run this saved file with Rscript or source().")
})
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- dirname(folder)
source_name <- basename(folder)
num <- function(x) suppressWarnings(as.numeric(x))

raw <- read.csv(file.path(folder,paste0(item_name,"_snapshot.csv")), header=FALSE, colClasses="character", check.names=FALSE, na.strings="", fill=TRUE)

## The printed table is split across PDF pages 3 and 4. Join the two
## seven-species column blocks here, preserving their within-page positions in the snapshot.
first_header <- 2L
second_header <- which(raw[[1]] == "Septum")
stopifnot(length(second_header) == 1L)
left <- raw[(first_header+1L):(first_header+7L), 1:7, drop=FALSE]
right <- raw[(second_header+1L):(second_header+7L), 1:7, drop=FALSE]
stopifnot(identical(as.character(left[[1]]),c("Rat","Possum","Rabbit","Quokka","Cat","Sheep","Human")))
x <- cbind(left,right)
labels <- c(as.character(raw[first_header,2:7]),as.character(raw[second_header,1:7]))
mean_of <- function(z) num(sub(" .*","",z))
se_of <- function(z) num(sub(".*± *","",z))
final.dataframe <- do.call(rbind,lapply(seq_along(labels),function(j) data.frame(species=x[[1]],n=c(10,5,5,10,5,5,5),structure=labels[j],mass_mean_mg=mean_of(x[[j+1]])*1000,mass_SE_mg=se_of(x[[j+1]])*1000,hemisphere_scope="whole-brain dissection; pieces of each structure summed",source=source_name)))
stopifnot(nrow(final.dataframe)==91,!anyDuplicated(final.dataframe[c("species","structure")]))

# The live registry is the naming authority, looked up by item name.
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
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
stopifnot(!is.na(item_encoded), nzchar(item_encoded), !grepl("_$", item_encoded))
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names=FALSE, na="")
utils::write.table(final.dataframe, file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv")), sep="\t", row.names=FALSE, na="")
message(item_name, ": ", nrow(final.dataframe), " rows; ", ncol(final.dataframe), " columns")
