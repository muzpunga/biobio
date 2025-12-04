library(shiny)

server <- function(input, output, session) {
  
  # Reactive dataset based on user inputs
  data_reactive <- reactive({
    n <- input$n
    
    if (input$dist == "Normal") {
      x <- rnorm(n)
    } else if (input$dist == "Poisson") {
      x <- rpois(n, lambda = 5)
    } else if (input$dist == "Uniform") {
      x <- runif(n)
    }
    
    data.frame(values = x)
  })
  
  # Plot
  output$distPlot <- renderPlot({
    hist(
      data_reactive()$values,
      main = paste("Histogram of", input$dist, "distribution"),
      xlab = "Value",
      breaks = 20,
      col = "steelblue",
      border = "white"
    )
  })
  
  # Summary statistics
  output$summary <- renderPrint({
    summary(data_reactive()$values)
  })
  
  # Data preview table
  output$dataTable <- renderTable({
    head(data_reactive(), 10)
  })
  
}
