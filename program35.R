data("ChickWeight")
df <- ChickWeight
library(dplyr)
ordered_df <- df %>% arrange(Diet, weight)
tail(ordered_df, 6)
library(reshape2)
melt_df <- melt(df, id.vars = c("Chick", "Time", "Diet"))
head(melt_df)
mean_weight <- dcast(melt_df, Diet ~ variable, mean)
print(mean_weight)
get_mode <- function(x) {
  uniq <- unique(x)
  uniq[which.max(tabulate(match(x, uniq)))]
}

mode_weight <- dcast(melt_df, Diet ~ variable, get_mode)
print(mode_weight)
