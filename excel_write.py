#!/usr/bin/env python3
"""Tulis satu baris baru ke Excel. Args: filename no nim nama jk ttl alamat tahun bidang"""
import sys
from openpyxl import load_workbook

filename = sys.argv[1]
no       = int(sys.argv[2])
nim      = sys.argv[3]
nama     = sys.argv[4]
jk       = sys.argv[5]
ttl      = sys.argv[6]
alamat   = sys.argv[7]
tahun    = sys.argv[8]
bidang   = sys.argv[9]

wb  = load_workbook(filename)
ws  = wb.active

# Data mulai row 5 (row 1=kosong, 2=judul, 3=kosong, 4=header)
# Baris berikutnya = baris terakhir yang ada isi + 1, minimal 5
next_row = max(ws.max_row + 1, 5)

ws.cell(row=next_row, column=2).value = no
ws.cell(row=next_row, column=3).value = nim
ws.cell(row=next_row, column=4).value = nama
ws.cell(row=next_row, column=5).value = jk
ws.cell(row=next_row, column=6).value = ttl
ws.cell(row=next_row, column=7).value = alamat
ws.cell(row=next_row, column=8).value = tahun
ws.cell(row=next_row, column=9).value = bidang

wb.save(filename)
print(f'OK:{next_row}')
