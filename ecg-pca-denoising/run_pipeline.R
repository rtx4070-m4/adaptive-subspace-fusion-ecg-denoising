
source("R/data_loader.R")
source("R/preprocessing.R")
source("R/pca_denoising.R")
source("R/evaluation.R")

data <- load_ecg()
noisy <- add_noise(data$signal)
clean <- pca_denoise(noisy)

print(mse(data$signal, clean))
