# ---------------------------
# Description : main app's entry point
# Author : Serge Zaugg
# ---------------------------

library(shiny)
library(bslib)
library(dplyr)
library(purrr)
library(tibble)
library(ggplot2)
library(metafor)
library(thematic)

source("src/utils_sim.R")
source("src/utils_plots.R")
source("src/utils_styles.R")
source("src/ui_page_sim_01.R")
source("src/ui_page02.R")
source("src/ui_page03.R")
source("src/server_page01.R")
source("contents/text_for_pages.R")

# Tell shiny where to find contents
addResourcePath("contents", "contents")

# Enable automatic ggplot theming
thematic::thematic_shiny()

ui <- tagList(
  # get CSS styles 
  includeCSS("styles/styles.css"),
  # custom footer note 
  app_custom_footer(text = "v1.0.3 - © 2026 Serge Zaugg"),
  
  navbarPage(
    # custom formatted title
    title = app_custom_title(text = "Underpowered Research Undermines Science"),
    # main app's theme (initial)
    theme = bs_theme(version = 5, 
      bootswatch = "cerulean", 
      primary = "#B5A18B", secondary = "#B5A18B",
      bg = "#EBE3DA", fg = "#191612"
    ),

    navbar_options = navbar_options(theme = "auto"),
    # pages
    ui_page_sim_01(id = "fe1"),
    ui_page_sim_01(id = "dev1"),
    ui_page02(),
    ui_page03(),
    # elements right of navbar
    nav_spacer(),
    nav_item(app_custom_theme_title("Theme")),
    nav_item(input_dark_mode(id = "dark_mode", mode = "light")),
    # nav_item(input_dark_mode(id = NS("fe1")("dark_mode"), mode = "light"))
    
  )
)

server <- function(input, output, session) {
  server_page01(id = "fe1")
  server_page01(id = "dev1")
}

# Run the application
shinyApp(ui = ui, server = server)
