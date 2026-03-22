
library(shiny)
source("../R/data_loader.R")
source("../R/preprocessing.R")
source("../R/pca_denoising.R")

ui <- fluidPage(
  sliderInput("k","Components",1,5,1),
  plotOutput("plot")
)

server <- function(input, output) {
  output$plot <- renderPlot({
    data <- load_ecg()
    noisy <- add_noise(data$signal)
    clean <- pca_denoise(noisy, input$k)
    plot(data$time, noisy, type='l')
    lines(data$time, clean, col='red')
  })
}

shinyApp(ui, server)
