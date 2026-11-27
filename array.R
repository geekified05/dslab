A <- array(
  1:12,
  dim = c(2, 3, 2),
  dimnames = list(
    c("R1", "R2"),
    c("C1", "C2", "C3"),
    c("M1", "M2")
  )
)

B <- aperm(array(1:12, dim = c(3, 2, 2)), c(2, 1, 3))

print(A)
print(B)

print(dim(A))
print(length(A))
print(A[1, 2, 1])
print(A[, , 2])

print(A + B)
print(A - B)
print(A * B)
print(A / B)