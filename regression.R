model <- lm(mpg ~ wt, data = mtcars)

print(summary(model))
print(coef(model))

plot(mtcars$wt, mtcars$mpg,
     main = "Linear Regression",
     xlab = "Weight",
     ylab = "Mileage",
     pch = 19, col = "blue")

abline(model, col = "red", lwd = 2)

new <- data.frame(wt = 3)
print(predict(model, newdata = new))




















model <- lm(mpg ~ wt + hp, data = mtcars)

print(summary(model))
print(coef(model))

new <- data.frame(wt = 3, hp = 100)
print(predict(model, newdata = new))

print(head(residuals(model)))

par(mfrow = c(2, 2))
plot(model)
par(mfrow = c(1, 1))























df <- read.csv("https://stats.oarc.ucla.edu/stat/data/binary.csv")

df$rank <- factor(df$rank)

model <- lm(gpa ~ gre + rank, data = df)

print(summary(model))

new <- data.frame(gre = 650, rank = "2")
print(predict(model, newdata = new))

par(mfrow = c(2, 2))
plot(model)
par(mfrow = c(1, 1))