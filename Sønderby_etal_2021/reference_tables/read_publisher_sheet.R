# Four item names share one publisher workbook. Resolve the historical snapshot
# name in the download record, then verify the bytes before opening its sheet.
## step 48: the supplement is read through the helper (public tree first, then the sources root)
if (!exists("evom1_source_file", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "source_files.R"))) d <- dirname(d)
  h <- file.path(d, "_helpers", "source_files.R")
  if (file.exists(h)) source(h, local = FALSE) else {   # a lone folder without the repository: the file must sit beside the script
    nm <- function(paper, name) stop("PRIVATE SOURCE NOT MOUNTED: ", paper, "/", name, call. = FALSE)
    assign("evom1_source_file", function(paper, name, ..., must_exist = TRUE) {
      p <- file.path(getwd(), name, ...); if (file.exists(p) || !must_exist) p else nm(paper, name) }, envir = globalenv())
    assign("evom1_source_dir", function(paper, ..., must_exist = TRUE) nm(paper, file.path(...)), envir = globalenv())
    assign("evom1_source_list", function(paper, ..., pattern = NULL, full.names = FALSE, ignore.case = FALSE)
      list.files(getwd(), pattern = pattern, full.names = full.names, ignore.case = ignore.case), envir = globalenv())
  }
})
read_publisher_sheet <- function(folder, snapshot_name, sheet) {
  refs <- file.path(folder, "reference_tables")
  provenance <- read.csv(file.path(refs, "download_provenance.csv"), stringsAsFactors = FALSE)
  record <- provenance[provenance$snapshot == sub("^Sønderby_", "Sonderby_", snapshot_name), ]
  stopifnot(nrow(record) == 1L)
  archive <- evom1_source_file("Sønderby_etal_2021", "reference_tables", "publisher_workbook_original.zip")
  if (file.exists(archive)) {
    tmp <- tempfile("sonderby-workbook-")
    dir.create(tmp)
    on.exit(unlink(tmp, recursive = TRUE), add = TRUE)
    member <- basename(record$source_url)
    workbook <- utils::unzip(archive, files = member, exdir = tmp)
  } else {
    # Portable copies may supply the original publisher bytes under the item name.
    workbook <- file.path(folder, snapshot_name)
  }
  if (length(workbook) != 1L || !file.exists(workbook) ||
      !identical(digest::digest(workbook, file = TRUE, algo = "sha256"), record$sha256)) {
    stop("Verified publisher workbook unavailable for ", snapshot_name, call. = FALSE)
  }
  as.data.frame(readxl::read_excel(workbook, sheet = sheet, col_names = FALSE,
                                   col_types = "text", .name_repair = "minimal"))
}
