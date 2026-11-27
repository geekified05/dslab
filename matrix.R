A <- matrix(1:4, 2, 2, byrow = TRUE)
B <- matrix(5:8, 2, 2, byrow = TRUE)

print(A)
print(B)
print(dim(A))
print(dim(B))

if (all(dim(A) == dim(B))) {
  print(A + B)
  print(A - B)
  print(A * B)
  print(A / B)
}

if (ncol(A) == nrow(B)) {
  print(A %*% B)
}

print(t(A))
print(det(A))

if (det(A) != 0) {
  print(solve(A))
}

print(diag(A))
print(A[1, ])
print(A[, 2])
print(rbind(A, c(5, 6)))
print(cbind(A, c(5, 6)))