# Helper functions for the STAT 184 winter project.
# Both take the one-row-per-winter table and the NAME of a column.

# In: winter table + column name. Out: one row with the mean in each
# period, the difference (recent minus early), a 95% CI and a Welch p-value.
welch_compare <- function(winter_data, variable) {
  # %in% (not ==) so winters outside both periods (NA) are left out
  early <- winter_data[[variable]][winter_data$period %in% "1981-2000"]
  recent <- winter_data[[variable]][winter_data$period %in% "2006-2025"]
  test <- t.test(recent, early)

  tibble(
    variable = variable,
    n_early = sum(!is.na(early)),
    n_recent = sum(!is.na(recent)),
    mean_early = mean(early),
    mean_recent = mean(recent),
    difference = unname(test$estimate[1] - test$estimate[2]),
    ci_low = test$conf.int[1],
    ci_high = test$conf.int[2],
    p_value = test$p.value
  )
}

# In: winter table + column name. Out: one row with the linear trend
# (change per decade), its 95% CI and p-value, from lm(variable ~ year).
trend_per_decade <- function(winter_data, variable) {
  model <- lm(winter_data[[variable]] ~ winter_data$winter_year)
  slope <- coef(model)[[2]]
  slope_ci <- confint(model)[2, ]

  tibble(
    variable = variable,
    n_winters = nrow(winter_data),
    per_decade = slope * 10,
    ci_low = slope_ci[[1]] * 10,
    ci_high = slope_ci[[2]] * 10,
    p_value = summary(model)$coefficients[2, 4]
  )
}

# In: a p-value. Out: text for the report, e.g. "p = 0.022" or "p < 0.001".
format_p <- function(p_value) {
  if (p_value < 0.001) "p < 0.001" else sprintf("p = %.3f", p_value)
}
