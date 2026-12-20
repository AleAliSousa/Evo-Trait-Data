suppressPackageStartupMessages(library(readr))
a<-grep("^--file=",commandArgs(FALSE),value=TRUE)
here<-if(length(a))dirname(normalizePath(sub("^--file=","",a[1])))else getwd()
repo<-dirname(here)
catalog<-read_csv(file.path(here,"ManyPrimates_built_items.csv"),show_col_types=FALSE)
for(i in seq_len(nrow(catalog))){
 source(file.path(repo,catalog$reader[i]),local=new.env())
}
# Step 27: the supplementary merge is retired; the one route rebuilds the table (run, not sourced: it finds
# the repository from its own path).
if(system2(file.path(R.home("bin"),"Rscript"),shQuote(file.path(repo,"__compiled/build_compiled.R")))!=0)stop("Build failed: __compiled/build_compiled.R")
