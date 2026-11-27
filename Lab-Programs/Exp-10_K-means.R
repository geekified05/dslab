# EXPERIMENT 10: K-MEANS CLUSTERING

# Import dataset
data <- read.csv("Mall_Customers.csv", check.names = FALSE)

# Select features
if ("Annual Income (k$)" %in% names(data)) {
  features <- data[, c("Annual Income (k$)", "Spending Score (1-100)")]
} else {
  features <- data[, c("AnnualIncome", "SpendingScore")]
}

# Standardize features
scaled <- scale(features)

# Apply K-means clustering
set.seed(123)
model <- kmeans(scaled, centers = 5, nstart = 25)

# Display cluster sizes
print(model$size)

# Visualize clusters
plot(scaled, col = model$cluster, pch = 19,
     main = "K-Means Customer Segmentation",
     xlab = "Annual Income (standardized)",
     ylab = "Spending Score (standardized)")

# Enter a new customer
income <- as.numeric(readline("Enter annual income (in thousands): "))
score <- as.numeric(readline("Enter spending score (1-100): "))

# Standardize new customer
new <- scale(
  matrix(c(income, score), nrow = 1),
  center = attr(scaled, "scaled:center"),
  scale = attr(scaled, "scaled:scale")
)

# Find nearest cluster
distances <- apply(model$centers, 1, function(center)
  sqrt(sum((as.numeric(new) - center)^2)))

cluster <- which.min(distances)

# Display prediction
cat("Predicted Cluster:", cluster, "\n")

# Mark new customer on plot
points(new[1, 1], new[1, 2], col = "red", pch = 8, cex = 2)