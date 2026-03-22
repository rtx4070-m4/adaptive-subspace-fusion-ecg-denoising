
source("R/data_loader.R")
source("R/preprocessing.R")
source("R/pca_denoising.R")

benchmark <- function(){
  data <- load_mitbih()
  noisy <- add_noise_advanced(data$signal)
  clean <- pca_denoise_windowed(noisy)

  mse_val <- mean((data$signal-clean)^2)
  return(mse_val)
}

print(benchmark())
