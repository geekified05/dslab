install.packages("e1071")

library(e1071)

data(iris)

test <- seq(1, 150, by = 5)

train <- iris[-test, ]
testing <- iris[test, ]

model <- naiveBayes(Species ~ ., data = train)

pred <- predict(model, testing)

cm <- table(Actual = testing$Species, Predicted = pred)

print(cm)
print(mean(pred == testing$Species))





new <- data.frame(
  Sepal.Length = 5.1,
  Sepal.Width = 3.5,
  Petal.Length = 1.4,
  Petal.Width = 0.2
)
print(predict(model, new))
predict(model, new, type = "raw")


model <- naiveBayes(Species ~ ., data = train, laplace = 1)