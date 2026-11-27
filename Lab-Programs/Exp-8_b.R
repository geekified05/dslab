# Multiple Linear Regression
# Continuous Independent Variables

# Create dataset
Area <- c(850, 1000, 1200, 1350, 1500,
          1650, 1800, 1950, 2100, 2300,
          2450, 2600, 2800, 3000, 3200)

Age <- c(18, 12, 15, 10, 8,
         12, 6, 9, 5, 7,
         4, 6, 3, 5, 2)

Distance <- c(12, 10, 11, 9, 8,
              9, 7, 6, 7, 5,
              6, 4, 5, 3, 4)

Price <- c(42, 51, 55, 63, 70,
           68, 79, 85, 88, 96,
           102, 108, 116, 125, 132)

# Create data frame
data <- data.frame(
  Area,
  Age,
  Distance,
  Price
)

# Display dataset
print(data)

# Summary statistics
summary(data)

# Correlation matrix
cor(data)

# Multiple Linear Regression
model <- lm(
  Price ~ Area + Age + Distance,
  data = data
)

# Display model
model

# Detailed model summary
summary(model)

# Regression coefficients
coef(model)

# Fitted values
fitted(model)

# Residuals
residuals(model)

# ANOVA
anova(model)

# Diagnostic plots
plot(model)

# Prediction for a new house
new_house <- data.frame(
  Area = 2000,
  Age = 5,
  Distance = 6
)

predict(model, newdata = new_house)

# Prediction interval
predict(
  model,
  newdata = new_house,
  interval = "prediction"
)