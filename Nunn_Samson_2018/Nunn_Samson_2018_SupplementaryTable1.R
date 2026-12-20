# Frozen published supplement -> analysis CSV and public TSV.
suppressPackageStartupMessages({library(readxl); library(readr)})
base <- NULL
for (fr in rev(sys.frames())) {
  candidate <- get0("ofile", envir=fr, inherits=FALSE)
  if (is.character(candidate) && length(candidate)==1L && grepl("\\.R$", candidate)) {base <- candidate; break}
}
if (is.null(base)) {
  arg <- grep("^--file=", commandArgs(FALSE), value=TRUE)
  if (length(arg)) base <- sub("^--file=", "", arg[1])
}
if (is.null(base)) stop("Run with Rscript or source()")
base <- normalizePath(base)
folder <- dirname(base)
item_name <- tools::file_path_sans_ext(basename(base))
repo <- dirname(folder)
num <- function(x) suppressWarnings(as.numeric(trimws(as.character(x))))
raw <- read_excel(file.path(folder,paste0(item_name,"_snapshot.xlsx")),sheet=1,range="A3:P33",col_types="text",na=c("","NA"))
names(raw) <- c("Species","Sleep_h_day","REM_h_day","NREM_h_day","Endocranial_volume_mm3","Male_body_mass_g","Female_body_mass_g","Folivory","Diet_category_count","Open_habitat","Terrestrial","Day_range_km","Social_group_size","Activity_period","Nocturnal","Cathemeral")
final.dataframe <- as.data.frame(raw,stringsAsFactors=FALSE)
numeric_columns <- c("Sleep_h_day","REM_h_day","NREM_h_day","Endocranial_volume_mm3","Male_body_mass_g","Female_body_mass_g","Folivory","Diet_category_count","Open_habitat","Terrestrial","Day_range_km","Social_group_size","Nocturnal","Cathemeral")
for (nm in numeric_columns) final.dataframe[[nm]] <- num(final.dataframe[[nm]])
# Source ECV in cm3 -> mm3 and both sex-specific body masses in kg -> g.
for (nm in c("Endocranial_volume_mm3","Male_body_mass_g","Female_body_mass_g")) final.dataframe[[nm]] <- final.dataframe[[nm]] * 1000
final.dataframe$Brain_value_basis <- ifelse(grepl("^Varecia_|^Eulemur_(macaco|flavifrons)$",final.dataframe$Species),"sister-species value reused",ifelse(final.dataframe$Species=="Propithecus_coquereli","genus average","species value compiled"))
final.dataframe$Day_range_basis <- ifelse(final.dataframe$Species %in% c("Microcebus_murinus","Phaner_furcifer"),"congeneric proxy","compiled; see Methods")
final.dataframe$Sleep_method <- ifelse(final.dataframe$Species=="Pongo_pygmaeus","videography",ifelse(final.dataframe$Species %in% c("Eulemur_coronatus","Eulemur_flavifrons","Lemur_catta","Propithecus_coquereli","Varecia_rubra","Varecia_variegata"),"actigraphy",ifelse(final.dataframe$Species=="Homo_sapiens","human synthesis","Phylogeny of Sleep high-quality compilation")))
observed <- final.dataframe$REM_h_day + final.dataframe$NREM_h_day
printed <- final.dataframe$Sleep_h_day
table_checks <- data.frame(check_id=paste0("sleep_sum_",seq_along(printed)),basis=final.dataframe$Species,observed,printed,difference=observed-printed,tolerance=0.015,status=ifelse(is.na(observed),"not_evaluable",ifelse(abs(observed-printed)<=0.015,"pass","mismatch")),note="REM + NREM vs TST. 0.015 h accounts for rounding three two-decimal values; independent study means may differ. Values retained.")

write_csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), na="")
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(repo, "_helpers", "item_registry.R")))) source(file.path(repo, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
if (is.na(item_encoded)) stop("Register this item in the item registry")
stopifnot(!is.na(item_encoded), nzchar(item_encoded), !grepl("_$", item_encoded))
dir.create(file.path(repo,"__Public","comparative-data"),recursive=TRUE,showWarnings=FALSE)
write_tsv(final.dataframe, file.path(repo,"__Public","comparative-data",paste0(item_encoded,".tsv")),na="",quote="needed")
message(item_name, ": ",nrow(final.dataframe)," rows; ",ncol(final.dataframe)," columns")
