Month <- 1:12
Spends <- c(1000, 4000, 5000, 4500, 3000, 4000, 9000, 11000, 15000, 12000, 7000, 3000)
Sales <- c(9914, 40487, 54324, 50044, 34719, 42551, 94871, 118914, 158484, 131348, 78504, 36284)
ad_data <- data.frame(Month, Spends, Sales)
print("Data Frame:")
print(ad_data)
model <- lm(Sales ~ Spends, data = ad_data)
print("Regression Model Summary:")
summary(model)
new_data <- data.frame(Spends = 13500)
predicted_sales <- predict(model, new_data)
predicted_sales <- predict(model, new_data)
print(paste("Predicted Sales for Spend = 13500:", round(predicted_sales, 2)))
plot(ad_data$Spends, ad_data$Sales, 
     main = "Sales vs Advertising Spends",
     xlab = "Spends", ylab = "Sales",
     pch = 19, col = "blue")
abline(model, col = "red", lwd = 2)
points(13500, predicted_sales, pch = 17, col = "green", cex = 2)
legend("topleft", 
       legend = c("Actual Data", "Regression Line", "Prediction (13500)"),
       col = c("blue", "red", "green"),
       pch = c(19, NA, 17),
       lty = c(NA, 1, NA))