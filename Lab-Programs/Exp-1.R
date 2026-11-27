# Experiment 1: R as Calculator Application

# Input values
a <- 25
b <- 4

# Arithmetic operations
addition <- a + b
subtraction <- a - b
multiplication <- a * b
division <- a / b
remainder <- a %% b
integer_division <- a %/% b
power <- a^b

# Mathematical operations
square_root <- sqrt(a)
absolute_value <- abs(-a)
natural_log <- log(a)
log_base_10 <- log10(a)
exponential <- exp(a)

# Display results
cat("a =", a, "\n")
cat("b =", b, "\n\n")

cat("Addition =", addition, "\n")
cat("Subtraction =", subtraction, "\n")
cat("Multiplication =", multiplication, "\n")
cat("Division =", division, "\n")
cat("Remainder =", remainder, "\n")
cat("Integer division =", integer_division, "\n")
cat("Power =", power, "\n\n")

cat("Square root of a =", square_root, "\n")
cat("Absolute value of -a =", absolute_value, "\n")
cat("Natural log of a =", natural_log, "\n")
cat("Log base 10 of a =", log_base_10, "\n")
cat("Exponential of a =", exponential, "\n")