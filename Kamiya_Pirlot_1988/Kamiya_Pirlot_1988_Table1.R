## Kamiya & Pirlot (1988), Malayan bear, printed Table 1 (p. 231).
## Frozen source table -> analysis CSV + registry-named public TSV.
args <- grep("^--file=", commandArgs(FALSE), value = TRUE)
if (!length(args)) stop("Run with Rscript <script>.R", call. = FALSE)
script <- normalizePath(sub("^--file=", "", args[1]))
folder <- dirname(script)
base <- dirname(folder)
item <- sub("\\.R$", "", basename(script))
snapshot <- file.path(folder, paste0(item, "_snapshot.csv"))
grid <- read.csv(snapshot, header = FALSE, colClasses = "character",
                 check.names = FALSE, na.strings = character(),
                 stringsAsFactors = FALSE)
stopifnot(identical(dim(grid), c(12L, 4L)),
          identical(unname(as.character(grid[2, 2:4])), c("Helarctos", "Ailuropoda", "Ursus")))
raw <- grid[3:12, , drop = FALSE]
names(raw) <- c("component", "Helarctos", "Ailuropoda", "Ursus")
stopifnot(identical(raw$component, c("BO", "N", "RH", "S", "D", "ST", "H", "M", "C", "O")))
for (name in c("Helarctos", "Ailuropoda", "Ursus")) {
  stopifnot(all(grepl("^[0-9]+$", raw[[name]])))
  raw[[name]] <- as.integer(raw[[name]])
}
out <- data.frame(raw, source = item, check.names = FALSE)
suppressPackageStartupMessages(library(readxl))
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
code <- unname(evom1_item_encoded(item, must_exist = FALSE))
stopifnot(!is.na(code))
stopifnot(!is.na(code), nzchar(code), !grepl("_$", code))
write.csv(out, file.path(folder, paste0(item, ".csv")), row.names = FALSE, na = "")
write.table(out, file.path(base, "__Public", "comparative-data", paste0(code, ".tsv")),
            sep = "\t", row.names = FALSE, na = "")
