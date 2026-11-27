n <- as.numeric(readline("Enter a number: "))
prime <- is.finite(n) && n >= 2 && n == floor(n)

if (prime && n >= 4) {
  for (i in 2:floor(sqrt(n))) {
    if (n %% i == 0) {
      prime <- FALSE
      break
    }
  }
}

print(if (prime) "Prime" else "Not prime")