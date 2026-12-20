.evom1_repo <- local({                       # step 44: root of THIS checkout = EVOM1_REPO, else the nearest folder above the script
  d <- Sys.getenv("EVOM1_REPO", "")   # that holds _PUBLIC_ROOT.md; never a fixed path, and no silent fallback
  if (nzchar(d)) d <- path.expand(d) else {
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  }
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md")))
    stop("Cannot locate the Evo-Trait-Data checkout (no _PUBLIC_ROOT.md at or above the script, or at EVOM1_REPO). ",
         "Run the script from inside the repository or set EVOM1_REPO.", call. = FALSE)
  normalizePath(d)
})
setwd(.evom1_repo)
folder_path <- "./____EvoTrait_Table/"

# Heffner 1975 dexterity and corticospinal tract for Evo Trait

## 1 Get data for cell count analyses
library(tidyverse)
library(readxl)
library(writexl)

## Create a list with all the dataframes for cell count analyses
item_name <- c(
  "Heffner_Masterton_1975_TableI"
)

# Initialize an empty list to store data frames with cell counts data
heffner_data_list <- list()

# Read Excel file with item name and item encoded TSVs
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(".", "_helpers", "item_registry.R")))) source(file.path(".", "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})

# Loop through item names, read tables from TSVs, and store as dataframes in the list
for (i in seq_along(item_name)) {
  item_encoded <- unname(evom1_item_encoded(item_name[i], must_exist = FALSE))
  item_data <- read.table(file = paste0("./__Public/comparative-data/", item_encoded, ".tsv"), 
                          header = TRUE, stringsAsFactors = FALSE, check.names = FALSE, sep = "\t")
  
  # Store the data frame in the list with the corresponding item name
  heffner_data_list[[item_name[i]]] <- item_data
}

Heffner_Masterton_1975_TableI <- heffner_data_list$Heffner_Masterton_1975_TableI

# Add Species names to use based on Genus level match or better #They come from TWO different columns!
Heffner_Masterton_1975_TableI$species_sci <- NA 
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Homo sapiens"] <- "Homo sapiens"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Pan troglodytes"] <- "Pan troglodytes"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Gorilla gorilla gorilla"] <- "Gorilla gorilla gorilla"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Macaca mulatta"] <- "Macaca mulatta"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Macaca ira"] <- "Macaca nemestrina" #Macaca ira = Macaca fascicularis
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Papio papio"] <- "Papio anubis" #Genus 
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Cercopithecus pygerythrus"] <- "Chlorocebus sabaeus" #Genus Cercopithecus pygerythrus = Chlorocebus pygerythrus
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Saimiri sciureus"] <- "Saimiri boliviensis boliviensis" #Genus 
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Cebus apella"] <- "Sapajus apella"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Callithrix jacchus"] <- "Callithrix jacchus"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Aotus nancymaae"] <- "Aotus nancymaae"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Galago crassicaudatus"] <- "Otolemur garnettii" #Genus #Otolemur crassicaudatus
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Microcebus murinus"] <- "Microcebus murinus"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Tupaia glis"] <- "Tupaia belangeri" #Genus
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Animal == "Mouse (unspecified)"] <- "Mus musculus" #Genus? Unsure 
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Animal == "Rat (unspecified)"] <- "Rattus norvegicus" #Genus? Unsure 
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Heterocephalus glaber"] <- "Heterocephalus glaber"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Urocitellus parryii"] <- "Urocitellus parryii"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Oryctolagus cuniculus"] <- "Oryctolagus cuniculus"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Putorius furo"] <- "Mustela putorius furo"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Canis familiaris"] <- "Canis latrans" #Genus 
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Felis catus"] <- "Felis catus"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Sus scrofa"] <- "Sus scrofa"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Dasypus novemcinctus"] <- "Dasypus novemcinctus"
Heffner_Masterton_1975_TableI$species_sci[Heffner_Masterton_1975_TableI$Species == "Monodelphis domestica"] <- "Monodelphis domestica"

# Reorder the columns to make "species_sci" the first column
Heffner_Masterton_1975_TableI <- Heffner_Masterton_1975_TableI[, c("species_sci", setdiff(names(Heffner_Masterton_1975_TableI), "species_sci"))]

# Emit a dedicated dexterity-only input for the behaviour merge (species_sci +
# value). Written BEFORE the column is dropped below. This is NOT listed in
# build_data.R trait_files, so it feeds only __merging_behaviour/, never the app
# directly (the app gets dexterity once, from behaviour_long.csv).
write_xlsx(data.frame(
  species_sci = Heffner_Masterton_1975_TableI$species_sci,
  Species     = Heffner_Masterton_1975_TableI$Species,
  Dexterity   = Heffner_Masterton_1975_TableI$`Digital dexterity`,
  stringsAsFactors = FALSE, check.names = FALSE),
  paste0(folder_path, "dexterity_heffner.xlsx"))

# Drop the digital-dexterity rating from the app-facing table: it now lives once,
# deduplicated, in the behaviour merge (__merging_behaviour/ -> behaviour_long.csv,
# Measure "Dexterity"). This table keeps only the corticospinal-tract anatomy.
Heffner_Masterton_1975_TableI[["Digital dexterity"]] <- NULL

# Write the dataframe to an Excel file
write_xlsx(Heffner_Masterton_1975_TableI, paste0(folder_path, "dexterity_corticospinaltract.xlsx"))
