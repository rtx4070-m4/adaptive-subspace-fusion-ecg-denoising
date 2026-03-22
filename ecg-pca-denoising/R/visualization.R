
library(ggplot2)

plot_signals <- function(t, original, noisy, clean) {
  df <- data.frame(t, original, noisy, clean)
  ggplot(df, aes(t)) +
    geom_line(aes(y=original), linetype="dashed") +
    geom_line(aes(y=noisy)) +
    geom_line(aes(y=clean)) +
    theme_minimal()
}
