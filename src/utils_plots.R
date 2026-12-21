# ---------------------------
# Description : function to render plots
# Author : Serge Zaugg
# ---------------------------

# Reusable ggplot scale
scale_colour_example_dataset <- function() {
  scale_colour_manual(
    values = c(
      "A" = "#ee6600",
      "B" = "#ee6600",
      "C" = "#A4009B",
      "D" = "#0088ee"
    )
  )
}


scale_colour_result_plot <- function() {
  scale_colour_manual(
    values = c(
      "TRUE"  = "#0088ee",
      "FALSE" = "#ff0022"
    )
  )
}


render_example_dataset_plot <- function(df) {
  
  ggplot(df) +
    geom_jitter(
      aes(x = group, y = response, color = group),
      width = 0.15,
      height = 0,
      size = 2
    ) +
    labs(
      x = "Group",
      y = "Response"
    ) +
    theme(
      plot.margin = margin(t = 20, r = 10, b = 10, l = 10),
      panel.grid = element_blank(),
      axis.text = element_text(size = 11),
      legend.position = "none",
      axis.title.x = element_text(size = 14),
      axis.title.y = element_text(size = 14)
    ) +
    scale_colour_example_dataset()

}


render_sim_result_plot_fe <- function(df, input) {
 
  ggplot(df) +
    
    annotate(
      "text",
      x = input$val_true_effect,
      y = Inf,
      label = paste0("True effect = ", input$val_true_effect),
      angle = 90,
      hjust = 1.2,
      vjust = 1.5,
      size = 5
    ) +
    
    geom_vline(
      xintercept = input$val_true_effect,
      linetype = "dotted",
      linewidth = 1.0
    ) +
    
    geom_point(aes(x = estimate, y = p_value, color = true_pos), size = 2) +
    scale_y_continuous(limits = c(0, 1)) +
    
    geom_hline(
      yintercept = as.numeric(input$val_alpha),
      linetype = "dotted",
      linewidth = 1.0
    ) +
    scale_colour_result_plot() +
    labs(
      x = "Estimated effects",
      y = "P-value"
    ) +
    
    annotate(
      "text",
      x = Inf,
      y = as.numeric(input$val_alpha),
      label = paste0("α = ", input$val_alpha),
      hjust = 1.1,
      vjust = -0.5,
      size = 5,
    ) +
   
    theme(
      plot.margin = margin(t = 20, r = 10, b = 10, l = 10),
      panel.grid = element_blank(),
      axis.text = element_text(size = 11),
      legend.position = "none",
      axis.title.x = element_text(size = 14),
      axis.title.y = element_text(size = 14)
    ) 
}


render_sim_result_plot_re <- function(df, input) {
  
  ggplot(df) +
    
    annotate(
      "rect",
      xmin = input$val_true_effect - 2 * input$val_between_sd,
      xmax = input$val_true_effect + 2 * input$val_between_sd,
      ymin = -Inf,
      ymax = Inf,
      fill = "#ee6600",
      alpha = 0.10
    ) +
    
    # annotate(
    #   "rect",
    #   xmin = input$val_true_effect - 1 * input$val_between_sd,
    #   xmax = input$val_true_effect + 1 * input$val_between_sd,
    #   ymin = -Inf,
    #   ymax = Inf,
    #   fill = "#ee6600",
    #   alpha = 0.10
    # ) +

    geom_vline(
      xintercept = c(
        input$val_true_effect
      ),
      linewidth = 1.0,
      color = "#ee6600"
    ) +
    
    annotate(
      "text",
      x = input$val_true_effect + 2 * input$val_between_sd,
      y = Inf,
      label = paste0("95%-Range of true effects"),
      angle = 90,
      hjust = 1.1,
      vjust = 1.0, # 
      size = 5,
      color = "#ee6600"
    ) +
    
    

    geom_point(aes(x = estimate, y = p_value, color = true_pos), size = 2) +
    scale_y_continuous(limits = c(0, 1)) +
    
    geom_hline(
      yintercept = as.numeric(input$val_alpha),
      linetype = "dotted",
      linewidth = 1.0
    ) +
    scale_colour_result_plot() +
    labs(
      x = "Estimated effects",
      y = "P-value"
    ) +
    
    annotate(
      "text",
      x = Inf,
      y = as.numeric(input$val_alpha),
      label = paste0("α = ", input$val_alpha),
      hjust = 1.1,
      vjust = -0.5,
      size = 5,
    ) +
    
    theme(
      plot.margin = margin(t = 20, r = 10, b = 10, l = 10),
      panel.grid = element_blank(),
      axis.text = element_text(size = 11),
      legend.position = "none",
      axis.title.x = element_text(size = 14),
      axis.title.y = element_text(size = 14)
    ) 
}


render_sim_dev_diagnostic_plot_re <- function(df, input) {
  
  ggplot(df) +
    
    annotate(
      "rect",
      xmin = input$val_true_effect - 2 * input$val_between_sd,
      xmax = input$val_true_effect + 2 * input$val_between_sd,
      ymin = -Inf,
      ymax = Inf,
      fill = "#ee6600",
      alpha = 0.10
    ) +
    
    annotate(
      "rect",
      xmin = input$val_true_effect - 1 * input$val_between_sd,
      xmax = input$val_true_effect + 1 * input$val_between_sd,
      ymin = -Inf,
      ymax = Inf,
      fill = "#ee6600",
      alpha = 0.10
    ) +
    
    geom_vline(
      xintercept = c(
        input$val_true_effect
      ),
      linewidth = 1.0,
      color = "#ee6600"
    ) +
    
    geom_point(aes(x = per_study_true_effect, y = estimate), size = 2) +
    theme(
      plot.margin = margin(t = 20, r = 10, b = 10, l = 10),
      panel.grid = element_blank(),
      axis.text = element_text(size = 11),
      legend.position = "none",
      axis.title.x = element_text(size = 14),
      axis.title.y = element_text(size = 14)
    ) 
  
  
}

