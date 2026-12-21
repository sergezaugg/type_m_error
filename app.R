# ---------------------------
# Description : main app's entry point
# Author : Serge Zaugg
# ---------------------------

library(shiny)
library(bslib)
library(dplyr)
library(tidyr)
library(purrr)
library(tibble)
library(ggplot2)
library(metafor)
library(thematic)

source("src/utils_sim.R")
source("src/utils_plots.R")
source("src/utils_styles.R")
source("src/ui_page_sim_01_fe.R")
source("src/ui_page_sim_02_re.R")
source("src/ui_page02.R")
source("src/ui_page03.R")
source("src/server_page_01_fe.R")
source("src/server_page_02_re.R")
source("contents/text_for_pages.R")

# Tell shiny where to find contents
addResourcePath("contents", "contents")

# Enable automatic ggplot theming
thematic::thematic_shiny()
ggplot2::theme_set(theme_linedraw())

ui <- tagList(
  # get CSS styles 
  includeCSS("styles/styles.css"),
  # custom footer note 
  app_custom_footer(text = "v1.0.6 - © 2026 Serge Zaugg"),
  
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
    ui_page_sim_01_fe(id = "fe1"),
    ui_page_sim_02_re(id = "re1"),
    ui_page02(),
    ui_page03(),
    # elements right of navbar
    nav_spacer(),
    nav_item(app_custom_theme_title("Theme")),
    nav_item(input_dark_mode(mode = "light")),
  )
)

server <- function(input, output, session) {
  server_page_01_fe(id = "fe1")
  server_page_02_re(id = "re1")
}

# Run the application
shinyApp(ui = ui, server = server)
