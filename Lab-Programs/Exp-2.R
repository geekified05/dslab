x <- c(10, 20, 20, 30, 40, 20)
mean(x)
median(x)
# MODE
tab <- table(x)
as.numeric(names(tab)[which.max(tab)])

min(x)
max(x)
range(x)

var(x)
sd(x, na.rm=TRUE)

quantile(x)
IQR(x)

students <- data.frame(
  Name = c("A", "B", "C", "D", "E"),
  Age = c(20, 21, 19, 20, 22),
  Marks = c(85, 92, 76, 64, 88)
)
summary(students)





