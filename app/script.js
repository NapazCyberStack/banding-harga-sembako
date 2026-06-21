// ==================== KONFIGURASI ====================
const STORAGE_KEY = 'hargaSembakoData';
let dataHarga = [];
let filteredData = [];

// ==================== INISIALISASI ====================
document.addEventListener('DOMContentLoaded', () => {
    // Jika di dashboard
    if (document.body.classList.contains('dashboard-page')) {
        loadDataFromStorage();
        renderData();
        updateStatistics();
        checkUserLogin();
    }
});

// ==================== LOGIN & LOGOUT ====================
function handleLogin(event) {
    event.preventDefault();
    
    const email = document.getElementById('email').value.trim();
    const password = document.getElementById('password').value.trim();

    // Validasi input
    if (!email || !password) {
        showAlert('Harap isi semua field!', 'error');
        return;
    }

    // Validasi format email
    if (!isValidEmail(email)) {
        showAlert('Format email tidak valid!', 'error');
        return;
    }

    // Simpan session login
    sessionStorage.setItem('userLoggedIn', 'true');
    sessionStorage.setItem('userEmail', email);

    showAlert('Login berhasil!', 'success');
    
    // Redirect ke dashboard setelah 1 detik
    setTimeout(() => {
        window.location.href = 'dashboard.html';
    }, 1000);
}

function handleLogout() {
    if (confirm('Apakah Anda yakin ingin logout?')) {
        sessionStorage.clear();
        window.location.href = 'login.html';
    }
}

function checkUserLogin() {
    const userLoggedIn = sessionStorage.getItem('userLoggedIn');
    if (!userLoggedIn) {
        window.location.href = 'login.html';
    }
}

// ==================== GOOGLE SIGNUP & REGISTRATION ====================
function handleGoogleSignup() {
    // Simulasi Google Sign Up
    // Dalam implementasi real, ini akan memanggil Google OAuth API
    showAlert('Fitur Google Sign Up akan segera tersedia!', 'info');
    
    // Setelah user login dengan Google:
    // sessionStorage.setItem('userLoggedIn', 'true');
    // sessionStorage.setItem('userEmail', 'user@gmail.com');
    // window.location.href = 'dashboard.html';
}

function goToSignup(event) {
    event.preventDefault();
    // Simulasi navigasi ke halaman registrasi
    // Buat halaman signup.html atau arahkan ke form registrasi yang sudah ada
    
    const email = prompt('Masukkan email untuk mendaftar:');
    if (email && isValidEmail(email)) {
        const password = prompt('Masukkan password:');
        if (password && password.length >= 6) {
            const confirmPassword = prompt('Konfirmasi password:');
            if (confirmPassword === password) {
                // Simpan data user baru
                sessionStorage.setItem('userLoggedIn', 'true');
                sessionStorage.setItem('userEmail', email);
                showAlert('Registrasi berhasil! Selamat datang!', 'success');
                
                setTimeout(() => {
                    window.location.href = 'dashboard.html';
                }, 1000);
            } else {
                showAlert('Password tidak sesuai!', 'error');
            }
        } else {
            showAlert('Password minimal 6 karakter!', 'error');
        }
    } else {
        if (email) showAlert('Format email tidak valid!', 'error');
    }
}

// ==================== MANAJEMEN DATA ====================
function tambahData() {
    const produk = document.getElementById('namaProyek').value.trim();
    const pasar = document.getElementById('namaParasar').value.trim();
    const harga = parseFloat(document.getElementById('harga').value);
    const satuan = document.getElementById('satuan').value.trim();

    // Validasi
    if (!produk || !pasar || !harga || !satuan) {
        showAlert('Harap isi semua field!', 'error');
        return;
    }

    if (harga < 0) {
        showAlert('Harga tidak boleh negatif!', 'error');
        return;
    }

    // Tambah data
    const dataItem = {
        id: Date.now(),
        produk,
        pasar,
        harga,
        satuan,
        tanggal: new Date().toLocaleDateString('id-ID')
    };

    dataHarga.push(dataItem);
    saveDataToStorage();
    clearForm();
    renderData();
    updateStatistics();
    showAlert('Data berhasil ditambahkan!', 'success');
}

function deleteData(id) {
    if (confirm('Apakah Anda yakin ingin menghapus data ini?')) {
        dataHarga = dataHarga.filter(item => item.id !== id);
        saveDataToStorage();
        renderData();
        updateStatistics();
        showAlert('Data berhasil dihapus!', 'success');
    }
}

function hapusSemua() {
    if (confirm('Apakah Anda yakin ingin menghapus SEMUA data? Tindakan ini tidak dapat dibatalkan!')) {
        dataHarga = [];
        saveDataToStorage();
        renderData();
        updateStatistics();
        showAlert('Semua data berhasil dihapus!', 'success');
    }
}

// ==================== PENCARIAN & FILTER ====================
function filterData() {
    const cariText = document.getElementById('cariProduk').value.trim().toLowerCase();

    if (!cariText) {
        filteredData = [...dataHarga];
    } else {
        filteredData = dataHarga.filter(item =>
            item.produk.toLowerCase().includes(cariText) ||
            item.pasar.toLowerCase().includes(cariText)
        );
    }

    renderData();
}

function resetFilter() {
    document.getElementById('cariProduk').value = '';
    filteredData = [...dataHarga];
    renderData();
}

// ==================== RENDER DATA ====================
function renderData() {
    const container = document.getElementById('dataContainer');
    const displayData = filteredData.length > 0 ? filteredData : dataHarga;

    if (displayData.length === 0) {
        container.innerHTML = '<p class="empty-state">Belum ada data. Silakan tambahkan data harga terlebih dahulu.</p>';
        return;
    }

    let html = `
        <div class="table-responsive">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Produk</th>
                        <th>Pasar/Toko</th>
                        <th>Harga (Rp)</th>
                        <th>Satuan</th>
                        <th>Tanggal</th>
                        <th>Aksi</th>
                    </tr>
                </thead>
                <tbody>
    `;

    displayData.forEach((item, index) => {
        html += `
            <tr>
                <td>${index + 1}</td>
                <td>${escapeHtml(item.produk)}</td>
                <td>${escapeHtml(item.pasar)}</td>
                <td>${formatCurrency(item.harga)}</td>
                <td>${escapeHtml(item.satuan)}</td>
                <td>${item.tanggal}</td>
                <td>
                    <button class="btn btn-sm btn-danger" onclick="deleteData(${item.id})">Hapus</button>
                </td>
            </tr>
        `;
    });

    html += `
                </tbody>
            </table>
        </div>
    `;

    container.innerHTML = html;
}

// ==================== ANALISIS & PERBANDINGAN ====================
function updateStatistics() {
    // Total produk unik
    const produkUnik = new Set(dataHarga.map(item => item.produk)).size;
    document.getElementById('totalProduk').textContent = produkUnik;

    // Total pasar
    const pasarUnik = new Set(dataHarga.map(item => item.pasar)).size;
    document.getElementById('totalParasar').textContent = pasarUnik;

    // Total data
    document.getElementById('totalData').textContent = dataHarga.length;

    // Rata-rata harga
    if (dataHarga.length > 0) {
        const totalHarga = dataHarga.reduce((sum, item) => sum + item.harga, 0);
        const rataHarga = totalHarga / dataHarga.length;
        document.getElementById('rataHarga').textContent = formatCurrency(rataHarga);
    } else {
        document.getElementById('rataHarga').textContent = 'Rp 0';
    }

    // Update analisis perbandingan
    updateAnalisis();
}

function updateAnalisis() {
    const container = document.getElementById('analisisContainer');

    if (dataHarga.length < 2) {
        container.innerHTML = '<p class="empty-state">Tambahkan minimal 2 data untuk melihat perbandingan.</p>';
        return;
    }

    // Kelompokkan data per produk
    const dataPerProduk = {};
    dataHarga.forEach(item => {
        if (!dataPerProduk[item.produk]) {
            dataPerProduk[item.produk] = [];
        }
        dataPerProduk[item.produk].push(item);
    });

    let html = '<div class="analisis-grid">';

    Object.entries(dataPerProduk).forEach(([produk, items]) => {
        if (items.length < 2) return;

        const harga = items.map(item => item.harga);
        const minHarga = Math.min(...harga);
        const maxHarga = Math.max(...harga);
        const rataHarga = harga.reduce((a, b) => a + b, 0) / harga.length;
        const selisih = maxHarga - minHarga;

        const itemTermurah = items.find(item => item.harga === minHarga);
        const itemTermahal = items.find(item => item.harga === maxHarga);

        html += `
            <div class="analisis-card">
                <h3>${escapeHtml(produk)}</h3>
                <div class="analisis-content">
                    <div class="analisis-item">
                        <span class="label">Termurah:</span>
                        <span class="value">${formatCurrency(minHarga)}</span>
                        <span class="detail">(${escapeHtml(itemTermurah.pasar)})</span>
                    </div>
                    <div class="analisis-item">
                        <span class="label">Termahal:</span>
                        <span class="value">${formatCurrency(maxHarga)}</span>
                        <span class="detail">(${escapeHtml(itemTermahal.pasar)})</span>
                    </div>
                    <div class="analisis-item">
                        <span class="label">Rata-rata:</span>
                        <span class="value">${formatCurrency(rataHarga)}</span>
                    </div>
                    <div class="analisis-item">
                        <span class="label">Selisih:</span>
                        <span class="value highlight">${formatCurrency(selisih)}</span>
                        <span class="percentage">(${((selisih / minHarga) * 100).toFixed(1)}%)</span>
                    </div>
                </div>
            </div>
        `;
    });

    html += '</div>';
    container.innerHTML = html;
}

// ==================== EXPORT DATA ====================
function exportData() {
    if (dataHarga.length === 0) {
        showAlert('Tidak ada data untuk di-export!', 'error');
        return;
    }

    // Buat CSV
    let csv = 'No,Produk,Pasar/Toko,Harga (Rp),Satuan,Tanggal\n';
    
    dataHarga.forEach((item, index) => {
        csv += `${index + 1},"${item.produk}","${item.pasar}",${item.harga},"${item.satuan}","${item.tanggal}"\n`;
    });

    // Download
    const blob = new Blob([csv], { type: 'text/csv' });
    const url = window.URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = `harga-sembako-${new Date().toISOString().split('T')[0]}.csv`;
    document.body.appendChild(a);
    a.click();
    window.URL.revokeObjectURL(url);
    document.body.removeChild(a);

    showAlert('Data berhasil di-export!', 'success');
}

// ==================== LOCAL STORAGE ====================
function saveDataToStorage() {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(dataHarga));
}

function loadDataFromStorage() {
    const stored = localStorage.getItem(STORAGE_KEY);
    if (stored) {
        dataHarga = JSON.parse(stored);
        filteredData = [...dataHarga];
    }
}

// ==================== UTILITY FUNCTIONS ====================
function clearForm() {
    document.getElementById('namaProyek').value = '';
    document.getElementById('namaParasar').value = '';
    document.getElementById('harga').value = '';
    document.getElementById('satuan').value = '';
    document.getElementById('namaProyek').focus();
}

function formatCurrency(amount) {
    return new Intl.NumberFormat('id-ID', {
        style: 'currency',
        currency: 'IDR',
        minimumFractionDigits: 0,
        maximumFractionDigits: 0
    }).format(amount);
}

function isValidEmail(email) {
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return emailRegex.test(email);
}

function escapeHtml(text) {
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}

function showAlert(message, type = 'info') {
    // Cek apakah sudah ada container alert
    let alertContainer = document.getElementById('alertContainer');
    
    if (!alertContainer) {
        alertContainer = document.createElement('div');
        alertContainer.id = 'alertContainer';
        alertContainer.className = 'alert-container';
        document.body.appendChild(alertContainer);
    }

    const alertElement = document.createElement('div');
    alertElement.className = `alert alert-${type}`;
    alertElement.textContent = message;

    alertContainer.appendChild(alertElement);

    // Auto remove setelah 3 detik
    setTimeout(() => {
        alertElement.remove();
    }, 3000);
}