# Practice set for daily-data-practice repository (Base R)

customers <- data.frame(
  customer_id = c(1, 2, 3, 4, 5),
  customer_name = c("  amit ", "NEHA", "Riya", "kabir  ", "Sana"),
  city = c("pune", "Mumbai", "delhi", "Pune", NA),
  stringsAsFactors = FALSE
)

orders <- data.frame(
  order_id = c(101, 102, 103, 104, 105),
  customer_id = c(1, 2, 1, 3, 4),
  amount = c(1200, NA, 950, 2500, 600),
  stringsAsFactors = FALSE
)

# 1. Clean whitespace and fix letter casing in customer names and cities
clean_title <- function(x) {
  trimmed <- trimws(x)
  ifelse(
    is.na(trimmed),
    NA_character_,
    paste0(toupper(substr(trimmed, 1, 1)), tolower(substr(trimmed, 2, nchar(trimmed))))
  )
}

customers$customer_name <- clean_title(customers$customer_name)
customers$city <- clean_title(customers$city)
customers$city[is.na(customers$city)] <- "Unknown"

cat("1. Cleaned customers:\n")
print(customers)

# 2. Inner join: match only customers who have placed orders
inner_joined <- merge(orders, customers, by = "customer_id")
cat("\n2. Inner join (orders with customers):\n")
print(inner_joined)

# 3. Left join: keep all customers, including those without orders
left_joined <- merge(customers, orders, by = "customer_id", all.x = TRUE)
cat("\n3. Left join (all customers):\n")
print(left_joined)

# 4. Find customers with no orders (order_id is NA after left join)
no_order_customers <- left_joined[is.na(left_joined$order_id), c("customer_id", "customer_name", "city")]
cat("\n4. Customers with no orders:\n")
print(no_order_customers)

# 5. Handle missing order amounts (NA) and summarize spend per customer
left_joined$amount_clean <- ifelse(is.na(left_joined$amount), 0, left_joined$amount)
spend_by_customer <- aggregate(amount_clean ~ customer_name + city, data = left_joined, FUN = sum)
spend_by_customer <- spend_by_customer[order(-spend_by_customer$amount_clean), ]
rownames(spend_by_customer) <- NULL

cat("\n5. Total spend per customer (NA treated as 0):\n")
print(spend_by_customer)
