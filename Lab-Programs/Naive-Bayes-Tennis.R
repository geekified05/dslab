# ============================================================
# EXPERIMENT 9
# NAIVE BAYES CLASSIFICATION
# Dataset: Play Tennis
# ============================================================

# Load required packages
library(e1071)
library(caret)


# ------------------------------------------------------------
# 1. Import dataset
# ------------------------------------------------------------

data <- read.csv("play_tennis_dataset.csv")

# Display dataset
print(data)

# Inspect dataset
str(data)
summary(data)
head(data)


# ------------------------------------------------------------
# 2. Convert variables to factors
# ------------------------------------------------------------

data$Outlook <- as.factor(data$Outlook)
data$Temperature <- as.factor(data$Temperature)
data$Humidity <- as.factor(data$Humidity)
data$Wind <- as.factor(data$Wind)
data$Play <- as.factor(data$Play)


# ------------------------------------------------------------
# 3. Split data into training and testing sets (80:20)
# ------------------------------------------------------------

set.seed(123)

train_index <- sample(
  1:nrow(data),
  size = 0.80 * nrow(data)
)

train_data <- data[train_index, ]
test_data <- data[-train_index, ]

# Display training and testing data
print(train_data)
print(test_data)


# ------------------------------------------------------------
# 4. Train Naive Bayes model
# ------------------------------------------------------------

nb_model <- naiveBayes(
  Play ~ Outlook + Temperature + Humidity + Wind,
  data = train_data
)

print(nb_model)


# ------------------------------------------------------------
# 5. Test the model
# ------------------------------------------------------------

predicted <- predict(
  nb_model,
  newdata = test_data
)

print(predicted)


# Actual values
actual <- test_data$Play

print(actual)


# ------------------------------------------------------------
# 6. Confusion Matrix
# ------------------------------------------------------------

conf_matrix <- confusionMatrix(
  predicted,
  actual
)

print(conf_matrix)


# ------------------------------------------------------------
# 7. Accuracy
# ------------------------------------------------------------

accuracy <- conf_matrix$overall["Accuracy"]

print(accuracy)


# ------------------------------------------------------------
# 8. Precision, Recall and F1-score
# ------------------------------------------------------------

precision <- conf_matrix$byClass["Pos Pred Value"]

recall <- conf_matrix$byClass["Sensitivity"]

f1_score <- 2 * precision * recall /
  (precision + recall)

print(precision)
print(recall)
print(f1_score)


# ------------------------------------------------------------
# 9. Visualization
# ------------------------------------------------------------

table_result <- table(
  Actual = actual,
  Predicted = predicted
)

# Create grouped bar plot
bar_positions <- barplot(
  table_result,
  beside = TRUE,
  col = c("skyblue", "orange"),
  main = "Naive Bayes Classification",
  xlab = "Actual Class",
  ylab = "Frequency",
  ylim = c(0, max(table_result) * 1.25),
  legend.text = c("No", "Yes"),
  args.legend = list(
    x = "center",
    title = "Predicted Class",
    bty = "n"
  )
)

# Display values on top of bars
text(
  x = bar_positions,
  y = as.vector(table_result),
  labels = as.vector(table_result),
  pos = 3,
  cex = 0.9
)