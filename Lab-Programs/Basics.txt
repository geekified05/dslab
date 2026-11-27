m <- matrix(1:6, nrow = 2)
m <- matrix(
  c(1, 2, 3, 4, 5, 6),
  nrow = 2,
  ncol = 3    #The numbers will repeat
)
m
m[2, 3]
m[1,]
m[,2]
dim(m)
nrow(m)
ncol(m)

m <- matrix(
  c(1, 2, 3, 4, 5, 6),
  nrow = 2,
  byrow = TRUE
)
dim(m)


a <- array(1:24, dim = c(2, 3, 4))
b <- 10
c <- 20

l <- list(
  10,
  "Hello",
  TRUE,
  c(1, 2, 3)
)
typeof(l)
class(l)

df <- data.frame(
  name = c("Srinivas", "Nalini"),
  age = c(30, 47),
  gender = c("Male", "Female"),
  alive = c(TRUE, TRUE)
)
df
typeof(df)
class(df)


gender <- factor(c("Male", "Female", "Female", "Male"))
gender
levels(gender)
typeof(gender)
class(gender)

m
print(m)

sum = b+c
sum
print(sum)
print("Sum = ")
print(paste("Sum =", sum))
cat("Sum =", sum, "\n")

# This is a comment
cat("First number =", a, "\n")
cat("Second number =", b, "\n")

cat("Hello\nWorld")

x <- 10
x > 5 & x < 20
x > 20 | x == 10

a <- c(TRUE, FALSE, TRUE)
b <- c(TRUE, TRUE, FALSE)
a & b
# a && b
a[1] && b[1]


x <- c(10, 20, 30)
length(x)
typeof(x)
class(x)

x+5
x^2
sqrt(x)

x <- 1:10
y <- seq(1, 10, by=2)
z <- seq(0, 1, length.out=5)

rep(5, times=4)
rep(c(1, 2, 3, 4), each=4)
rep(c(1, 2, 3, 4), times=4)

x[3:9]
x[-1:-3]
x[c(-1, -6, -4)]
x[-c(1, 6, 4)]

x>5
x[x>5]


marks <- c(85, 92, 76)
sum(marks)
names(marks) <- c("Alice", "Bob", "Charlie")
marks
marks["Bob"]

x <- c(10, 20, 30, NA)
x
mean(x, na.rm=TRUE)




## Data frames

students <- data.frame(
  Name = c("A", "B", "C", "D"),
  Age = c(20, 21, 19, 20),
  Marks = c(85, 92, 76, 64)
)
students
students[1]
students[1:2]
students[-1:-2]

students$Name
students$Marks
students$Age

students[1, 2]


# List

student <- list(
  name = "Sri",
  age = 20,
  marks = c(85, 91, 78),
  passed = TRUE
)
student$name
student[[1]]
student[["name"]]
student[1]


head(students)
tail(students)
dim(students)
nrow(students)
ncol(students)
names(students)
summary(students)
str(students)





x <- "10"
x <- as.numeric(x)
y <- 20
x + y

