
add_noise_advanced <- function(signal) {
  gaussian <- rnorm(length(signal),0,0.3)
  baseline <- sin(seq(0,2*pi,length.out=length(signal))) * 0.2
  return(signal + gaussian + baseline)
}
