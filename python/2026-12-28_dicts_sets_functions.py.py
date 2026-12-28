# Practice set for daily-data-practice repository

# 1. Remove duplicate cities and sort them alphabetically (Set)
raw_cities = ["Pune", "Mumbai", "Pune", "Delhi", "Nagpur", "Mumbai"]
unique_cities = sorted(set(raw_cities))
print("1. Unique cities:", unique_cities)
# Output: ['Delhi', 'Mumbai', 'Nagpur', 'Pune']

# 2. Find common and only-online products between two channels (Set operations)
online_items = {"Keyboard", "Mouse", "Monitor", "Webcam"}
store_items = {"Keyboard", "Mouse", "USB Cable", "Headset"}
print("2. Common items:", sorted(online_items & store_items))
print("   Online only:", sorted(online_items - store_items))
# Output: Common items: ['Keyboard', 'Mouse']
#         Online only: ['Monitor', 'Webcam']

# 3. Build a revenue summary dictionary per city (Dictionary)
orders = [
    ("Pune", 1200),
    ("Mumbai", 850),
    ("Pune", 950),
    ("Delhi", 2500),
    ("Mumbai", 1400),
]
city_revenue = {}
for city, amount in orders:
    city_revenue[city] = city_revenue.get(city, 0) + amount
print("3. Revenue by city:", city_revenue)
# Output: {'Pune': 2150, 'Mumbai': 2250, 'Delhi': 2500}

# 4. Write a function to calculate final price after discount and GST
def final_price(amount, discount_pct=0, gst_pct=18):
    discounted = amount * (1 - discount_pct / 100)
    return round(discounted * (1 + gst_pct / 100), 2)

print("4. Final price (Rs.1000, 10% off, 18% GST):", final_price(1000, discount_pct=10))
# Output: 1062.0

# 5. Write a function to return the top-spending city from a revenue dictionary
def top_city(revenue_map):
    return max(revenue_map.items(), key=lambda pair: pair[1])

best_city, best_total = top_city(city_revenue)
print(f"5. Top city: {best_city} (Rs.{best_total})")
# Output: Top city: Delhi (Rs.2500)
