
source("R/asf_model.R")

t <- seq(0,1,length.out=1000)
signal <- sin(2*pi*5*t)
noise <- rnorm(1000,0,0.3)
noisy <- signal + noise

clean_pca <- pca_denoise(noisy)
clean_asf <- asf_denoise(noisy)

mse <- function(x,y) mean((x-y)^2)

cat("PCA MSE:", mse(signal,clean_pca), "\n")
cat("ASF MSE:", mse(signal,clean_asf), "\n")

png("plots/result.png")
plot(t,noisy,type='l',col='red')
lines(t,clean_asf,col='blue')
dev.off()
