
source("R/data_loader.R")
source("R/preprocessing.R")
source("R/pca_denoising.R")
source("deep_learning/autoencoder.R")

data <- generate_ecg()
noisy <- add_noise_advanced(data$signal)

# PCA
clean_pca <- pca_denoise_windowed(noisy)

# DL
library(keras)
model <- build_autoencoder(1)
model %>% fit(as.matrix(noisy), as.matrix(data$signal), epochs=5, verbose=0)
clean_dl <- model %>% predict(as.matrix(noisy))

cat("Pipeline complete\n")
