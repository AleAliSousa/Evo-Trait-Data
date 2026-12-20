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
setwd(file.path(.evom1_repo, "__Public", "comparative-data"))

# Get data
library(tidyverse)
library(readxl)

# Get all filenames from directory 
tsv_directory_list <- list.files(file.path(.evom1_repo, "__Public", "comparative-data"))

# Filter files to include only those that end with ".tsv" 
tsv_names <- tsv_directory_list[grep("\\.tsv$", tsv_directory_list)]

# Get Item Code by removing end with ".tsv"
item_encoded_names <-  sub("\\.tsv$", "", tsv_names)

# Read Excel file with item name and item encoded TSVs
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(.evom1_repo, "_helpers", "item_registry.R")))) source(file.path(.evom1_repo, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
filecodes <- evom1_registry_items(table = "main", na_empty = TRUE)

# List of item names
item_name <- filecodes$"Item name"[match(item_encoded_names,filecodes$"Item encoded")]

# Initialize an empty list to store tsvs as data frames
tsv_data_list <- list()

# Loop through item names, read tables from TSVs, and store as data frames in the list, row.names = NULL
for (i in seq_along(item_name)) {
  if (is.na(item_name[i])) {
    # This .tsv's encoded filename has no matching 'Item name' in the item registry (e.g. a
    # stale/orphaned file left over from an earlier naming convention). Skip it instead of
    # crashing on a literal "NA.tsv" path.
    warning("Skipping '", tsv_names[i], "': no matching 'Item name' found in the item registry for its 'Item encoded'.")
    next
  }
  cat("Processing item:", item_name[i], "\n")  # Print item name

  item_encoded <- filecodes$"Item encoded"[match(item_name[i], filecodes$"Item name")]
  
  # Construct the file path
  file_path <- paste0(.evom1_repo, "/__Public/comparative-data/", item_encoded, ".tsv")
  
  # Read the first few lines to check if it starts with "table"
  first_lines <- readLines(file_path, n = 5)
  starts_with_table <- any(startsWith(tolower(first_lines), "table"))
  
  # Apply different rules based on whether the file starts with "table"
  if (starts_with_table) {
    item_data <- read.delim(file = file_path, sep = "\t", header = TRUE, stringsAsFactors = FALSE, check.names = FALSE, row.names = NULL, skip = 1)
  } else {
    item_data <- read.delim(file = file_path, sep = "\t", header = TRUE, stringsAsFactors = FALSE, check.names = FALSE, row.names = NULL)
  }
  
  # Store the data frame in the list with the corresponding item name
  tsv_data_list[[item_name[i]]] <- item_data
}

list2env(tsv_data_list, envir = environment()) # Make the dataframes available in the environment


# One by one version
# Read the "Traits" sheet from the Excel file
## The species-metadata workbook is in no repository: it stays in the OneDrive folder `Species/` (next to, not inside, the
## repositories). EVOM1_SPECIES_DIR overrides that folder.
species_dir <- Sys.getenv("EVOM1_SPECIES_DIR", "")
if (!nzchar(species_dir)) species_dir <- "~/Library/CloudStorage/OneDrive-AllenInstitute/Species"
species_meta <- file.path(path.expand(species_dir), "Mammalian M1 Evo - Species metadata.xlsx")
if (!file.exists(species_meta))
  stop("Species metadata workbook not found: ", species_meta, " (set EVOM1_SPECIES_DIR to the folder that holds it).", call. = FALSE)
traits_data <- read_excel(species_meta, sheet = "Traits")
# Read the
traits_data$species_sci

# "Species" column exists in i <- 1:5
i <- 5  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Species", and the number of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)]))


# "Species" column exists in i <- 1:5
i <- 5  # Change this to the desired index
# Step 1: Check if a column called 'Species' exists
species_column_exists <- "Species" %in% colnames(tsv_data_list[[i]])
print(paste("Step 1: For i=", i, names(tsv_data_list)[i], ", a column called 'Species' exists:", species_column_exists))
# Step 2: Extract 'Species' column and replace underscores (if present) with spaces
species_column <- gsub("_", " ", tsv_data_list[[i]]$Species)
# Step 3: Match 'Species' column with traits_data$species_sci
matched_indices <- match(species_column, traits_data$species_sci)
# Step 4: Count the number of matched values at the level of subspecies
num_subspecies_matches <- sum(!is.na(matched_indices))
print(paste("Step 4: Number of matched values at the level of subspecies:", num_subspecies_matches))
# Step 5: Extract the list of matched values
matched_values <- na.omit(traits_data$species_sci[matched_indices])
print(paste("Step 5: List matched at the level of subspecies:", matched_values))

# Assuming tsv_data_list[[5]] is the fifth dataframe in the list
i <- 5  # Change this to the desired index
# Step 1: Identify relevant columns species info in the current dataframe
relevant_columns <- colnames(tsv_data_list[[i]]) %>%
  tolower() %>%
  grep("species|genus species|binomial", ignore.case = TRUE, value = TRUE)
# Check if any relevant columns exist with species info
relevant_column_exists <- length(relevant_columns) > 0
print(paste("Step 1: For", names(tsv_data_list)[i], ", relevant columns including terms 'Species,' 'Genus species,' 'Binomial' exist:", relevant_column_exists))
# Step 2: Extract species info column and replace underscores (if present) with spaces
relevant_columns <- gsub("_", " ", tsv_data_list[[i]]$Species)
# Step 3: Match species info column with traits_data$species_sci
matched_indices <- match(species_column, traits_data$species_sci)
# Step 4: Count the number of matched values at the level of subspecies
num_subspecies_matches <- sum(!is.na(matched_indices))
print(paste("Step 4: Number of matched values at the level of subspecies:", num_subspecies_matches))
#the number of matched values at the level of subspecies is:
sum(!is.na(tsv_data_list[[i]]$Species[match(traits_data$species_sci, tsv_data_list[[i]]$Species)]))
# Step 5: Extract the list of matched values
matched_values <- na.omit(traits_data$species_sci[matched_indices])
cat("Step 5: List matched at the level of subspecies:", paste(matched_values))



# "Species" column BUT needs to be combined with "Genus" column in i <- 6 (DO LATER)
i <- 6  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Species", and the number of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)]))

# "Species" column exists in i <- 7 (DUPLICATES -- CANNOT HAVE A BACKWARDS MATCH) 
i <- 7  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Species", and the number of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)]))

# "Species" column exists in i <- 7 (BACKWARDS MATCH CORRECTED HERE ONLY) 
i <- 7  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Species", and the number of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(tsv_data_list[[i]]$Species[match(traits_data$species_sci, tsv_data_list[[i]]$Species)])), ". This is the list matched at the level of subspecies:", na.omit(tsv_data_list[[i]]$Species[match(traits_data$species_sci, tsv_data_list[[i]]$Species)]))

# "Genus species" column in i <- 8
i <- 8  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Genus species", and the number of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Genus species' exists:", "Genus species" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(tsv_data_list[[i]]$"Genus species", traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(tsv_data_list[[i]]$"Genus species", traits_data$species_sci)]))

# "Species" column exists in i <- 9 BUT replace underscores "_" with spaces when performing the match
i <- 9  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Species",
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(gsub("_", " ", tsv_data_list[[i]]$Species), traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(gsub("_", " ", tsv_data_list[[i]]$Species), traits_data$species_sci)]))

# "Species" column exists in i <- 10,11 
i <- 11  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Species", and the number of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)]))

# "Binomial" column exists in i <- 12 AND BUT replace underscores "_" with spaces when performing the match
i <- 12  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Binomial",
cat("For", names(tsv_data_list)[i], ", a column called 'Binomial' exists:", "Binomial" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(gsub("_", " ", tsv_data_list[[i]]$Binomial), traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(gsub("_", " ", tsv_data_list[[i]]$Binomial), traits_data$species_sci)]))

# "Species" column exists in i <- 13:15
i <- 15  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Species", and the number of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)]))

# Individual values in i <- 16:17 (DO LATER)
i <- 17  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Species", and the number of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)]))

# "Species" column exists in i <- 18:23
i <- 23  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Species", and the number of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)]))

# "Species" column exists in i <- 24 BUT replace underscores "_" with spaces and replace "*" with "" when performing the match
i <- 24  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Species",
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(gsub("*", "", gsub("_", " ", tsv_data_list[[i]]$Species)), traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(gsub("_", " ", tsv_data_list[[i]]$Species), traits_data$species_sci)]))

# "Species name" column exists in i <- 25:26
i <- 26  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Species name", and the number of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species name' exists:", "Species name" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(tsv_data_list[[i]]$"Species name", traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(tsv_data_list[[i]]$"Species name", traits_data$species_sci)]))

# "Species" column exists in i <- 27:29 AREA DATA NOT SPECIES
i <- 29  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Species", and the number of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)]))

# "Species" column exists in i <- 31:33
i <- 33  # Change this to the desired index
# Print a summary stating the dataframe name, the existence of a column "Species", and the number of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and the number of matched values at the level of subspecies is:", sum(!is.na(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)])), ". This is the list matched at the level of subspecies:", na.omit(traits_data$species_sci[match(tsv_data_list[[i]]$Species, traits_data$species_sci)]))

# GENUS
# "Species" column exists in i <- 1:5
i <- 4  # Change this to the desired index
# Extract the first term before the space in tsv_data_list[[i]]$Species and traits_data$species_sci
genus_terms_tsv <- gsub(" .*", "", tsv_data_list[[i]]$Species)
genus_terms_traits <- gsub(" .*", "", traits_data$species_sci)
# Check if there are any matches at the Genus level
has_genus_matches <- any(genus_terms_traits %in% genus_terms_tsv)
# Get the number of matched values at the Genus level
num_genus_matches <- sum(genus_terms_traits %in% genus_terms_tsv)
# Print the result with the list of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and there are", num_genus_matches, "matches at the Genus level:", has_genus_matches, ". This is the list matched at the level of genus:", toString(genus_terms_traits[genus_terms_traits %in% genus_terms_tsv]), "\n")

# "Species" column exists in i <- 7 (CORRECTED FOR BACKWARDS MATCH FROM HERE ON)
i <- 7  # Change this to the desired index
# Extract the first term before the space in tsv_data_list[[i]]$Species and traits_data$species_sci
genus_terms_tsv <- gsub(" .*", "", tsv_data_list[[i]]$Species)
genus_terms_traits <- gsub(" .*", "", traits_data$species_sci)
# Check if there are any matches at the Genus level
has_genus_matches <- any(genus_terms_traits %in% genus_terms_tsv)
# Get the number of matched values at the Genus level
num_genus_matches <- sum(genus_terms_traits %in% genus_terms_tsv)
# Print the result with the list of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and there are", num_genus_matches, "matches at the Genus level:", has_genus_matches, ". This is the list matched at the level of genus:", toString(genus_terms_traits[genus_terms_traits %in% genus_terms_tsv]), "\n")

# "Genus species" column in i <- 8
i <- 8  # Change this to the desired index
# Extract the first term before the space in tsv_data_list[[i]]$"Genus species" and traits_data$species_sci
genus_terms_tsv <- gsub(" .*", "", tsv_data_list[[i]]$"Genus species")
genus_terms_traits <- gsub(" .*", "", traits_data$species_sci)
# Check if there are any matches at the Genus level
has_genus_matches <- any(genus_terms_traits %in% genus_terms_tsv)
# Get the number of matched values at the Genus level
num_genus_matches <- sum(genus_terms_traits %in% genus_terms_tsv)
# Print the result with the list of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Genus species' exists:", "Genus species" %in% colnames(tsv_data_list[[i]]), "and there are", num_genus_matches, "matches at the Genus level:", has_genus_matches, ". This is the list matched at the level of genus:", toString(genus_terms_traits[genus_terms_traits %in% genus_terms_tsv]), "\n")

# "Species" column exists in i <- 9 BUT replace underscores "_" with spaces when performing the match
i <- 9  # Change this to the desired index
# Extract the first term before the UNDERSCORE in tsv_data_list[[i]]$"Species" and the first term before the space in traits_data$species_sci
genus_terms_tsv <- gsub("_.*", "", tsv_data_list[[i]]$"Species")
genus_terms_traits <- gsub(" .*", "", traits_data$species_sci)
# Check if there are any matches at the Genus level
has_genus_matches <- any(genus_terms_traits %in% genus_terms_tsv)
# Get the number of matched values at the Genus level
num_genus_matches <- sum(genus_terms_traits %in% genus_terms_tsv)
# Print the result with the list of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and there are", num_genus_matches, "matches at the Genus level:", has_genus_matches, ". This is the list matched at the level of genus:", toString(genus_terms_traits[genus_terms_traits %in% genus_terms_tsv]), "\n")

# "Species" column exists in i <- 10:11 (CORRECTED FOR BACKWARDS MATCH FROM HERE ON)
i <- 11  # Change this to the desired index
# Extract the first term before the space in tsv_data_list[[i]]$Species and traits_data$species_sci
genus_terms_tsv <- gsub(" .*", "", tsv_data_list[[i]]$Species)
genus_terms_traits <- gsub(" .*", "", traits_data$species_sci)
# Check if there are any matches at the Genus level
has_genus_matches <- any(genus_terms_traits %in% genus_terms_tsv)
# Get the number of matched values at the Genus level
num_genus_matches <- sum(genus_terms_traits %in% genus_terms_tsv)
# Print the result with the list of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and there are", num_genus_matches, "matches at the Genus level:", has_genus_matches, ". This is the list matched at the level of genus:", toString(genus_terms_traits[genus_terms_traits %in% genus_terms_tsv]), "\n")

# "Binomial" column exists in i <- 12 AND BUT replace underscores "_" with spaces when performing the match
i <- 12  # Change this to the desired index
# Extract the first term before the space in tsv_data_list[[i]]$"Binomial" and traits_data$species_sci
genus_terms_tsv <- gsub("_.*", "", tsv_data_list[[i]]$"Binomial")
genus_terms_traits <- gsub(" .*", "", traits_data$species_sci)
# Check if there are any matches at the Genus level
has_genus_matches <- any(genus_terms_traits %in% genus_terms_tsv)
# Get the number of matched values at the Genus level
num_genus_matches <- sum(genus_terms_traits %in% genus_terms_tsv)
# Print the result with the list of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Binomial' exists:", "Binomial" %in% colnames(tsv_data_list[[i]]), "and there are", num_genus_matches, "matches at the Genus level:", has_genus_matches, ". This is the list matched at the level of genus:", toString(genus_terms_traits[genus_terms_traits %in% genus_terms_tsv]), "\n")

# "Species" column exists in i <- 13 (CORRECTED FOR BACKWARDS MATCH FROM HERE ON)
i <- 15  # Change this to the desired index
# Extract the first term before the space in tsv_data_list[[i]]$Species and traits_data$species_sci
genus_terms_tsv <- gsub(" .*", "", tsv_data_list[[i]]$Species)
genus_terms_traits <- gsub(" .*", "", traits_data$species_sci)
# Check if there are any matches at the Genus level
has_genus_matches <- any(genus_terms_traits %in% genus_terms_tsv)
# Get the number of matched values at the Genus level
num_genus_matches <- sum(genus_terms_traits %in% genus_terms_tsv)
# Print the result with the list of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and there are", num_genus_matches, "matches at the Genus level:", has_genus_matches, ". This is the list matched at the level of genus:", toString(genus_terms_traits[genus_terms_traits %in% genus_terms_tsv]), "\n")

# Individual values in i <- 16:17 (DO LATER)

# "Species" column exists in i <- 18:23 (CORRECTED FOR BACKWARDS MATCH FROM HERE ON)
i <- 23  # Change this to the desired index
# Extract the first term before the space in tsv_data_list[[i]]$Species and traits_data$species_sci
genus_terms_tsv <- gsub(" .*", "", tsv_data_list[[i]]$Species)
genus_terms_traits <- gsub(" .*", "", traits_data$species_sci)
# Check if there are any matches at the Genus level
has_genus_matches <- any(genus_terms_traits %in% genus_terms_tsv)
# Get the number of matched values at the Genus level
num_genus_matches <- sum(genus_terms_traits %in% genus_terms_tsv)
# Print the result with the list of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and there are", num_genus_matches, "matches at the Genus level:", has_genus_matches, ". This is the list matched at the level of genus:", toString(genus_terms_traits[genus_terms_traits %in% genus_terms_tsv]), "\n")

# "Species" column exists in i <- 24 BUT replace underscores "_" with spaces and replace "*" with "" when performing the match
i <- 24  # Change this to the desired index
# Extract the first term before the UNDERSCORE in tsv_data_list[[i]]$"Species" and the first term before the space in traits_data$species_sci
genus_terms_tsv <- gsub("*", "",gsub("_.*", "", tsv_data_list[[i]]$"Species"))
genus_terms_traits <- gsub(" .*", "", traits_data$species_sci)
# Check if there are any matches at the Genus level
has_genus_matches <- any(genus_terms_traits %in% genus_terms_tsv)
# Get the number of matched values at the Genus level
num_genus_matches <- sum(genus_terms_traits %in% genus_terms_tsv)
# Print the result with the list of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and there are", num_genus_matches, "matches at the Genus level:", has_genus_matches, ". This is the list matched at the level of genus:", toString(genus_terms_traits[genus_terms_traits %in% genus_terms_tsv]), "\n")

# "Species" column exists in i <- 25:26 (CORRECTED FOR BACKWARDS MATCH FROM HERE ON)
i <- 26  # Change this to the desired index
# Extract the first term before the space in tsv_data_list[[i]]$Species and traits_data$species_sci
genus_terms_tsv <- gsub(" .*", "", tsv_data_list[[i]]$Species)
genus_terms_traits <- gsub(" .*", "", traits_data$species_sci)
# Check if there are any matches at the Genus level
has_genus_matches <- any(genus_terms_traits %in% genus_terms_tsv)
# Get the number of matched values at the Genus level
num_genus_matches <- sum(genus_terms_traits %in% genus_terms_tsv)
# Print the result with the list of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and there are", num_genus_matches, "matches at the Genus level:", has_genus_matches, ". This is the list matched at the level of genus:", toString(genus_terms_traits[genus_terms_traits %in% genus_terms_tsv]), "\n")

# "Species" column exists in i <- 27:29 AREA DATA NOT SPECIES

# "Species" column exists in i <- 30:33 (CORRECTED FOR BACKWARDS MATCH FROM HERE ON)
i <- 33  # Change this to the desired index
# Extract the first term before the space in tsv_data_list[[i]]$Species and traits_data$species_sci
genus_terms_tsv <- gsub(" .*", "", tsv_data_list[[i]]$Species)
genus_terms_traits <- gsub(" .*", "", traits_data$species_sci)
# Check if there are any matches at the Genus level
has_genus_matches <- any(genus_terms_traits %in% genus_terms_tsv)
# Get the number of matched values at the Genus level
num_genus_matches <- sum(genus_terms_traits %in% genus_terms_tsv)
# Print the result with the list of matched values
cat("For", names(tsv_data_list)[i], ", a column called 'Species' exists:", "Species" %in% colnames(tsv_data_list[[i]]), "and there are", num_genus_matches, "matches at the Genus level:", has_genus_matches, ". This is the list matched at the level of genus:", toString(genus_terms_traits[genus_terms_traits %in% genus_terms_tsv]), "\n")