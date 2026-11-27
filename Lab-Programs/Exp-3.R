data <- read.csv("students.csv")
data
str(data)
  
students <- read.table("students.txt", header = TRUE, sep = "\t")
students

students <- data.frame(
  Name = c("A", "B", "C"),
  Age = c(20, 21, 19),
  Marks = c(85, 92, 76)
)

write.table(
  students,
  "students_output.txt",
  row.names = FALSE
)


## Round Trip

students <- read.csv("students.csv")
head(students)
tail(students)
str(students)
dim(students)
names(students)
summary(students)
quantile(students$Age)

students$Grade <- students$Grade + 5

write.csv(
  students,
  "students.csv",
  row.names = FALSE
)

## Excel File

excel_sheets("students.xlsx")
students <- read_excel("students.xlsx", sheet = "Sheet1")
students$Marks <- students$Marks * 10

write_xlsx(
  students,
  "students.xlsx"
)

write_xlsx(
  list(
    Students = students,
    Summary = summary_data
  ),
  "students.xlsx"
)


doc <- xmlParse("students.xml")
doc
xmlRoot(doc)

getNodeSet(
  doc,
  "//student"
)














# =========================================================
# Experiment 3: Reading and Writing Different Datasets
# =========================================================

# Working directory
getwd()

# ---------------------------------------------------------
# 1. Read CSV
# ---------------------------------------------------------

students_csv <- read.csv(
  "data/students.csv",
  header = TRUE
)

cat("CSV data:\n")
print(head(students_csv))

cat("\nCSV structure:\n")
str(students_csv)

# ---------------------------------------------------------
# 2. Write CSV
# ---------------------------------------------------------

write.csv(
  students_csv,
  "output/students_output.csv",
  row.names = FALSE
)

# ---------------------------------------------------------
# 3. Read TXT
# ---------------------------------------------------------

students_txt <- read.table(
  "data/students.txt",
  header = TRUE
)

cat("\nTXT data:\n")
print(head(students_txt))

# ---------------------------------------------------------
# 4. Write TXT
# ---------------------------------------------------------

write.table(
  students_txt,
  "output/students_output.txt",
  row.names = FALSE
)

# ---------------------------------------------------------
# 5. Read Excel
# ---------------------------------------------------------

students_excel <- readxl::read_excel(
  "data/students.xlsx"
)

cat("\nExcel data:\n")
print(head(students_excel))

cat("\nExcel structure:\n")
str(students_excel)

# ---------------------------------------------------------
# 6. Write Excel
# ---------------------------------------------------------

writexl::write_xlsx(
  students_excel,
  "output/students_output.xlsx"
)























