# Modernized Spatio-Temporal BYM Model

This repository contains a modernized workflow for a Spatio-Temporal Besag-York-Mollié (BYM) spatial model in R, analyzing 21 years of Ohio respiratory mortality data.

## Key Visualizations

### County-Level Baseline Spatial Relative Risk
![Baseline Spatial Relative Risk of Respiratory Mortality](./images/ohio_relative_risk_map.png)

### Statewide Respiratory Mortality Trend
![Statewide Respiratory Mortality Trend](./images/statewide_mortality_trend.png)

---

## Repository Contents

* **`Modernized-Spatio-Temporal-BYM-Model.html`**: The resulting `.html` report generated from knitting the RMarkdown file.
  * [Open the Live BYM Model (HTML)](https://travisasher.github.io/modernized-spatiotemporal-bym/Modernized-Spatio-Temporal-BYM-Model.html)
* **`Modernized Spatio-Temporal BYM Model.pdf`**: A PDF version of the RMarkdown file displaying the executed code chunks and outputs.
  * [Download Printable Version (PDF)](./Modernized-Spatio-Temporal%20BYM-Analysis_Ohio_Respiratory_Mortality.pdf)
* **`Modernized Spatio-Temporal BYM Model.Rmd`**: A presentation-ready RMarkdown notebook formatting the narrative and individual code chunks.
  * [View RMarkdown Notebook (`.Rmd`)](./Modernized%20Spatio-Temporal%20BYM%20Model.Rmd)
* **`Modernized Spatio-Temporal BYM Model.R`**: The standalone R script containing the full end-to-end modeling and figure-export pipeline.
  * [View Standalone R Script (`.R`)](./Modernized%20Spatio-Temporal%20BYM%20Model.R)
* **`install_packages.R`**: Run this script once to install all CRAN and non-CRAN (`R-INLA`) dependencies for the Ohio BYM Spatio-Temporal Model.
  * [Install Dependencies (`.R`)](./install_packages.R)
* **`download_data.R`**: Run this script once to fetch Ohio respiratory mortality dataset (`OhioRespMort.csv`) and U.S. Census TIGER/Line county shapefile (`tl_2010_39_county00.shp`) from public sources to use for the Ohio BYM Spatio-Temporal Model.
  * [Download Public Benchmark Data (`.R`)](./download_data.R)


## Setup and Reproduction

1. **Install Dependencies:** Because `INLA` is hosted outside standard CRAN, run the included setup script once:
   ```r
   source("install_packages.R")
   ```
2. **Download Public Benchmark Data:** Fetch the Ohio respiratory mortality dataset (`OhioRespMort.csv`) and U.S. Census TIGER/Line county shapefile (`tl_2010_39_county00.shp`) into `Ohio_data/Ohio_data/`:
   ```r
   source("download_data.R")
   ```
3. **Run the Analysis:** Open the repository root as your working directory and execute:
   ```r
   source("Modernized Spatio-Temporal BYM Model.R")
   ```


*Note: A deeper technical breakdown and extended model diagnostics are planned for a future update.*
