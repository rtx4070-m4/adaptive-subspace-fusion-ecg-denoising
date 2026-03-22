
library(ggplot2)

plot_all <- function(t, orig, noisy, clean) {
  df <- data.frame(t, orig, noisy, clean)
  ggplot(df, aes(t)) +
    geom_line(aes(y=orig), color="black") +
    geom_line(aes(y=noisy), color="red") +
    geom_line(aes(y=clean), color="blue") +
    theme_minimal()
}
