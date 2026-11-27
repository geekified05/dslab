# EXPERIMENT 9B: KNN REGRESSION

# 1. Create the dataset
data <- data.frame(
  Hours = c(1, 2, 2, 3, 4, 4, 5, 6, 7, 8),
  Attendance = c(50, 55, 60, 62, 65, 70, 75, 78, 85, 90),
  Marks = c(35, 40, 43, 48, 52, 58, 65, 68, 80, 88)
)

print(data)

# 2. Enter new observation and K
hours <- as.numeric(readline("Enter study hours: "))
attendance <- as.numeric(readline("Enter attendance percentage: "))
k <- as.integer(readline("Enter K: "))

# 3. Separate predictors and target
train_x <- data[, c("Hours", "Attendance")]
train_y <- data$Marks
test_x <- data.frame(Hours = hours, Attendance = attendance)

# 4. Standardize predictors using training statistics
train_scaled <- scale(train_x)

test_scaled <- scale(
  test_x,
  center = attr(train_scaled, "scaled:center"),
  scale = attr(train_scaled, "scaled:scale")
)

# 5. Validate K
if (k < 1 || k > nrow(data)) {
  stop("K must be between 1 and the number of observations.")
}

# 6. Calculate distances from the new observation
distances <- apply(train_scaled, 1, function(row) {
  sqrt(sum((row - as.numeric(test_scaled[1, ]))^2))
})

# 7. Find the K nearest neighbours
nearest <- order(distances)[1:k]

cat("Nearest observations:\n")
print(data[nearest, ])

# 8. Predict by averaging their marks
predicted_marks <- mean(train_y[nearest])

cat("Predicted marks:", predicted_marks, "\n")
