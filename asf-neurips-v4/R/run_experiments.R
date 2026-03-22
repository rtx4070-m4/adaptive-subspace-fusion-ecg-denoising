
library(keras)
source("R/asf_trainable.R")
source("R/data_loader.R")

data <- load_dataset()
signal <- data$signal
noise <- rnorm(length(signal),0,0.3)
noisy <- signal + noise

model <- build_fusion_model(1)
model %>% fit(as.matrix(noisy), as.matrix(signal), epochs=10, verbose=0)

pred <- model %>% predict(as.matrix(noisy))

png("plots/fusion.png")
plot(signal,type='l')
lines(pred,col='blue')
dev.off()
