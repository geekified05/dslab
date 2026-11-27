install.packages("corrplot")

data(iris)

x <- iris[, 1:4]

print(cov(x))
print(cor(x))

library(corrplot)

corrplot(cor(x), method = "circle")

model <- aov(Sepal.Length ~ Species, data = iris)

print(summary(model))

boxplot(Sepal.Length ~ Species, data = iris,
        col = c("red", "green", "blue"))





a <- iris$Sepal.Length
b <- iris$Petal.Length
cor.test(a, b)

print(cor(a, b, method = "pearson"))
print(cor(a, b, method = "spearman"))
print(cor(a, b, method = "kendall"))