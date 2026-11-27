# EXPERIMENT 9A: KNN CLASSIFICATION

library(class)

# 1. Create the dataset
data <- data.frame(
  Name = c("Ajay", "Mark", "Suri", "Zaki", "Sadhu",
           "Rahul", "Pooja", "Smith", "Lakshmi", "Michael"),
  Age = c(32, 40, 16, 34, 34, 40, 20, 15, 55, 15),
  Gender = c(0, 0, 1, 1, 1, 0, 1, 0, 1, 0),
  Sport = c("Football", "Neither", "Cricket", "Cricket",
            "Neither", "Cricket", "Neither", "Cricket",
            "Football", "Football")
)

data$Sport <- factor(data$Sport)
print(data)

# 2. Enter the test person's details
age <- as.numeric(readline("Enter age: "))
gender <- as.numeric(readline("Enter gender (0/1): "))
k <- as.integer(readline("Enter K: "))

# 3. Prepare features and labels
train_x <- data[, c("Age", "Gender")]
train_y <- data$Sport
test_x <- data.frame(Age = age, Gender = gender)

# 4. Standardize using training data statistics
train_scaled <- scale(train_x)

test_scaled <- scale(
  test_x,
  center = attr(train_scaled, "scaled:center"),
  scale = attr(train_scaled, "scaled:scale")
)

# 5. Validate K and predict
if (k < 1 || k > nrow(data)) {
  stop("K must be between 1 and the number of observations.")
}

predicted_sport <- knn(
  train = train_scaled,
  test = test_scaled,
  cl = train_y,
  k = k
)

# 6. Display result
cat("Predicted sport:", as.character(predicted_sport), "\n")
