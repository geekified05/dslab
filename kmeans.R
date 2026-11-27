data(iris)

x <- iris[, 1:4]

set.seed(123)

model <- kmeans(x, centers = 3, nstart = 25)

print(model$cluster)
print(model$centers)
print(model$size)

print(table(iris$Species, model$cluster))

plot(x$Petal.Length, x$Petal.Width,
     col = model$cluster, pch = 19,
     main = "K-Means Clustering",
     xlab = "Petal Length",
     ylab = "Petal Width")

points(model$centers[, 3:4],
       pch = 8, cex = 3)





print(model$tot.withinss)
print(model$betweenss)
print(model$totss)

print(model$betweenss / model$totss)