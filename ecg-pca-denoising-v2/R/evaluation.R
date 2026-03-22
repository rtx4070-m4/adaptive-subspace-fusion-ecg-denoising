
mse <- function(x,y) mean((x-y)^2)
snr <- function(signal, noise) 10*log10(sum(signal^2)/sum(noise^2))
corr_coef <- function(x,y) cor(x,y)
