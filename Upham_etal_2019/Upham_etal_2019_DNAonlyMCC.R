# Upham et al. 2019 (MamPhy v1) DNA-only MCC tree -> tip inventory CSV + public TSV
# The frozen source is the untouched .tre download (digital-native: no _snapshot).
# A tree is not a table, so what gets databased is its TIP SET, one row per tip.
# House pipeline: frozen source -> clean here -> CSV + DOI-coded TSV.

suppressWarnings(suppressMessages({library(ape); library(readxl)}))

repo <- local({                       # step 44: root of THIS checkout = EVOM1_REPO, else the nearest folder above the script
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
setwd(repo)
folder    <- "Upham_etal_2019"
item_name <- "Upham_etal_2019_DNAonlyMCC"

# ---- read frozen source ------------------------------------------------------
f <- list.files(folder, pattern = "\\.(tre|nwk|newick|nex|tree)$",
                full.names = TRUE, ignore.case = TRUE)
if (!length(f))
  stop("No .tre in ", folder, "/ -- see ", folder, "/", folder, ".README.md for the\n",
       "  exact file to download (MamPhy_fullPosterior_BDvr_DNAonly_4098sp_",
       "topoFree_NDexp_MCC_v2_target.tre).")
src <- f[1]
txt <- readLines(src, warn = FALSE)
tr  <- if (any(grepl("#NEXUS", txt, ignore.case = TRUE))) read.nexus(src) else read.tree(src)
if (inherits(tr, "multiPhylo")) { warning("multiple trees; using the first"); tr <- tr[[1]] }

# ---- parse tip labels: Genus_species_FAMILY_ORDER ---------------------------
parts <- strsplit(tr$tip.label, "_+")
pick  <- function(i) vapply(parts, function(v) if (length(v) >= i) v[i] else NA_character_,
                            character(1))
genus <- pick(1); epithet <- pick(2)
species_sci <- ifelse(is.na(epithet), genus, paste(genus, epithet))
fam_tip <- pick(3); ord_tip <- pick(4)
tidy_case <- function(x) ifelse(is.na(x), NA_character_,
                                paste0(toupper(substring(x, 1, 1)),
                                       tolower(substring(x, 2))))

# terminal branch lengths + root-to-tip age
edge_len <- setNames(tr$edge.length, tr$edge[, 2])
term_bl  <- unname(edge_len[as.character(seq_len(Ntip(tr)))])
r2t      <- node.depth.edgelength(tr)[seq_len(Ntip(tr))]

# ---- which tips are ours? ----------------------------------------------------
ref <- read.csv("_keys/species_reference.csv", stringsAsFactors = FALSE,
                encoding = "UTF-8")$accepted_name
in_project <- tolower(species_sci) %in% tolower(trimws(ref))

df <- data.frame(
  tip_label             = tr$tip.label,
  species_sci           = species_sci,
  Genus                 = genus,
  Family_tip            = tidy_case(fam_tip),
  Order_tip             = tidy_case(ord_tip),
  terminal_branch_length = term_bl,
  root_to_tip_age        = r2t,
  in_project             = in_project,
  stringsAsFactors = FALSE)
df <- df[order(df$Order_tip, df$Family_tip, df$species_sci), ]

# ---- write analysis CSV + DOI-coded public TSV -------------------------------
write.csv(df, file.path(folder, paste0(item_name, ".csv")),
          row.names = FALSE, fileEncoding = "UTF-8")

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
filecodes    <- tryCatch(evom1_registry_items(table = "main", na_empty = TRUE),
                         error = function(e) NULL)
item_encoded <- if (!is.null(filecodes))
  filecodes$"Item encoded"[match(item_name, filecodes$"Item name")] else NA
if (is.na(item_encoded)) {
  item_encoded <- "10.1371%2Fjournal.pbio.3000494_DNAonlyMCC"
  warning("Item not yet in the item registry; using known encoded name.")
}
tsv_dir <- "__Public/comparative-data/"
if (dir.exists(tsv_dir))
  write.table(df, paste0(tsv_dir, item_encoded, ".tsv"),
              sep = "\t", row.names = FALSE, quote = TRUE, fileEncoding = "UTF-8")

# ---- checks ------------------------------------------------------------------
spread <- max(r2t) - min(r2t)
cat("Upham MamPhy DNA-only MCC:", nrow(df), "tips written\n")
cat("  root age            :", sprintf("%.2f", max(r2t)), "\n")
cat("  root-to-tip spread  :", sprintf("%.6g", spread),
    if (spread <= 1e-3 * max(r2t)) "(ultrametric)\n" else "(NOT ultrametric!)\n")
cat("  project species here:", sum(df$in_project), "\n")
if (nrow(df) > 5000)
  warning("~", nrow(df), " tips: this looks like the COMPLETED (taxonomy-imputed) tree, ",
          "not DNA-only. The DNA-only MCC tree has ~4098 tips. Do not use the completed tree.")
mars <- c("Diprotodontia", "Didelphimorphia", "Dasyuromorphia")
if (!any(df$Order_tip %in% mars))
  warning("No marsupial tips found -- this looks like a placental-only tree.")
