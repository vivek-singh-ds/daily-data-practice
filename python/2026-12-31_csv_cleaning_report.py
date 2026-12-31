# Practice set for daily-data-practice repository (Standard Library only)

import csv
import io

# Sample raw CSV text (simulating a messy sales export)
raw_csv = """order_id,customer,city,amount,status
101,  amit ,pune,1200,Paid
102,NEHA,Mumbai,850,paid
103,Riya,delhi,,Paid
104,kabir  ,Pune,950,Cancelled
105,Sana,nagpur,1400,Paid
102,NEHA,Mumbai,850,paid
"""

# 1. Read CSV rows into dictionaries using csv.DictReader
reader = csv.DictReader(io.StringIO(raw_csv.strip()))
raw_rows = list(reader)
print("1. Raw row count:", len(raw_rows))

# 2. Clean text fields, parse numeric amounts, and drop duplicate order_ids
seen_orders = set()
cleaned_rows = []

for row in raw_rows:
    order_id = row["order_id"].strip()
    if order_id in seen_orders:
        continue
    seen_orders.add(order_id)

    amount_text = row["amount"].strip()
    amount = float(amount_text) if amount_text else 0.0

    cleaned_rows.append({
        "order_id": int(order_id),
        "customer": row["customer"].strip().title(),
        "city": row["city"].strip().title(),
        "amount": amount,
        "status": row["status"].strip().title(),
    })

print("2. Cleaned unique row count:", len(cleaned_rows))

# 3. Write cleaned rows back to CSV format using csv.DictWriter
output_buffer = io.StringIO()
fieldnames = ["order_id", "customer", "city", "amount", "status"]
writer = csv.DictWriter(output_buffer, fieldnames=fieldnames)
writer.writeheader()
writer.writerows(cleaned_rows)

print("\n3. Cleaned CSV output:")
print(output_buffer.getvalue().strip())

# 4. Build a city-wise paid revenue summary (ignoring Cancelled orders)
city_paid_revenue = {}
for row in cleaned_rows:
    if row["status"] == "Paid":
        city = row["city"]
        city_paid_revenue[city] = city_paid_revenue.get(city, 0.0) + row["amount"]

print("4. Paid revenue by city:", city_paid_revenue)

# 5. Print overall summary metrics for Paid orders
paid_amounts = [row["amount"] for row in cleaned_rows if row["status"] == "Paid"]
total_paid = sum(paid_amounts)
avg_paid = round(total_paid / len(paid_amounts), 2) if paid_amounts else 0.0
print(f"5. Paid orders: {len(paid_amounts)} | Total: Rs.{total_paid:.2f} | Avg: Rs.{avg_paid:.2f}")
