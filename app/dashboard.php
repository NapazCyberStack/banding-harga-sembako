<?php
/**
 * Dashboard Backend
 * Sistem Perbandingan Harga Sembako
 * 
 * File ini menangani API requests untuk dashboard
 */

session_start();
header('Content-Type: application/json');

require_once 'koneksi.php';

// Cek user login
if (!isset($_SESSION['user_id'])) {
    http_response_code(401);
    echo json_encode([
        'status' => 'error',
        'message' => 'Unauthorized. Please login first.'
    ]);
    exit;
}

$user_id = $_SESSION['user_id'];
$action = $_GET['action'] ?? '';

// Route handler berdasarkan action
switch ($action) {
    case 'get_data':
        get_data();
        break;
    
    case 'add_price':
        add_price();
        break;
    
    case 'search_produk':
        search_produk();
        break;
    
    case 'get_categories':
        get_categories();
        break;
    
    case 'get_pasar':
        get_pasar();
        break;
    
    case 'get_produk_by_category':
        get_produk_by_category();
        break;
    
    case 'get_price_comparison':
        get_price_comparison();
        break;
    
    case 'delete_price':
        delete_price();
        break;
    
    case 'update_price':
        update_price();
        break;
    
    case 'get_dashboard_stats':
        get_dashboard_stats();
        break;
    
    default:
        http_response_code(400);
        echo json_encode([
            'status' => 'error',
            'message' => 'Invalid action'
        ]);
        break;
}

/**
 * Dapatkan semua data harga
 */
function get_data() {
    global $conn, $user_id;
    
    try {
        $limit = isset($_GET['limit']) ? (int)$_GET['limit'] : 50;
        $offset = isset($_GET['offset']) ? (int)$_GET['offset'] : 0;
        
        // Query untuk mengambil data harga terkini
        $query = "
            SELECT 
                h.id,
                h.id_produk,
                h.id_pasar,
                h.id_user,
                p.nama_produk,
                k.nama_kategori,
                m.nama_pasar,
                m.kota,
                h.harga,
                h.satuan,
                h.catatan,
                h.tanggal_harga,
                h.created_at
            FROM harga h
            JOIN produk p ON h.id_produk = p.id
            JOIN kategori_produk k ON p.id_kategori = k.id
            JOIN pasar m ON h.id_pasar = m.id
            WHERE h.id_user = ?
            ORDER BY h.tanggal_harga DESC, h.created_at DESC
            LIMIT ? OFFSET ?
        ";
        
        $stmt = $conn->prepare($query);
        $stmt->bind_param('iii', $user_id, $limit, $offset);
        $stmt->execute();
        $result = $stmt->get_result();
        $data = $result->fetch_all(MYSQLI_ASSOC);
        $stmt->close();
        
        // Format data
        $formattedData = array_map(function($row) {
            $row['harga'] = (float)$row['harga'];
            return $row;
        }, $data);
        
        echo json_encode([
            'status' => 'success',
            'data' => $formattedData,
            'count' => count($formattedData)
        ]);
        
    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode([
            'status' => 'error',
            'message' => $e->getMessage()
        ]);
    }
}

/**
 * Tambah data harga baru
 */
function add_price() {
    global $conn, $user_id;
    
    try {
        // Validasi input
        $nama_produk = $_POST['nama_produk'] ?? '';
        $nama_pasar = $_POST['nama_pasar'] ?? '';
        $harga = $_POST['harga'] ?? '';
        $satuan = $_POST['satuan'] ?? '';
        $catatan = $_POST['catatan'] ?? '';
        $tanggal_harga = $_POST['tanggal_harga'] ?? date('Y-m-d');
        
        // Validasi basic
        if (empty($nama_produk) || empty($nama_pasar) || empty($harga)) {
            throw new Exception('Nama produk, pasar, dan harga wajib diisi');
        }
        
        $harga = (float)$harga;
        if ($harga < 0) {
            throw new Exception('Harga tidak boleh negatif');
        }
        
        // Begin transaction
        $conn->begin_transaction();
        
        // Cek atau buat kategori produk (default: "Umum")
        $kategori_query = "SELECT id FROM kategori_produk WHERE nama_kategori = 'Umum' LIMIT 1";
        $kategori_result = $conn->query($kategori_query);
        
        if ($kategori_result->num_rows > 0) {
            $kategori = $kategori_result->fetch_assoc();
            $id_kategori = $kategori['id'];
        } else {
            // Buat kategori baru jika belum ada
            $insert_kategori = "INSERT INTO kategori_produk (nama_kategori, deskripsi) VALUES ('Umum', 'Kategori default')";
            if (!$conn->query($insert_kategori)) {
                throw new Exception("Error creating category: " . $conn->error);
            }
            $id_kategori = $conn->insert_id;
        }
        
        // Cek atau buat produk
        $produk_query = "SELECT id FROM produk WHERE nama_produk = ? AND id_kategori = ? LIMIT 1";
        $stmt = $conn->prepare($produk_query);
        $stmt->bind_param('si', $nama_produk, $id_kategori);
        $stmt->execute();
        $produk_result = $stmt->get_result();
        
        if ($produk_result->num_rows > 0) {
            $produk = $produk_result->fetch_assoc();
            $id_produk = $produk['id'];
        } else {
            // Buat produk baru
            $insert_produk = "INSERT INTO produk (id_kategori, nama_produk, satuan_standar) VALUES (?, ?, ?)";
            $stmt2 = $conn->prepare($insert_produk);
            $stmt2->bind_param('iss', $id_kategori, $nama_produk, $satuan);
            if (!$stmt2->execute()) {
                throw new Exception("Error creating product: " . $stmt2->error);
            }
            $id_produk = $conn->insert_id;
            $stmt2->close();
        }
        $stmt->close();
        
        // Cek atau buat pasar
        $pasar_query = "SELECT id FROM pasar WHERE nama_pasar = ? LIMIT 1";
        $stmt = $conn->prepare($pasar_query);
        $stmt->bind_param('s', $nama_pasar);
        $stmt->execute();
        $pasar_result = $stmt->get_result();
        
        if ($pasar_result->num_rows > 0) {
            $pasar = $pasar_result->fetch_assoc();
            $id_pasar = $pasar['id'];
        } else {
            // Buat pasar baru
            $insert_pasar = "INSERT INTO pasar (nama_pasar, alamat, kota) VALUES (?, 'Belum diisi', 'Belum diisi')";
            $stmt2 = $conn->prepare($insert_pasar);
            $stmt2->bind_param('s', $nama_pasar);
            if (!$stmt2->execute()) {
                throw new Exception("Error creating market: " . $stmt2->error);
            }
            $id_pasar = $conn->insert_id;
            $stmt2->close();
        }
        $stmt->close();
        
        // Insert data harga
        $insert_harga = "
            INSERT INTO harga (id_user, id_produk, id_pasar, harga, satuan, catatan, tanggal_harga)
            VALUES (?, ?, ?, ?, ?, ?, ?)
        ";
        $stmt = $conn->prepare($insert_harga);
        $stmt->bind_param('iiidss', $user_id, $id_produk, $id_pasar, $harga, $satuan, $catatan);
        
        if (!$stmt->execute()) {
            throw new Exception("Error inserting price: " . $stmt->error);
        }
        
        // Commit transaction
        $conn->commit();
        
        echo json_encode([
            'status' => 'success',
            'message' => 'Data harga berhasil ditambahkan',
            'id' => $conn->insert_id
        ]);
        
    } catch (Exception $e) {
        $conn->rollback();
        http_response_code(400);
        echo json_encode([
            'status' => 'error',
            'message' => $e->getMessage()
        ]);
    }
}

/**
 * Cari produk
 */
function search_produk() {
    global $conn, $user_id;
    
    try {
        $keyword = $_GET['keyword'] ?? '';
        
        if (empty($keyword)) {
            echo json_encode([
                'status' => 'error',
                'message' => 'Keyword wajib diisi'
            ]);
            return;
        }
        
        $keyword = '%' . $conn->real_escape_string($keyword) . '%';
        
        $query = "
            SELECT 
                h.id,
                p.nama_produk,
                k.nama_kategori,
                m.nama_pasar,
                m.kota,
                h.harga,
                h.satuan,
                h.tanggal_harga
            FROM harga h
            JOIN produk p ON h.id_produk = p.id
            JOIN kategori_produk k ON p.id_kategori = k.id
            JOIN pasar m ON h.id_pasar = m.id
            WHERE h.id_user = ? AND (p.nama_produk LIKE ? OR m.nama_pasar LIKE ?)
            ORDER BY h.tanggal_harga DESC
            LIMIT 50
        ";
        
        $stmt = $conn->prepare($query);
        $stmt->bind_param('sss', $user_id, $keyword, $keyword);
        $stmt->execute();
        $result = $stmt->get_result();
        $data = $result->fetch_all(MYSQLI_ASSOC);
        $stmt->close();
        
        echo json_encode([
            'status' => 'success',
            'data' => $data,
            'count' => count($data)
        ]);
        
    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode([
            'status' => 'error',
            'message' => $e->getMessage()
        ]);
    }
}

/**
 * Dapatkan daftar kategori produk
 */
function get_categories() {
    global $conn;
    
    try {
        $query = "SELECT id, nama_kategori FROM kategori_produk ORDER BY nama_kategori";
        $result = $conn->query($query);
        $categories = $result->fetch_all(MYSQLI_ASSOC);
        
        echo json_encode([
            'status' => 'success',
            'data' => $categories
        ]);
        
    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode([
            'status' => 'error',
            'message' => $e->getMessage()
        ]);
    }
}

/**
 * Dapatkan daftar pasar
 */
function get_pasar() {
    global $conn;
    
    try {
        $query = "SELECT id, nama_pasar, kota FROM pasar WHERE status = 'aktif' ORDER BY nama_pasar";
        $result = $conn->query($query);
        $pasar = $result->fetch_all(MYSQLI_ASSOC);
        
        echo json_encode([
            'status' => 'success',
            'data' => $pasar
        ]);
        
    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode([
            'status' => 'error',
            'message' => $e->getMessage()
        ]);
    }
}

/**
 * Dapatkan produk berdasarkan kategori
 */
function get_produk_by_category() {
    global $conn;
    
    try {
        $id_kategori = $_GET['id_kategori'] ?? '';
        
        if (empty($id_kategori)) {
            throw new Exception('ID kategori wajib diisi');
        }
        
        $id_kategori = (int)$id_kategori;
        
        $query = "SELECT id, nama_produk FROM produk WHERE id_kategori = ? ORDER BY nama_produk";
        $stmt = $conn->prepare($query);
        $stmt->bind_param('i', $id_kategori);
        $stmt->execute();
        $result = $stmt->get_result();
        $produk = $result->fetch_all(MYSQLI_ASSOC);
        $stmt->close();
        
        echo json_encode([
            'status' => 'success',
            'data' => $produk
        ]);
        
    } catch (Exception $e) {
        http_response_code(400);
        echo json_encode([
            'status' => 'error',
            'message' => $e->getMessage()
        ]);
    }
}

/**
 * Dapatkan perbandingan harga
 */
function get_price_comparison() {
    global $conn, $user_id;
    
    try {
        $id_produk = $_GET['id_produk'] ?? '';
        
        if (empty($id_produk)) {
            throw new Exception('ID produk wajib diisi');
        }
        
        $id_produk = (int)$id_produk;
        
        $query = "
            SELECT 
                h.id,
                m.nama_pasar,
                m.kota,
                h.harga,
                h.satuan,
                h.tanggal_harga,
                h.catatan
            FROM harga h
            JOIN pasar m ON h.id_pasar = m.id
            WHERE h.id_user = ? AND h.id_produk = ?
            ORDER BY h.harga ASC, h.tanggal_harga DESC
        ";
        
        $stmt = $conn->prepare($query);
        $stmt->bind_param('ii', $user_id, $id_produk);
        $stmt->execute();
        $result = $stmt->get_result();
        $data = $result->fetch_all(MYSQLI_ASSOC);
        $stmt->close();
        
        // Format data
        $formattedData = array_map(function($row) {
            $row['harga'] = (float)$row['harga'];
            return $row;
        }, $data);
        
        echo json_encode([
            'status' => 'success',
            'data' => $formattedData
        ]);
        
    } catch (Exception $e) {
        http_response_code(400);
        echo json_encode([
            'status' => 'error',
            'message' => $e->getMessage()
        ]);
    }
}

/**
 * Hapus data harga
 */
function delete_price() {
    global $conn, $user_id;
    
    try {
        $id = $_POST['id'] ?? '';
        
        if (empty($id)) {
            throw new Exception('ID wajib diisi');
        }
        
        $id = (int)$id;
        
        // Cek kepemilikan data
        $check_query = "SELECT id FROM harga WHERE id = ? AND id_user = ?";
        $stmt = $conn->prepare($check_query);
        $stmt->bind_param('ii', $id, $user_id);
        $stmt->execute();
        $result = $stmt->get_result();
        
        if ($result->num_rows === 0) {
            throw new Exception('Data tidak ditemukan atau Anda tidak memiliki akses');
        }
        $stmt->close();
        
        // Hapus data
        $delete_query = "DELETE FROM harga WHERE id = ? AND id_user = ?";
        $stmt = $conn->prepare($delete_query);
        $stmt->bind_param('ii', $id, $user_id);
        
        if (!$stmt->execute()) {
            throw new Exception("Error deleting data: " . $stmt->error);
        }
        
        echo json_encode([
            'status' => 'success',
            'message' => 'Data berhasil dihapus'
        ]);
        
    } catch (Exception $e) {
        http_response_code(400);
        echo json_encode([
            'status' => 'error',
            'message' => $e->getMessage()
        ]);
    }
}

/**
 * Update data harga
 */
function update_price() {
    global $conn, $user_id;
    
    try {
        $id = $_POST['id'] ?? '';
        $harga = $_POST['harga'] ?? '';
        $satuan = $_POST['satuan'] ?? '';
        $catatan = $_POST['catatan'] ?? '';
        
        if (empty($id) || empty($harga)) {
            throw new Exception('ID dan harga wajib diisi');
        }
        
        $id = (int)$id;
        $harga = (float)$harga;
        
        // Cek kepemilikan data
        $check_query = "SELECT id FROM harga WHERE id = ? AND id_user = ?";
        $stmt = $conn->prepare($check_query);
        $stmt->bind_param('ii', $id, $user_id);
        $stmt->execute();
        $result = $stmt->get_result();
        
        if ($result->num_rows === 0) {
            throw new Exception('Data tidak ditemukan atau Anda tidak memiliki akses');
        }
        $stmt->close();
        
        // Update data
        $update_query = "UPDATE harga SET harga = ?, satuan = ?, catatan = ? WHERE id = ? AND id_user = ?";
        $stmt = $conn->prepare($update_query);
        $stmt->bind_param('dssii', $harga, $satuan, $catatan, $id, $user_id);
        
        if (!$stmt->execute()) {
            throw new Exception("Error updating data: " . $stmt->error);
        }
        
        echo json_encode([
            'status' => 'success',
            'message' => 'Data berhasil diperbarui'
        ]);
        
    } catch (Exception $e) {
        http_response_code(400);
        echo json_encode([
            'status' => 'error',
            'message' => $e->getMessage()
        ]);
    }
}

/**
 * Dapatkan statistik dashboard
 */
function get_dashboard_stats() {
    global $conn, $user_id;
    
    try {
        // Total data harga
        $total_query = "SELECT COUNT(*) as total FROM harga WHERE id_user = ?";
        $stmt = $conn->prepare($total_query);
        $stmt->bind_param('i', $user_id);
        $stmt->execute();
        $total_result = $stmt->get_result()->fetch_assoc();
        $total_harga = $total_result['total'];
        $stmt->close();
        
        // Total produk unik
        $produk_query = "SELECT COUNT(DISTINCT id_produk) as total FROM harga WHERE id_user = ?";
        $stmt = $conn->prepare($produk_query);
        $stmt->bind_param('i', $user_id);
        $stmt->execute();
        $produk_result = $stmt->get_result()->fetch_assoc();
        $total_produk = $produk_result['total'];
        $stmt->close();
        
        // Total pasar unik
        $pasar_query = "SELECT COUNT(DISTINCT id_pasar) as total FROM harga WHERE id_user = ?";
        $stmt = $conn->prepare($pasar_query);
        $stmt->bind_param('i', $user_id);
        $stmt->execute();
        $pasar_result = $stmt->get_result()->fetch_assoc();
        $total_pasar = $pasar_result['total'];
        $stmt->close();
        
        // Harga rata-rata
        $avg_query = "SELECT AVG(harga) as rata_rata FROM harga WHERE id_user = ?";
        $stmt = $conn->prepare($avg_query);
        $stmt->bind_param('i', $user_id);
        $stmt->execute();
        $avg_result = $stmt->get_result()->fetch_assoc();
        $harga_rata_rata = (float)($avg_result['rata_rata'] ?? 0);
        $stmt->close();
        
        echo json_encode([
            'status' => 'success',
            'data' => [
                'total_harga' => (int)$total_harga,
                'total_produk' => (int)$total_produk,
                'total_pasar' => (int)$total_pasar,
                'harga_rata_rata' => $harga_rata_rata
            ]
        ]);
        
    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode([
            'status' => 'error',
            'message' => $e->getMessage()
        ]);
    }
}

?>
