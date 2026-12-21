# ---------------------------
# Description : page 1
# Author : Serge Zaugg
# ---------------------------

ui_page_sim_01_fe <- function(id) { 
  
  ns <- NS(id)
  
  tabPanel(
    "Simulate (Fixed Effect)",
    fluidRow(
      column(
        width = 4,
        wellPanel(
          style = "height: 400px;",
          h5("Simulation parameters"),
          div(style = "height: 25px;"),
          fluidRow(
            column(
              width = 6,
              sliderInput(
                inputId = ns("val_n_per_group"), 
                "Sample size per group",
                min = 5, max = 200, value = 70, step = 1, ticks = FALSE,
              ),
              sliderInput(
                inputId = ns("val_true_effect"), 
                "True effect (same for all studies)",
                min = 0, max = 1, value = 0.5, step = 0.05, ticks = FALSE,
              ),
              sliderInput(
                inputId = ns("val_true_sd"), 
                "Outcome SD within studies",
                min = 0.1, max = 3, value = 1.5, step = 0.1, ticks = FALSE,
              )
            ),
            # h-space empty columns
            column(width = 1),
            # 2nd col
            column(
              width = 5,
              radioButtons(
                inputId = ns("val_alpha"), 
                 "Significance level (α)",
                 choices = c("0.01" = 0.01, "0.05" = 0.05, "0.10" = 0.10), selected = "0.05",
                 # width = "100px"
                 inline = TRUE
              ),
              radioButtons(
                inputId = ns("val_m_studies"), 
                "M studies to simulate",
                 choices = c(10, 50, 100), selected = 100,
                 # width = "100px"
                 inline = TRUE
              ),
              card(
                height = "70px",
                padding = 0,
                card_header("Std. effect size"),
                card_body(
                  h2(textOutput(outputId = ns("stand_eff_size")),
                     # style = "color: #0099ff; margin: 0; font-size: 18px;"
                     class = "custom-card-format"
                  )
                )
              ),
              card(
                height = "70px",
                padding = 0,
                card_header("Effective power"),
                card_body(
                  h2(textOutput(outputId = ns("pow_calc_pow")),
                     # style = "color: #0099ff; margin: 0; font-size: 18px;"
                     class = "custom-card-format"
                  )
                )
              ),
            )
          ),
        ),
        wellPanel(
          style = "height: 350px;",
          fluidRow(
            column(
              width = 5,
              h5("Explore datasets"),
              div(style = "height: 25px;"),
              p(ptext$info_expl_datasets_tx)
            ),
            column(
              width = 7,
              div(
                style = "text-align: right;",
                actionButton(inputId = ns("btn_rerun"), "Next data set")
              ),
              div(style = "height: 15px;"),
              plotOutput(outputId = ns("sim_plot"), height = "250px")
            )
          )
        )
      ),
      column(
        width = 4,
        wellPanel(
          style = "height: 500px;",
          fluidRow(
            column(
              width = 6,
              h5("Simulation result")
            ),
            column(
              width = 6,
              div(
                style = "text-align: right;",
                actionButton(inputId = ns("btn_rerun_sim"), "Re-run simulation")
              )
            )
          ),
          div(style = "height: 15px;"),
          plotOutput(outputId = ns("resu_plot"), height = "400px")
        ),
        wellPanel(
          style = "height: 250px;",
          fluidRow(
            column(
              width = 4,
              h6("Reference", class = "text-center"),
              card(
                height = "80px",
                padding = 0,
                card_header("True effect"),
                card_body(
                  h2(textOutput(outputId = ns("true_effect")),
                     # style = "color: #0099ff; margin: 0; font-size: 14px;"
                     class = "custom-mini-card-format"
                  )
                )
              ),
            ),
            column(
              width = 4,
              h6("All studies", class = "text-center"),
              
              card(
                height = "80px",
                padding = 0,
                card_header("Pooled effect"),
                card_body(
                  h2(textOutput(outputId = ns("poolmea_from_all")),
                     # style = "color: #0099ff; margin: 0; font-size: 14px;"
                     class = "custom-mini-card-format"
                  )
                )
              ),
              
              card(
                height = "80px",
                padding = 0,
                card_header("Bias"),
                card_body(
                  h2(textOutput(outputId = ns("estimated_abs_bias_ns")),
                     # style = "color: #0099ff; margin: 0; font-size: 14px;"
                     class = "custom-mini-card-format"
                  )
                )
              )
            ),
            column(
              width = 4,
              h6("Studies with p≤α", class = "text-center"),
              
              card(
                height = "80px",
                padding = 0,
                card_header("Pooled effect"),
                card_body(
                  h2(textOutput(outputId = ns("poolmea_from_sign")),
                     # style = "color: #0099ff; margin: 0; font-size: 14px;"
                     class = "custom-mini-card-format"
                  )
                )
              ),
              
              card(
                height = "80px",
                padding = 0,
                card_header("Bias"),
                card_body(
                  h2(textOutput(outputId = ns("estimated_abs_bias_sign")),
                     # style = "color: #0099ff; margin: 0; font-size: 14px;"
                     class = "custom-mini-card-format"
                  )
                )
              )
            )
          )
        )
      ),
      column(
        width = 4,
        wellPanel(
          style = "height: 760px;",
          h6(ptext$info_background_ti),
          p(ptext$info_background_tx),
          h6(ptext$info_thisapp_ti),
          p(ptext$info_thisapp_tx),
          h6(ptext$info_guide_ti),
          p(ptext$info_guide_tx),
          h6(ptext$info_hint_ti),
          p(ptext$info_hint_tx)
        )
      )
    )
  )
}
