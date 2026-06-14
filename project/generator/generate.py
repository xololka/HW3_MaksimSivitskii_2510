import csv
import random
import os
import sys

NUM_ROWS = 50

COLUMNS = ["product_name", "price", "quantity", "category"]

def generate_row():
    return {
        "product_name": random.choice([
            "Apple", "Banana", "Milk", "Bread", "Cheese",
            "Butter", "Eggs", "Yogurt", "Juice", "Water"
        ]),
        "price": round(random.uniform(0.5, 99.9), 2),
        "quantity": random.randint(1, 200),
        "category": random.choice(["Fruits", "Dairy", "Bakery", "Drinks"]),
    }

OUTPUT_DIR = sys.argv[1] if len(sys.argv) > 1 else "/data"
OUTPUT_FILE = os.path.join(OUTPUT_DIR, "data.csv")

os.makedirs(OUTPUT_DIR, exist_ok=True)

rows = [generate_row() for _ in range(NUM_ROWS)]

with open(OUTPUT_FILE, "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=COLUMNS)
    writer.writeheader()
    writer.writerows(rows)

print(f"CSV сохранён: {OUTPUT_FILE}")
