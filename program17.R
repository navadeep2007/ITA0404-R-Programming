values <- 1:24
arr <- array(values, dim = c(4, 3, 2),
             dimnames = list(
               Row = paste("R", 1:4, sep=""),
               Column = paste("C", 1:3, sep=""),
               Matrix = c("M1", "M2")
             ))
print(arr)
