# ---------------------------
# Description : page 1
# Author : Serge Zaugg
# ---------------------------

ui_page_sim_02_re <- function(id) { 
  
  ns <- NS(id)
  
  tabPanel(
    "Simulate (Heterog. Effect)",
    fluidRow(
      column(
        width = 4,
        wellPanel(
          style = "height: 425px;",
          h5("Simulation parameters"),
          div(style = "height: 5px;"),
          fluidRow(
            column(
              width = 6, # ---
              sliderInput(
                inputId = ns("val_n_per_group"), 
                "Sample size per group",
                min = 5, max = 200, value = 70, step = 1, ticks = FALSE,
              ),
              
              sliderInput(
                inputId = ns("val_true_effect"), 
                "True effect Mean",
                min = 0, max = 1, value = 0.5, step = 0.05, ticks = FALSE,
              ),
              
              sliderInput(
                inputId = ns("val_between_sd"), 
                "True effect SD between studies",
                min = 0.0, max = 0.5, value = 0.1, step = 0.01, ticks = FALSE,
              ),
              
              sliderInput(
                inputId = ns("val_true_sd"), 
                "Outcome SD within studies",
                min = 0.1, max = 3, value = 1.5, step = 0.1, ticks = FALSE,
              ),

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
                card_header("Std. effect size*"),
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
                card_header("Effective power*"),
                card_body(
                  h2(textOutput(outputId = ns("pow_calc_pow")),
                     # style = "color: #0099ff; margin: 0; font-size: 18px;"
                     class = "custom-card-format"
                  )
                )
              ),
              tags$small("*Based on True effect Mean"),
            )
          ),
        ),
        wellPanel(
          style = "height: 325px;",
          fluidRow(
            column(
              width = 5,
              h5("Explore datasets"),
              div(style = "height: 5px;"),
              p(ptext$info_expl_datasets_tx)
            ),
            column(
              width = 7,
              div(
                style = "text-align: right;",
                actionButton(inputId = ns("btn_rerun"), "Next data set")
              ),
              div(style = "height: 5px;"),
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
          h6("Heterogeneity of effect between studies"),
          p("This simulation is more realistic than the 'fixed effects' because it assumes that the true effect varies 
            between studies, e.g. due to differences in the populations being studied or shifts 
            in population characteristics over time.
            However, the results are more complex to interpret. 
            This section is therefore intended primarily for
            readers with a solid statistical background."),
          
          p("Of note, this simulation allows for scenarios in which a treatment is beneficial 
            in some populations but harmful in others. In such situations, the pooled effect estimate may 
            mask important differences between populations and should therefore be interpreted with caution. 
            The average effect alone may not adequately represent the treatment effect in any particular population."),
          
          # keep - can be useful for live debugging
          if (F) {plotOutput(outputId = ns("diagn_plot"))},
          if (F) {tableOutput(outputId = ns("sim_results_diagn"))}
            
        )
      )
    )
  )
}
