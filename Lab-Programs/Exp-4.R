Hours_Studied <- c(1, 2, 3, 4, 5)
Marks_Obtained <- c(2, 4, 5, 8, 10)

plot(Hours_Studied, Marks_Obtained)


data <- c(
  40, 45, 50, 52, 55, 58, 60,
  62, 65, 67, 70, 72, 75, 78,
  80, 82, 85, 90, 92, 95
)
hist(data, breaks = 5)
hist(data, breaks = c(0, 20, 40, 60, 80, 100), main = "Distribution of Marks", xlab = "Marks", ylab = "Frequency")

x <- c(10, 11, 12, 13, 14, 100)
boxplot(x)
boxplot.stats(x)$out

Q1 <- quantile(x, 0.25)
Q3 <- quantile(x, 0.75)

IQR_value <- Q3 - Q1

lower_fence <- Q1 - 1.5 * IQR_value
upper_fence <- Q3 + 1.5 * IQR_value

lower_fence
upper_fence
x[x < lower_fence | x > upper_fence]


marks <- c(70, 75, 80, 82, 85, 60, 65, 68, 72, 74)
group <- factor(c(
  "A", "A", "A", "A", "A",
  "B", "B", "B", "B", "B"
))

boxplot(
  marks ~ group,
  xlab = "Group",
  ylab = "Marks",
  main = "Marks by Group"
)
  

gender <- c(
  "Male", "Female", "Male",
  "Female", "Male", "Female",
  "Male"
)

counts <- table(gender)
counts

barplot(
  counts,
  main = "Gender Distribution",
  xlab = "Gender",
  ylab = "Frequency"
)

barplot(
  counts,
  horiz = TRUE,
  main = "Gender Distribution",
  xlab = "Frequency"
)

labels <- paste(
  names(counts),
  round(100 * prop.table(counts), 1),
  "%"
)

pie(
  counts,
  labels = labels,
  main = "Gender Distribution"
)


students <- data.frame(
  Hours = c(1, 2, 3, 4, 5, 6),
  Marks = c(45, 50, 58, 65, 73, 82)
)

plot(
  students$Hours,
  students$Marks,
  main = "Study Hours vs Marks",
  xlab = "Study Hours",
  ylab = "Marks"
)

model <- lm(Marks ~ Hours, data = students)
abline(model)

cor(
  students$Hours,
  students$Marks
)









# =========================================================
# Experiment 4: Data Visualization in R
# =========================================================

# Numerical data
marks <- c(
  40, 45, 50, 52, 55,
  58, 60, 62, 65, 67,
  70, 72, 75, 78, 80,
  82, 85, 90, 92, 95
)

# ---------------------------------------------------------
# 1. Box Plot
# ---------------------------------------------------------

boxplot(
  marks,
  main = "Box Plot of Marks",
  ylab = "Marks"
)

# Identify potential outliers
boxplot.stats(marks)$out


# ---------------------------------------------------------
# 2. Histogram
# ---------------------------------------------------------

hist(
  marks,
  main = "Distribution of Marks",
  xlab = "Marks",
  ylab = "Frequency",
  breaks = 5
)


# ---------------------------------------------------------
# 3. Scatter Plot
# ---------------------------------------------------------

hours <- c(1, 2, 3, 4, 5, 6)
score <- c(45, 50, 58, 65, 73, 82)

plot(
  hours,
  score,
  main = "Study Hours vs Marks",
  xlab = "Study Hours",
  ylab = "Marks"
)


# ---------------------------------------------------------
# 4. Bar Plot
# ---------------------------------------------------------

gender <- c(
  "Male", "Female", "Male",
  "Female", "Male", "Female",
  "Male"
)

gender_counts <- table(gender)

barplot(
  gender_counts,
  main = "Gender Distribution",
  xlab = "Gender",
  ylab = "Frequency"
)


# ---------------------------------------------------------
# 5. Pie Chart
# ---------------------------------------------------------

pie(
  gender_counts,
  main = "Gender Distribution"
)

