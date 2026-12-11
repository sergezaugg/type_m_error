# ---------------------------
# Description : sandbox to draft code pieces
# Author : Serge Zaugg
# ---------------------------



#-------------------------------
# (pannel 1) inputs

val_alpha <- 0.05
val_true_effect <- 0.5
val_true_sd <- 0.5
val_n_per_group <- 30
val_m_studies <- 200

par_a <- list(x=0 ,n=val_n_per_group ,b0=0, sd_res0 = val_true_sd)
par_b <- list(x=1 ,n=val_n_per_group ,b0=0+val_true_effect, sd_res0 = val_true_sd)

#-------------------------------
# (pannel 2) values derived directly from input

# standardized effect size 
stand_eff_size <- val_true_effect / val_true_sd

# power 
pow_calc <- power.t.test(
  delta = val_true_effect,       
  sd = val_true_sd,         
  sig.level = val_alpha,
  n = val_n_per_group,
  type = "two.sample",
  alternative = "two.sided"
)

pow_calc_pow <- pow_calc$power

# to show on panel 
print(stand_eff_size)
print(pow_calc_pow)

#-------------------------------
# (pannles 3) simulate and plot one data set 
df_all <- combine_dfs_lin(par_a, par_b)
ggplot(df_all) +
  geom_jitter(aes(x = group, y = response, color = group), width = 0.15, height = 0)

#-------------------------------
# (server) simulate

# sim multiple times 
df_esti_all <- map_dfr(1:val_m_studies, function(i) {
  df_all <- combine_dfs_lin(par_a, par_b)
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

# 
# mod01 <- lm(response ~ group, data = df_all)
# summary(mod01)
# summary(mod01)$coefficients[, 2]



#-------------------------------
# (server) derive values fro sim results 

# filter and derive from sim result  
df_plot <- df_esti_all %>%
  filter(term == "groupB") %>% 
  mutate(true_pos = p_value <= val_alpha & estimate > 0.0)
# compute derived metrics
effective_power <- sum(df_plot$true_pos) / nrow(df_plot)
# simple meta mean
meta_mean_from_detected <- df_plot %>% filter(true_pos == TRUE) %>% pull(estimate ) %>% mean() 

#-------------------------------
# (4) plot p-val vs estimate   
ggplot(df_plot) +
  geom_point(aes(x = estimate, y = p_value, color = true_pos)) +
  facet_wrap(~ term, ncol = 1, scales = "free") +
  geom_hline(yintercept = val_alpha, linetype = "dashed", color = "orange", linewidth = 1.5) +
  geom_vline(xintercept = val_true_effect, linetype = "dotted", color = "green", linewidth = 1.5)

#-------------------------------
# (5) main sim metrics    
print(val_true_effect)
print(meta_mean_from_detected)
print(effective_power)





#-------------------------------
# (NEW) use meta-analytic methods

ggplot(df_plot) +
  geom_point(aes(x = estimate, y = se_value , color = true_pos)) +
  facet_wrap(~ term, ncol = 1, scales = "free") +
  geom_vline(xintercept = val_true_effect, linetype = "dotted", color = "green", linewidth = 1.5)


library(metafor)

dat <- df_plot 

res <- rma(
  yi = estimate ,
  sei = se_value,
  data = dat,
  method = "FE"
)

# Pooled estimate
pooled_estimate <- as.numeric(coef(res))
# 95% confidence interval
ci_lower <- res$ci.lb
ci_upper <- res$ci.ub


pooled_estim_from_fixeff_ma <- function(df){
  # fixed effects meta analysis 
  ma_mod <- rma(
    yi = estimate,
    sei = se_value,
    data = df,
    method = "FE"
  )
  # return 
  list(
    pooled_estimate = as.numeric(coef(ma_mod)),
    ci_lower = ma_mod$ci.lb,
    ci_upper = ma_mod$ci.ub
  )
}

ma_res <- dat %>%
  filter(true_pos == TRUE) %>% 
  pooled_estim_from_fixeff_ma()

sprintf(
  "%.2f (%.2f to %.2f)",
  ma_res$pooled_estimate,
  ma_res$ci_lower,
  ma_res$ci_upper
)






# power 
pow_calc <- power.t.test(
  delta = 0.0,       
  sd = 2,         
  sig.level = 0.05,
  n = 20,
  type = "two.sample",
  alternative = "two.sided"
)

pow_calc$power


# ------------------------------------------------------------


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
val_val_true_sd <- 10.0

par_a <- list(x=0 ,n=val_n_per_group ,b0=0, sd_res0 = val_true_sd)
par_b <- list(x=1 ,n=val_n_per_group ,b0=0+val_true_effect, sd_res0 = val_true_sd)

#-------------------------------
df_all <- combine_dfs_lin_re(par_a, par_b, tau_sd_b = val_val_true_sd)


# sim multiple times 
df_esti_all <- map_dfr(1:val_m_studies, function(i) {
  df_all <- combine_dfs_lin_re(par_a, par_b, tau_sd_b = 1.0)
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
  # method = "REML"
  method = "FE"
)

# Pooled estimate
pooled_estimate <- as.numeric(coef(res))
# 95% confidence interval
ci_lower <- res$ci.lb
ci_upper <- res$ci.ub














