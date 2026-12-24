# Run from the project root. Start a clean R process for each analysis so
# masked functions and fitted objects cannot leak into the next document.
files <- c("01-methods.Rmd", "02-rq1.Rmd", "03-rq2.Rmd", "04-rq3.Rmd")
if ("--from-rankings" %in% commandArgs(TRUE)) files <- files[-1]
stopifnot(file.exists(".here"), dir.exists("data/derived/public"))
dir.create("data/scratch", recursive = TRUE, showWarnings = FALSE)
stopifnot(rmarkdown::pandoc_available())
for (file in files) {
  message("Rendering ", file)
  render <- 'rmarkdown::render(commandArgs(TRUE)[1], output_dir="data/scratch", quiet=TRUE)'
  status <- system2(file.path(R.home("bin"), "Rscript"),
                    c("--vanilla", "-e", shQuote(render), file.path("procedure/code", file)))
  if (status != 0) stop("Rendering failed for ", file)
}

# Inventory the files available locally, including optional source extracts.
scratch <- "data/scratch"
paths <- list.files(scratch, pattern = "\\.(html|png|svg|csv)$", recursive = TRUE)
paths <- paths[grepl("^(0[1-4]-[^/]+\\.html|tables/[^/]+\\.csv|plots/[^/]+\\.(png|svg))$", paths)]
inventory <- data.frame(path = dirname(paths), name = basename(paths))
inventory$publication_copy <- paths %in% list.files("results", pattern = "\\.csv$", recursive = TRUE)
write.csv(inventory, file.path(scratch, "scratch_index.csv"), row.names = FALSE)
