# ---------------------------
# Description : page 2
# Author : Serge Zaugg
# ---------------------------

# second page

ui_page02 <- function(){ 
  
  tabPanel(
    "Scope & Limitations",
    fluidRow(
      column(
        width = 12,
        wellPanel(
          style = "height: 760px;",
          h5("Scope"),
          ptext$scope_tx,
          h5("Limitations"),
          ptext$limitation_tx
        )
      )
    )
  )
  
}