# ---------------------------
# Description : Pure simulation and stats functions
# Author : Serge Zaugg
# ---------------------------

# helper function : simulate data based on b0
simulate_linear_data <- function(par) {
  x <- rep(par$x, par$n)
  y <- par$b0
  # print(paste("group mean: ", y))
  y <- y + rnorm(n = par$n, mean = 0, sd = par$sd_res)
  df <- tibble(predictor = x, response = y)
  return(df)
}

# combine_dfs_lin_old <- function(...) {
#   pars <- list(...)
#   dfs <- lapply(seq_along(pars), function(i) {
#     df <- simulate_linear_data(pars[[i]])
#     df$group <- LETTERS[i]
#     df
#   })
#   dfs <- bind_rows(dfs)
#   dfs <- dfs %>% mutate(group = factor(group))
#   return(dfs)
# }

combine_dfs_lin <- function(par_a, par_b, tau_sd_b = 0.0) {
  df_a <- simulate_linear_data(par_a)
  df_a$group <- "A"
  # add random intercept to broup B 
  par_b$b0 <- par_b$b0 + rnorm(n = 1, mean = 0, sd = tau_sd_b)
  # print(par_b$b0)
  df_b <- simulate_linear_data(par_b)
  df_b$group <- "B"
  # ----
  dfs <- bind_rows(df_a, df_b)
  dfs <- dfs %>% mutate(group = factor(group))
  return(dfs)
}




fit_and_prep_mod_summary <- function(data, i){
  mod01 <- lm(response ~ group, data = data)
  tibble(
    iter = i,
    term = names(coef(mod01)),
    estimate = coef(mod01),
    se_value = summary(mod01)$coefficients[, 2], # NEW !
    conf_lo = confint(mod01)[, 1],
    conf_up = confint(mod01)[, 2],
    p_value = summary(mod01)$coefficients[, 4]
  )  
}


pooled_estim_ma <- function(df, ma_metod){
  # meta analysis 
  ma_mod <- rma(
    yi = estimate,
    sei = se_value,
    data = df,
    # method = "FE"
    method = ma_metod
  )
  # return 
  list(
    pooled_estimate = as.numeric(coef(ma_mod)),
    ci_lower = ma_mod$ci.lb,
    ci_upper = ma_mod$ci.ub
  )
}









