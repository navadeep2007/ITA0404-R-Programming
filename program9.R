num <- as.integer(readline("Enter a number: "))
factors <- c()
for (i in seq_len(num)) {
  if (num %% i == 0) {
    factors <- c(factors, i)
  }
}

cat("Factors of", num, "are:\n")
print(factors)


