# 🔌 Backend API Documentation - Sistem Perbandingan Harga Sembako

Dokumentasi lengkap untuk mengintegrasikan frontend aplikasi dengan backend dan database MySQL.

---

## 📋 Daftar Isi

- [Overview Arsitektur](#overview-arsitektur)
- [Setup Backend](#setup-backend)
- [API Endpoints](#api-endpoints)
- [Database Connection](#database-connection)
- [Authentication](#authentication)
- [Error Handling](#error-handling)
- [Code Examples](#code-examples)

---

## 🏗️ Overview Arsitektur

### Stack Teknologi yang Direkomendasikan

#### Option 1: PHP + MySQL (Termudah untuk Pemula)
```
Frontend (HTML/CSS/JS)
        ↓
Backend (PHP)
        ↓
Database (MySQL)
```

#### Option 2: Node.js + Express + MySQL
```
Frontend (HTML/CSS/JS)
        ↓
Backend (Node.js/Express)
        ↓
Database (MySQL)
```

#### Option 3: Python + Flask + MySQL
```
Frontend (HTML/CSS/JS)
        ↓
Backend (Python/Flask)
        ↓
Database (MySQL)
```

---

## 🚀 Setup Backend

### Option 1: PHP Backend (Termudah)

#### File Structure:
```
SistemPerbandinganHarga/
├── frontend/
│   ├── index.html
│   ├── login.html
│   ├── dashboard.html
│   ├── style.css
│   └── script.js
│
└── backend/
    ├── api/
    │   ├── auth.php          # Login/Logout
    │   ├── produk.php        # CRUD Produk
    │   ├── pasar.php         # CRUD Pasar
    │   ├── harga.php         # CRUD Harga
    │   └── analisis.php      # Analisis Perbandingan
    │
    ├── config/
    │   ├── database.php      # Database Connection
    │   └── functions.php     # Helper Functions
    │
    └── database.sql
```

#### Create `backend/config/database.php`:

```php
<?php
// Database Connection
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'sistem_harga_sembako');

try {
    $conn = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME);
    
    if ($conn->connect_error) {
        throw new Exception('Connection failed: ' . $conn->connect_error);
    }
    
    // Set charset
    $conn->set_charset('utf8mb4');
    
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode([
        'status' => 'error',
        'message' => $e->getMessage()
    ]);
    exit;
}

// CORS Headers
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization');

if ($_SERVER['REQUEST_METHOD'] == 'OPTIONS') {
    exit(0);
}
?>
```

---

### Option 2: Node.js + Express Backend

#### Install Dependencies:
```bash
npm init -y
npm install express mysql2 body-parser cors dotenv
npm install --save-dev nodemon
```

#### Create `backend/server.js`:

```javascript
const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');
require('dotenv').config();

const app = express();

// Middleware
app.use(cors());
app.use(express.json());

// MySQL Connection Pool
const pool = mysql.createPool({
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASS || '',
    database: process.env.DB_NAME || 'sistem_harga_sembako',
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0
});

// Test Connection
pool.getConnection().then(conn => {
    console.log('✅ Connected to MySQL');
    conn.release();
}).catch(err => {
    console.error('❌ MySQL Connection Error:', err);
});

// Routes
app.use('/api/auth', require('./routes/auth'));
app.use('/api/produk', require('./routes/produk'));
app.use('/api/pasar', require('./routes/pasar'));
app.use('/api/harga', require('./routes/harga'));
app.use('/api/analisis', require('./routes/analisis'));

// Error Handling
app.use((err, req, res, next) => {
    console.error(err);
    res.status(500).json({
        status: 'error',
        message: err.message
    });
});

// Start Server
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
    console.log(`🚀 Server running on http://localhost:${PORT}`);
});

module.exports = { pool };
```

#### Create `.env`:
```
DB_HOST=localhost
DB_USER=root
DB_PASS=
DB_NAME=sistem_harga_sembako
PORT=3000
JWT_SECRET=your-secret-key-here
```

---

## 🔌 API Endpoints

### 1️⃣ Authentication Endpoints

#### POST `/api/auth/login`
Login pengguna

**Request:**
```json
{
    "email": "user@example.com",
    "password": "password123"
}
```

**Response Success (200):**
```json
{
    "status": "success",
    "message": "Login berhasil",
    "data": {
        "id": 1,
        "email": "user@example.com",
        "nama_lengkap": "John Doe"
    },
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

**Response Error (401):**
```json
{
    "status": "error",
    "message": "Email atau password salah"
}
```

---

#### POST `/api/auth/logout`
Logout pengguna

**Request:** (no body needed)

**Response (200):**
```json
{
    "status": "success",
    "message": "Logout berhasil"
}
```

---

#### POST `/api/auth/register`
Registrasi pengguna baru

**Request:**
```json
{
    "email": "newuser@example.com",
    "password": "password123",
    "nama_lengkap": "Jane Doe",
    "kota": "Jakarta"
}
```

**Response Success (201):**
```json
{
    "status": "success",
    "message": "Registrasi berhasil",
    "data": {
        "id": 2,
        "email": "newuser@example.com"
    }
}
```

---

### 2️⃣ Produk Endpoints

#### GET `/api/produk`
Dapatkan semua produk

**Query Parameters:**
- `kategori_id` (optional)
- `page` (default: 1)
- `limit` (default: 10)

**Response (200):**
```json
{
    "status": "success",
    "data": [
        {
            "id": 1,
            "nama_produk": "Beras Premium 5kg",
            "id_kategori": 1,
            "nama_kategori": "Beras & Umbi-umbian",
            "satuan_standar": "kg"
        }
    ],
    "total": 14,
    "pages": 2
}
```

---

#### GET `/api/produk/:id`
Dapatkan detail produk

**Response (200):**
```json
{
    "status": "success",
    "data": {
        "id": 1,
        "nama_produk": "Beras Premium 5kg",
        "id_kategori": 1,
        "deskripsi": "Beras padi pilihan berkualitas tinggi",
        "satuan_standar": "kg"
    }
}
```

---

#### POST `/api/produk`
Tambah produk baru (Admin Only)

**Request:**
```json
{
    "id_kategori": 1,
    "nama_produk": "Beras Super Premium 10kg",
    "deskripsi": "Beras premium super pilihan",
    "satuan_standar": "kg"
}
```

**Response (201):**
```json
{
    "status": "success",
    "message": "Produk berhasil ditambahkan",
    "data": {
        "id": 15,
        "nama_produk": "Beras Super Premium 10kg"
    }
}
```

---

### 3️⃣ Pasar Endpoints

#### GET `/api/pasar`
Dapatkan semua pasar

**Response (200):**
```json
{
    "status": "success",
    "data": [
        {
            "id": 1,
            "nama_pasar": "Pasar Induk Kramat Jati",
            "alamat": "Jl. Raya Kramat Jati, Jakarta",
            "kota": "Jakarta",
            "nomor_telepon": "021-87798000",
            "jam_operasional": "05:00 - 20:00",
            "status": "aktif"
        }
    ]
}
```

---

### 4️⃣ Harga Endpoints (Core)

#### GET `/api/harga`
Dapatkan semua data harga

**Query Parameters:**
- `produk_id` (optional)
- `pasar_id` (optional)
- `tanggal` (optional, format: YYYY-MM-DD)
- `user_id` (required - dari session/token)

**Response (200):**
```json
{
    "status": "success",
    "data": [
        {
            "id": 1,
            "nama_produk": "Beras Premium 5kg",
            "nama_pasar": "Pasar Induk Kramat Jati",
            "harga": 75000,
            "satuan": "kg",
            "tanggal_harga": "2024-04-22"
        }
    ],
    "total": 15
}
```

---

#### POST `/api/harga`
Tambah data harga baru

**Request:**
```json
{
    "id_produk": 1,
    "id_pasar": 1,
    "harga": 75000,
    "satuan": "kg",
    "tanggal_harga": "2024-04-22"
}
```

**Response (201):**
```json
{
    "status": "success",
    "message": "Data harga berhasil ditambahkan",
    "data": {
        "id": 16,
        "id_produk": 1,
        "id_pasar": 1,
        "harga": 75000
    }
}
```

---

#### PUT `/api/harga/:id`
Update data harga

**Request:**
```json
{
    "harga": 76000,
    "catatan": "Harga naik karena cuaca"
}
```

**Response (200):**
```json
{
    "status": "success",
    "message": "Data harga berhasil diperbarui"
}
```

---

#### DELETE `/api/harga/:id`
Hapus data harga

**Response (200):**
```json
{
    "status": "success",
    "message": "Data harga berhasil dihapus"
}
```

---

### 5️⃣ Analisis Endpoints

#### GET `/api/analisis/perbandingan/:produk_id`
Dapatkan perbandingan harga produk

**Response (200):**
```json
{
    "status": "success",
    "data": {
        "produk_id": 1,
        "nama_produk": "Beras Premium 5kg",
        "harga_terendah": 72000,
        "pasar_termurah": "Pasar Beringharjo",
        "harga_tertinggi": 78000,
        "pasar_termahal": "Pasar Tradisional Medan",
        "harga_rata_rata": 75250,
        "selisih_harga": 6000,
        "persentase_perbedaan": 8.33,
        "jumlah_pasar": 4,
        "detail": [
            {
                "pasar": "Pasar Induk Kramat Jati",
                "harga": 75000,
                "selisih": 3000
            }
        ]
    }
}
```

---

#### GET `/api/analisis/dashboard`
Dapatkan statistik dashboard

**Response (200):**
```json
{
    "status": "success",
    "data": {
        "total_produk_unik": 2,
        "total_pasar": 3,
        "total_data_harga": 4,
        "rata_rata_harga": 76450,
        "harga_terendah": 14200,
        "harga_tertinggi": 78000,
        "top_produk_variance": [
            {
                "produk": "Beras Premium 5kg",
                "variance": 8.33
            }
        ]
    }
}
```

---

#### GET `/api/analisis/pasar-termurah`
Dapatkan pasar dengan harga termurah

**Response (200):**
```json
{
    "status": "success",
    "data": [
        {
            "produk": "Beras Premium 5kg",
            "pasar": "Pasar Beringharjo",
            "harga": 72000,
            "penghematan": 3250
        }
    ]
}
```

---

## 🔐 Database Connection

### PHP Connection dengan PDO

```php
<?php
class Database {
    private $conn;
    
    public function __construct() {
        $dsn = 'mysql:host=localhost;dbname=sistem_harga_sembako;charset=utf8mb4';
        try {
            $this->conn = new PDO($dsn, 'root', '');
            $this->conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        } catch(PDOException $e) {
            die('Connection Error: ' . $e->getMessage());
        }
    }
    
    public function query($sql) {
        return $this->conn->prepare($sql);
    }
    
    public function execute($stmt, $params = []) {
        return $stmt->execute($params);
    }
}
?>
```

---

## 🔒 Authentication

### JWT Token Implementation (Node.js)

```javascript
const jwt = require('jsonwebtoken');

// Generate Token
function generateToken(user) {
    const token = jwt.sign(
        { id: user.id, email: user.email },
        process.env.JWT_SECRET,
        { expiresIn: '24h' }
    );
    return token;
}

// Verify Token (Middleware)
function verifyToken(req, res, next) {
    const token = req.headers['authorization'];
    
    if (!token) {
        return res.status(401).json({
            status: 'error',
            message: 'Token tidak ditemukan'
        });
    }
    
    try {
        const decoded = jwt.verify(token.replace('Bearer ', ''), process.env.JWT_SECRET);
        req.user = decoded;
        next();
    } catch (err) {
        return res.status(401).json({
            status: 'error',
            message: 'Token tidak valid'
        });
    }
}
```

---

## ⚠️ Error Handling

### Standard Error Response Format

```json
{
    "status": "error",
    "code": "VALIDATION_ERROR",
    "message": "Email harus diisi",
    "errors": {
        "email": ["Email harus diisi", "Format email tidak valid"]
    }
}
```

### Error Codes

| Code | HTTP | Meaning |
|------|------|---------|
| VALIDATION_ERROR | 400 | Input tidak valid |
| UNAUTHORIZED | 401 | Belum login |
| FORBIDDEN | 403 | Tidak punya akses |
| NOT_FOUND | 404 | Data tidak ditemukan |
| CONFLICT | 409 | Data sudah ada |
| SERVER_ERROR | 500 | Error server |

---

## 💻 Code Examples

### Contoh 1: Login dengan Fetch API (Frontend)

```javascript
// script.js
async function handleLogin(email, password) {
    try {
        const response = await fetch('http://localhost:3000/api/auth/login', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({ email, password })
        });
        
        const data = await response.json();
        
        if (data.status === 'success') {
            // Simpan token
            localStorage.setItem('token', data.token);
            localStorage.setItem('user', JSON.stringify(data.data));
            
            // Redirect ke dashboard
            window.location.href = 'dashboard.html';
        } else {
            alert('Login gagal: ' + data.message);
        }
    } catch (error) {
        console.error('Error:', error);
        alert('Terjadi kesalahan');
    }
}
```

---

### Contoh 2: Get Data Harga dengan Auth Token

```javascript
async function getHargaData() {
    const token = localStorage.getItem('token');
    
    try {
        const response = await fetch('http://localhost:3000/api/harga', {
            method: 'GET',
            headers: {
                'Authorization': `Bearer ${token}`,
                'Content-Type': 'application/json'
            }
        });
        
        const data = await response.json();
        
        if (data.status === 'success') {
            console.log('Data harga:', data.data);
            renderDataTable(data.data);
        }
    } catch (error) {
        console.error('Error:', error);
    }
}
```

---

### Contoh 3: Post Data Harga Baru

```javascript
async function tambahDataHarga(produkId, pasarId, harga, satuan) {
    const token = localStorage.getItem('token');
    
    try {
        const response = await fetch('http://localhost:3000/api/harga', {
            method: 'POST',
            headers: {
                'Authorization': `Bearer ${token}`,
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                id_produk: produkId,
                id_pasar: pasarId,
                harga: harga,
                satuan: satuan,
                tanggal_harga: new Date().toISOString().split('T')[0]
            })
        });
        
        const data = await response.json();
        
        if (data.status === 'success') {
            alert('Data berhasil ditambahkan');
            location.reload();
        } else {
            alert('Error: ' + data.message);
        }
    } catch (error) {
        console.error('Error:', error);
    }
}
```

---

### Contoh 4: Get Analisis Perbandingan

```javascript
async function getPerbandingan(produkId) {
    try {
        const response = await fetch(
            `http://localhost:3000/api/analisis/perbandingan/${produkId}`
        );
        
        const data = await response.json();
        
        if (data.status === 'success') {
            displayComparison(data.data);
        }
    } catch (error) {
        console.error('Error:', error);
    }
}

function displayComparison(data) {
    const html = `
        <h3>${data.nama_produk}</h3>
        <p>Termurah: <strong>${data.pasar_termurah}</strong> - Rp ${data.harga_terendah}</p>
        <p>Termahal: <strong>${data.pasar_termahal}</strong> - Rp ${data.harga_tertinggi}</p>
        <p>Rata-rata: Rp ${data.harga_rata_rata}</p>
        <p>Selisih: Rp ${data.selisih_harga} (${data.persentase_perbedaan}%)</p>
    `;
    document.getElementById('analisisContainer').innerHTML = html;
}
```

---

## 📊 Integrasi Frontend & Backend

### Update script.js untuk Gunakan Backend

```javascript
// Ganti localStorage dengan API calls

// Tambah data via API (bukan localStorage)
async function tambahData() {
    const produk = document.getElementById('namaProyek').value;
    const pasar = document.getElementById('namaParasar').value;
    const harga = parseFloat(document.getElementById('harga').value);
    const satuan = document.getElementById('satuan').value;
    
    const token = localStorage.getItem('token');
    
    // Validasi
    if (!produk || !pasar || !harga || !satuan) {
        showAlert('Harap isi semua field!', 'error');
        return;
    }
    
    try {
        const response = await fetch('http://localhost:3000/api/harga', {
            method: 'POST',
            headers: {
                'Authorization': `Bearer ${token}`,
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                id_produk: produk,
                id_pasar: pasar,
                harga: harga,
                satuan: satuan,
                tanggal_harga: new Date().toISOString().split('T')[0]
            })
        });
        
        const data = await response.json();
        
        if (data.status === 'success') {
            clearForm();
            renderData();
            updateStatistics();
            showAlert('Data berhasil ditambahkan!', 'success');
        } else {
            showAlert(data.message, 'error');
        }
    } catch (error) {
        showAlert('Error: ' + error.message, 'error');
    }
}
```

---

## 🔄 Migration dari Frontend Saja ke Backend

### Phase 1: Local Storage (Saat Ini)
```
Hanya Frontend → Data di browser cache
```

### Phase 2: Backend Tanpa Database
```
Frontend → Backend (RAM) → Data di memory saat app running
```

### Phase 3: Backend + MySQL (Production Ready)
```
Frontend → Backend → MySQL → Persistent Data
```

---

**Backend API documentation selesai! Ready untuk diintegrasikan 🚀**
