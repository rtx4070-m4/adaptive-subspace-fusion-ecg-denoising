
mse <- function(x,y) mean((x-y)^2)

snr <- function(signal, noise) {
  return(10*log10(sum(signal^2)/sum(noise^2)))
}
