# 1. Create numeric vector of scores and filter scores >= 80 (Vector)
scores <- c(72, 85, 91, 64, 88, 79)
top_scores <- scores[scores >= 80]
cat("1. Top scores:", top_scores, "| Mean:", mean(scores), "\n")
# Output: 1. Top scores: 85 91 88 | Mean: 79.83333

# 2. Convert city names to a factor and count frequency (Factor)
cities <- factor(c("Pune", "Mumbai", "Pune", "Delhi", "Pune", "Mumbai"))
cat("\n2. City counts:\n")
print(table(cities))

# 3. Store mixed data types inside a named list and access values (List)
learner <- list(
  name = "Vivek",
  day = 3,
  languages = c("Python", "SQL", "R"),
  active = TRUE
)
cat("\n3. Learner:", learner$name, "| Languages:", paste(learner$languages, collapse = ", "), "\n")

# 4. Build an orders data.frame and add a status column (data.frame)
orders <- data.frame(
  order_id = c(101, 102, 103, 104, 105),
  customer = c("Amit", "Neha", "Amit", "Riya", "Kabir"),
  city = c("Pune", "Mumbai", "Pune", "Delhi", "Pune"),
  amount = c(1200, 850, 600, 2500, 950),
  stringsAsFactors = FALSE
)
orders$status <- ifelse(orders$amount >= 1000, "High", "Regular")
cat("\n4. Orders data frame:\n")
print(orders)

# 5. Filter Pune orders worth 900 or more and calculate total (Indexing + subset)
pune_high <- subset(orders, city == "Pune" & amount >= 900)
cat("\n5. Pune >= 900 total:", sum(pune_high$amount), "\n")
# Output: 5. Pune >= 900 total: 2150
