# ---------------------------
# Description : page 2
# Author : Serge Zaugg
# ---------------------------

# third page

ui_page03 <- function(){ 
  
  tabPanel(
    "About",
    fluidRow(
      column(
        width = 12,
        wellPanel(
          style = "height: 760px;",
          h5("Methods"),
          ptext$methods_tx,
          div(
            h5("Souce code"),
            tags$p(
              tags$a("This app's GitHub repo",
                     href = "https://github.com/sergezaugg/type_m_error",
                     target = "_blank"
              )
            )
          ),
          div(
            h5("Author"),
            tags$p(
              "Serge Zaugg (",
              tags$a("GitHub",
                     href = "https://github.com/sergezaugg",
                     target = "_blank"
              ),
              ")"
            )
          )
        )
      )
    )
  )
  
}