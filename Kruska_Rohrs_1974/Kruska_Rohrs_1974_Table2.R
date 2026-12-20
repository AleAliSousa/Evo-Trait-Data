## Reader for Kruska_Rohrs_1974_Table2. Reads the frozen snapshot only; no table values are typed in this script.
## Written 2026-10-17 by an AI assistant from the frozen snapshot; not yet run in RStudio.
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
population <- "feral pig (Galapagos Islands)"
raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE,
                       colClasses = "character", check.names = FALSE, na.strings = NULL,
                       fileEncoding = "UTF-8", stringsAsFactors = FALSE)
cell_label <- trimws(raw[[1]])
num <- function(x) { y <- suppressWarnings(as.numeric(x)); stopifnot(!anyNA(y)); y }

hdr <- which(cell_label == "Structure")
stopifnot(length(hdr) == 1L)
spec_col <- which(seq_len(ncol(raw)) > 1L & nzchar(trimws(unlist(raw[hdr, ]))))
spec_id  <- trimws(unlist(raw[hdr, spec_col]))
stopifnot(!anyDuplicated(spec_id))
i_bw <- which(cell_label == "brain weight (g)")
i_bv <- which(cell_label == "brain volume (mm3)")
stopifnot(length(i_bw) == 1L, length(i_bv) == 1L, i_bw < i_bv)
spec <- data.frame(specimen_id = spec_id,
                   brain_weight_g = num(unlist(raw[i_bw, spec_col])),
                   brain_volume_mm3 = num(unlist(raw[i_bv, spec_col])), stringsAsFactors = FALSE)
body <- seq.int(hdr + 1L, i_bw - 1L)
body <- body[nzchar(cell_label[body])]
long <- do.call(rbind, lapply(body, function(i) {
  data.frame(population = population, specimen_id = spec_id,
             structure_as_printed = cell_label[i],
             volume_mm3 = num(unlist(raw[i, spec_col])), stringsAsFactors = FALSE)
}))
result <- cbind(long, spec[match(long$specimen_id, spec$specimen_id), c("brain_weight_g", "brain_volume_mm3")])
stopifnot(nrow(result) == length(spec_id) * length(body))
message("Structure rows per specimen: ", length(body))

out_path <- file.path(folder, paste0(item_name, ".csv"))
utils::write.csv(result, out_path, row.names = FALSE, na = "", fileEncoding = "UTF-8")
message("Wrote ", nrow(result), " rows to ", out_path)

## Public TSV (registry Item encoded = file stem). Written automatically, per owner decision 2026-10-16.
local({
  root <- folder
  while (!file.exists(file.path(root, "_PUBLIC_ROOT.md")) && dirname(root) != root) root <- dirname(root)
  if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
  if (!exists("evom1_item_encoded", mode = "function")) local({
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
    d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
    source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
  })
  enc <- as.character(unname(evom1_item_encoded(item_name, must_exist = FALSE)))
  stopifnot(!is.na(enc))
  stopifnot(!is.na(enc), nzchar(enc), !grepl("_$", enc))
  pub <- file.path(root, "__Public", "comparative-data")
  stopifnot(dir.exists(pub))
  utils::write.table(result, file.path(pub, paste0(enc, ".tsv")), sep = "\t",
                     row.names = FALSE, na = "", fileEncoding = "UTF-8")
})
