# 🛒 SISTEM PERBANDINGAN HARGA SEMBAKO

Aplikasi web untuk membandingkan harga sembako di pasar tradisional sekitar Anda.

---

## 📋 DAFTAR ISI
1. [Fitur Aplikasi](#fitur-aplikasi)
2. [Cara Menjalankan](#cara-menjalankan)
3. [Panduan Penggunaan](#panduan-penggunaan)
4. [Penjelasan Fitur](#penjelasan-fitur)
5. [Tips & Trik](#tips--trik)
6. [FAQ](#faq)

---

## ✨ FITUR APLIKASI

✅ **Tambah Data Harga** - Catat harga produk dari berbagai pasar  
✅ **Pencarian & Filter** - Cari produk atau pasar tertentu dengan mudah  
✅ **Perbandingan Harga** - Lihat perbedaan harga antar pasar  
✅ **Analisis Otomatis** - Temukan harga termurah dan termahal  
✅ **Statistik Lengkap** - Lihat ringkasan data Anda  
✅ **Export CSV** - Unduh data dalam format spreadsheet  
✅ **Penyimpanan Otomatis** - Data disimpan di perangkat Anda  
✅ **Responsive Design** - Bisa diakses dari smartphone, tablet, atau komputer  

---

## 🚀 CARA MENJALANKAN

### Metode 1: Membuka File HTML Langsung (Paling Mudah!)

**Langkah 1:**
- Buka folder `SistemPerbandinganHarga` di Desktop
- Anda akan melihat 4 file:
  - `index.html` (file utama)
  - `style.css` (file gaya)
  - `script.js` (file logika)
  - `README.md` (file ini)

**Langkah 2:**
- Klik dua kali pada file `index.html`
- Browser default Anda akan membuka aplikasi secara otomatis

**Langkah 3:**
- Selesai! Aplikasi siap digunakan.

---

### Metode 2: Membuka dengan Browser Pilihan

Jika ingin membuka dengan browser tertentu (Chrome, Firefox, Edge, dll):

**Langkah 1:**
- Klik kanan pada file `index.html`

**Langkah 2:**
- Pilih "Open with" atau "Buka dengan"

**Langkah 3:**
- Pilih browser favorit Anda

**Langkah 4:**
- Aplikasi akan terbuka di browser tersebut

---

### Metode 3: Menggunakan File Explorer (Windows)

**Langkah 1:**
- Tekan `Windows + E` untuk membuka File Explorer

**Langkah 2:**
- Navigasi ke: `C:\Users\ZYREX\Desktop\SistemPerbandinganHarga`

**Langkah 3:**
- Klik dua kali pada `index.html`

---

### Metode 4: Menggunakan Local Server (Opsional)

Jika Anda memiliki Python installed:

**Langkah 1:**
- Buka Command Prompt (cmd) atau PowerShell

**Langkah 2:**
- Ketik perintah:
```
cd C:\Users\ZYREX\Desktop\SistemPerbandinganHarga
```

**Langkah 3:**
- Jalankan salah satu perintah sesuai versi Python:

**Untuk Python 3:**
```
python -m http.server 8000
```

**Untuk Python 2:**
```
python -m SimpleHTTPServer 8000
```

**Langkah 4:**
- Buka browser dan ketik: `http://localhost:8000`

**Langkah 5:**
- Klik `index.html` untuk membuka aplikasi

---

## 📖 PANDUAN PENGGUNAAN

### 1. MENAMBAH DATA HARGA

**Langkah 1: Isi Form**
- **Nama Produk**: Contoh: "Beras 5kg", "Minyak Goreng", "Gula Pasir"
- **Nama Pasar/Toko**: Contoh: "Pasar Induk", "Warung Pak Budi", "Toko Melati"
- **Harga (Rp)**: Masukkan harga dalam Rupiah (tanpa titik atau koma)
- **Satuan**: Contoh: "kg", "liter", "buah", "pcs"

**Contoh 1:**
```
Nama Produk: Beras 5kg
Nama Pasar: Pasar Induk
Harga: 75000
Satuan: kg
```

**Contoh 2:**
```
Nama Produk: Minyak Goreng
Nama Pasar: Warung Pak Budi
Harga: 18500
Satuan: liter
```

**Langkah 2: Klik Tombol "Tambah Data"**
- Anda akan melihat notifikasi "Data berhasil ditambahkan!"
- Form akan kosong otomatis untuk data berikutnya

**Langkah 3: Ulangi**
- Tambahkan data dari pasar/toko yang berbeda
- Untuk perbandingan yang bagus, tambahkan minimal 2-3 pasar untuk produk yang sama

---

### 2. PENCARIAN DATA

**Cara Mencari:**
- Ketik nama produk atau pasar pada kolom "Cari nama produk..."
- Hasil akan otomatis difilter saat Anda mengetik

**Contoh:**
- Ketik "beras" → akan menampilkan semua produk yang mengandung kata "beras"
- Ketik "induk" → akan menampilkan data dari pasar yang namanya mengandung "induk"

**Reset Pencarian:**
- Klik tombol "Reset" untuk menampilkan semua data kembali

---

### 3. MELIHAT PERBANDINGAN HARGA

Bagian "Analisis Perbandingan" akan otomatis menampilkan:

✅ **Untuk setiap produk yang memiliki data dari 2+ pasar:**
- Daftar harga dari semua pasar yang menjual produk tersebut
- Produk termurah ditandai dengan label "💰 TERMURAH" dan background hijau
- Produk termahal ditandai dengan background merah
- Selisih harga total dan persentase perbedaan

**Contoh Output:**
```
📦 Beras 5kg

🏪 Pasar Induk (kg): Rp 75.000 💰 TERMURAH
🏪 Warung Pak Budi (kg): Rp 78.000 (+Rp 3.000 lebih mahal)
🏪 Toko Melati (kg): Rp 82.000

Analisis: Selisih harga: Rp 7.000 (9.3%)
```

---

### 4. STATISTIK

Di bagian "Statistik" Anda bisa melihat:

- **Total Produk Unik** - Berapa jenis produk yang sudah Anda catat
- **Total Pasar** - Berapa banyak pasar/toko yang Anda kumpulkan datanya
- **Total Data Harga** - Total jumlah entri data yang tersimpan

---

### 5. EXPORT DATA

**Cara Export ke CSV:**
- Klik tombol "📥 Export ke CSV"
- File akan otomatis diunduh dengan nama seperti: `data_harga_1713753600000.csv`
- File ini bisa dibuka di Microsoft Excel, Google Sheets, atau aplikasi spreadsheet lainnya

**Kegunaan:**
- Backup data
- Analisis lebih lanjut
- Berbagi data dengan teman/keluarga

---

### 6. MENGHAPUS DATA

**Menghapus Data Individual:**
- Di tabel data, klik tombol "Hapus" pada baris yang ingin dihapus
- Konfirmasi penghapusan

**Menghapus Semua Data:**
- Klik tombol "🗑️ Hapus Semua Data" di bagian Pengaturan
- **PERHATIAN:** Data tidak bisa dikembalikan!
- Anda akan diminta konfirmasi dua kali

---

## 🎯 PENJELASAN FITUR

### Penyimpanan Data

✅ **Otomatis Tersimpan**
- Semua data otomatis disimpan di "Local Storage" browser Anda
- Data tetap aman meskipun Anda tutup browser
- Data tidak akan hilang sampai Anda secara sengaja menghapusnya

❌ **Data TIDAK Tersimpan**
- Di server internet (aman dan privat)
- Di cloud (semua data ada di perangkat Anda)
- Di perangkat lain (hanya tersimpan di browser yang Anda gunakan)

---

### Format Harga

- Gunakan angka tanpa titik atau koma
- Contoh: 
  - ✅ Benar: `75000` (untuk Rp 75.000)
  - ❌ Salah: `75.000` atau `75,000`

---

### Nama Produk

Tips yang disarankan:

```
✅ BAGUS:
- "Beras 5kg"
- "Minyak Goreng 2 Liter"
- "Gula Pasir 1kg"
- "Telur Ayam Lokal"

❌ KURANG BAGUS:
- "Beras"
- "Minyak"
- "Barang"
```

Dengan menyebutkan ukuran/berat, Anda bisa membandingkan produk yang sama lebih akurat!

---

## 💡 TIPS & TRIK

### Tip 1: Sistem Pencatatan yang Konsisten

Gunakan nama produk yang **sama persis** untuk kemudahan perbandingan:

```
JANGAN:
- Beras 5kg
- Beras 5 Kg
- beras
- BERAS 5KG

LAKUKAN:
- Beras 5kg (gunakan konsisten)
```

---

### Tip 2: Catat Tanggal Rutin

Catat harga pada hari dan jam yang sama untuk mendapatkan data yang akurat.
Contoh: Setiap Minggu pagi jam 08:00

---

### Tip 3: Sertakan Info Detail

```
CONTOH BAIK:
Produk: Daging Ayam Potong Premium
Pasar: Pasar Induk (Stand A2)
Harga: 45000
Satuan: kg
```

---

### Tip 4: Backup Data Rutin

Minimal 1 minggu sekali, klik "Export ke CSV" untuk backup data Anda.

---

### Tip 5: Analisis Trend Harga

Jika Anda mencatat data berkali-kali dengan tanggal berbeda, Anda bisa melihat trend naik/turunnya harga!

---

## ❓ FAQ

### Q1: Apakah data saya aman?
**A:** Ya! Data disimpan hanya di perangkat Anda, bukan di internet. Tidak ada yang bisa mengakses data Anda.

---

### Q2: Bagaimana jika saya menghapus history browser?
**A:** Data aplikasi ini berbeda dari history. Data akan tetap tersimpan. Tapi jika Anda hapus "Cache/Cookies", data akan hilang.

---

### Q3: Bisa diakses dari smartphone?
**A:** Ya! File HTML bisa dibuka dari browser smartphone (Chrome, Firefox, Safari, dll).
Caranya sama: buka file `index.html` dari smartphone Anda.

---

### Q4: Bisa sharing data dengan orang lain?
**A:** Ya! Gunakan fitur "Export ke CSV" dan kirim file tersebut.
Orang lain bisa membuka file CSV di Excel atau aplikasi spreadsheet.

---

### Q5: Bagaimana jika ingin mengedit data yang sudah tercatat?
**A:** Fitur edit belum ada. Solusinya:
1. Hapus data yang salah
2. Tambahkan data yang benar

---

### Q6: Apakah perlu internet untuk menggunakan aplikasi?
**A:** TIDAK! Aplikasi ini 100% berjalan offline. Anda bisa menggunakannya dimana saja tanpa internet.

---

### Q7: Bisa digunakan di Excel atau Google Sheets?
**A:** Ya! Export data ke CSV, lalu buka di Excel atau Google Sheets untuk analisis lebih lanjut.

---

### Q8: Aplikasi ini gratis?
**A:** Ya! 100% gratis dan open source.

---

## 🔧 TROUBLESHOOTING

### Masalah: File `index.html` tidak terbuka

**Solusi:**
1. Pastikan ketiga file ada di folder yang sama:
   - `index.html`
   - `style.css`
   - `script.js`
2. Coba buka dengan browser lain (Chrome, Firefox, Edge)
3. Pastikan file tidak dipindahkan atau dihapus

---

### Masalah: Aplikasi terlihat berantakan/tidak rapi

**Solusi:**
1. Refresh halaman: `F5` atau `Ctrl + R`
2. Hard refresh: `Ctrl + Shift + R` (untuk membersihkan cache)
3. Coba browser lain

---

### Masalah: Data hilang

**Solusi:**
1. Jangan hapus browser history/cache
2. Selalu backup data dengan "Export ke CSV"
3. Simpan file CSV di lokasi aman

---

## 📚 PANDUAN STRUKTUR FILE

```
SistemPerbandinganHarga/
├── index.html      ← File utama (buka ini!)
├── style.css       ← File gaya/desain
├── script.js       ← File logika aplikasi
└── README.md       ← File panduan ini
```

**Penjelasan:**
- **index.html** - Struktur dan layout aplikasi
- **style.css** - Warna, ukuran, dan tampilan aplikasi
- **script.js** - Logika, perhitungan, dan fitur aplikasi

---

## 🎓 CARA KERJA APLIKASI (TEKNIS)

### Alur Data

```
User Input
    ↓
Validasi
    ↓
Simpan ke Local Storage
    ↓
Tampilkan di Tabel
    ↓
Analisis & Perbandingan
    ↓
Update Statistik
```

### Fitur Utama

1. **Form Input** - Mengumpulkan data dari user
2. **Validasi** - Memastikan data valid sebelum disimpan
3. **Local Storage** - Menyimpan data di browser
4. **Filtering** - Memisahkan data berdasarkan pencarian
5. **Analisis** - Membandingkan harga dan mencari termurah
6. **Export** - Mengunduh data ke file CSV

---

## 🎉 KESIMPULAN

Selamat! Aplikasi Anda sudah siap digunakan. 

**Langkah Berikutnya:**
1. Buka file `index.html`
2. Mulai catat harga dari berbagai pasar
3. Bandingkan dan hemat pengeluaran Anda!

---

**Dibuat dengan ❤️ untuk membantu Anda berbelanja lebih cerdas!**

Versi: 1.0  
Terakhir diperbarui: 2024
