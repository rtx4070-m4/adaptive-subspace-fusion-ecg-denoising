
library(keras)

build_autoencoder <- function(input_dim) {
  input <- layer_input(shape = input_dim)

  encoded <- input %>%
    layer_dense(64, activation='relu') %>%
    layer_dense(32, activation='relu')

  decoded <- encoded %>%
    layer_dense(64, activation='relu') %>%
    layer_dense(input_dim)

  autoencoder <- keras_model(input, decoded)
  autoencoder %>% compile(optimizer='adam', loss='mse')

  return(autoencoder)
}
