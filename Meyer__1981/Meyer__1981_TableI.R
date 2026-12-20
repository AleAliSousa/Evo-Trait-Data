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

x <- raw[3:9,]
mean_of <- function(z) num(gsub(",","",sub(" .*", "", z)))
se_of <- function(z) ifelse(grepl("±",z),num(gsub("[*]","",sub(".*± *","",z))),NA_real_)
final.dataframe <- data.frame(species=x[[1]], n=c(10,5,5,10,5,5,5), body_mass_g=mean_of(x[[2]])*1000, body_mass_SE_g=se_of(x[[2]])*1000, brain_mass_mg=mean_of(x[[3]])*1000, brain_mass_SE_mg=se_of(x[[3]])*1000, brain_body_ratio_g_kg=mean_of(x[[4]]), brain_body_ratio_SE_g_kg=se_of(x[[4]]), body_mass_basis=ifelse(grepl("estimated",x[[2]]),"estimated","weighed"), source=source_name)
# Ratio of means need not equal mean of individual ratios; retain reported ratio.
obs <- final.dataframe$brain_mass_mg/final.dataframe$body_mass_g
table_checks <- data.frame(check_id=final.dataframe$species,basis="ratio of means vs reported brain/body ratio (g/kg)",observed=obs,printed=final.dataframe$brain_body_ratio_g_kg,difference=obs-final.dataframe$brain_body_ratio_g_kg,tolerance=.01,status=ifelse(abs(obs-final.dataframe$brain_body_ratio_g_kg)<=.01,"pass","mismatch"),note="Mean of ratios need not equal ratio of means; no correction.")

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
