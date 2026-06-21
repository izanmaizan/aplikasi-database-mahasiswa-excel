# Aplikasi Database Mahasiswa S2 MTI (GNU Octave + Excel)

Aplikasi GUI database mahasiswa S2 MTI menggunakan GNU Octave dengan penyimpanan file Microsoft Excel (`.xlsx`). Fitur: registrasi mahasiswa, cek status by NIM, dan tampilan tabel database langsung dari Excel.

## Tampilan

- **Menu Utama** — 4 tombol (Registrasi, Database, Status, Keluar)
- **Registrasi** — input data mahasiswa + bidang minat, simpan ke Excel
- **Status** — cari mahasiswa by NIM, tampilkan detail
- **Database** — tabel semua mahasiswa dari file Excel

## Prasyarat

- [GNU Octave](https://octave.org/download) ≥ 6.0
- Python 3 (biasanya sudah tersedia di macOS/Linux)
- Library Python `openpyxl`

## Instalasi

```bash
# 1. Clone repo
git clone https://github.com/izanmaizan/aplikasi-database-mahasiswa-excel.git
cd aplikasi-database-mahasiswa-excel

# 2. Install openpyxl
pip3 install openpyxl
```

## Menjalankan

**Cara 1 — Double-click (macOS):**
Buka folder di Finder → double-click `Buka_Aplikasi.command`

**Cara 2 — Terminal:**
```bash
octave --gui jalankan.m
```

**Cara 3 — Dari dalam Octave:**
```matlab
cd /path/ke/folder/ini
jalankan
```

## Struktur File

```
├── jalankan.m                      # Launcher utama
├── menu_utama.m                    # Halaman menu
├── Registrasi.m                    # Form registrasi mahasiswa
├── Status.m                        # Pencarian status mahasiswa
├── Database.m                      # Tampilan tabel database
├── excel_read.py                   # Helper Python: baca Excel → JSON
├── excel_write.py                  # Helper Python: tulis baris baru ke Excel
├── Database Mahasiswa MTI.xlsx     # File database Excel
└── Buka_Aplikasi.command           # Launcher macOS
```

> **Catatan:** Semua data disimpan langsung ke file `Database Mahasiswa MTI.xlsx` dan bisa dibuka di Microsoft Excel atau Numbers untuk verifikasi.
