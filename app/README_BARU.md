# 🛒 Sistem Perbandingan Harga Sembako

Aplikasi web yang rapi dan profesional untuk membandingkan harga barang kebutuhan pokok (sembako) di berbagai pasar tradisional dan toko.

---

## 📋 Daftar Isi

- [Fitur Utama](#fitur-utama)
- [Struktur Proyek](#struktur-proyek)
- [Cara Memulai](#cara-memulai)
- [Panduan Penggunaan](#panduan-penggunaan)
- [Halaman Login](#halaman-login)
- [Halaman Dashboard](#halaman-dashboard)
- [Teknologi](#teknologi)
- [Panduan Pengembang](#panduan-pengembang)

---

## ✨ Fitur Utama

### 🔐 Sistem Login
- Halaman login yang aman dan user-friendly
- Validasi email dan password
- Session management otomatis
- Logout dengan konfirmasi

### 📝 Manajemen Data Harga
- Tambah data harga produk dari berbagai pasar
- Edit dan hapus data dengan mudah
- Tampilan tabel yang rapi dan responsif
- Penambahan tanggal otomatis untuk setiap entry

### 🔍 Pencarian & Filter
- Cari produk atau pasar secara real-time
- Filter otomatis saat mengetik
- Reset filter dengan satu klik
- Performa pencarian yang cepat

### 📊 Analisis Perbandingan Harga
- Bandingkan harga produk yang sama di berbagai pasar
- Tampilkan harga termurah dan termahal
- Hitung selisih dan persentase perbedaan harga
- Rata-rata harga untuk setiap produk
- Identifikasi pasar dengan harga terbaik

### 📈 Statistik Real-Time
- Total produk unik yang tercatat
- Total jumlah pasar/toko
- Total entry data harga
- Rata-rata harga keseluruhan
- Update otomatis saat data berubah

### 📥 Export Data
- Export semua data ke format CSV
- File siap untuk analisis lebih lanjut
- Nama file otomatis dengan tanggal

### 💾 Penyimpanan Data Lokal
- Data tersimpan di browser (localStorage)
- Tidak perlu server backend
- Data aman di perangkat Anda
- Persist data setelah refresh browser

### 📱 Responsive Design
- Tampilan sempurna di desktop, tablet, dan mobile
- Interface yang intuitif dan mudah digunakan
- Aksesibilitas yang baik
- Loading time yang cepat

---

## 📁 Struktur Proyek

```
SistemPerbandinganHarga/
├── index.html          # Halaman selamat datang
├── login.html          # Halaman login
├── dashboard.html      # Halaman dashboard utama
├── style.css           # Styling profesional untuk semua halaman
├── script.js           # Logika aplikasi (400+ lines)
└── README.md           # Dokumentasi proyek (file ini)
```

### Penjelasan File:

| File | Fungsi |
|------|--------|
| `index.html` | Halaman awal dengan tombol "Masuk Sekarang" |
| `login.html` | Halaman login dengan validasi email/password |
| `dashboard.html` | Halaman utama dengan semua fitur aplikasi |
| `style.css` | CSS global untuk semua halaman (100+ rules) |
| `script.js` | JavaScript dengan 25+ fungsi utility |

---

## 🚀 Cara Memulai

### Metode 1: Buka Langsung (Termudah)
1. Buka folder `SistemPerbandinganHarga` di Desktop
2. Klik dua kali file `index.html`
3. Aplikasi terbuka otomatis di browser default

### Metode 2: Buka dengan Browser Tertentu
1. Klik kanan pada `index.html`
2. Pilih "Open with" → Pilih browser favorit Anda
3. Selesai!

### Metode 3: Gunakan VS Code Live Server (Rekomendasi Pengembang)
1. Buka folder `SistemPerbandinganHarga` di VS Code
2. Install extension "Live Server" (oleh Ritwick Dey)
3. Klik kanan pada `index.html`
4. Pilih "Open with Live Server"
5. Aplikasi terbuka di `http://localhost:5500`

### Metode 4: Gunakan Python Local Server
```bash
# Buka Command Prompt/PowerShell
cd C:\Users\ZYREX\Desktop\SistemPerbandinganHarga

# Jalankan server (Python 3)
python -m http.server 8000

# Atau untuk Python 2
python -m SimpleHTTPServer 8000

# Buka browser di http://localhost:8000
```

---

## 📖 Panduan Penggunaan

### 1️⃣ Halaman Awal
- Klik tombol **"Masuk Sekarang"** untuk ke halaman login
- Atau buka langsung `login.html` di browser

### 2️⃣ Login ke Sistem

**Form Login terdiri dari:**
- Email: Masukkan email valid (format: user@example.com)
- Password: Masukkan password (minimal 1 karakter)
- Checkbox: "Ingat saya" (untuk implementasi lanjutan)

**Demo Akun (untuk testing):**
```
Email: admin@example.com
Password: password123
```

> Catatan: Ini adalah demo tanpa validasi backend. Untuk produksi, implementasikan validasi di server.

**Setelah Login:**
- Redirect otomatis ke halaman dashboard
- Session disimpan di `sessionStorage`

### 3️⃣ Dashboard - Tambah Data Harga

**Section: "Tambah Data Harga"**

Isi semua field:
1. **Nama Produk** - Contoh: "Beras 5kg", "Minyak Goreng 2L", "Gula Pasir"
2. **Nama Pasar/Toko** - Contoh: "Pasar Induk", "Warung Pak Budi", "Toko Melati"
3. **Harga (Rp)** - Contoh: 75000 (tanpa titik atau koma)
4. **Satuan** - Contoh: "kg", "liter", "buah"

**Contoh Data:**

| Produk | Pasar | Harga | Satuan |
|--------|-------|-------|--------|
| Beras 5kg | Pasar Induk | 75000 | kg |
| Beras 5kg | Warung Pak Budi | 78000 | kg |
| Minyak Goreng | Pasar Induk | 18500 | liter |
| Gula Pasir | Toko Melati | 14200 | kg |

**Klik "Tambah Data"**
- Data tersimpan otomatis
- Form kosong untuk input berikutnya
- Notifikasi berhasil ditampilkan

### 4️⃣ Cari & Filter Data

**Section: "Pencarian & Filter"**

1. Ketik nama produk atau pasar di kolom pencarian
2. Hasil otomatis disaring saat mengetik
3. Klik "Reset" untuk menampilkan semua data

**Contoh Pencarian:**
- Ketik "beras" → Tampilkan semua data produk beras
- Ketik "pasar" → Tampilkan semua data dari pasar
- Ketik "goreng" → Tampilkan minyak goreng

### 5️⃣ Lihat Data Harga

**Section: "Data Harga"**

Tabel menampilkan:
| No | Produk | Pasar/Toko | Harga | Satuan | Tanggal | Aksi |
|----|--------|------------|-------|--------|---------|------|
| 1 | Beras 5kg | Pasar Induk | Rp 75.000 | kg | 22/04/2024 | [Hapus] |
| 2 | Beras 5kg | Warung Pak Budi | Rp 78.000 | kg | 22/04/2024 | [Hapus] |

**Untuk menghapus data:**
- Klik tombol "Hapus" di kolom aksi
- Konfirmasi penghapusan
- Data dihapus dan statistik terupdate

### 6️⃣ Lihat Analisis Perbandingan

**Section: "Analisis Perbandingan"**

Otomatis menampilkan untuk setiap produk (jika ada ≥2 data):

```
📦 Beras 5kg
├─ Termurah: Rp 75.000 (Pasar Induk)
├─ Termahal: Rp 78.000 (Warung Pak Budi)
├─ Rata-rata: Rp 76.500
└─ Selisih: Rp 3.000 (4.0%)

📦 Minyak Goreng
├─ Termurah: Rp 18.500 (Pasar Induk)
├─ Termahal: Rp 19.000 (Toko Melati)
├─ Rata-rata: Rp 18.750
└─ Selisih: Rp 500 (2.7%)
```

### 7️⃣ Lihat Statistik

**Section: "Statistik"**

Menampilkan 4 stat boxes:

```
┌─────────────────────────────┐
│ Total Produk Unik: 2        │
├─────────────────────────────┤
│ Total Pasar: 3              │
├─────────────────────────────┤
│ Total Data Harga: 4         │
├─────────────────────────────┤
│ Rata-rata Harga: Rp 76.450  │
└─────────────────────────────┘
```

Semua stat terupdate otomatis saat ada perubahan data.

### 8️⃣ Export Data ke CSV

**Section: "Pengaturan"**

1. Klik tombol **"📥 Export ke CSV"**
2. File dengan nama `harga-sembako-2024-04-22.csv` otomatis terunduh
3. Buka file dengan Excel atau spreadsheet aplikasi lain

**Format CSV:**
```
No,Produk,Pasar/Toko,Harga (Rp),Satuan,Tanggal
1,"Beras 5kg","Pasar Induk",75000,"kg","22/04/2024"
2,"Beras 5kg","Warung Pak Budi",78000,"kg","22/04/2024"
```

### 9️⃣ Hapus Semua Data

**Section: "Pengaturan"**

1. Klik tombol **"🗑️ Hapus Semua Data"**
2. Konfirmasi penghapusan ("Apakah Anda yakin?")
3. Semua data dihapus
4. Dashboard kosong kembali

### 🔟 Logout

1. Klik tombol **"Logout"** di navbar atas
2. Konfirmasi logout
3. Redirect ke halaman login
4. Session dihapus

---

## 🔐 Halaman Login

### Fitur Keamanan:
- ✅ Validasi email (format harus valid)
- ✅ Validasi password (minimal input tidak kosong)
- ✅ XSS Protection (escape HTML input)
- ✅ Session management (sessionStorage)
- ✅ Logout dengan confirm dialog

### Design:
- Split layout: kiri bergambar, kanan form login
- Responsive: On mobile, bagian kiri sembunyikan
- Color scheme: Green theme (#2e7d32)
- Smooth transitions dan hover effects

---

## 📊 Halaman Dashboard

### Layout:
- **Navbar:** Brand name + Logout button
- **Main Content:** 6 sections dalam container
- **Footer:** Copyright dan info aplikasi

### 6 Sections:

#### 1. Tambah Data Harga
- Form 4-field dengan validasi
- Layout 2x2 grid untuk responsif
- Tombol submit dengan loading state

#### 2. Pencarian & Filter
- Search box + Reset button
- Real-time filter saat mengetik
- Highlight hasil search

#### 3. Data Harga
- Tabel responsif dengan 7 kolom
- Pagination untuk data banyak (optional)
- Tombol aksi per row (Hapus)

#### 4. Analisis Perbandingan
- Card view untuk setiap produk
- Min, max, avg, diff harga
- Persentase perbedaan harga

#### 5. Statistik
- 4 stat boxes dengan gradient background
- Real-time update
- Responsive grid layout

#### 6. Pengaturan
- Tombol Export CSV
- Tombol Delete All
- Confirmation dialogs

---

## 🛠️ Teknologi

### Frontend Stack:
- **HTML5** - Semantic markup
- **CSS3** - Modern styling dengan CSS Variables
- **JavaScript (Vanilla)** - No framework needed!

### Browser APIs:
- `localStorage` - Persist data
- `sessionStorage` - Session management
- `Intl API` - Currency formatting
- `Blob API` - CSV export
- `Date API` - Automatic date handling

### Features:
- 100% responsive
- No external dependencies
- Lightweight (~50KB total)
- Fast loading
- Mobile-first design

---

## 👨‍💻 Panduan Pengembang

### Struktur JavaScript

```javascript
// Constants
const STORAGE_KEY = 'hargaSembakoData';

// Global Variables
let dataHarga = [];           // Data utama
let filteredData = [];        // Data hasil filter

// Main Functions
handleLogin()                 // Login handler
handleLogout()                // Logout handler
checkUserLogin()              // Session check

tambahData()                  // Add data
deleteData(id)                // Delete single data
hapusSemua()                  // Delete all data

filterData()                  // Filter data
resetFilter()                 // Reset filter

renderData()                  // Render tabel
updateStatistics()            // Update stats
updateAnalisis()              // Update analisis

exportData()                  // Export CSV

saveDataToStorage()           // Save to localStorage
loadDataFromStorage()         // Load from localStorage

// Utility Functions
formatCurrency(amount)        // Format Rp
isValidEmail(email)           // Email validation
escapeHtml(text)              // XSS prevention
showAlert(message, type)      // Notifikasi
clearForm()                   // Clear form
```

### Struktur CSS

```css
/* Color Variables */
:root {
  --primary-color: #2e7d32;
  --danger-color: #d32f2f;
  --info-color: #1976d2;
}

/* Sections */
1. Reset & Base
2. Login Page
3. Buttons
4. Navbar
5. Dashboard
6. Sections
7. Forms
8. Tables
9. Statistics
10. Alerts
11. Footer
12. Responsive
```

### Data Structure

```javascript
// Single Data Item
{
  id: 1713705600000,           // Unique timestamp
  produk: "Beras 5kg",         // Product name
  pasar: "Pasar Induk",        // Market/store name
  harga: 75000,                // Price in Rupiah
  satuan: "kg",                // Unit
  tanggal: "22/04/2024"        // Date (auto-generated)
}

// Storage Keys
localStorage.hargaSembakoData  // Array[data items]
sessionStorage.userLoggedIn    // Boolean
sessionStorage.userEmail       // String
```

### Menambah Fitur Baru

#### 1. Tambah Field di Form
```javascript
// 1. HTML: Tambah input di section "Tambah Data Harga"
// 2. JS: Update tambahData() untuk read field baru
// 3. JS: Add field ke dataItem object
// 4. JS: Update renderData() untuk display field baru
// 5. CSS: Style field baru (optional)
```

#### 2. Tambah Statistik Baru
```javascript
// 1. HTML: Tambah stat-box di section "Statistik"
// 2. JS: Hitung nilai di updateStatistics()
// 3. JS: Update innerHTML dengan nilai baru
// 4. CSS: Style stat-box baru (optional)
```

#### 3. Tambah Analisis Baru
```javascript
// 1. JS: Modify updateAnalisis() dengan logika baru
// 2. HTML: Tambah field baru di template analisis-card
// 3. CSS: Style field baru
```

---

## 🔧 Troubleshooting

### ❌ Data Tidak Tersimpan

**Penyebab:** localStorage dinonaktifkan

**Solusi:**
1. Buka browser DevTools (F12)
2. Buka tab "Application"
3. Cek apakah localStorage aktif
4. Coba clear cache: Ctrl+Shift+Delete

### ❌ Filter Tidak Bekerja

**Penyebab:** Script error atau cache

**Solusi:**
1. Refresh halaman: Ctrl+R
2. Hard refresh: Ctrl+Shift+R
3. Clear localStorage di DevTools

### ❌ Styling Berantakan

**Penyebab:** File CSS tidak ter-load

**Solusi:**
1. Pastikan `style.css` ada di folder yang sama
2. Buka DevTools → Network tab
3. Cek apakah CSS ter-load (status 200)
4. Jika 404, move file CSS ke folder yang benar

### ❌ Logout Tidak Bekerja

**Penyebab:** JavaScript error

**Solusi:**
1. Buka DevTools → Console
2. Cek apakah ada error
3. Pastikan file `script.js` ter-load
4. Hard refresh browser

---

## 📝 Changelog

### v1.0.0 (2024-04-22) - Initial Release
- ✅ Sistem login dengan validasi email
- ✅ Dashboard dengan 6 sections
- ✅ CRUD operasi untuk data harga
- ✅ Real-time search & filter
- ✅ Analisis perbandingan harga
- ✅ Statistik ringkasan data
- ✅ Export ke CSV
- ✅ Responsive design (mobile-friendly)
- ✅ Alert notification system
- ✅ LocalStorage persistence

---

## 📄 Lisensi

Proyek ini gratis untuk keperluan pembelajaran dan pengembangan pribadi.

---

## 👤 Author

Dibuat dengan ❤️ untuk membantu Anda menemukan harga terbaik

**Happy Shopping! 🛍️**
