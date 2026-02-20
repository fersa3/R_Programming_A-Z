#Data
revenue <- c(14574.49, 7606.46, 8611.41, 9175.41, 8058.65, 8105.44, 11496.28, 9766.09, 10305.32, 14379.96, 10713.97, 15433.50)
expenses <- c(12051.82, 5695.07, 12319.20, 12089.72, 8658.57, 840.20, 3285.73, 5821.12, 6976.93, 16618.61, 10054.37, 3803.96)

#Solution
profit <- revenue - expenses
profit_after_tax <- profit * (1-0.3)
profit_margin <- profit_after_tax / revenue
mean_year_profit <- mean(profit_after_tax)

# Check for good/bad months based on the mean profit. Initial logic of the thought process:
#for(i in profit_after_tax){
#  if(i > mean_year_profit){print("Good Year")} else {print("Bad Year")}
#}

# Found ifelse() function to do the evaluation with vectors directly:
# ?ifelse()
good_or_bad_month <- c(ifelse(profit_after_tax > mean_year_profit, "Good Year", "Bad Year"))

best_profit <- max(profit_after_tax)
worst_profit <- min(profit_after_tax)

# ?which.max()
best_month <- which.max(profit_after_tax)
worst_month <- which.min(profit_after_tax)

              
