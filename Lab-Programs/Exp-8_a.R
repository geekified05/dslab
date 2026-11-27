# Import dataset
data <- read.csv("Advertising.csv")

# Display and inspect dataset
head(data)
str(data)
summary(data)

# Correlation and scatter plot
cor(data$TV, data$Sales)

plot(data$TV, data$Sales,
     main = "TV Advertising vs Sales",
     xlab = "TV Advertising",
     ylab = "Sales",
     pch = 1)

# Simple Linear Regression
model1 <- lm(Sales ~ TV, data = data)

summary(model1)

# Regression line
abline(model1)

# Fitted values and residuals
fitted(model1)
residuals(model1)

# Prediction using Simple Linear Regression
predict(model1,
        newdata = data.frame(TV = 100))