# download_data.R
# Run this script once to fetch the public Ohio respiratory mortality dataset
# and U.S. Census TIGER/Line county shapefile into Ohio_data/Ohio_data/

data_dir <- file.path("Ohio_data", "Ohio_data")
dir.create(data_dir, recursive = TRUE, showWarnings = FALSE)

# 1. Download OhioRespMort.csv
csv_dest <- file.path(data_dir, "OhioRespMort.csv")
if (!file.exists(csv_dest)) {
  download.file(
    url = "https://raw.githubusercontent.com/olatunjijohnson/dataset/master/OhioRespMort.csv",
    destfile = csv_dest,
    mode = "wb"
  )
}

# 2. Download and unzip the county shapefile bundle
shp_dest <- file.path(data_dir, "tl_2010_39_county00.shp")
if (!file.exists(shp_dest)) {
  zip_temp <- tempfile(fileext = ".zip")
  download.file(
    url = "https://github.com/olatunjijohnson/dataset/raw/master/ohio_shapefile.zip",
    destfile = zip_temp,
    mode = "wb"
  )
  # Extract files directly into Ohio_data/Ohio_data/ without extra nested subfolders
  unzip(zip_temp, exdir = data_dir, junkpaths = TRUE)
  unlink(zip_temp)
}

message("Data setup complete! Files ready in: ", data_dir)
