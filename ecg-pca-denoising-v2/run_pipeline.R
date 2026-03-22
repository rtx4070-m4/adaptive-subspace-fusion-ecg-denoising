
source("R/data_loader.R")
source("R/preprocessing.R")
source("R/pca_denoising.R")
source("R/evaluation.R")

data <- generate_ecg()
noisy <- add_noise_advanced(data$signal)
clean <- pca_denoise_windowed(noisy)

cat("MSE:", mse(data$signal, clean), "\n")
cat("Correlation:", corr_coef(data$signal, clean), "\n")
