## Isler et al. (2008), phylogenetic tree in NEXUS format.
## Build step only: frozen NEXUS snapshot -> local item -> encoded public item.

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
folder <- dirname(.sp)
item_name <- sub("\\.R$", "", basename(.sp)) # Isler_etal_2008_Tree.nex
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
snapshot <- file.path(folder, "Isler_etal_2008_Tree_snapshot.nex")
stopifnot(file.exists(snapshot), file.info(snapshot)$size > 0)
raw <- readBin(snapshot, what = "raw", n = file.info(snapshot)$size)
local_file <- file.path(folder, item_name)
con <- file(local_file, "wb"); writeBin(raw, con); close(con)
stopifnot(identical(unname(tools::md5sum(snapshot)), unname(tools::md5sum(local_file))))

if (is.na(base)) {
  warning("Repository root containing _PUBLIC_ROOT.md not found; public NEXUS skipped.")
} else {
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
  out_dir <- file.path(base, "__Public", "comparative-data")
  if (is.na(item_encoded) || !nzchar(item_encoded)) {
    warning("No 'Item encoded' for '", item_name, "' in the item registry; public NEXUS skipped.")
  } else if (!dir.exists(out_dir)) {
    warning("Shared folder not found: ", out_dir, "; public NEXUS skipped.")
  } else {
    out <- file.path(out_dir, item_encoded)
    con <- file(out, "wb"); writeBin(raw, con); close(con)
    stopifnot(identical(unname(tools::md5sum(snapshot)), unname(tools::md5sum(out))))
    message("Wrote byte-identical ", out)
  }
}
