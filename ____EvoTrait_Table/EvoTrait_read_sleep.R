# Evo Trait: sleep & torpor -> sleep.xlsx for the trait table.
# Reads the one table (__compiled/compiled_long.csv.gz, dataset "Sleep & torpor", served from data
# points since step 19; before that __merging_sleep/sleep_wide.csv), not single source TSVs, because the
# traits come from four papers (Eagleman & Vaughn 2021 REM%, Herculano-Houzel 2015 daily sleep,
# Lyamin et al. 2008 cetacean SWS, Ruf & Geiser 2015 torpor). Emits a per-cell *_Source column for
# each trait (trait->source is 1:1 in this build). Correlatable side-by-side with the other trait
# tables on species_sci.
library(readxl); library(writexl)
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

tb <- read.csv(gzfile("./__compiled/compiled_long.csv.gz"), stringsAsFactors = FALSE, check.names = FALSE)
tb <- tb[tb$Dataset == "Sleep & torpor" & !nzchar(ifelse(is.na(tb$Subspecies), "", tb$Subspecies)), c("Species", "Variable", "Value")]
d <- reshape(tb, idvar = "Species", timevar = "Variable", direction = "wide")
names(d) <- sub("^Value[.]", "", names(d))

# trait -> primary-source label (shown as the app's per-cell Source)
src <- c(
  REM_sleep_pct     = "Eagleman & Vaughn 2021 (REM sleep)",
  Sleep_h_day       = "Herculano-Houzel 2015 (daily sleep)",
  SWS_total_pct     = "Lyamin et al. 2008 (cetacean slow-wave sleep)",
  USWS_pctTST       = "Lyamin et al. 2008 (cetacean slow-wave sleep)",
  Torpor_type       = "Ruf & Geiser 2015 (torpor/hibernation)",
  Torpor_Tb_min_C   = "Ruf & Geiser 2015 (torpor/hibernation)",
  Torpor_bout_max_h = "Ruf & Geiser 2015 (torpor/hibernation)"
)
traits <- intersect(names(src), names(d))   # traits actually present in the merge

out <- data.frame(species_sci = d$Species, Species = d$Species,
                  stringsAsFactors = FALSE, check.names = FALSE)
for (t in traits) {
  v <- as.character(d[[t]]); v[v == ""] <- NA
  out[[t]] <- v
  out[[paste0(t, "_Source")]] <- ifelse(is.na(v), NA, unname(src[t]))
}

write_xlsx(out, paste0(folder_path, "sleep.xlsx"))
cat("sleep.xlsx:", nrow(out), "rows;",
    paste(sprintf("%s=%d", traits, sapply(traits, function(t) sum(!is.na(out[[t]])))), collapse = ", "), "\n")
