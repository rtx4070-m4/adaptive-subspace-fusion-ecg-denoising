
library(plumber)
source("../R/pca_denoising.R")

#* @post /denoise
function(req){
  signal <- as.numeric(req$body)
  clean <- pca_denoise_windowed(signal)
  list(clean=clean)
}
