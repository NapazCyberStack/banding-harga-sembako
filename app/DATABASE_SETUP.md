# 📦 Database Setup - Sistem Perbandingan Harga Sembako

Panduan lengkap untuk setup dan menggunakan database MySQL untuk aplikasi Sistem Perbandingan Harga Sembako.

---

## 📋 Daftar Isi

- [Requirement](#requirement)
- [Cara Install](#cara-install)
- [Struktur Database](#struktur-database)
- [Tabel-Tabel](#tabel-tabel)
- [Views](#views)
- [Stored Procedures](#stored-procedures)
- [Contoh Query](#contoh-query)
- [Connection String](#connection-string)
- [Troubleshooting](#troubleshooting)

---

## 📌 Requirement

### Software yang Diperlukan:
- **MySQL Server** (versi 5.7 atau lebih baru)
- **MySQL Workbench** (optional, untuk GUI management)
- **phpMyAdmin** (optional, untuk web-based management)
- **Command Line/Terminal** (untuk eksekusi SQL)

### Browser & Tools:
- **Postman** (untuk test API, jika pakai backend)
- **VS Code** (untuk development)
- **Git** (untuk version control, optional)

---

## 🚀 Cara Install

### Metode 1: MySQL Command Line (Termudah)

#### Langkah 1: Buka MySQL Command Line
```bash
# Buka terminal/command prompt
# Login ke MySQL
mysql -u root -p

# Masukkan password MySQL Anda (default biasanya kosong)
```

#### Langkah 2: Import Database
```sql
-- Copy seluruh isi file database.sql
-- Paste di MySQL Command Line

-- Atau bisa juga dengan cara ini (dari terminal):
mysql -u root -p sistem_harga_sembako < database.sql
```

#### Langkah 3: Verifikasi
```sql
-- Cek database
SHOW DATABASES;

-- Pilih database
USE sistem_harga_sembako;

-- Lihat semua tabel
SHOW TABLES;

-- Lihat struktur tabel users
DESCRIBE users;
```

---

### Metode 2: MySQL Workbench (Recommended untuk Beginner)

#### Langkah 1: Buka MySQL Workbench
- Buka aplikasi MySQL Workbench
- Koneksi ke MySQL Server Anda

#### Langkah 2: Create Database
```sql
CREATE DATABASE `sistem_harga_sembako` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

#### Langkah 3: Import Script
1. Klik **File** → **Open SQL Script**
2. Pilih file `database.sql`
3. Klik **Execute** (atau Ctrl+Shift+Enter)
4. Tunggu sampai selesai

#### Langkah 4: Verifikasi
- Di sebelah kiri, expand database `sistem_harga_sembako`
- Lihat list tabel yang sudah terbuat

---

### Metode 3: phpMyAdmin (Jika Pakai XAMPP/WAMP)

#### Langkah 1: Buka phpMyAdmin
- Akses `http://localhost/phpmyadmin` di browser
- Login dengan username/password XAMPP Anda

#### Langkah 2: Import Database
1. Buat database baru atau pilih database
2. Klik tab **Import**
3. Pilih file `database.sql`
4. Klik **Go** untuk import

#### Langkah 3: Cek Struktur
- Di kiri, buka database `sistem_harga_sembako`
- Lihat tabel yang sudah terbuat

---

## 🏗️ Struktur Database

### Database: `sistem_harga_sembako`

```
sistem_harga_sembako/
├── TABLES
│   ├── users                  # Data pengguna/akun
│   ├── kategori_produk        # Kategori sembako
│   ├── produk                 # Master produk
│   ├── pasar                  # Master pasar/toko
│   ├── harga                  # Data harga harian
│   ├── perbandingan_harga     # Cache perbandingan
│   ├── riwayat_perubahan      # Audit trail
│   ├── notifikasi             # Notifikasi user
│   └── laporan                # Laporan analisis
│
├── VIEWS
│   ├── v_harga_terkini        # Harga terkini hari ini
│   ├── v_perbandingan_produk  # Perbandingan per produk
│   └── v_statistik_pasar      # Statistik per pasar
│
├── STORED PROCEDURES
│   ├── sp_get_perbandingan_harga      # Get perbandingan
│   ├── sp_statistik_harga_produk      # Statistik produk
│   └── sp_dashboard_stats             # Dashboard stats
│
└── TRIGGERS
    ├── trg_log_harga_insert   # Log saat insert
    ├── trg_log_harga_update   # Log saat update
    └── trg_log_harga_delete   # Log saat delete
```

---

## 📊 Tabel-Tabel

### 1️⃣ Tabel `users` (Data Pengguna)

**Fungsi:** Menyimpan data login dan profil pengguna

**Struktur:**
```
id              INT PRIMARY KEY AUTO_INCREMENT
email           VARCHAR(100) UNIQUE NOT NULL
password        VARCHAR(255) NOT NULL
nama_lengkap    VARCHAR(100)
nomor_telepon   VARCHAR(15)
alamat          TEXT
kota            VARCHAR(50)
status          ENUM('aktif', 'nonaktif')
created_at      TIMESTAMP
updated_at      TIMESTAMP
```

**Contoh Query:**
```sql
-- Cek semua user
SELECT * FROM users;

-- Login user
SELECT * FROM users WHERE email = 'admin@hargasembako.com' AND password = MD5('admin123');

-- Tambah user
INSERT INTO users (email, password, nama_lengkap, kota) 
VALUES ('user@example.com', MD5('password123'), 'John Doe', 'Jakarta');
```

---

### 2️⃣ Tabel `kategori_produk` (Kategori Sembako)

**Fungsi:** Kategorisasi jenis-jenis sembako

**Struktur:**
```
id              INT PRIMARY KEY AUTO_INCREMENT
nama_kategori   VARCHAR(100) UNIQUE NOT NULL
deskripsi       TEXT
created_at      TIMESTAMP
```

**Data Sample:**
- Beras & Umbi-umbian
- Minyak & Mentega
- Gula & Garam
- Telur & Daging
- Sayuran
- Buah-buahan
- Bumbu & Rempah
- Makanan Olahan

---

### 3️⃣ Tabel `produk` (Master Produk)

**Fungsi:** Data detail produk sembako

**Struktur:**
```
id              INT PRIMARY KEY AUTO_INCREMENT
id_kategori     INT FOREIGN KEY
nama_produk     VARCHAR(150) NOT NULL
deskripsi       TEXT
satuan_standar  VARCHAR(20)
created_at      TIMESTAMP
updated_at      TIMESTAMP
```

**Contoh:**
- Beras Premium 5kg (kg)
- Minyak Goreng 2L (liter)
- Gula Pasir 1kg (kg)
- Telur Ayam 1kg (kg)

---

### 4️⃣ Tabel `pasar` (Master Pasar/Toko)

**Fungsi:** Data lokasi pasar dan toko penjual

**Struktur:**
```
id              INT PRIMARY KEY AUTO_INCREMENT
nama_pasar      VARCHAR(150) UNIQUE NOT NULL
alamat          TEXT NOT NULL
kota            VARCHAR(50)
provinsi        VARCHAR(50)
latitude        DECIMAL(10, 8)
longitude       DECIMAL(11, 8)
nomor_telepon   VARCHAR(15)
jam_operasional VARCHAR(100)
status          ENUM('aktif', 'nonaktif')
created_at      TIMESTAMP
updated_at      TIMESTAMP
```

**Contoh:**
- Pasar Induk Kramat Jati (Jakarta)
- Warung Pak Budi (Depok)
- Toko Melati (Bandung)

---

### 5️⃣ Tabel `harga` (Data Harga Harian) ⭐

**Fungsi:** Core data - menyimpan harga produk di setiap pasar per hari

**Struktur:**
```
id              INT PRIMARY KEY AUTO_INCREMENT
id_user         INT FOREIGN KEY
id_produk       INT FOREIGN KEY
id_pasar        INT FOREIGN KEY
harga           DECIMAL(12, 2) NOT NULL
satuan          VARCHAR(20)
catatan         TEXT
tanggal_harga   DATE NOT NULL
created_at      TIMESTAMP
updated_at      TIMESTAMP

UNIQUE KEY: (id_user, id_produk, id_pasar, tanggal_harga)
```

**Contoh:**
```
user_id=1, produk_id=1, pasar_id=1
harga=75000, satuan=kg, tanggal_harga=2024-04-22
```

**Query Berguna:**
```sql
-- Lihat harga terkini Beras Premium 5kg
SELECT p.nama_produk, m.nama_pasar, h.harga, h.tanggal_harga
FROM harga h
JOIN produk p ON h.id_produk = p.id
JOIN pasar m ON h.id_pasar = m.id
WHERE p.nama_produk = 'Beras Premium 5kg'
ORDER BY h.harga ASC;
```

---

### 6️⃣ Tabel `riwayat_perubahan` (Audit Trail)

**Fungsi:** Log semua perubahan data untuk keamanan dan tracking

**Struktur:**
```
id              INT PRIMARY KEY AUTO_INCREMENT
id_user         INT FOREIGN KEY
tabel_target    VARCHAR(50)
id_record       INT
aksi            ENUM('INSERT', 'UPDATE', 'DELETE')
data_lama       JSON
data_baru       JSON
keterangan      TEXT
created_at      TIMESTAMP
```

---

## 👁️ Views

### 1️⃣ View `v_harga_terkini`

**Fungsi:** Tampilan harga terkini hari ini

**Query:**
```sql
SELECT * FROM v_harga_terkini;
```

**Output:** Produk, Pasar, Kota, Harga, Tanggal

---

### 2️⃣ View `v_perbandingan_produk`

**Fungsi:** Perbandingan harga per produk

**Query:**
```sql
SELECT * FROM v_perbandingan_produk;
```

**Output:**
- Nama Produk
- Harga Terendah
- Harga Tertinggi
- Harga Rata-rata
- Selisih Harga
- Persentase Perbedaan
- Jumlah Pasar
- Jumlah Data

---

### 3️⃣ View `v_statistik_pasar`

**Fungsi:** Statistik lengkap per pasar

**Query:**
```sql
SELECT * FROM v_statistik_pasar;
```

**Output:** Nama Pasar, Jumlah Produk, Jumlah Data, Min, Max, Avg Harga

---

## ⚙️ Stored Procedures

### 1️⃣ `sp_get_perbandingan_harga`

**Fungsi:** Mendapatkan perbandingan harga produk tertentu

**Syntax:**
```sql
CALL sp_get_perbandingan_harga(1, '2024-04-22');
```

**Parameter:**
- `p_id_produk`: ID Produk (INT)
- `p_tanggal_harga`: Tanggal harga (DATE)

**Output:** List semua pasar dengan harganya untuk produk tersebut

---

### 2️⃣ `sp_statistik_harga_produk`

**Fungsi:** Statistik lengkap untuk satu produk

**Syntax:**
```sql
CALL sp_statistik_harga_produk(1);
```

**Parameter:**
- `p_id_produk`: ID Produk (INT)

**Output:**
- Harga Terendah
- Harga Tertinggi
- Harga Rata-rata
- Standar Deviasi
- Jumlah Pasar
- Jumlah Data

---

### 3️⃣ `sp_dashboard_stats`

**Fungsi:** Statistik untuk dashboard user

**Syntax:**
```sql
CALL sp_dashboard_stats(1);
```

**Parameter:**
- `p_id_user`: ID User (INT)

**Output:**
- Total Produk Unik
- Total Pasar
- Total Data Harga
- Rata-rata Harga
- Harga Terendah
- Harga Tertinggi

---

## 📝 Contoh Query

### Query 1: Pasar Penjual Produk Termurah

```sql
SELECT 
    p.nama_produk,
    m.nama_pasar,
    h.harga,
    h.satuan
FROM harga h
JOIN produk p ON h.id_produk = p.id
JOIN pasar m ON h.id_pasar = m.id
WHERE h.tanggal_harga = CURDATE()
ORDER BY h.harga ASC
LIMIT 1;
```

---

### Query 2: Top 5 Produk Dengan Selisih Harga Terbesar

```sql
SELECT
    p.nama_produk,
    MIN(h.harga) as terendah,
    MAX(h.harga) as tertinggi,
    (MAX(h.harga) - MIN(h.harga)) as selisih,
    ROUND(((MAX(h.harga) - MIN(h.harga)) / MIN(h.harga) * 100), 2) as persentase
FROM harga h
JOIN produk p ON h.id_produk = p.id
GROUP BY p.id, p.nama_produk
ORDER BY selisih DESC
LIMIT 5;
```

---

### Query 3: Perbandingan Harga Beras di Semua Pasar

```sql
SELECT 
    m.nama_pasar,
    m.kota,
    h.harga
FROM harga h
JOIN produk p ON h.id_produk = p.id
JOIN pasar m ON h.id_pasar = m.id
WHERE p.nama_produk = 'Beras Premium 5kg'
AND h.tanggal_harga = CURDATE()
ORDER BY h.harga ASC;
```

---

### Query 4: Harga Rata-rata Produk per Pasar

```sql
SELECT 
    m.nama_pasar,
    p.nama_produk,
    ROUND(AVG(h.harga), 2) as rata_rata,
    COUNT(h.id) as jumlah_data
FROM harga h
JOIN pasar m ON h.id_pasar = m.id
JOIN produk p ON h.id_produk = p.id
GROUP BY m.id, p.id, m.nama_pasar, p.nama_produk
ORDER BY m.nama_pasar, rata_rata DESC;
```

---

### Query 5: Update Status Pasar

```sql
-- Nonaktifkan pasar
UPDATE pasar SET status = 'nonaktif' WHERE id = 5;

-- Aktifkan kembali
UPDATE pasar SET status = 'aktif' WHERE id = 5;
```

---

### Query 6: Cek Riwayat Perubahan Data

```sql
SELECT * FROM riwayat_perubahan
WHERE tabel_target = 'harga'
AND created_at >= DATE_SUB(NOW(), INTERVAL 1 DAY)
ORDER BY created_at DESC;
```

---

## 🔗 Connection String

### Untuk Backend PHP/Laravel

```php
// MySQL Connection
$host = 'localhost';
$user = 'root';
$password = 'password_anda';
$database = 'sistem_harga_sembako';

// PDO Connection String
$dsn = "mysql:host=$host;dbname=$database;charset=utf8mb4";
$pdo = new PDO($dsn, $user, $password);

// MySQLi Connection String
$conn = new mysqli($host, $user, $password, $database);
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
```

### Untuk Backend Node.js/Express

```javascript
// MySQL2/Promise
const mysql = require('mysql2/promise');

const pool = mysql.createPool({
    host: 'localhost',
    user: 'root',
    password: 'password_anda',
    database: 'sistem_harga_sembako',
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0
});

// Usage
const connection = await pool.getConnection();
const results = await connection.query('SELECT * FROM produk');
connection.release();
```

### Untuk Backend Python/Flask

```python
# MySQL-Connector-Python
import mysql.connector

config = {
    'host': 'localhost',
    'user': 'root',
    'password': 'password_anda',
    'database': 'sistem_harga_sembako'
}

conn = mysql.connector.connect(**config)
cursor = conn.cursor()
cursor.execute('SELECT * FROM produk')
results = cursor.fetchall()
```

### Untuk Backend Java

```java
// MySQL JDBC Driver
String url = "jdbc:mysql://localhost:3306/sistem_harga_sembako";
String user = "root";
String password = "password_anda";

Connection conn = DriverManager.getConnection(url, user, password);
Statement stmt = conn.createStatement();
ResultSet rs = stmt.executeQuery("SELECT * FROM produk");
```

---

## 🆘 Troubleshooting

### ❌ Error: Access Denied for User

**Penyebab:** Username atau password salah

**Solusi:**
```bash
# Coba login dengan user default
mysql -u root

# Atau dengan password
mysql -u root -ppassword_anda

# Reset password MySQL (Windows)
# 1. Stop MySQL service
# 2. Run: mysqld --skip-grant-tables
# 3. mysql -u root
# 4. FLUSH PRIVILEGES;
# 5. ALTER USER 'root'@'localhost' IDENTIFIED BY 'new_password';
```

---

### ❌ Error: Database Already Exists

**Penyebab:** Database sudah ada sebelumnya

**Solusi:**
```sql
-- Hapus database lama
DROP DATABASE sistem_harga_sembako;

-- Buat database baru
CREATE DATABASE sistem_harga_sembako;
```

---

### ❌ Error: Table Already Exists

**Penyebab:** Menjalankan script dua kali

**Solusi:**
```sql
-- Gunakan IF NOT EXISTS
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ...
);

-- Atau drop table dulu
DROP TABLE IF EXISTS users;
```

---

### ❌ Error: Foreign Key Constraint

**Penyebab:** Menghapus record yang masih direferensi

**Solusi:**
```sql
-- Cek constraint
SELECT CONSTRAINT_NAME, TABLE_NAME, COLUMN_NAME, REFERENCED_TABLE_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_NAME = 'harga' AND REFERENCED_TABLE_NAME IS NOT NULL;

-- Disable foreign key check sementara
SET FOREIGN_KEY_CHECKS=0;
-- ... query delete ...
SET FOREIGN_KEY_CHECKS=1;
```

---

### ❌ Performance Issue: Query Lambat

**Solusi:**
```sql
-- Cek index
SHOW INDEX FROM harga;

-- Analyze query
EXPLAIN SELECT * FROM harga WHERE id_user = 1;

-- Create index jika belum ada
CREATE INDEX idx_harga_user ON harga(id_user);
```

---

## 📞 Backup & Restore

### Backup Database

```bash
# Export database ke file SQL
mysqldump -u root -p sistem_harga_sembako > backup_2024-04-22.sql

# Export dengan password langsung (hati-hati!)
mysqldump -u root -p"password_anda" sistem_harga_sembako > backup.sql
```

### Restore Database

```bash
# Import dari file backup
mysql -u root -p sistem_harga_sembako < backup_2024-04-22.sql

# Atau dari MySQL prompt
SOURCE /path/to/backup_2024-04-22.sql;
```

---

## 📚 Resources Tambahan

- [MySQL Documentation](https://dev.mysql.com/doc/)
- [MySQL Workbench Guide](https://dev.mysql.com/doc/workbench/en/)
- [SQL Tutorial](https://www.w3schools.com/sql/)
- [Database Design Best Practices](https://www.sqlshack.com/en/database-design-best-practices/)

---

**Selesai! Database Anda siap digunakan! 🎉**
