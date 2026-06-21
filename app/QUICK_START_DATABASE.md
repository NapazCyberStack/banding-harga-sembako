# 🚀 QUICK START - Setup Database

Panduan cepat untuk setup database.sql dalam 5 menit!

---

## ⚡ 5 Minute Setup

### Step 1: Buka MySQL (2 menit)

**Windows Command Prompt:**
```bash
mysql -u root -p
```

**Enter password Anda (default kosong, langsung tekan Enter)**

---

### Step 2: Import Database (2 menit)

**Dari terminal (Recommended):**
```bash
cd C:\Users\ZYREX\Desktop\SistemPerbandinganHarga
mysql -u root -p < database.sql
```

**Atau dari MySQL Prompt:**
```sql
SOURCE C:/Users/ZYREX/Desktop/SistemPerbandinganHarga/database.sql;
```

**Atau dari MySQL Workbench:**
1. Buka MySQL Workbench
2. File → Open SQL Script → Pilih database.sql
3. Execute (Ctrl+Shift+Enter)

---

### Step 3: Verifikasi (1 menit)

```sql
-- Cek database dibuat
SHOW DATABASES;

-- Gunakan database
USE sistem_harga_sembako;

-- Lihat semua tabel
SHOW TABLES;

-- Lihat data sample
SELECT * FROM users;
SELECT * FROM produk;
SELECT * FROM harga;
```

---

## 📋 Apa yang di-Setup?

### Database: `sistem_harga_sembako`

```
✅ 9 Tabel
✅ 3 Views
✅ 3 Stored Procedures
✅ 3 Triggers
✅ Data Sample (4 users, 14 produk, 6 pasar, 15 data harga)
```

---

## 🔑 Demo Account

```
Email: admin@hargasembako.com
Password: (hashed) - gunakan apapun saat login di frontend
```

---

## 🎯 Data Sample yang Siap

### Produk (14 items)
- Beras Premium 5kg
- Beras Medium 10kg
- Minyak Goreng 2L
- Gula Pasir 1kg
- Telur Ayam 1kg
- Dan lainnya...

### Pasar (6 items)
- Pasar Induk Kramat Jati (Jakarta)
- Pasar Beringharjo (Yogyakarta)
- Warung Pak Budi (Depok)
- Toko Melati (Bandung)
- Dan lainnya...

### Harga (15 entries)
- Siap untuk testing queries
- Update dengan data hari ini

---

## 🧪 Test Query

Jalankan query ini untuk test:

```sql
-- Query 1: Lihat harga terkini
SELECT * FROM v_harga_terkini;

-- Query 2: Perbandingan per produk
SELECT * FROM v_perbandingan_produk;

-- Query 3: Statistik pasar
SELECT * FROM v_statistik_pasar;

-- Query 4: Jalankan stored procedure
CALL sp_dashboard_stats(1);

-- Query 5: Pasar dengan harga termurah
SELECT 
    p.nama_produk,
    m.nama_pasar,
    h.harga
FROM harga h
JOIN produk p ON h.id_produk = p.id
JOIN pasar m ON h.id_pasar = m.id
ORDER BY h.harga ASC
LIMIT 10;
```

---

## 🔗 Connection Info

**Host:** localhost  
**User:** root  
**Password:** (sesuai setup MySQL Anda)  
**Database:** sistem_harga_sembako  
**Port:** 3306

---

## 📖 Dokumentasi Lengkap

- **Penjelasan Tabel:** Lihat DATABASE_SETUP.md
- **API Endpoints:** Lihat BACKEND_API.md
- **Panduan Lengkap:** Lihat README_BARU.md

---

## ✅ Done!

Database Anda sekarang:
- ✅ Fully structured
- ✅ Ready for production
- ✅ With sample data
- ✅ With audit logging
- ✅ With helpful views & procedures

**Next Step:** Setup backend atau gunakan saja frontend dengan database ini! 🎉

---

## 🆘 Troubleshooting

### Error: Database already exists
```sql
DROP DATABASE IF EXISTS sistem_harga_sembako;
-- Lalu jalankan ulang script
```

### Error: Access Denied
```bash
# Pastikan MySQL running
mysql -u root -p
```

### Error: Syntax Error
- Gunakan terminal: `mysql -u root -p < database.sql`
- Jangan copy-paste manual

---

**Happy Database Setup! 🚀**
