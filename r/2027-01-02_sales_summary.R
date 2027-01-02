# Practice script for daily-data-practice repository

orders <- data.frame(
  order_id = c(101, 102, 103, 104, 105, 106),
  customer = c("Amit", "Neha", "Riya", "Kabir", "Sana", "Rohan"),
  city = c("Pune", "Mumbai", "Delhi", "Pune", "Nagpur", "Pune"),
  amount = c(1200, 850, 600, 950, 1400, 700),
  status = c("Paid", "Paid", "Paid", "Cancelled", "Paid", "Paid"),
  stringsAsFactors = FALSE
)

# 1. Keep only Paid orders
paid_orders <- subset(orders, status == "Paid")
print("Paid orders count:")
print(nrow(paid_orders))

# 2. Calculate total Paid revenue per city
city_revenue <- aggregate(amount ~ city, data = paid_orders, FUN = sum)
print("City-wise Paid revenue:")
print(city_revenue)

# 3. Keep cities with Paid revenue of 1000 or more
high_revenue_cities <- subset(city_revenue, amount >= 1000)
print("Cities with revenue >= 1000:")
print(high_revenue_cities)

# 4. Find the highest Paid amount and matching order
highest_amount <- max(paid_orders$amount)
top_order <- subset(paid_orders, amount == highest_amount)
print("Highest Paid order:")
print(top_order)
