# ── data_analysis.R ───────────────────────────────────────
# Working with data frames using the built-in 'mtcars' dataset
# ──────────────────────────────────────────────────────────

library(dplyr)

# 1. Explore the dataset
cat("Dimensions:", nrow(mtcars), "rows x", ncol(mtcars), "cols\n\n")
head(mtcars)
str(mtcars)
summary(mtcars)

# 2. Select & filter
efficient_cars <- mtcars |>
  filter(mpg > 25) |>
  select(mpg, cyl, hp, wt)

print(efficient_cars)

# 3. Group & summarise
by_cylinders <- mtcars |>
  group_by(cyl) |>
  summarise(
    count      = n(),
    avg_mpg    = round(mean(mpg), 1),
    avg_hp     = round(mean(hp), 1),
    avg_weight = round(mean(wt), 2)
  )

print(by_cylinders)

# 4. Add a calculated column
mtcars_enhanced <- mtcars |>
  mutate(
    power_to_weight = round(hp / wt, 1),
    efficiency      = case_when(
      mpg > 25 ~ "High",
      mpg > 18 ~ "Medium",
      TRUE     ~ "Low"
    )
  )

cat("\nEfficiency breakdown:\n")
print(table(mtcars_enhanced$efficiency))

# 5. Correlation
cat("\nCorrelation between MPG and weight:", round(cor(mtcars$mpg, mtcars$wt), 3), "\n")
