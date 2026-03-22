
generate_ecg <- function(n=2000) {
  t <- seq(0,1,length.out=n)
  ecg <- sin(2*pi*5*t) + 0.25*sin(2*pi*15*t)
  return(data.frame(time=t, signal=ecg))
}
