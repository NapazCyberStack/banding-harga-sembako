<?php
/**
 * File Koneksi Database
 * Sistem Perbandingan Harga Sembako
 * 
 * File ini menangani koneksi ke database MySQL
 */

// Konfigurasi Database
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASSWORD', '');
define('DB_NAME', 'sistem_harga_sembako');
define('DB_CHARSET', 'utf8mb4');

// Error Reporting (untuk development)
error_reporting(E_ALL);
ini_set('display_errors', 1);

// Set timezone
date_default_timezone_set('Asia/Jakarta');

try {
    // Buat koneksi ke database menggunakan MySQLi
    $conn = new mysqli(DB_HOST, DB_USER, DB_PASSWORD, DB_NAME);
    
    // Cek koneksi
    if ($conn->connect_error) {
        throw new Exception("Koneksi gagal: " . $conn->connect_error);
    }
    
    // Set charset ke UTF-8
    $conn->set_charset(DB_CHARSET);
    
    // Aktifkan error exception untuk prepared statements
    $conn->report_mode = MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT;
    
} catch (Exception $e) {
    // Log error
    error_log($e->getMessage());
    
    // Return error response (untuk API)
    if (isset($_SERVER['REQUEST_METHOD']) && $_SERVER['REQUEST_METHOD'] !== 'GET') {
        header('Content-Type: application/json');
        http_response_code(500);
        echo json_encode([
            'status' => 'error',
            'message' => 'Database connection failed'
        ]);
    } else {
        // Tampilkan error untuk non-API requests
        echo "Error: " . $e->getMessage();
    }
    exit;
}

/**
 * Helper Functions
 */

/**
 * Escape string untuk keamanan
 */
function escape_string($string) {
    global $conn;
    return $conn->real_escape_string($string);
}

/**
 * Sanitize input
 */
function sanitize_input($input) {
    return htmlspecialchars(trim($input), ENT_QUOTES, 'UTF-8');
}

/**
 * Execute prepared statement
 */
function execute_query($query, $params = [], $types = '') {
    global $conn;
    
    try {
        $stmt = $conn->prepare($query);
        
        if ($stmt === false) {
            throw new Exception("Prepare failed: " . $conn->error);
        }
        
        // Bind parameters jika ada
        if (!empty($params)) {
            if (empty($types)) {
                // Auto-detect types
                $types = '';
                foreach ($params as $param) {
                    if (is_int($param)) {
                        $types .= 'i';
                    } elseif (is_float($param)) {
                        $types .= 'd';
                    } else {
                        $types .= 's';
                    }
                }
            }
            
            $stmt->bind_param($types, ...$params);
        }
        
        // Execute query
        if (!$stmt->execute()) {
            throw new Exception("Execute failed: " . $stmt->error);
        }
        
        return $stmt;
        
    } catch (Exception $e) {
        error_log($e->getMessage());
        return false;
    }
}

/**
 * Fetch hasil query sebagai array
 */
function fetch_all($query, $params = [], $types = '') {
    $stmt = execute_query($query, $params, $types);
    
    if ($stmt === false) {
        return [];
    }
    
    $result = $stmt->get_result();
    $data = $result->fetch_all(MYSQLI_ASSOC);
    $stmt->close();
    
    return $data;
}

/**
 * Fetch satu row
 */
function fetch_row($query, $params = [], $types = '') {
    $stmt = execute_query($query, $params, $types);
    
    if ($stmt === false) {
        return null;
    }
    
    $result = $stmt->get_result();
    $data = $result->fetch_assoc();
    $stmt->close();
    
    return $data;
}

/**
 * Get last inserted ID
 */
function get_last_id() {
    global $conn;
    return $conn->insert_id;
}

/**
 * Get affected rows
 */
function get_affected_rows() {
    global $conn;
    return $conn->affected_rows;
}

/**
 * Mulai transaction
 */
function begin_transaction() {
    global $conn;
    return $conn->begin_transaction();
}

/**
 * Commit transaction
 */
function commit_transaction() {
    global $conn;
    return $conn->commit();
}

/**
 * Rollback transaction
 */
function rollback_transaction() {
    global $conn;
    return $conn->rollback();
}

/**
 * Tutup koneksi database
 */
function close_connection() {
    global $conn;
    if (isset($conn)) {
        $conn->close();
    }
}

// Register shutdown function untuk menutup koneksi
register_shutdown_function('close_connection');

?>
