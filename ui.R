library(shiny)

ui <- fluidPage(
  
  titlePanel("Demo Bioinformatics-Style Shiny App"),
  
  sidebarLayout(
    sidebarPanel(
      sliderInput(
        inputId = "n",
        label = "Number of observations:",
        min = 10,
        max = 500,
        value = 100
      ),
      selectInput(
        inputId = "dist",
        label = "Distribution:",
        choices = c("Normal", "Poisson", "Uniform"),
        selected = "Normal"
      )
    ),
    
    mainPanel(
      tabsetPanel(
        tabPanel("Plot", plotOutput("distPlot")),
        tabPanel("Summary", verbatimTextOutput("summary")),
        tabPanel("Data", tableOutput("dataTable"))
      )
    )
  )
)
