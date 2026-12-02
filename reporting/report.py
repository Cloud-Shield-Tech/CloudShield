import csv
from datetime import date

students = [
    ["Ali", "Active"],
    ["Ayesha", "Active"],
    ["Ahmed", "Inactive"],
]

today = date.today()
filename = f"report_{today}.csv"

with open(filename, "w", newline="") as file:
    writer = csv.writer(file)
    writer.writerow(["Name", "Status"])
    writer.writerows(students)

print(f"Report ban gayi: {filename}")
