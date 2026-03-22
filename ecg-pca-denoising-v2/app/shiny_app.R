
library(shiny)
source("../R/data_loader.R")
source("../R/preprocessing.R")
source("../R/pca_denoising.R")

ui <- fluidPage(
  sliderInput("window","Window Size",20,100,50),
  plotOutput("plot")
)

server <- function(input, output){
  output$plot <- renderPlot({
    data <- generate_ecg()
    noisy <- add_noise_advanced(data$signal)
    clean <- pca_denoise_windowed(noisy, input$window)
    plot(data$time, noisy, type='l', col='red')
    lines(data$time, clean, col='blue')
  })
}

shinyApp(ui, server)
