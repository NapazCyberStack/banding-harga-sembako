-- =====================================================
-- DATABASE: Sistem Perbandingan Harga Sembako
-- =====================================================

-- Hapus database lama jika ada
DROP DATABASE IF EXISTS `sistem_harga_sembako`;

-- Buat database baru
CREATE DATABASE `sistem_harga_sembako` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Gunakan database
USE `sistem_harga_sembako`;

-- =====================================================
-- TABEL: users (Data Pengguna)
-- =====================================================
CREATE TABLE `users` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `email` VARCHAR(100) UNIQUE NOT NULL,
    `password` VARCHAR(255) NOT NULL,
    `nama_lengkap` VARCHAR(100),
    `nomor_telepon` VARCHAR(15),
    `alamat` TEXT,
    `kota` VARCHAR(50),
    `status` ENUM('aktif', 'nonaktif') DEFAULT 'aktif',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    KEY `idx_email` (`email`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- TABEL: kategori_produk (Kategori Sembako)
-- =====================================================
CREATE TABLE `kategori_produk` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `nama_kategori` VARCHAR(100) NOT NULL UNIQUE,
    `deskripsi` TEXT,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    KEY `idx_nama` (`nama_kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- TABEL: produk (Produk Sembako)
-- =====================================================
CREATE TABLE `produk` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `id_kategori` INT NOT NULL,
    `nama_produk` VARCHAR(150) NOT NULL,
    `deskripsi` TEXT,
    `satuan_standar` VARCHAR(20),
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (`id_kategori`) REFERENCES `kategori_produk`(`id`) ON DELETE CASCADE,
    KEY `idx_nama` (`nama_produk`),
    KEY `idx_kategori` (`id_kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- TABEL: pasar (Pasar/Toko)
-- =====================================================
CREATE TABLE `pasar` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `nama_pasar` VARCHAR(150) NOT NULL UNIQUE,
    `alamat` TEXT NOT NULL,
    `kota` VARCHAR(50),
    `provinsi` VARCHAR(50),
    `latitude` DECIMAL(10, 8),
    `longitude` DECIMAL(11, 8),
    `nomor_telepon` VARCHAR(15),
    `jam_operasional` VARCHAR(100),
    `status` ENUM('aktif', 'nonaktif') DEFAULT 'aktif',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    KEY `idx_nama` (`nama_pasar`),
    KEY `idx_kota` (`kota`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- TABEL: harga (Data Harga Produk)
-- =====================================================
CREATE TABLE `harga` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `id_user` INT NOT NULL,
    `id_produk` INT NOT NULL,
    `id_pasar` INT NOT NULL,
    `harga` DECIMAL(12, 2) NOT NULL,
    `satuan` VARCHAR(20),
    `catatan` TEXT,
    `tanggal_harga` DATE NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (`id_user`) REFERENCES `users`(`id`) ON DELETE CASCADE,
    FOREIGN KEY (`id_produk`) REFERENCES `produk`(`id`) ON DELETE CASCADE,
    FOREIGN KEY (`id_pasar`) REFERENCES `pasar`(`id`) ON DELETE CASCADE,
    KEY `idx_user` (`id_user`),
    KEY `idx_produk` (`id_produk`),
    KEY `idx_pasar` (`id_pasar`),
    KEY `idx_tanggal` (`tanggal_harga`),
    UNIQUE KEY `uq_harga_data` (`id_user`, `id_produk`, `id_pasar`, `tanggal_harga`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- TABEL: perbandingan_harga (View Perbandingan)
-- =====================================================
CREATE TABLE `perbandingan_harga` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `id_user` INT NOT NULL,
    `id_produk` INT NOT NULL,
    `harga_minimum` DECIMAL(12, 2),
    `harga_maksimum` DECIMAL(12, 2),
    `harga_rata_rata` DECIMAL(12, 2),
    `total_pasar` INT,
    `tanggal_update` DATE,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (`id_user`) REFERENCES `users`(`id`) ON DELETE CASCADE,
    FOREIGN KEY (`id_produk`) REFERENCES `produk`(`id`) ON DELETE CASCADE,
    KEY `idx_user` (`id_user`),
    KEY `idx_produk` (`id_produk`),
    KEY `idx_tanggal` (`tanggal_update`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- TABEL: riwayat_perubahan (Audit Trail)
-- =====================================================
CREATE TABLE `riwayat_perubahan` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `id_user` INT,
    `tabel_target` VARCHAR(50),
    `id_record` INT,
    `aksi` ENUM('INSERT', 'UPDATE', 'DELETE') NOT NULL,
    `data_lama` JSON,
    `data_baru` JSON,
    `keterangan` TEXT,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (`id_user`) REFERENCES `users`(`id`) ON DELETE SET NULL,
    KEY `idx_user` (`id_user`),
    KEY `idx_tabel` (`tabel_target`),
    KEY `idx_aksi` (`aksi`),
    KEY `idx_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- TABEL: notifikasi (Notifikasi Pengguna)
-- =====================================================
CREATE TABLE `notifikasi` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `id_user` INT NOT NULL,
    `judul` VARCHAR(255),
    `pesan` TEXT,
    `tipe` ENUM('info', 'warning', 'error', 'success') DEFAULT 'info',
    `dibaca` BOOLEAN DEFAULT FALSE,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (`id_user`) REFERENCES `users`(`id`) ON DELETE CASCADE,
    KEY `idx_user` (`id_user`),
    KEY `idx_dibaca` (`dibaca`),
    KEY `idx_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- TABEL: laporan (Laporan Analisis)
-- =====================================================
CREATE TABLE `laporan` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `id_user` INT NOT NULL,
    `judul_laporan` VARCHAR(255) NOT NULL,
    `deskripsi` TEXT,
    `tipe_laporan` ENUM('harian', 'mingguan', 'bulanan', 'custom') DEFAULT 'custom',
    `tanggal_mulai` DATE,
    `tanggal_akhir` DATE,
    `file_path` VARCHAR(255),
    `status` ENUM('draft', 'selesai', 'dikirim') DEFAULT 'draft',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (`id_user`) REFERENCES `users`(`id`) ON DELETE CASCADE,
    KEY `idx_user` (`id_user`),
    KEY `idx_tanggal` (`created_at`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- VIEW: v_harga_terkini (View Harga Terkini)
-- =====================================================
CREATE VIEW `v_harga_terkini` AS
SELECT
    h.id,
    h.id_user,
    p.nama_produk,
    k.nama_kategori,
    m.nama_pasar,
    m.kota,
    h.harga,
    h.satuan,
    h.tanggal_harga,
    h.created_at
FROM `harga` h
JOIN `produk` p ON h.id_produk = p.id
JOIN `kategori_produk` k ON p.id_kategori = k.id
JOIN `pasar` m ON h.id_pasar = m.id
WHERE h.tanggal_harga = CURDATE()
ORDER BY p.nama_produk, h.harga;

-- =====================================================
-- VIEW: v_perbandingan_produk (View Perbandingan Produk)
-- =====================================================
CREATE VIEW `v_perbandingan_produk` AS
SELECT
    h.id_produk,
    p.nama_produk,
    k.nama_kategori,
    MIN(h.harga) as harga_terendah,
    MAX(h.harga) as harga_tertinggi,
    AVG(h.harga) as harga_rata_rata,
    (MAX(h.harga) - MIN(h.harga)) as selisih_harga,
    ROUND(((MAX(h.harga) - MIN(h.harga)) / MIN(h.harga) * 100), 2) as persentase_perbedaan,
    COUNT(DISTINCT h.id_pasar) as jumlah_pasar,
    COUNT(h.id) as jumlah_data
FROM `harga` h
JOIN `produk` p ON h.id_produk = p.id
JOIN `kategori_produk` k ON p.id_kategori = k.id
GROUP BY h.id_produk, p.nama_produk, k.nama_kategori;

-- =====================================================
-- VIEW: v_statistik_pasar (View Statistik Pasar)
-- =====================================================
CREATE VIEW `v_statistik_pasar` AS
SELECT
    m.id,
    m.nama_pasar,
    m.kota,
    COUNT(DISTINCT h.id_produk) as jumlah_produk,
    COUNT(h.id) as jumlah_harga,
    MIN(h.harga) as harga_minimum,
    MAX(h.harga) as harga_maksimum,
    AVG(h.harga) as harga_rata_rata,
    MAX(h.tanggal_harga) as update_terakhir
FROM `pasar` m
LEFT JOIN `harga` h ON m.id = h.id_pasar
GROUP BY m.id, m.nama_pasar, m.kota;

-- =====================================================
-- DATA SAMPLE: Kategori Produk
-- =====================================================
INSERT INTO `kategori_produk` (`nama_kategori`, `deskripsi`) VALUES
('Beras & Umbi-umbian', 'Beras, kentang, singkong, ubi'),
('Minyak & Mentega', 'Minyak goreng, minyak kelapa, mentega'),
('Gula & Garam', 'Gula pasir, gula merah, garam halus'),
('Telur & Daging', 'Telur ayam, daging ayam, daging sapi'),
('Sayuran', 'Sayuran segar harian'),
('Buah-buahan', 'Buah segar musiman'),
('Bumbu & Rempah', 'Bumbu masak dan rempah-rempah'),
('Makanan Olahan', 'Makanan kemasan dan olahan');

-- =====================================================
-- DATA SAMPLE: Produk
-- =====================================================
INSERT INTO `produk` (`id_kategori`, `nama_produk`, `deskripsi`, `satuan_standar`) VALUES
(1, 'Beras Premium 5kg', 'Beras padi pilihan berkualitas tinggi', 'kg'),
(1, 'Beras Medium 10kg', 'Beras padi standar untuk keluarga', 'kg'),
(1, 'Singkong Fresh', 'Singkong segar lokal', 'kg'),
(2, 'Minyak Goreng 2L', 'Minyak goreng murni', 'liter'),
(2, 'Minyak Kelapa', 'Minyak kelapa asli', 'liter'),
(3, 'Gula Pasir 1kg', 'Gula pasir putih halus', 'kg'),
(3, 'Gula Merah', 'Gula merah traditional', 'kg'),
(3, 'Garam Halus', 'Garam halus beryodium', 'kg'),
(4, 'Telur Ayam 1kg', 'Telur ayam segar', 'kg'),
(4, 'Daging Ayam Potong', 'Daging ayam segar siap potong', 'kg'),
(5, 'Cabai Merah', 'Cabai merah segar', 'kg'),
(5, 'Bawang Merah', 'Bawang merah lokal', 'kg'),
(6, 'Apel Impor', 'Apel segar impor', 'kg'),
(6, 'Pisang Cavendish', 'Pisang cavendish segar', 'kg');

-- =====================================================
-- DATA SAMPLE: Pasar
-- =====================================================
INSERT INTO `pasar` (`nama_pasar`, `alamat`, `kota`, `provinsi`, `latitude`, `longitude`, `nomor_telepon`, `jam_operasional`, `status`) VALUES
('Pasar Induk Kramat Jati', 'Jl. Raya Kramat Jati, Jakarta', 'Jakarta', 'DKI Jakarta', -6.2557, 106.8611, '021-87798000', '05:00 - 20:00', 'aktif'),
('Pasar Beringharjo', 'Jl. Ahmad Yani, Yogyakarta', 'Yogyakarta', 'DI Yogyakarta', -7.7956, 110.3695, '0274-513562', '06:00 - 18:00', 'aktif'),
('Pasar Tradisional Medan', 'Jl. Brigjend Katamso, Medan', 'Medan', 'Sumatera Utara', 2.1947, 98.6722, '061-4520123', '05:00 - 19:00', 'aktif'),
('Warung Pak Budi', 'Jl. Raya Utama No.45, Depok', 'Depok', 'Jawa Barat', -6.4044, 106.7942, '021-77123456', '07:00 - 20:00', 'aktif'),
('Toko Melati', 'Jl. Sudirman No.78, Bandung', 'Bandung', 'Jawa Barat', -6.9147, 107.6066, '022-2023456', '08:00 - 21:00', 'aktif'),
('Supermarket Sejahtera', 'Jl. Pemuda No.12, Surabaya', 'Surabaya', 'Jawa Timur', -7.2575, 112.7521, '031-5026789', '09:00 - 22:00', 'aktif');

-- =====================================================
-- DATA SAMPLE: Users
-- =====================================================
INSERT INTO `users` (`email`, `password`, `nama_lengkap`, `nomor_telepon`, `alamat`, `kota`, `status`) VALUES
('admin@hargasembako.com', MD5('admin123'), 'Administrator', '082123456789', 'Jl. Admin No.1', 'Jakarta', 'aktif'),
('user1@hargasembako.com', MD5('password123'), 'Budi Santoso', '081234567890', 'Jl. Merdeka No.10', 'Depok', 'aktif'),
('user2@hargasembako.com', MD5('password123'), 'Siti Nurhaliza', '082345678901', 'Jl. Raya No.25', 'Bandung', 'aktif'),
('user3@hargasembako.com', MD5('password123'), 'Roni Dwi Prakoso', '083456789012', 'Jl. Sudirman No.5', 'Surabaya', 'aktif');

-- =====================================================
-- DATA SAMPLE: Harga (Data Contoh)
-- =====================================================
INSERT INTO `harga` (`id_user`, `id_produk`, `id_pasar`, `harga`, `satuan`, `tanggal_harga`) VALUES
-- Beras Premium 5kg
(1, 1, 1, 75000, 'kg', CURDATE()),
(1, 1, 2, 72000, 'kg', CURDATE()),
(1, 1, 3, 78000, 'kg', CURDATE()),
(1, 1, 4, 76000, 'kg', CURDATE()),

-- Minyak Goreng 2L
(1, 4, 1, 18500, 'liter', CURDATE()),
(1, 4, 2, 17800, 'liter', CURDATE()),
(1, 4, 3, 19000, 'liter', CURDATE()),
(1, 4, 5, 18200, 'liter', CURDATE()),

-- Gula Pasir 1kg
(2, 6, 1, 14200, 'kg', CURDATE()),
(2, 6, 2, 13800, 'kg', CURDATE()),
(2, 6, 4, 14500, 'kg', CURDATE()),

-- Telur Ayam 1kg
(2, 9, 1, 28500, 'kg', CURDATE()),
(2, 9, 3, 27000, 'kg', CURDATE()),
(2, 9, 5, 29000, 'kg', CURDATE()),

-- Cabai Merah
(3, 11, 1, 45000, 'kg', CURDATE()),
(3, 11, 2, 42000, 'kg', CURDATE()),
(3, 11, 4, 48000, 'kg', CURDATE());

-- =====================================================
-- INDEX TAMBAHAN UNTUK PERFORMA
-- =====================================================
CREATE INDEX `idx_harga_user_produk` ON `harga`(`id_user`, `id_produk`);
CREATE INDEX `idx_harga_pasar_produk` ON `harga`(`id_pasar`, `id_produk`);
CREATE INDEX `idx_harga_tanggal_user` ON `harga`(`tanggal_harga`, `id_user`);

-- =====================================================
-- STORED PROCEDURE: Mendapatkan Perbandingan Harga
-- =====================================================
DELIMITER //

CREATE PROCEDURE `sp_get_perbandingan_harga`(
    IN p_id_produk INT,
    IN p_tanggal_harga DATE
)
BEGIN
    SELECT
        p.nama_produk,
        k.nama_kategori,
        m.nama_pasar,
        m.kota,
        h.harga,
        h.satuan,
        h.tanggal_harga
    FROM `harga` h
    JOIN `produk` p ON h.id_produk = p.id
    JOIN `kategori_produk` k ON p.id_kategori = k.id
    JOIN `pasar` m ON h.id_pasar = m.id
    WHERE h.id_produk = p_id_produk
    AND h.tanggal_harga = p_tanggal_harga
    ORDER BY h.harga ASC;
END //

DELIMITER ;

-- =====================================================
-- STORED PROCEDURE: Hitung Statistik Harga
-- =====================================================
DELIMITER //

CREATE PROCEDURE `sp_statistik_harga_produk`(
    IN p_id_produk INT
)
BEGIN
    SELECT
        p.nama_produk,
        k.nama_kategori,
        MIN(h.harga) as harga_terendah,
        MAX(h.harga) as harga_tertinggi,
        AVG(h.harga) as harga_rata_rata,
        ROUND(STDDEV(h.harga), 2) as standar_deviasi,
        COUNT(DISTINCT h.id_pasar) as jumlah_pasar,
        COUNT(h.id) as jumlah_data_harga,
        MAX(h.tanggal_harga) as update_terakhir
    FROM `harga` h
    JOIN `produk` p ON h.id_produk = p.id
    JOIN `kategori_produk` k ON p.id_kategori = k.id
    WHERE h.id_produk = p_id_produk
    GROUP BY p.nama_produk, k.nama_kategori;
END //

DELIMITER ;

-- =====================================================
-- STORED PROCEDURE: Get Data untuk Dashboard
-- =====================================================
DELIMITER //

CREATE PROCEDURE `sp_dashboard_stats`(
    IN p_id_user INT
)
BEGIN
    -- Statistik Dashboard
    SELECT
        COUNT(DISTINCT h.id_produk) as total_produk_unik,
        COUNT(DISTINCT h.id_pasar) as total_pasar,
        COUNT(h.id) as total_data_harga,
        ROUND(AVG(h.harga), 2) as rata_rata_harga,
        MIN(h.harga) as harga_terendah,
        MAX(h.harga) as harga_tertinggi
    FROM `harga` h
    WHERE h.id_user = p_id_user;
END //

DELIMITER ;

-- =====================================================
-- TRIGGER: Log Perubahan Data Harga
-- =====================================================
DELIMITER //

CREATE TRIGGER `trg_log_harga_insert` AFTER INSERT ON `harga`
FOR EACH ROW
BEGIN
    INSERT INTO `riwayat_perubahan` 
    (`id_user`, `tabel_target`, `id_record`, `aksi`, `data_baru`, `keterangan`)
    VALUES
    (NEW.id_user, 'harga', NEW.id, 'INSERT', 
     JSON_OBJECT('produk_id', NEW.id_produk, 'pasar_id', NEW.id_pasar, 'harga', NEW.harga),
     'Data harga baru ditambahkan');
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER `trg_log_harga_update` AFTER UPDATE ON `harga`
FOR EACH ROW
BEGIN
    INSERT INTO `riwayat_perubahan` 
    (`id_user`, `tabel_target`, `id_record`, `aksi`, `data_lama`, `data_baru`, `keterangan`)
    VALUES
    (NEW.id_user, 'harga', NEW.id, 'UPDATE',
     JSON_OBJECT('harga', OLD.harga, 'tanggal', OLD.tanggal_harga),
     JSON_OBJECT('harga', NEW.harga, 'tanggal', NEW.tanggal_harga),
     'Data harga diperbarui');
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER `trg_log_harga_delete` AFTER DELETE ON `harga`
FOR EACH ROW
BEGIN
    INSERT INTO `riwayat_perubahan` 
    (`tabel_target`, `id_record`, `aksi`, `data_lama`, `keterangan`)
    VALUES
    ('harga', OLD.id, 'DELETE',
     JSON_OBJECT('produk_id', OLD.id_produk, 'pasar_id', OLD.id_pasar, 'harga', OLD.harga),
     'Data harga dihapus');
END //

DELIMITER ;

-- =====================================================
-- QUERY USEFUL: Top 5 Pasar Termurah
-- =====================================================
-- SELECT 
--     m.nama_pasar,
--     m.kota,
--     p.nama_produk,
--     h.harga,
--     h.satuan,
--     h.tanggal_harga
-- FROM harga h
-- JOIN pasar m ON h.id_pasar = m.id
-- JOIN produk p ON h.id_produk = p.id
-- ORDER BY h.harga ASC
-- LIMIT 5;

-- =====================================================
-- QUERY USEFUL: Produk Dengan Selisih Harga Terbesar
-- =====================================================
-- SELECT
--     p.nama_produk,
--     MIN(h.harga) as harga_terendah,
--     MAX(h.harga) as harga_tertinggi,
--     (MAX(h.harga) - MIN(h.harga)) as selisih,
--     ROUND(((MAX(h.harga) - MIN(h.harga)) / MIN(h.harga) * 100), 2) as persentase
-- FROM harga h
-- JOIN produk p ON h.id_produk = p.id
-- GROUP BY p.id, p.nama_produk
-- ORDER BY selisih DESC;

-- =====================================================
-- END OF DATABASE SCRIPT
-- =====================================================
