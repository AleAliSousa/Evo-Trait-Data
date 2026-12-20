# Figure 2 top-left plotted coordinates from the paper's printed Table 1.
# The frozen Table1-a_snapshot.xlsx is the source; no plotted values are hand-entered here.
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value=TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript Figure2TopLeft.R", call.=FALSE)
})
folder <- dirname(.sp)
repo <- dirname(folder)
library(readxl)
snap <- read_excel(file.path(folder, "HerculanoHouzel_etal_2013_Table1-a_snapshot.xlsx"),
                   sheet = "Table1", range = "A2:J20", col_types = "text")
stopifnot(nrow(snap)==18L, !anyDuplicated(snap$Area))
key <- read.csv(file.path(folder, "reference_tables", "Figure2TopLeft_area_key.csv"))
stopifnot(nrow(key) == nrow(snap), !anyDuplicated(key$region),
          setequal(key$table_area, snap$Area))
s <- snap[match(key$table_area, snap$Area), ]
number <- function(x) as.numeric(gsub(",", "", sub("\\s*±.*", "", as.character(x))))
neurons <- number(s[["Neurons"]])
density <- number(s[["N/mm³"]])
stopifnot(all(is.finite(neurons)), all(is.finite(density)), all(density>0))
out <- data.frame(region=key$region, neurones=neurons,
                  `vol mm^3`=neurons/density, check.names=FALSE)
write.csv(out, file.path(folder,"HerculanoHouzel_etal_2013_Figure2TopLeft.csv"), row.names=FALSE, na="")
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(repo, "_helpers", "item_registry.R")))) source(file.path(repo, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item <- "HerculanoHouzel_etal_2013_Figure2TopLeft"
encoded <- unname(evom1_item_encoded(item, must_exist = FALSE))
stopifnot(length(encoded)==1L, !is.na(encoded), nzchar(encoded))
write.table(out, file.path(repo,"__Public","comparative-data",paste0(encoded,".tsv")),
            sep="\t",row.names=FALSE,na="",quote=FALSE)
message("Built ",nrow(out)," Figure 2 coordinates from frozen Table 1")
