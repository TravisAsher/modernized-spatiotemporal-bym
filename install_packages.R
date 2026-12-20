# install_packages.R
# Run this script once to install all dependencies for the Ohio BYM Spatio-Temporal Model

# 1. Install standard CRAN packages
cran_packages <- c("sf", "spdep", "lattice", "abind", "fields", "here", "tidyverse")
new_cran <- cran_packages[!(cran_packages %in% installed.packages()[, "Package"])]
if (length(new_cran)) {
  install.packages(new_cran, repos = "https://r-project.org")
}

# 2. Install INLA from its official non-CRAN repository
if (!("INLA" %in% installed.packages()[, "Package"])) {
  install.packages(
    "INLA",
    repos = c(getOption("repos"), INLA = "https://r-inla-download.org"),
    dep = TRUE
  )
}
