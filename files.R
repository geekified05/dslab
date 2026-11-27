# ============================================================
# STAGE 8 - FILE HANDLING AND WEB SCRAPING
# ============================================================

# Run each section separately for practice, or source the entire file.
# Files are created in your current working directory.
# Install the following packages once, if required:
# install.packages(c("readxl", "writexl", "XML", "rvest"))


# ============================================================
# 1. READ AND WRITE CSV FILES
# ============================================================

df <- data.frame(
  ID = 1:3,
  Name = c("A", "B", "C"),
  Marks = c(80, 75, 90)
)

write.csv(df, "student.csv", row.names = FALSE)

data <- read.csv("student.csv")
print(data)


# ============================================================
# 2. READ AND WRITE TXT FILES (TABULAR DATA)
# ============================================================

df <- data.frame(
  ID = 1:3,
  Name = c("A", "B", "C"),
  Marks = c(80, 75, 90)
)

write.table(df, "student.txt", sep = "\t", row.names = FALSE)

data <- read.table("student.txt", header = TRUE, sep = "\t")
print(data)


# ============================================================
# 3. READ AND WRITE PLAIN TEXT LINES
# ============================================================

writeLines(c("Hello", "Welcome to R"), "sample.txt")
print(readLines("sample.txt"))


# ============================================================
# 4. WORKING DIRECTORY AND FILE OPERATIONS
# ============================================================

print(getwd())
print(list.files())
print(file.exists("student.csv"))

# Change the directory or use an absolute path if required:
# setwd("C:/Users/Student/Desktop")
# data <- read.csv("C:/Users/Student/Desktop/student.csv")


# ============================================================
# 5. READ CSV FROM THE WEB AND SAVE TO DISK
# ============================================================

url <- "https://raw.githubusercontent.com/vincentarelbundock/Rdatasets/master/csv/datasets/iris.csv"

df <- read.csv(url)

print(head(df))
print(dim(df))

write.csv(df, "iris.csv", row.names = FALSE)


# ============================================================
# 6. READ TXT FROM THE WEB AND SAVE TO DISK
# ============================================================

url <- "https://archive.ics.uci.edu/ml/machine-learning-databases/00236/seeds_dataset.txt"

df <- read.table(url, header = FALSE)

print(head(df))
print(dim(df))

write.table(df, "seeds.txt", row.names = FALSE)

# Alternative: download the original file directly.
# download.file(url, "seeds_original.txt")


# ============================================================
# 7. EXCEL - READ, WRITE AND RETRIEVE SPECIFIC SHEETS