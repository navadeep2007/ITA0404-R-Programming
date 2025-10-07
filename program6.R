n <- as.integer(readline("Enter a number: "))
primes <- rep(TRUE, n)
primes[1] <- FALSE
for (i in 2:sqrt(n)) 
  if (primes[i]) primes[seq(i*i, n, i)] <- FALSE
cat("Prime numbers up to", n, "are:\n", which(primes),"\n")

