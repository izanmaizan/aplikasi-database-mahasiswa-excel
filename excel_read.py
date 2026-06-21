#!/usr/bin/env python3
"""Baca data dari Database Mahasiswa MTI.xlsx (row 5+, col B-I), output JSON."""
import sys, json
from openpyxl import load_workbook

filename = sys.argv[1] if len(sys.argv) > 1 else 'Database Mahasiswa MTI.xlsx'
wb = load_workbook(filename, data_only=True)
ws = wb.active

rows = []
for row in ws.iter_rows(min_row=5, min_col=2, max_col=9, values_only=True):
    if all(v is None for v in row):
        continue
    rows.append(['' if v is None else str(v) for v in row])

print(json.dumps(rows, ensure_ascii=False))
