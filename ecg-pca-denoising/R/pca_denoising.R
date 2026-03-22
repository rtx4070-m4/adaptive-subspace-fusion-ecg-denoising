
pca_denoise <- function(signal, k=1) {
  X <- scale(matrix(signal, ncol=1), center=TRUE, scale=FALSE)
  cov_mat <- cov(X)
  eig <- eigen(cov_mat)
  components <- eig$vectors[,1:k, drop=FALSE]
  reconstructed <- X %*% components %*% t(components)
  return(as.numeric(reconstructed))
}
