# 1. Remove duplicates and normalize skill names (List + Set)
raw_skills = ["Python", "SQL", "R", "python", "SQL", "Pandas", "r"]
clean_skills = sorted(set(s.strip().title() for s in raw_skills))
print("1. Clean skills:", clean_skills)
# Output: ['Pandas', 'Python', 'R', 'Sql']


# 2. Calculate total spend per customer from (customer, amount) tuples (Tuple + Dictionary)
orders = [
    ("Amit", 1200),
    ("Neha", 850),
    ("Amit", 600),
    ("Riya", 1500),
    ("Neha", 400),
]
totals = {}
for customer, amount in orders:
    totals[customer] = totals.get(customer, 0) + amount
print("2. Customer totals:", totals)
# Output: {'Amit': 1800, 'Neha': 1250, 'Riya': 1500}

# 3. Filter scores >= 80 using a list comprehension (List)
scores = [72, 85, 91, 64, 88, 79]
top_scores = [s for s in scores if s >= 80]
print("3. Top scores:", top_scores)
# Output: [85, 91, 88]

# 4. Find common skills and newly added skills across two days (Set)
day1_skills = {"Python", "SQL", "Git"}
day2_skills = {"SQL", "Pandas", "R"}
common_skills = sorted(day1_skills & day2_skills)
new_on_day2 = sorted(day2_skills - day1_skills)
print("4. Common:", common_skills, "| New on Day 2:", new_on_day2)
# Output: Common: ['SQL'] | New on Day 2: ['Pandas', 'R']

# 5. Unpack tuples to sum order amounts for Pune (Tuple unpacking)
records = [
    ("P101", "Pune", 450),
    ("P102", "Mumbai", 700),
    ("P103", "Pune", 300),
]
pune_total = sum(amount for _, city, amount in records if city == "Pune")
print("5. Pune total:", pune_total)
# Output: 750
