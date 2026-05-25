png("demo_histogram.png", width = 800, height = 500, res = 120)

par(bg = "#f9f9f9")

hist(
  mtcars$mpg,
  breaks  = 10,
  main    = "Distribution of Fuel Efficiency (MPG)",
  xlab    = "Miles per Gallon",
  ylab    = "Number of Cars",
  col     = "#4C8BE2",
  border  = "white",
  xlim    = c(10, 35),
  las     = 1
)

abline(v = mean(mtcars$mpg), col = "#E25C4C", lwd = 2, lty = 2)
legend("topright", legend = paste("Mean:", round(mean(mtcars$mpg), 1), "MPG"),
       col = "#E25C4C", lwd = 2, lty = 2, bty = "n")

dev.off()
cat("Graph saved as demo_histogram.png\n")
