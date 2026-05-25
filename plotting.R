# ── plotting.R ────────────────────────────────────────────
# Visualisation with base R and ggplot2
# ──────────────────────────────────────────────────────────

library(ggplot2)

# ── Base R plots ──────────────────────────────────────────

# 1. Scatter plot
plot(mtcars$wt, mtcars$mpg,
     main = "Weight vs MPG",
     xlab = "Weight (1000 lbs)",
     ylab = "Miles per Gallon",
     pch  = 19,
     col  = "steelblue")

# 2. Histogram
hist(mtcars$mpg,
     breaks = 10,
     main   = "Distribution of MPG",
     xlab   = "Miles per Gallon",
     col    = "lightblue",
     border = "white")

# ── ggplot2 plots ─────────────────────────────────────────

# 3. Scatter with colour by cylinder count
ggplot(mtcars, aes(x = wt, y = mpg, colour = factor(cyl))) +
  geom_point(size = 3, alpha = 0.8) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title  = "Weight vs MPG by Cylinder Count",
    x      = "Weight (1000 lbs)",
    y      = "Miles per Gallon",
    colour = "Cylinders"
  ) +
  theme_minimal()

# 4. Bar chart — average MPG by cylinder
mtcars |>
  dplyr::group_by(cyl) |>
  dplyr::summarise(avg_mpg = mean(mpg)) |>
  ggplot(aes(x = factor(cyl), y = avg_mpg, fill = factor(cyl))) +
  geom_col(show.legend = FALSE) +
  labs(
    title = "Average MPG by Number of Cylinders",
    x     = "Cylinders",
    y     = "Average MPG"
  ) +
  theme_minimal()

# 5. Box plot
ggplot(mtcars, aes(x = factor(cyl), y = mpg, fill = factor(cyl))) +
  geom_boxplot(show.legend = FALSE, alpha = 0.7) +
  labs(
    title = "MPG Distribution by Cylinders",
    x     = "Cylinders",
    y     = "Miles per Gallon"
  ) +
  theme_minimal()
