# Day 6 (2026-12-27) - R: Loops, apply Family, and Custom Functions
# Practice set for daily-data-practice repository (Base R)

# 1. Write a custom function to add GST (default 18%) and round to 2 decimals
add_gst <- function(amount, rate = 0.18) {
  round(amount * (1 + rate), 2)
}
cat("1. GST on 1000 and 2500:", paste(add_gst(c(1000, 2500)), collapse = ", "), "\n")
# Output: 1180, 2950

# 2. Label each order amount as High (>= 1000) or Regular using a for loop
amounts <- c(1200, 850, 600, 2500, 950)
labels <- character(length(amounts))
for (i in seq_along(amounts)) {
  labels[i] <- if (amounts[i] >= 1000) "High" else "Regular"
}
cat("2. Order labels:", paste(labels, collapse = ", "), "\n")
# Output: High, Regular, Regular, High, Regular

# 3. Calculate column totals of a matrix using apply() (MARGIN = 2 means columns)
sales_matrix <- matrix(
  c(1200, 850, 1500, 900, 700, 1100),
  nrow = 3,
  ncol = 2,
  dimnames = list(c("Day1", "Day2", "Day3"), c("Pune", "Mumbai"))
)
cat("3. City column totals:\n")
print(apply(sales_matrix, 2, sum))
# Output: Pune = 3550, Mumbai = 2700

# 4. Find the max value in each list element using sapply()
city_orders <- list(
  Pune = c(1200, 600, 950),
  Mumbai = c(850, 1400),
  Delhi = c(2500, 1100, 800)
)
cat("4. Max order per city:\n")
print(sapply(city_orders, max))
# Output: Pune = 1200, Mumbai = 1400, Delhi = 2500

# 5. Sum order amounts by city using tapply()
orders <- data.frame(
  city = c("Pune", "Mumbai", "Pune", "Delhi", "Pune"),
  amount = c(1200, 850, 600, 2500, 950),
  stringsAsFactors = FALSE
)
cat("5. Revenue by city:\n")
print(tapply(orders$amount, orders$city, sum))
# Output: Delhi = 2500, Mumbai = 850, Pune = 2750
