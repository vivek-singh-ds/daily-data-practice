# 1. Keep only valid positive order amounts using a for loop
raw_amounts = [1200, -50, 850, 0, 2500, 950]
valid_amounts = []
for amt in raw_amounts:
    if amt > 0:
        valid_amounts.append(amt)
print("1. Valid amounts:", valid_amounts)
# Output: [1200, 850, 2500, 950]

# 2. Apply a 10% discount to orders >= 1000 using a list comprehension
discounted = [round(amt * 0.9, 2) for amt in valid_amounts if amt >= 1000]
print("2. Discounted >= 1000:", discounted)
# Output: [1080.0, 2250.0]

# 3. Sort (customer, city, amount) tuples from highest to lowest amount using lambda
orders = [
    ("Amit", "Pune", 1200),
    ("Neha", "Mumbai", 850),
    ("Riya", "Delhi", 2500),
    ("Kabir", "Pune", 950),
]
sorted_orders = sorted(orders, key=lambda item: item[2], reverse=True)
print("3. Sorted orders:", sorted_orders)
# Output: [('Riya', 'Delhi', 2500), ('Amit', 'Pune', 1200), ('Kabir', 'Pune', 950), ('Neha', 'Mumbai', 850)]

# 4. Tag each amount as "High" (>= 1000) or "Regular" using map() and lambda
amounts = [1200, 850, 2500, 950]
labels = list(map(lambda amt: "High" if amt >= 1000 else "Regular", amounts))
print("4. Amount labels:", labels)
# Output: ['High', 'Regular', 'High', 'Regular']

# 5. Filter Pune orders worth 1000 or more using filter() and lambda
high_pune = list(filter(lambda item: item[1] == "Pune" and item[2] >= 1000, orders))
print("5. High Pune orders:", high_pune)
# Output: [('Amit', 'Pune', 1200)]
