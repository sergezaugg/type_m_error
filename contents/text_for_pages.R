# ---------------------------
# Description : text to be used in pages
# Author : Serge Zaugg
# ---------------------------

ptext <- list(
  
  info_expl_datasets_tx = "Inspect a few simulated datasets one by one.
    Each dataset is different due to simulated random error.
    Note that Simulation results (center panels) are based on multiple datasets.
    ",
  
  info_background_ti = "Background",
  info_background_tx = "
    Research is constrained by competition between teams and pressure to publish quickly.
    Consequently, researchers are incentivized to conduct studies with smallish sample sizes.
    The declared power (typically 80%) is often
    based on over-optimistic assumptions and the effective power is lower.
    Together with selective publication based on a fixed α-level, this increases Type-M-Error: 
    published evidence overestimates the true effect.
    ",
  
  info_thisapp_ti = "Why this app",
  info_thisapp_tx = "
    To simulate the above phenomena under several scenarios and get an intuitive understanding of the problem.
    ",
  
  info_guide_ti = "Quick guide",
  info_guide_tx = "
    Use the sliders & radio buttons to define the effect strength and sample size.
    In the results pane, see how estimated effects and p-values are related
    and how selective publication based on a fixed α-level biases the pooled evidence.
    The bottom pane shows evidence pooled from all-studies vs. selective publication.
    ",
  
  info_hint_ti = "Hint from author",
  info_hint_tx = "
    (1) Set 3 sliders to have ~80% power. (2) Make the assumptions slightly less optimistic by
    increasing SD & reducing Effect while keeping N constant. 
    (3) See how small changes in assumptions can have a considerable impact on effective power.
    ",
  
  scope_tx = list(
    p("This app is primarily didactic, offering a playful and interactive 
      way to develop an intuitive understanding of how Type-M-Error arises.")
  ),
  
  limitation_tx = list(
    p("It is based on synthetic data scenarios with identical sample and effect sizes in each study."),
    p("This app cannot be used to estimate the actual magnitude of Type-M-Errors in pooled evidence from real-world studies.")
  ),
  
  methods_tx = list(
    p("Each simulation run generates M studies with identical sample sizes and effect sizes, but different random noise."),
    p("'Effect' represents the true or estimated difference in mean values between groups A and B."),
    p("'Effective power' is calculated using the known simulation parameters and is 
      not available during design phase of real-world studies."),
    p("Sample size calculation done with stats::power.t.test()"),
    p("Pooled effects and 95% CIs obtained from a fixed-effect meta-analysis (Pakage metafor)")
      
  )
  
)

