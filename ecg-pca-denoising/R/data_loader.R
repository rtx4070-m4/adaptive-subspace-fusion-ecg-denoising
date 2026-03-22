
load_ecg <- function(n = 1000) {
  t <- seq(0, 1, length.out = n)
  ecg <- sin(2*pi*5*t) + 0.5*sin(2*pi*15*t)
  return(data.frame(time=t, signal=ecg))
}
