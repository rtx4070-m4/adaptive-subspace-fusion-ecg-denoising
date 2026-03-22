
library(keras)

build_fusion_model <- function(input_dim){
  input <- layer_input(shape=input_dim)

  pca_branch <- input %>% layer_dense(32, activation='linear')
  ae_branch <- input %>% layer_dense(32, activation='relu')

  concat <- layer_concatenate(list(pca_branch, ae_branch))
  fusion <- concat %>% layer_dense(1, activation='sigmoid')

  model <- keras_model(input, fusion)
  model %>% compile(optimizer='adam', loss='mse')
  return(model)
}
