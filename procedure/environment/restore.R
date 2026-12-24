# From the project root, use --install only in a clean project library.
manifest <- read.csv("procedure/environment/R-packages.csv", colClasses = "character")
install <- "--install" %in% commandArgs(TRUE)
options(repos = c(CRAN = "https://cloud.r-project.org"))
if (install && !requireNamespace("remotes", quietly = TRUE)) install.packages("remotes")
for (i in seq_len(nrow(manifest))) {
  pkg <- manifest$Package[i]
  want <- manifest$Version[i]
  have <- tryCatch(as.character(packageVersion(pkg)), error = function(e) "missing")
  if (have != "missing" && package_version(have) == package_version(want)) next
  message(pkg, "  installed ", have, "  study ", want)
  if (install) {
    remotes::install_version(pkg, version = want, dependencies = FALSE, upgrade = "never")
    stopifnot(packageVersion(pkg) == package_version(want))
  }
}
