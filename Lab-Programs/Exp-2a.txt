x <- c(10, 20, 20, 30, 40, 20)
mean(x)
median(x)
# MODE
tab <- table(x)
as.numeric(names(tab)[which.max(tab)])

min(x)
max(x)
range(x)

var(x)
sd(x, na.rm=TRUE)

quantile(x)
IQR(x)

students <- data.frame(
  Name = c("A", "B", "C", "D", "E"),
  Age = c(20, 21, 19, 20, 22),
  Marks = c(85, 92, 76, 64, 88)
)
summary(students)





# =========================================================
# Experiment 2A: Descriptive Statistics in R
# =========================================================

# Create dataset
marks <- c(40, 55, 60, 62, 70, 72, 75, 80, 85, 95)

# Display data
cat("Marks:\n")
print(marks)

# Descriptive statistics
cat("\nDescriptive Statistics:\n")
cat("Mean =", mean(marks), "\n")
cat("Median =", median(marks), "\n")
cat("Minimum =", min(marks), "\n")
cat("Maximum =", max(marks), "\n")
cat("Variance =", var(marks), "\n")
cat("Standard Deviation =", sd(marks), "\n")
cat("IQR =", IQR(marks), "\n")

# Five-number summary
cat("\nFive-number Summary:\n")
print(quantile(marks))

# Summary function
cat("\nUsing summary():\n")
print(summary(marks))