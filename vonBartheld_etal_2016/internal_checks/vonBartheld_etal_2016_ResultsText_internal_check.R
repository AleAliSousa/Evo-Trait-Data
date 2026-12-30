## vonBartheld_etal_2016_ResultsText_internal_check.R
##
## Within-paper check for von Bartheld, Bahney & Herculano-Houzel (2016),
## J Comp Neurol 524:3865-3895: values in the paper's compilation tables
## against the values the paper's own text quotes for the same studies, and
## the ResultsText conclusions against the tables they summarise.
## Disagreements are flagged as printed; nothing is reconciled away.
## Cross-paper checks against other held items belong to a different
## programme and are not done here.
##
## Reads the five built analysis CSVs of this paper and writes
## vonBartheld_etal_2016_ResultsText_internal_check.csv beside this script.
## Run: LC_ALL=C.UTF-8 Rscript vonBartheld_etal_2016_ResultsText_internal_check.R

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R", call. = FALSE)
})
paper <- dirname(dirname(.sp))
rd <- function(item) read.csv(file.path(paper, paste0(item, ".csv")),
                              stringsAsFactors = FALSE, check.names = FALSE,
                              encoding = "UTF-8")
t1 <- rd("vonBartheld_etal_2016_Table1")
t2 <- rd("vonBartheld_etal_2016_Table2")
t4 <- rd("vonBartheld_etal_2016_Table4")
t6 <- rd("vonBartheld_etal_2016_Table6")
rt <- rd("vonBartheld_etal_2016_ResultsText")

fmt <- function(x) format(x, trim = TRUE, scientific = FALSE)
checks <- list()
add <- function(check, table_source, table_value, text_source, text_value, verdict, note)
  checks[[length(checks) + 1]] <<- data.frame(
    check = check, table_source = table_source, table_value = table_value,
    text_source = text_source, text_value = text_value, verdict = verdict,
    note = note, stringsAsFactors = FALSE)

## C1. Azevedo et al. 2009 forebrain nNNR: Table 2 (GM only row) vs text.
r <- t2[t2$author == "Azevedo et al." & t2$comments == "in GM only", ]
stopifnot(nrow(r) == 1, r$nNNR == 3.72)
add("Azevedo 2009 forebrain nNNR", "Table 2, Azevedo et al. 2009 (GM only)",
    fmt(r$nNNR), "Text (Barres discussion): 'a ratio of about 4:1 between non-neuronal:neuronal cells (3.72:1, Azevedo et al. (2009))'",
    "3.72", "AGREE", "")

## C2. Haug 1986 whole-brain numbers: Table 6 vs text p. 3877.
r <- t6[t6$reference == "Haug, 1986", ]
stopifnot(nrow(r) == 1, r$neuron_bn_min == 70, r$neuron_bn_max == 80,
          r$glia_bn_min == 40, r$glia_bn_max == 50)
add("Haug 1986 whole-brain neurons and glia", "Table 6, Haug, 1986",
    "neurons 70-80 bn; glia 40-50 bn",
    "Text p. 3877: '70-80 billion (Haug, 1986)'; 'estimated 40-50 billion glial cells for the entire human brain (Haug, 1986)'",
    "neurons 70-80 bn; glia 40-50 bn", "AGREE", "")

## C3. Blinkov & Glezer 1968 glia: Table 6 vs text p. 3877.
r <- t6[t6$reference == "Blinkov & Glezer, 1968", ]
stopifnot(nrow(r) == 1, r$glia_bn_min == 100, r$glia_bn_max == 130)
add("Blinkov & Glezer 1968 whole-brain glia", "Table 6, Blinkov & Glezer, 1968",
    "glia 100-130 bn",
    "Text p. 3877: 'Blinkov and Glezer (1968) estimated the number of glial cells in the entire human brain to be 100-130 billion'",
    "glia 100-130 bn", "AGREE", "")

## C4. Cerebellar total cells of the IF studies: Table 4 sums vs text p. 3875.
tot <- function(author) {
  n <- t4[t4$author_and_year == author & t4$cell_type == "Total neurons", ]$number_million
  o <- t4[t4$author_and_year == author & t4$cell_type == "Non-neuronal cells", ]$number_million
  (n + o) / 1000
}
az <- tot("Azevedo et al., 2009"); am <- tot("Andrade-Moraes et al., 2013")
stopifnot(az == 85, abs(am - 69.4) < 1e-9)
add("Cerebellar total cells, Azevedo et al. 2009 (Table 4 sum)",
    "Table 4: Total neurons 69 bn + Non-neuronal cells 16 bn", fmt(az),
    "Text p. 3875: 'Studies using the IF have estimated the average number of cells in the cerebellum to be between 55 and 70 billion'",
    "55-70", "FLAG",
    "As printed: the Table 4 components sum to 85 billion, above the text's 55-70 billion range for the IF studies. Not reconciled.")
add("Cerebellar total cells, Andrade-Moraes et al. 2013 (Table 4 sum)",
    "Table 4: Total neurons 54 bn + Non-neuronal cells 15.4 bn", fmt(am),
    "Text p. 3875 (same sentence)", "55-70", "AGREE",
    "The Table 4 sum falls inside the text's range; the range's failure is specific to the Azevedo et al. 2009 components (previous check).")

## C5. Pakkenberg et al. 2003 cortical GNR: implied by Table 1 vs printed in Table 2.
r1 <- t1[t1$author == "Pakkenberg et al." & t1$year == "2003", ]
r2 <- t2[t2$author == "Pakkenberg et al." & t2$year == "2003", ]
stopifnot(nrow(r1) == 1, nrow(r2) == 1, r1$G_total_bn == 39,
          r1$N_total_bn_min == 19.3, r1$N_total_bn_max == 22.8,
          r2$GNR_min == 1.56, r2$GNR_max == 2.02)
imp <- c(39 / 22.8, 39 / 19.3)
add("Pakkenberg et al. 2003 cortical GNR", "Table 2 printed GNR 1.56-2.02",
    "1.56-2.02",
    "Implied by Table 1 (G Total 39 bn over N Total 19.3-22.8 bn)",
    sprintf("%.2f-%.2f", imp[1], imp[2]), "FLAG",
    "Upper ends agree (2.02); the lower bounds differ as printed (Table 2: 1.56; Table 1 implied: 1.71). Not reconciled.")

## C6. Azevedo 2009 whole-brain neurons: Table 6 vs the ResultsText range.
r <- t6[t6$reference == "Azevedo et al., 2009", ]
rr <- rt[rt$record_id == "r0013", ]
stopifnot(nrow(r) == 1, r$neuron_bn == 86, rr$range_low_as_printed == 67,
          rr$range_high_as_printed == 86)
add("Azevedo et al. 2009 whole-brain neurons", "Table 6, Azevedo et al., 2009",
    "86 bn", "ResultsText r0013 (text p. 3877): IF studies confirmed at 67-86 billion neurons",
    "67-86 bn", "AGREE",
    "The Table 6 value is the upper end of the text's two-study range (67 = Andrade-Moraes et al. 2013, 86 = Azevedo et al. 2009).")

## C7. Maximal cerebellar GNR: Table 4 ratio vs ResultsText r0010.
n <- t4[t4$author_and_year == "Azevedo et al., 2009" & t4$cell_type == "Total neurons", ]$number_million
o <- t4[t4$author_and_year == "Azevedo et al., 2009" & t4$cell_type == "Non-neuronal cells", ]$number_million
rr <- rt[rt$record_id == "r0010", ]
stopifnot(rr$value_as_printed == 0.23)
add("Maximal cerebellar GNR (Azevedo et al. 2009)", "ResultsText r0010 (text p. 3875)",
    "0.23", "Implied by Table 4: Non-neuronal 16 bn / Total neurons 69 bn",
    sprintf("%.4f", o / n), "AGREE", "Rounds to the text's 0.23.")

## C8. Cerebellar GNR about 0.05: text basis vs Table 4 components.
rr <- rt[rt$record_id == "r0008", ]
g <- t4[t4$author_and_year == "Andersen et al., 1992" & t4$cell_type == "Glial cells", ]$number_million / 1000
stopifnot(rr$value_as_printed == 0.05, g == 3)
add("Cerebellar GNR about 0.05", "ResultsText r0008 (text p. 3875)",
    "0.05",
    "Text basis: about 3 billion glial cells 'compared with the number of neurons (about 65 billion)'; Table 4 prints Andersen et al. 1992 glia 3 bn and the Lange/Williams & Herrup total-neuron range 65-70 bn",
    sprintf("%.3f-%.3f", 3 / 70, 3 / 65), "AGREE",
    "3/65 = 0.046, as the text states; the printed total-neuron range gives 0.043-0.046.")

out <- do.call(rbind, checks)
write.csv(out, file.path(dirname(.sp), "vonBartheld_etal_2016_ResultsText_internal_check.csv"),
          row.names = FALSE, na = "", fileEncoding = "UTF-8")
print(table(out$verdict))
message("internal check: ", nrow(out), " checks written")
