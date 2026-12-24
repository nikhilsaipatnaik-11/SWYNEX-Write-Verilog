"""Reject missing values and values other than 0 or 1. Usage: python check_inputs.py file.csv"""
import csv
import sys

FIELDS = ["reset", "enable", "input_a", "input_b", "expected_output"]

errors = 0
rows = 0
with open(sys.argv[1], newline="") as f:
    for row in csv.DictReader(f):
        rows += 1
        for name in FIELDS:
            value = (row.get(name) or "").strip()
            if value == "":
                print(f"{row['case_id']}: {name} is missing")
                errors += 1
            elif value not in ("0", "1"):
                print(f"{row['case_id']}: {name}={value} is not 0 or 1")
                errors += 1
print(f"{rows} row(s) checked, {errors} error(s)")
sys.exit(1 if errors else 0)
