vec <- c(1, 2, 3, 4, 5)
mat <- matrix(1:4, nrow = 2)
fun <- function(x) {
  return(x^2)
}
my_list <- list(Numbers = vec,
                Matrix = mat,
                Square_Function = fun)
print(my_list)
