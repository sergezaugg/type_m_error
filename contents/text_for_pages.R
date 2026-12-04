# ---------------------------
# Description : text to be used in pages
# Author : Serge Zaugg
# ---------------------------

ptext <- list(
  
  info_expl_datasets_tx = "Inspect a few simulated datasets.
    Each dataset is different due to simlated random error (SD).
    In the full simulation, multiples datasets are generated.
    ",
  
  info_mainti_ti = "Underpowered Research Undermines Science",
  
  info_background_ti = "Background",
  info_background_tx = "
    Research is constrained by competition between researchers and pressure to publish quickly.
    Consequently, researchers are incentivized to conduct studies with smallish sample sizes.
    The declared power (typically 80%) is often
    based on over-optimistic assumptions and the effective power is lower.
    Together with selective publication of 'significant' results, this increases Type M error: 
    published evidence overestimates the true effect.
    ",
  
  info_thisapp_ti = "This app",
  info_thisapp_tx = "
    Simulate the above phenomena and assess the severity of the problem.
    ",
  
  info_guide_ti = "Quick guide",
  info_guide_tx = "
    Use the sliders & radio buttons to define the effect strength and sample size.
    In the results pane, see how estimated effect sizes and p-values are related
    and how selective publication based on a fixed α-level biases the pooled evidence.
    The bottom pane shows evidence pooled from all-studies vs. selective publication.
    ",
  
  info_hint_ti = "Hint from author",
  info_hint_tx = "
    Many studies that claim 80% power probably have much less.
    So try parameter values that give effective power 50% and less.
    ",
  
  methods_tx = list(
    p("Each simulation run generates M studies with identical sample sizes and effect sizes, but different random noise."),
    p("'Effect' represents the true or estimated difference in mean values between groups A and B."),
    p("Pooled effects and 95% CIs obtained from a fixed-effect meta-analysis."),
    p("'Effective power' is calculated using the known simulation parameters and is not available during design phase of real-world studies.")
  )
  
)

