
add_noise <- function(signal, noise_level=0.3) {
  noise <- rnorm(length(signal), 0, noise_level)
  return(signal + noise)
}
