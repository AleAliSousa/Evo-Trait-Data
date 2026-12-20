## Upper- and lower-layer isocortical neuron estimates in 25 mammalian species.
me <- "Charvet_etal_2017_Table1.R"
a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
if (!length(a)) stop("Run with Rscript")
folder <- dirname(normalizePath(sub("^--file=", "", a[1])))
item_name <- tools::file_path_sans_ext(me)
root <- dirname(folder)
snap <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")),
                        check.names = FALSE, colClasses = "character")
stopifnot(nrow(snap) == 25L,
          identical(names(snap), c("Common name", "Species",
            "Upper-layer neuron numbers x 10^6", "Lower-layer neuron numbers x 10^6")))
num <- function(x) suppressWarnings(as.numeric(gsub(",", "", x, fixed = TRUE)))
upper <- num(snap[[3]]) * 1e6
lower <- num(snap[[4]]) * 1e6
stopifnot(!anyNA(upper), !anyNA(lower), all(upper > 0), all(lower > 0))
genus <- sub(" .*", "", snap$Species)
order <- ifelse(genus %in% c("Agouti", "Dasyprocta", "Mesocricetus", "Mus", "Rattus"), "Rodentia",
  ifelse(genus %in% c("Ailurus", "Felis"), "Carnivora",
  ifelse(genus == "Hippopotamus", "Artiodactyla",
  ifelse(genus == "Trichechus", "Sirenia", "Primata"))))
stopifnot(identical(sort(unique(order)), sort(c("Rodentia","Carnivora","Artiodactyla","Sirenia","Primata"))))
final.dataframe <- data.frame(
  source_row = seq_len(nrow(snap)),
  common_name_as_published = snap[[1]],
  Species_as_published = snap[[2]],
  Species = snap[[2]],
  Order = order,
  upper_layer_II_IV_neurons_unilateral = upper,
  lower_layer_V_VI_neurons_unilateral = lower,
  source_measure_unit = "neurons; original values in millions",
  data_role = "mixed primary and previously published species means",
  stringsAsFactors = FALSE)
## Table 1 combines 23 newly measured individuals with previously
## published species values, but does not tag provenance per row. It is
## not eligible for an unqualified primary merge until Fig. 1 and source
## papers are reconciled. The paper states unilateral isocortical counts.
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
cat(item_name, ": ", nrow(final.dataframe), " species rows\n", sep = "")
