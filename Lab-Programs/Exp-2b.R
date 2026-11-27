student <- data.frame(
  Name = c("A", "B", "C", "D"),
  Age = c(19, 20, 21, 23),
  Marks = c(90, 86, 94, 36)
)

subset(student, Marks>80)
student[student$Marks > 80, ]

subset(student, Age >= 20 & Marks > 80)

subset(
  student,
  Marks > 80,
  select = c(Name, Marks)
)

subset(
  student,
  Marks > 80,
  c(Name, 2, Marks),
  drop = FALSE
)










# =========================================================
# Experiment 2B: Subsetting a Dataset
# =========================================================

# Create dataset
students <- data.frame(
  Name = c("A", "B", "C", "D", "E"),
  Age = c(20, 21, 19, 20, 22),
  Marks = c(85, 92, 76, 64, 88)
)

# Display original dataset
cat("Original Dataset:\n")
print(students)

# Students with marks greater than 80
high_scorers <- subset(students, Marks > 80)

cat("\nStudents with Marks > 80:\n")
print(high_scorers)

# Students aged 20 or above
older_students <- subset(students, Age >= 20)

cat("\nStudents with Age >= 20:\n")
print(older_students)

# Students aged 20 or above AND marks greater than 80
selected_students <- subset(
  students,
  Age >= 20 & Marks > 80
)

cat("\nAge >= 20 AND Marks > 80:\n")
print(selected_students)

# Select only Name and Marks
name_marks <- subset(
  students,
  Marks > 80,
  select = c(Name, Marks)
)

cat("\nName and Marks for students with Marks > 80:\n")
print(name_marks)


