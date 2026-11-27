# Linear Regression using a manually created dataset

# Create dataset
hours <- c(1.5, 2, 2.5, 3, 3.5, 4, 4.5, 5, 5.5, 6,
           6.5, 7, 7.5, 8, 8.5, 9, 9.5, 10)

marks <- c(38, 42, 41, 48, 46, 55, 51, 61, 58, 67,
           63, 72, 69, 78, 74, 84, 80, 88)

data <- data.frame(hours, marks)

# Display dataset
print(data)

# Basic statistics
summary(data)

# Correlation
cor(data$hours, data$marks)

# Scatter plot
plot(data$hours, data$marks,
     main = "Hours Studied vs Marks",
     xlab = "Hours Studied",
     ylab = "Marks Obtained",
     pch = 19)

# Linear Regression Model
model <- lm(marks ~ hours, data = data)

# Display model summary
summary(model)

# Regression coefficients
coef(model)

# Add regression line
abline(model)

# Fitted values
fitted(model)

# Residuals
residuals(model)

# Predict marks for a student studying 7.5 hours
new_data <- data.frame(hours = 7.5)

predict(model, newdata = new_data)

# Prediction interval
predict(model,
        newdata = new_data,
        interval = "prediction")