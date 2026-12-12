# ---------------------------
# Description : sandbox to draft code pieces
# Author : Serge Zaugg
# ---------------------------

library(dplyr)
library(purrr)
library(tibble)
library(ggplot2)
library(metafor)

source("src/utils_sim.R")

#-------------------------------
val_alpha <- 0.05
val_true_effect <- 0.5
val_true_sd <- 0.5
val_n_per_group <- 10
val_m_studies <- 100
# NEW 
val_true_tau_sd <- 0.5

par_a <- list(x=0 ,n=val_n_per_group ,b0=0,                 sd_res0 = val_true_sd)
par_b <- list(x=1 ,n=val_n_per_group ,b0=0+val_true_effect, sd_res0 = val_true_sd)

df_all <- combine_dfs_lin(par_a, par_b, tau_sd_b = val_true_tau_sd)


# sim multiple times 
df_esti_all <- map_dfr(1:val_m_studies, function(i) {
  df_all <- combine_dfs_lin(par_a, par_b, tau_sd_b = val_true_tau_sd)
  mod01 <- lm(response ~ group, data = df_all)
  tibble(
    iter = i,
    term = names(coef(mod01)),
    estimate = coef(mod01),
    se_value = summary(mod01)$coefficients[, 2], # NEW !
    conf_lo = confint(mod01)[,1],
    conf_up = confint(mod01)[,2],
    p_value = summary(mod01)$coefficients[, 4]
  )
})


# filter and derive from sim result  
df_plot <- df_esti_all %>%
  filter(term == "groupB") %>% 
  mutate(true_pos = p_value <= val_alpha & estimate > 0.0)

#-------------------------------
# (4) plot p-val vs estimate   
ggplot(df_plot) +
  geom_point(aes(x = estimate, y = p_value, color = true_pos)) +
  facet_wrap(~ term, ncol = 1, scales = "free") +
  geom_hline(yintercept = val_alpha, linetype = "dashed", color = "orange", linewidth = 1.5) +
  geom_vline(xintercept = val_true_effect, linetype = "dotted", color = "green", linewidth = 1.5)


#-------------------------------
# use meta-analytic methods

dat <- df_plot 

res <- rma(
  yi = estimate ,
  sei = se_value,
  data = dat,
  method = "REML"
)


# Pooled estimate
pooled_estimate <- as.numeric(coef(res))
# 95% confidence interval
ci_lower <- res$ci.lb
ci_upper <- res$ci.ub



ma_res <- dat %>%
  filter(true_pos == TRUE) %>% 
  pooled_estim_ma(ma_metod = "REML")

sprintf(
  "%.2f (%.2f to %.2f)",
  ma_res$pooled_estimate,
  ma_res$ci_lower,
  ma_res$ci_upper
)













