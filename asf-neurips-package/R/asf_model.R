
pca_denoise <- function(signal, k=5){
  X <- embed(signal, k)
  X <- scale(X, center=TRUE, scale=FALSE)
  eig <- eigen(cov(X))
  V <- eig$vectors[,1:k]
  Xr <- X %*% V %*% t(V)
  return(rowMeans(Xr))
}

autoencoder_stub <- function(signal){
  # simple smoothing as proxy
  return(stats::filter(signal, rep(1/10,10), sides=2))
}

asf_denoise <- function(signal){
  pca <- pca_denoise(signal)
  ae <- autoencoder_stub(signal)
  alpha <- 1/(1+exp(-abs(mean(signal - pca))))
  return(alpha*pca + (1-alpha)*ae)
}
