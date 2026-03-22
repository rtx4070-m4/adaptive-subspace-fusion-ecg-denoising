
pca_denoise_windowed <- function(signal, window_size=50, var_threshold=0.95) {
  n <- length(signal)
  segments <- embed(signal, window_size)
  X <- scale(segments, center=TRUE, scale=FALSE)

  cov_mat <- cov(X)
  eig <- eigen(cov_mat)

  var_explained <- cumsum(eig$values) / sum(eig$values)
  k <- which(var_explained >= var_threshold)[1]

  V <- eig$vectors[,1:k]
  X_recon <- X %*% V %*% t(V)

  reconstructed <- rep(0, n)
  counts <- rep(0, n)

  for(i in 1:nrow(X_recon)) {
    reconstructed[i:(i+window_size-1)] <- reconstructed[i:(i+window_size-1)] + X_recon[i,]
    counts[i:(i+window_size-1)] <- counts[i:(i+window_size-1)] + 1
  }

  return(reconstructed / counts)
}
