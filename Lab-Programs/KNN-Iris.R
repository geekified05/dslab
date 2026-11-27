# ============================================================
# EXPERIMENT 9
# K-NEAREST NEIGHBOURS (KNN)
# Dataset: Built-in Iris Dataset
# ============================================================

# Load required packages
library(class)
library(caret)

# ------------------------------------------------------------
# 1. Load the built-in Iris dataset
# ------------------------------------------------------------

data <- iris

# Inspect dataset
print(data)
head(data)
str(data)
summary(data)


# ------------------------------------------------------------
# 2. Convert target variable to factor
# ------------------------------------------------------------

data$Species <- as.factor(data$Species)


# ------------------------------------------------------------
# 3. Demonstration of set.seed()
# ------------------------------------------------------------

# Without set.seed(), random results may change
sample(1:nrow(data), 10)

# With the same seed, the random result is reproducible
set.seed(123)
sample(1:nrow(data), 10)

set.seed(123)
sample(1:nrow(data), 10)


# ------------------------------------------------------------
# 4.a Split dataset into training and testing sets (80:20)
# ------------------------------------------------------------

set.seed(123)

train_index <- sample(
  1:nrow(data),
  size = 0.80 * nrow(data)
)

train_data <- data[train_index, ]
test_data <- data[-train_index, ]


# ------------------------------------------------------------
# 4. Separate independent variables and target variable
# ------------------------------------------------------------

train_x <- train_data[, c(
"Sepal.Length",
"Sepal.Width",
"Petal.Length",
"Petal.Width"
)]

test_x <- test_data[, c(
"Sepal.Length",
"Sepal.Width",
"Petal.Length",
"Petal.Width"
)]

train_y <- train_data$Species
test_y <- test_data$Species


# ------------------------------------------------------------
# 5. Standardize the predictor variables
# ------------------------------------------------------------

train_x_scaled <- scale(train_x)

test_x_scaled <- scale(
test_x,
center = attr(train_x_scaled, "scaled:center"),
scale = attr(train_x_scaled, "scaled:scale")
)


# ------------------------------------------------------------
# 6. Apply KNN classification
# ------------------------------------------------------------

predicted <- knn(
train = train_x_scaled,
test = test_x_scaled,
cl = train_y,
k = 5
)

print(predicted)


# ------------------------------------------------------------
# 7. Confusion Matrix
# ------------------------------------------------------------

conf_matrix <- confusionMatrix(
predicted,
test_y
)

print(conf_matrix)


# ------------------------------------------------------------
# 8. Accuracy
# ------------------------------------------------------------

accuracy <- conf_matrix$overall["Accuracy"]

print(accuracy)


# ------------------------------------------------------------
# 9. Precision, Recall and F1-score
# ------------------------------------------------------------

precision <- conf_matrix$byClass[, "Pos Pred Value"]

recall <- conf_matrix$byClass[, "Sensitivity"]

f1_score <- 2 * precision * recall /
(precision + recall)

print(precision)
print(recall)
print(f1_score)


# ------------------------------------------------------------
# 10. Visualization
# ------------------------------------------------------------

plot(
data$Petal.Length,
data$Petal.Width,
col = data$Species,
pch = 19,
main = "Iris Dataset Classification using KNN",
xlab = "Petal Length",
ylab = "Petal Width"
)

legend(
"topleft",
legend = levels(data$Species),
col = 1:3,
pch = 19
)