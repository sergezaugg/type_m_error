# ---------------------------
# Description : text to be used in pages
# Author : Serge Zaugg
# ---------------------------

ptext <- list(
  
  info_expl_datasets_tx = "Inspect a few simulated datasets one by one.
    Each dataset is different due to simulated random error.
    In the full simulation, multiple datasets are generated.
    ",
  
  info_background_ti = "Background",
  info_background_tx = "
    Research is constrained by competition between teams and pressure to publish quickly.
    Consequently, researchers are incentivized to conduct studies with smallish sample sizes.
    The declared power (typically 80%) is often
    based on over-optimistic assumptions and the effective power is lower.
    Together with selective publication of 'significant' results, this increases Type M error: 
    published evidence overestimates the true effect.
    ",
  
  info_thisapp_ti = "This app",
  info_thisapp_tx = "
    Simulate the above phenomena under several scenarios to get an intuitive understanding of the problem.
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
    Set 3 sliders to have 80% power, then check how small increase in SD & reduction in Effect 
    can have a considerable impact on effective power.
    ",
  
  methods_tx = list(
    p("Each simulation run generates M studies with identical sample sizes and effect sizes, but different random noise."),
    p("'Effect' represents the true or estimated difference in mean values between groups A and B."),
    p("Pooled effects and 95% CIs obtained from a fixed-effect meta-analysis."),
    p("'Effective power' is calculated using the known simulation parameters and is not available during design phase of real-world studies.")
  )
  
)

