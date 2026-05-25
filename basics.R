# ── basics.R ──────────────────────────────────────────────
# Core R concepts: variables, types, vectors, and control flow
# ──────────────────────────────────────────────────────────

# 1. Variables & data types
name   <- "Quinn"
age    <- 25
height <- 5.9
is_fun <- TRUE

cat("Name:", name, "\nAge:", age, "\n")

# 2. Vectors
scores <- c(88, 92, 79, 95, 84)
cat("Mean score:", mean(scores), "\n")
cat("Max score: ", max(scores), "\n")

# 3. Sequences
even_nums <- seq(2, 20, by = 2)
print(even_nums)

# 4. If / else
if (mean(scores) >= 90) {
  cat("Grade: A\n")
} else if (mean(scores) >= 80) {
  cat("Grade: B\n")
} else {
  cat("Grade: C\n")
}

# 5. For loop
cat("Squares from 1 to 5:\n")
for (i in 1:5) {
  cat(i, "^2 =", i^2, "\n")
}

# 6. Functions
greet <- function(person, greeting = "Hello") {
  paste(greeting, person)
}

print(greet("World"))
print(greet("R", greeting = "Welcome to"))
