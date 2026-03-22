
load_dataset <- function(){
  t <- seq(0,1,length.out=1000)
  signal <- sin(2*pi*5*t)
  return(data.frame(time=t, signal=signal))
}
