library(class)

data(iris)

test <- seq(1, 150, by = 5)

train_x <- iris[-test, 1:4]
test_x <- iris[test, 1:4]

train_y <- iris$Species[-test]
test_y <- iris$Species[test]

train_scaled <- scale(train_x)

test_scaled <- scale(test_x,
                     center = attr(train_scaled, "scaled:center"),
                     scale = attr(train_scaled, "scaled:scale"))

pred <- knn(train_scaled, test_scaled, train_y, k = 3)

cm <- table(Actual = test_y, Predicted = pred)

print(cm)
print(mean(pred == test_y))



print(sum(diag(cm)) / sum(cm))

precision <- diag(cm) / colSums(cm)
recall <- diag(cm) / rowSums(cm)

print(precision)
print(recall)

f1 <- 2 * precision * recall / (precision + recall)
print(f1)



for (k in c(1, 3, 5, 7, 9)) {
  pred <- knn(train_scaled, test_scaled, train_y, k = k)
  cat("K =", k, "Accuracy =", mean(pred == test_y), "\n")
}





# Create confusion matrix
tbl <- table(Predicted = predicted, Actual = actual)
print(tbl)

# Extract TP, TN, FP, FN (assuming "Yes" is positive)
TP <- tbl["Yes", "Yes"]
TN <- tbl["No", "No"]
FP <- tbl["Yes", "No"]
FN <- tbl["No", "Yes"]

# Calculate metrics
accuracy  <- (TP + TN) / sum(tbl)
precision <- TP / (TP + FP)
recall    <- TP / (TP + FN) # Also called Sensitivity
specificity <- TN / (TN + FP)
f1_score  <- 2 * (precision * recall) / (precision + recall)

# Display results
data.frame(Accuracy = accuracy, Precision = precision, Recall = recall, Specificity = specificity, F1 = f1_score)

















# Install packages if not already installed
# install.packages(c("caret", "e1071"))

library(caret)

# Example actual (reference) and predicted class labels
actual <- factor(c("Yes", "No", "Yes", "Yes", "No", "No", "Yes", "No"))
predicted <- factor(c("Yes", "No", "No", "Yes", "No", "Yes", "Yes", "No"))

# Generate confusion matrix and metrics (specify which class is "positive")
cm <- confusionMatrix(data = predicted, reference = actual, positive = "Yes", mode = "everything")

# Print full report
print(cm)

# Extract specific metrics programmatically
cm$overall["Accuracy"]
cm$byClass["Precision"]
cm$byClass["Recall"]
cm$byClass["F1"]
