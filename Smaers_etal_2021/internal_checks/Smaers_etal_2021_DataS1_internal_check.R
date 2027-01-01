## Smaers_etal_2021_DataS1_internal_check.R
##
## Within-paper checks for the Smaers et al. 2021 build: Data S1 counts and
## completeness against the article text, exponentiation anchors for the
## ln(grams) reading, Table S1 citation counts, references-lookup coverage,
## and species-key proposal coverage. Cross-paper value comparisons are not
## made here; they belong in Evo-Trait-Data-restricted.

options(scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  stop("Run with Rscript file.R.", call. = FALSE)
})
check_dir <- dirname(.sp)
paper_dir <- dirname(check_dir)
base <- local({ d <- paper_dir
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  d })

read_item <- function(...) utils::read.csv(..., stringsAsFactors = FALSE,
                                           encoding = "UTF-8", check.names = FALSE)
data <- read_item(file.path(paper_dir, "Smaers_etal_2021_DataS1.csv"))
table_s1 <- read_item(file.path(paper_dir, "Smaers_etal_2021_TableS1.csv"))
refs <- read_item(file.path(paper_dir, "reference_tables",
                            "Smaers_etal_2021_TableS1_references.csv"))
proposed <- read_item(file.path(paper_dir, "reference_tables",
                                "Smaers_etal_2021_species_key_proposed.csv"))
general_key <- read_item(file.path(base, "_keys", "General", "species_key.csv"))

homo <- data[data$taxon_as_published == "Homo sapiens", ]
burramys <- data[data$taxon_as_published == "Burramys parvus", ]
is_extinct <- startsWith(data$extinct_status_as_published, "extinct")

checks <- data.frame(
  check = c(
    "Data S1 rows",
    "extant rows (no Fossil_ prefix)",
    "extinct rows (Fossil_ prefix)",
    "unique species labels",
    "missing Body values",
    "missing Brain values",
    "non-binomial fossil labels",
    "Homo sapiens body mass after exp (g)",
    "Homo sapiens brain mass after exp (g)",
    "Burramys parvus brain mass after exp (g)",
    "Table S1 clade-source rows",
    "Table S1 distinct cited references",
    "references lookup rows",
    "Table S1 references missing from lookup",
    "species-key proposed rows",
    "Data S1 taxa already in General species key (variant_name)",
    "Data S1 taxa covered by General key or proposal"),
  expected = c(1418, 1311, 107, 1418, 0, 0, 9, 65000, 1330, 1,
               115, 63, 63, 0, 507, 911, 1418),
  observed = c(
    nrow(data),
    sum(!is_extinct),
    sum(is_extinct),
    length(unique(data$species_label_as_published)),
    sum(is.na(data$Body_ln_g)),
    sum(is.na(data$Brain_ln_g)),
    sum(is_extinct & data$taxon_rank_as_published != "species"),
    round(homo$Body_Mass.g),
    round(homo$Brain_Mass.g),
    round(burramys$Brain_Mass.g),
    nrow(table_s1),
    length(unique(table_s1$reference_number)),
    nrow(refs),
    length(setdiff(unique(table_s1$reference_number), refs$ref_key)),
    nrow(proposed),
    sum(data$taxon_as_published %in% general_key$variant_name),
    sum(data$taxon_as_published %in%
          c(general_key$variant_name, proposed$variant_name))),
  stringsAsFactors = FALSE)
checks$status <- ifelse(checks$expected == checks$observed, "pass", "FAIL")
print(checks)
stopifnot(all(checks$status == "pass"))

utils::write.csv(checks,
                 file.path(check_dir, "Smaers_etal_2021_DataS1_internal_check.csv"),
                 row.names = FALSE, na = "", fileEncoding = "UTF-8")
message("All ", nrow(checks), " internal checks pass.")
