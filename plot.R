emp <- data.frame(
  ID = 101:110,
  Name = LETTERS[1:10],
  Age = seq(22, 40, by = 2),
  Salary = seq(30000, 75000, by = 5000)
)

print(emp)
str(emp)
summary(emp)

plot(emp$Age, emp$Salary,
     main = "Age vs Salary",
     xlab = "Age",
     ylab = "Salary",
     col = "blue",
     pch = 19)

hist(mtcars$mpg,
     breaks = seq(10, 35, by = 5),
     main = "Mileage Distribution",
     xlab = "Mileage",
     col = "skyblue")

barplot(table(mtcars$cyl),
        main = "Number of Cylinders",
        xlab = "Cylinders",
        ylab = "Frequency",
        col = "orange")

pie(table(mtcars$cyl),
    main = "Cylinder Distribution",
    col = c("red", "green", "blue"))