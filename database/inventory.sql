-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 07, 2026 at 04:48 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `inventory`
--

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(2, '2026_06_18_144744_add_keterangan_to_tb_rak_table', 2),
(3, '2026_06_18_152819_add_foto_to_tb_petugas_table', 3),
(4, '2026_06_18_163440_create_peminjamen_table', 4),
(5, '2026_06_18_072005_create_tb_admin_table', 5),
(6, '2026_06_18_072005_create_tb_ajuan_table', 6),
(7, '2026_06_18_072005_create_tb_barang_in_table', 6),
(8, '2026_06_18_072005_create_tb_barang_out_table', 6),
(9, '2026_06_18_072005_create_tb_barang_table', 6),
(10, '2026_06_18_072005_create_tb_petugas_table', 6),
(11, '2026_06_18_072005_create_tb_rak_table', 6),
(12, '2026_06_18_072005_create_tb_sup_table', 6),
(13, '2026_06_20_145332_add_timestamps_to_tb_barang_out_table', 7),
(14, '2026_06_20_150933_add_timestamps_to_tb_barang_table', 8);

-- --------------------------------------------------------

--
-- Table structure for table `peminjamans`
--

CREATE TABLE `peminjamans` (
  `id_peminjaman` bigint UNSIGNED NOT NULL,
  `no_peminjaman` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `petugas` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `peminjam` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_brg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_brg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jml_pinjam` int NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `tanggal_kembali` date DEFAULT NULL,
  `status` enum('Dipinjam','Dikembalikan') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Dipinjam',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `peminjamans`
--

INSERT INTO `peminjamans` (`id_peminjaman`, `no_peminjaman`, `petugas`, `peminjam`, `kode_brg`, `nama_brg`, `jml_pinjam`, `tanggal_pinjam`, `tanggal_kembali`, `status`, `created_at`, `updated_at`) VALUES
(1, 'PJM-0001', 'ika apriliani', 'kcp pringsewu', '88821', 'pulpen', 1, '2026-06-20', '2026-07-01', 'Dikembalikan', '2026-06-20 08:10:19', '2026-07-01 00:34:36'),
(2, 'PJM-0002', 'ika apriliani', 'kcp pringsewu', 'BRG-003', 'laptop hp', 1, '2026-06-21', '2026-06-21', 'Dikembalikan', '2026-06-21 00:30:12', '2026-06-20 18:32:21'),
(3, 'PJM-0003', 'ika apriliani', 'kcp metro', 'C138', 'CD RW Mini', 5, '2026-06-21', '2026-07-01', 'Dikembalikan', '2026-06-20 18:32:06', '2026-07-01 00:34:30'),
(4, 'PJM-0004', 'petugasbaru', 'KCB LAMPUNG TENGAH', 'BRG-004', 'laptop asus', 1, '2026-06-22', NULL, 'Dipinjam', '2026-06-21 19:48:35', '2026-06-21 19:48:35');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_admin`
--

CREATE TABLE `tb_admin` (
  `id_admin` int NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `telepon` varchar(255) NOT NULL,
  `foto` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_admin`
--

INSERT INTO `tb_admin` (`id_admin`, `username`, `password`, `nama`, `telepon`, `foto`) VALUES
(12, 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin ', '0812838281', '22092020020607employee1.png'),
(19, 'user', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user', '0812838281', '22092020020520employee3.png'),
(20, 'adminbaru', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Admin Baru', '081234567890', '1781778401_WhatsApp Image 2026-06-18 at 17.18.28.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `tb_ajuan`
--

CREATE TABLE `tb_ajuan` (
  `no_ajuan` int NOT NULL,
  `tanggal` varchar(255) NOT NULL,
  `kode_brg` varchar(11) NOT NULL,
  `nama_brg` varchar(255) NOT NULL,
  `stok` int NOT NULL,
  `jml_ajuan` int NOT NULL,
  `petugas` varchar(255) NOT NULL,
  `val` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_ajuan`
--

INSERT INTO `tb_ajuan` (`no_ajuan`, `tanggal`, `kode_brg`, `nama_brg`, `stok`, `jml_ajuan`, `petugas`, `val`) VALUES
(994, '2026-06-20', 'A01', 'Acco', 46, 1, 'ika apriliani', 1),
(995, '2026-06-21', 'A01', 'Acco', 46, 60, 'ika apriliani', 2),
(996, '2026-06-20', 'F140', 'Flask Disk 4 Gb', 58, 100, 'petugasbaru', 2),
(997, '2026-06-22', 'A01', 'Acco', 36, 30, 'ika apriliani', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tb_barang`
--

CREATE TABLE `tb_barang` (
  `kode_brg` varchar(11) NOT NULL,
  `nama_brg` varchar(255) NOT NULL,
  `keterangan` text,
  `stok` int NOT NULL,
  `rak` varchar(255) NOT NULL,
  `supplier` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_barang`
--

INSERT INTO `tb_barang` (`kode_brg`, `nama_brg`, `keterangan`, `stok`, `rak`, `supplier`, `created_at`, `updated_at`) VALUES
('A01', 'Acco', NULL, 6, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('A02', 'Amplop Polos', NULL, 12, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('A112', 'Amplop', NULL, 84, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('A132', 'Amplop ckt', NULL, 42, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('B04', 'BINDER CLIP 155', NULL, 523, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B05', 'Binder Clip 107', NULL, 47, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B06', 'Binder Clip 155', NULL, 62, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B07', 'Binder Clip Besar 260', NULL, 50, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B08', 'BINDER CLIP 155', NULL, 143, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B09', 'Buku Akuntansi', NULL, 1044, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B11', 'Buku tulis 100 lbr', NULL, 230, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B12', 'Buku Tulis Besar Folio', NULL, 69, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B13', 'Buku Tulis Tebal', NULL, 74, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B136', 'Box CD', NULL, 34, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B42', 'Baterai AAA2', NULL, 99, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B43', 'Baterai AA2', NULL, 84, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B79', 'Batu Baterai Jam Dinding', NULL, 54, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B82', 'Bindex', NULL, 24, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('B95', 'BukuTulis Tebal', NULL, 135, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('BRG-001', 'printer epson l3250', 'printer baru', 12, '9', '4', NULL, NULL),
('BRG-002', 'printer l110', 'lama gak dipakai', 2, '9', '5', NULL, NULL),
('BRG-003', 'laptop hp', NULL, 5, '9', '5', NULL, '2026-06-20 18:32:21'),
('BRG-004', 'laptop asus', NULL, 9, '8', '1', NULL, '2026-06-21 19:48:35'),
('BRG-005', 'mukena', '=', 20, '7', '1', NULL, NULL),
('BRG-006', 'p3k', NULL, 99, '11', '6', NULL, NULL),
('BRG-007', 'binder clip', NULL, 22, '11', '4', NULL, NULL),
('BRG-009', 'map hijau', '-', 500, '7', '8', NULL, NULL),
('BRG-010', 'map arsip', '-', 1000, '10', '10', NULL, NULL),
('BRG-011', 'batre ac', '-', 250, '9', '5', NULL, NULL),
('BRG-012', 'batre mouse', NULL, 90, '10', '5', NULL, NULL),
('BRG-013', 'kertas sertifikat', '-', 90, '8', '9', NULL, NULL),
('BRG-014', 'pensil gribel', '-', 500, '7', '9', NULL, NULL),
('BRG-015', 'stabilo', '-', 700, '7', '5', NULL, NULL),
('BRG-016', 'browsur BPU', '-', 1000, '11', '9', NULL, NULL),
('C106', 'Clear Holder', NULL, 99, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('C137', 'CD RW ', NULL, 27, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('C138', 'CD RW Mini', NULL, 74, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, '2026-07-01 00:34:30'),
('C139', 'catridge BH-7 Cannon G2010', NULL, 30, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('C14', 'Cutter', NULL, 38, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('C15', 'Cutter', NULL, 40, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('C236', 'Compatible Toner 85', NULL, 76, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('D105', 'Dokuemen Keeper', NULL, 80, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('D18', 'Desk set Kenko 5 in+laci', NULL, 90, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('D74', 'Doubletape', NULL, 80, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('D78', 'Document Keeper', NULL, 63, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('E120', 'Etona Stapler', NULL, 84, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('F140', 'Flask Disk 4 Gb', NULL, 58, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('F141', 'Flask Disk 8 Gb', NULL, 94, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('F75', 'Filebox', NULL, 62, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('F97', 'Flask Disk 16 Gb', NULL, 78, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('G16', 'Gunting Besar', NULL, 90, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('G17', 'Gunting Kecil', NULL, 83, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('G92', 'Gunting Kecil', NULL, 21, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('I102', 'isi tinta stample bantalan', NULL, 52, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('I19', 'Isi Cutter', NULL, 58, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('I20', 'Isi Pisau Catter', NULL, 73, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('I21', 'Isi Streples Besar', NULL, 68, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('I22', 'Isi Streples Kecil', NULL, 55, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('I23', 'isolasi Bening Kecil', NULL, 38, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('I24', 'Isolasi Bening Besar', NULL, 25, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('I25', 'ISOLASI coklat BESAR', NULL, 84, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('I91', 'Isolasi kecil', NULL, 93, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('I96', 'Isi Pensil 2B', NULL, 71, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('J107', 'Joyko Desk Set', NULL, 42, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('J109', 'Joyko Calculator', NULL, 35, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('J119', 'Joyko Mechanic', NULL, 60, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('J121', 'Joyko Stapler', NULL, 96, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('J122', 'Joysko Scissor', NULL, 87, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('J123', 'Joyko Corection', NULL, 36, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('J126', 'Joyko HL', NULL, 22, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('K10', 'Karton  Folio', NULL, 22, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K113', 'Kertas A4', NULL, 70, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K114', 'Kenko Desk', NULL, 80, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K124', 'Kangaroo Remover', NULL, 31, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K130', 'Kenko Pen ', NULL, 35, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K134', 'Karton Polio ', NULL, 84, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K142', 'Kertas C From 9 1/2 X 11 3 P logo', NULL, 93, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K143', 'Kertas Con From 14 7/8 X 11 1 P', NULL, 29, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K144', 'Kertas Con From14 7/8 X 11  2 Play', NULL, 24, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K145', 'Kertas Con From 14 7/8 X 11 3 Play', NULL, 92, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K146', 'Kertas Con From 9 1/2 X 11 1 Play', NULL, 27, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K147', 'Kertas Con From 9 1/2 X 11 2 P', NULL, 75, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K148', 'Kertas Con From 9 1/2 X 11 3 P', NULL, 65, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K149', 'Kertas Con From 9 1/2 X 11 5 P,W', NULL, 100, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K150', 'Kotak CD', NULL, 70, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K26', 'Karbon', NULL, 93, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K27', 'Kertas concord', NULL, 93, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K28', 'Kertas HVS A4', NULL, 38, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K29', 'Kertas HVS A4', NULL, 65, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K30', 'Kertas Sticker', NULL, 47, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K31', 'KERTAS HVS F4', NULL, 99, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K32', 'Kertas Struk Antrian 80 x 80', NULL, 45, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K33', 'Kertas Struk Antrian 80 x 80', NULL, 84, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K34', 'kertas kado batik', NULL, 82, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K67', 'Kalkulator', NULL, 79, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('K87', 'Kalkulator', NULL, 67, 'Rak A1', 'PT Sumber ATK Mandiri', NULL, NULL),
('L35', 'Lakban Bening ', NULL, 61, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('L36', 'Lakban Hitam', NULL, 56, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('L37', 'Lem Stik Dlukol', NULL, 34, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('L38', 'LEM KERTAS joyko', NULL, 62, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('L39', 'Lem korea', NULL, 65, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('L47', 'Lem Stick Kenko', NULL, 66, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('L85', 'Lakban Bening', NULL, 92, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('M03', 'Map L MS Putih', NULL, 61, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('M104', 'Map Tali', NULL, 30, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('M129', 'Memo Stick', NULL, 87, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('M133', 'Map Kain Batik', NULL, 93, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('M238', 'Materai', NULL, 65, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('M40', 'Mistar / Penggaris Besi', NULL, 62, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('M84', 'Mouse Pad', NULL, 92, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('M94', 'Map Gantung', NULL, 156, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('N108', 'Nachi Double Tape', NULL, 92, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('O41', 'Odner Besar Gobi', NULL, 90, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('O80', 'Odner Kecil', NULL, 38, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P100', 'Pena WarnaWarni (pulpenku)', NULL, 98, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P101', 'Post It ukuran 7.5 cm x 7.5 cm (warna warni)', NULL, 33, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P117', 'Pena Bold Liner', NULL, 68, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P118', 'Pena Joyoko', NULL, 79, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P128', 'Panfix', NULL, 43, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P131', 'Pilot Ball Liner', NULL, 40, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P151', 'Pita Catrig Lq 2180', NULL, 79, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P152', 'Pita Mesin Teraan Materai', NULL, 26, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P153', 'Pita Reftil Lq 2180', NULL, 73, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P44', 'Pena Snowman v-5 biru', NULL, 75, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P45', 'Pena Snowman', NULL, 68, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P46', 'pena meja joyko psbp-177', NULL, 58, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P48', 'Pena Gel Squeezy', NULL, 20, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P49', 'pena baoliner biru', NULL, 33, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P50', 'pena baoliner hitam', NULL, 100, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P51', 'Pena Greebel', NULL, 20, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P52', 'pena sarasa cair (htam)', NULL, 82, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P53', 'pena sarasa cair (biru)', NULL, 97, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P54', 'pena sarasa cair (htam)', NULL, 56, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P55', 'pena sarasa cair (biru)', NULL, 81, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P56', 'pena sarasa cair (biru)', NULL, 63, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P57', 'POST IT kenko', NULL, 37, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P58', 'Post-It T&J', NULL, 90, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P76', 'Pena P 5', NULL, 74, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P83', 'Pembatas Buku', NULL, 90, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P86', 'Pena Cair Merk Kenko Gel', NULL, 20, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P88', 'Post-It', NULL, 58, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P89', 'paper clip kecil', NULL, 52, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P90', 'paper clip besar', NULL, 51, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P93', 'Pena Cetek', NULL, 82, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('P98', 'Post-It Sedang', NULL, 87, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('R186', 'RD RW', NULL, 22, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S110', 'Sandisk', NULL, 33, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S115', 'Standar Pen', NULL, 96, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S116', 'Standar Pen AE9', NULL, 28, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S125', 'Sticky Notes', NULL, 21, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S127', 'Snowman Line', NULL, 32, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S59', 'Sign Here Label joyko', NULL, 78, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S60', 'Sign Here Label kenko', NULL, 50, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S61', 'Spidol W/B', NULL, 27, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S62', 'Stabilo', NULL, 42, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S63', 'stepeler max 10', NULL, 69, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S64', 'Streples Kecil', NULL, 95, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S65', 'Streples joyko HD-50', NULL, 72, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S66', 'stepeler max 10', NULL, 60, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S68', 'stick note', NULL, 89, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S71', 'Stryrofoam,kertas warna', NULL, 44, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S72', 'Stempel Kayu', NULL, 84, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S73', 'Stryrofoam busa', NULL, 51, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('S77', 'Standar Buku', NULL, 68, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T103', 'Thermal Otani', NULL, 58, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T111', 'Trigonal Clip', NULL, 40, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T154', 'Tinta Canon BCI 24 Black', NULL, 78, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T155', 'Tinta Canon BCI 24 Colour', NULL, 85, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T156', 'Tinta Epson L 100 Black', NULL, 28, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T157', 'Tinta Epson L 100 Cyan', NULL, 88, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T158', 'Tinta Epson L 100 Mangenta', NULL, 66, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T159', 'Tinta Epson L 100 Yellow', NULL, 55, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T160', 'Tinta Epson T0 38 Black', NULL, 51, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T161', 'Tinta Epson TO 39 Colour', NULL, 98, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T162', 'Tinta Epson TO 73 Black', NULL, 95, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T163', 'Tinta Epson TO 73 Cyan', NULL, 75, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T164', 'Tinta Epson TO 73 Mangenta', NULL, 51, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T165', 'Tinta Epson TO 73 Yellow', NULL, 69, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T166', 'Tinta Hp Desket 46 Black', NULL, 74, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T167', 'Tinta Hp Deskjet 46 Colour', NULL, 29, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T168', 'Tinta Hp Deskjet 703 Black', NULL, 83, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T169', 'Tinta Hp Deskjet 703 Colour', NULL, 43, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T170', 'Tinta Hp Deskjet 704 Black', NULL, 23, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T171', 'Tinta Hp Deskjet 704 Colour', NULL, 83, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T172', 'Tinta Hp Deskjet 704 Black', NULL, 83, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T173', 'Tinta Hp Deskjet 704 Colour', NULL, 73, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T174', 'Tinta Hp Deskjet 704 Black', NULL, 23, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T175', 'Tinta Hp Deskjet 704 Colour', NULL, 67, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T176', 'Tinta Canon 745 Black', NULL, 25, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T177', 'Tinta Canon 745 Colour', NULL, 67, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T178', 'Tinta Hp Deskjet 60 Colour', NULL, 24, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T179', 'Tinta Hp Deskjet 78 Colour', NULL, 40, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T180', 'Tinta Hp Deskjet 92 Black', NULL, 85, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T181', 'Tinta Hp Deskjet 93 Colour', NULL, 54, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T182', 'Tinta Hp Laserjet 12 A Black', NULL, 49, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T183', 'Tinta Hp Laserjet 80 A', NULL, 66, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T184', 'Tinta Toner HP Laserjet 85 A', NULL, 92, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T185', 'Tinta Toner HP 76A', NULL, 43, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T187', 'Tinta Epson L 110 bLACK(003)', NULL, 43, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T188', 'Tinta Epson L 110 Cyan(003)', NULL, 34, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T189', 'Tinta Epson L 110 Mangenta(003)', NULL, 74, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T190', 'Tinta Epson L 110 Yellow(003)', NULL, 59, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T191', 'Tinta Epson L 110 bLACK(003)', NULL, 64, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T192', 'Tinta Epson L 110 Cyan(003)', NULL, 71, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T193', 'Tinta Epson L 110 Mangenta(003)', NULL, 64, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T194', 'Tinta Epson L 110 Yellow(003)', NULL, 67, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T195', 'tinta 682 black', NULL, 38, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T196', 'tinta 682 black', NULL, 61, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T197', 'tinta 682 colour', NULL, 64, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T198', 'Tinta HP 682 Black', NULL, 26, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T199', 'Tinta HP 682 Colour', NULL, 39, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T200', 'Tinta Hp Deskjet 680 Black', NULL, 66, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T201', 'Tinta Hp Deskjet 680 Colour', NULL, 58, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T202', 'Tinta Hp Deskjet 680 Black', NULL, 78, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T203', 'Tinta Hp Deskjet 680 Colour', NULL, 48, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T204', 'Tinta Hp Deskjet 680 Black', NULL, 89, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T205', 'Tinta Hp Deskjet 680 Colour', NULL, 96, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T206', 'Tinta Hp Deskjet 678 Black', NULL, 78, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T207', 'Tinta Hp Deskjet 678 Colour', NULL, 43, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T208', 'Tinta Hp Deskjet 678 Black', NULL, 53, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T209', 'Tinta Hp Deskjet 678 Colour', NULL, 75, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T210', 'Tinta Hp Deskjet 678 Colour', NULL, 51, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T211', 'Tinta Hp Deskjet 678 Black', NULL, 32, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T212', 'Tinta Hp Deskjet 680 Black', NULL, 55, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T213', 'Tinta Hp 46 Black', NULL, 75, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T214', 'Tinda Hp 46 Colour', NULL, 79, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T215', 'Tinta Hp Deskjet 680 Colour', NULL, 83, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T216', 'Tinta Epson 664 Black', NULL, 20, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T217', 'Tinta Epson 664 Magenta', NULL, 38, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T218', 'Tinta Epson 664 Yellow', NULL, 44, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T219', 'Tinta Epson 664 Cyan', NULL, 21, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T220', 'tintan canon pixma 790 CY', NULL, 76, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T221', 'tintan canon pixma 790 MG', NULL, 83, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T222', 'tintan canon pixma 790 YL', NULL, 53, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T223', 'tintan canon pixma 790 BK', NULL, 26, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T224', 'tintan canon pixma 790 ', NULL, 49, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T225', 'tintan canon pixma 790 MG', NULL, 72, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T226', 'tintan canon pixma 790 YL', NULL, 100, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T227', 'tintan canon pixma 790 BK', NULL, 97, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T228', 'Tinta Epson 001 Cyan', NULL, 85, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T229', 'Tinta Epson 001 Black', NULL, 72, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T230', 'Tinta Epson 001 Yellow', NULL, 74, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T231', 'Tinta Epson 001 Magenta', NULL, 67, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T232', 'Tinta Epson 001 Yellow', NULL, 55, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T233', 'Tinta Epson 001 Magenta', NULL, 76, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T234', 'Tinta Epson 001 Magenta', NULL, 53, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T235', 'Tinta Epson 001 Cyan', NULL, 35, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T237', 'Tinta Epson 001 Cyan', NULL, 40, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T69', 'Tip Ex KE-01', NULL, 60, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T70', 'tas kertas batik', NULL, 98, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T81', 'Tempat Isolasi', NULL, 37, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('T99', 'Tip Ex Kertas', NULL, 73, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL),
('V135', 'V tec Memo', NULL, 28, 'Rak B2', 'PT Sumber ATK Mandiri', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tb_barang_in`
--

CREATE TABLE `tb_barang_in` (
  `id_brg_in` int NOT NULL,
  `tanggal` varchar(255) NOT NULL,
  `noinv` varchar(11) NOT NULL,
  `supplier` varchar(255) NOT NULL,
  `kode_brg` varchar(11) NOT NULL,
  `nama_brg` varchar(255) NOT NULL,
  `stok` int NOT NULL,
  `jml_masuk` int NOT NULL,
  `jam` varchar(255) NOT NULL,
  `petugas` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_barang_in`
--

INSERT INTO `tb_barang_in` (`id_brg_in`, `tanggal`, `noinv`, `supplier`, `kode_brg`, `nama_brg`, `stok`, `jml_masuk`, `jam`, `petugas`) VALUES
(5, '2020-09-19', '001', 'CV.Abadi Sentosa', '99102', 'Handphone Xue hua piao piao', 92, 1, '10:11 am', 'Hibiki Chan <3  >_<'),
(7, '2020-09-19', '001', 'CV.Abadi Sentosa', '99102', 'Handphone Xue hua piao piao', 93, 1, '10:58 am', 'Petugas satu'),
(8, '2020-09-22', '0022', 'CV.Abadi Sentosa', '93333', 'Speaker Diskotik', 22, 9, '07:28 am', 'Petugas'),
(9, '2020-09-22', '121', 'CV Indah Pertiwi', '99101', 'Flashdisk 12 gb', 1, 22, '09:49 am', 'Petugas'),
(11, '2025-12-27', '111', 'PT budi beriman sangat', '88821', 'RAM DDR10 1024 GB', 14, 1, '14:01', 'admin'),
(254125665, '2026-06-18', '72524', 'toko depan rumah', '88821', 'pulpen', 51, 50, '09:58:41', 'petugas'),
(254125666, '2026-06-21', '2020878357', 'toko depan rumah', 'B08', 'BINDER CLIP 155', 143, 50, '08:01:59', 'Admin Gudang'),
(254125667, '2026-06-21', '234567', 'toko depan rumah', 'B95', 'BukuTulis Tebal', 135, 60, '08:07:52', 'Admin Gudang'),
(254125668, '2026-06-22', '88888', 'tst', 'B09', 'Buku Akuntansi', 1087, 1000, '02:53:03', 'Admin Gudang'),
(254125669, '2026-06-23', '202020', 'pt abcd', 'M94', 'Map Gantung', 156, 78, '06:03:59', 'Admin Gudang'),
(254125670, '2026-06-23', '939393', 'cv ayu senja', 'B04', 'BINDER CLIP 155', 523, 500, '06:09:14', 'Admin Gudang'),
(254125671, '2026-06-23', '98989', 'cv ayu senja', 'BRG-010', 'map arsip', 1000, 400, '06:11:43', 'Admin Gudang'),
(254125672, '2026-06-25', '900i090', 'pt abcd', 'B11', 'Buku tulis 100 lbr', 170, 70, '07:46:02', 'Admin Gudang'),
(254125673, '2026-06-28', '2029292', 'pt sumber jaya', 'B11', 'Buku tulis 100 lbr', 230, 60, '04:15:02', 'Admin Gudang'),
(254125674, '2026-07-01', '292929', 'pt ayu senja', 'BRG-015', 'stabilo', 700, 200, '07:29:52', 'Admin Gudang');

-- --------------------------------------------------------

--
-- Table structure for table `tb_barang_out`
--

CREATE TABLE `tb_barang_out` (
  `no_brg_out` int NOT NULL,
  `no_ajuan` int NOT NULL,
  `tanggal_ajuan` varchar(255) NOT NULL,
  `tanggal_out` varchar(255) NOT NULL,
  `petugas` varchar(255) NOT NULL,
  `kode_brg` varchar(11) NOT NULL,
  `nama_brg` varchar(255) NOT NULL,
  `stok` int NOT NULL,
  `jml_ajuan` int NOT NULL,
  `jml_keluar` int NOT NULL,
  `admin` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_barang_out`
--

INSERT INTO `tb_barang_out` (`no_brg_out`, `no_ajuan`, `tanggal_ajuan`, `tanggal_out`, `petugas`, `kode_brg`, `nama_brg`, `stok`, `jml_ajuan`, `jml_keluar`, `admin`, `created_at`, `updated_at`) VALUES
(115, 990, '2020-09-22', '2020-09-22', 'Kliment Vederov', '99101', 'Flashdisk 12 gb', 3, 2, 2, 'admin', NULL, NULL),
(123, 933, '2020-09-20', '2020-09-22', 'Viktor Reznov', '99102', 'Handphone Xue hua piao piao', 71, 1, 1, 'admin', NULL, NULL),
(124, 222, '2020-09-22', '2020-09-22', 'Petugas', '99105', 'Handphone Maus', 15, 2, 2, 'admin', NULL, NULL),
(133, 224, '2020-09-22', '2020-09-22', 'Petugas', '92938', 'Ssd IOS 1 tb', 93, 2, 2, 'admin', NULL, NULL),
(328, 765, '2026-06-18', '2026-06-18', 'petugas', '88821', 'pulpen', 1, 2, 2, 'admin', NULL, NULL),
(345, 989, '2026-06-18', '2026-06-18', 'petugas', '88821', 'pulpen', 3, 1, 1, 'admin', NULL, NULL),
(346, 157, '2026-06-20', '2026-06-20', 'ika apriliani', '88821', 'pulpen', 44, 2, 2, 'admin', '2026-06-20 08:02:34', '2026-06-20 08:02:34'),
(347, 145, '2026-06-21', '2026-06-21', 'ika apriliani', 'A01', 'Acco', 38, 8, 8, 'admin', '2026-06-21 00:31:10', '2026-06-21 00:31:10'),
(348, 596, '2026-06-20', '2026-06-20', 'petugasbaru', 'BRG-006', 'p3k', 99, 1, 1, 'admin', '2026-06-20 13:40:32', '2026-06-20 13:40:32'),
(349, 345, '2026-06-21', '2026-06-21', 'petugasbaru', 'A02', 'Amplop Polos', 20, 4, 4, 'admin', '2026-06-21 07:41:16', '2026-06-21 07:41:16'),
(350, 656, '2026-06-21', '2026-06-21', 'petugasbaru', 'B05', 'Binder Clip 107', 47, 2, 2, 'admin', '2026-06-21 07:42:45', '2026-06-21 07:42:45'),
(351, 431, '2026-06-22', '2026-06-22', 'petugasbaru', 'A01', 'Acco', 37, 1, 1, 'admin', '2026-06-21 19:47:54', '2026-06-21 19:47:54'),
(352, 923, '2026-06-22', '2026-06-22', 'petugasbaru', 'A02', 'Amplop Polos', 17, 3, 3, 'admin', '2026-06-21 20:57:05', '2026-06-21 20:57:05'),
(353, 487, '2026-06-22', '2026-06-22', 'ika apriliani', 'A02', 'Amplop Polos', 12, 5, 5, 'admin', '2026-06-21 23:37:37', '2026-06-21 23:37:37'),
(354, 372, '2026-06-28', '2026-06-28', 'ika apriliani', 'B09', 'Buku Akuntansi', 1047, 40, 40, 'admin', '2026-06-27 21:17:39', '2026-06-27 21:17:39'),
(355, 930, '2026-07-01', '2026-07-01', 'ika apriliani', 'B09', 'Buku Akuntansi', 1044, 3, 3, 'admin', '2026-07-01 00:34:11', '2026-07-01 00:34:11');

-- --------------------------------------------------------

--
-- Table structure for table `tb_petugas`
--

CREATE TABLE `tb_petugas` (
  `id_petugas` int NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `telepon` varchar(255) NOT NULL,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_petugas`
--

INSERT INTO `tb_petugas` (`id_petugas`, `username`, `password`, `nama`, `telepon`, `foto`) VALUES
(14, 'chika2', '$2y$12$aJjYchBGJk8t3WyoWQ1i3uCTH0UEZfaVQz844eFbN9a.OEjj/tOhO', 'novi cantika', '08128229291', NULL),
(15, 'adel', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'adelia tiara sandei', '081282939999', NULL),
(16, 'muin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'mutiara andira putri', '0812838222', NULL),
(18, 'ika', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'ika apriliani', '08123456789', NULL),
(19, 'mellabaik1', '$2y$12$cukkc9VRmEYA7G7z5xsaY.W7taLKcSbvR1su/8WdwZZj4cYUbCudK', 'mella', '08128229297', NULL),
(20, 'maya1', '$2y$12$Pk44NVnUX4JlJOpP6YD4o.8sO7qJSQlwKefbb3KJWSzJ/Cxd.KJwS', 'maya apriyani', '08824567', NULL),
(21, 'petugas', '$2y$12$R1M10GzBv91r3J/G0y82F.sDY.CLdI3lYwAOb5djJM2o9dWi8n3r6', 'petugasbaru', '088267769186', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tb_rak`
--

CREATE TABLE `tb_rak` (
  `id_rak` int NOT NULL,
  `nama_rak` varchar(255) NOT NULL,
  `keterangan` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_rak`
--

INSERT INTO `tb_rak` (`id_rak`, `nama_rak`, `keterangan`) VALUES
(7, 'A1', 'tempat alat tulis lainnya'),
(8, 'b2', 'alat-alat penting'),
(9, 'c3', 'komponen teknologi'),
(10, 'rak 03', 'lantai 2 samping ruang kepesertaan'),
(11, 'lemari besi', 'ruang kabid opersional');

-- --------------------------------------------------------

--
-- Table structure for table `tb_sup`
--

CREATE TABLE `tb_sup` (
  `id_sup` int NOT NULL,
  `nama_sup` varchar(255) NOT NULL,
  `kontak_sup` varchar(255) NOT NULL,
  `alamat_sup` text NOT NULL,
  `telepon_sup` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_sup`
--

INSERT INTO `tb_sup` (`id_sup`, `nama_sup`, `kontak_sup`, `alamat_sup`, `telepon_sup`) VALUES
(1, 'CV.Abadi raya', 'Absentosa.gmail.com', 'Jl. Pekan 5 Pasarbaru km 2 gang sempit 5', '081208828399'),
(3, 'CV Indah Pertiwi', 'Indah@pertiwi.com', 'Jl. Makmur raya', '081202928382'),
(4, 'PT budi beriman sangat', 'Budi@gmail.com', 'Jl. Mekarpati Km 10', '081292039992'),
(5, 'CV. Ayu Senja', 'Santay@gmail.com', 'Pantai Jingga, KM 01', '081202928322'),
(6, 'toko depan rumah', 'toko depan rumah', 'jl.sukarno hatta 2', '082727283796'),
(7, 'cv gunung madu', 'cv gunung madu', 'lampung tengah', '088123456'),
(8, 'cv abcd', 'cv abcd', 'lampung timur', '088256789090'),
(9, 'cv abadi raya', 'cv abadi raya', 'lampung selatan', '08875432190'),
(10, 'cv abcd', 'cv abcd', 'lampung selatan', '088756453232');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `peminjamans`
--
ALTER TABLE `peminjamans`
  ADD PRIMARY KEY (`id_peminjaman`),
  ADD UNIQUE KEY `peminjamans_no_peminjaman_unique` (`no_peminjaman`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `tb_admin`
--
ALTER TABLE `tb_admin`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indexes for table `tb_ajuan`
--
ALTER TABLE `tb_ajuan`
  ADD PRIMARY KEY (`no_ajuan`);

--
-- Indexes for table `tb_barang`
--
ALTER TABLE `tb_barang`
  ADD PRIMARY KEY (`kode_brg`);

--
-- Indexes for table `tb_barang_in`
--
ALTER TABLE `tb_barang_in`
  ADD PRIMARY KEY (`id_brg_in`);

--
-- Indexes for table `tb_barang_out`
--
ALTER TABLE `tb_barang_out`
  ADD PRIMARY KEY (`no_brg_out`);

--
-- Indexes for table `tb_petugas`
--
ALTER TABLE `tb_petugas`
  ADD PRIMARY KEY (`id_petugas`);

--
-- Indexes for table `tb_rak`
--
ALTER TABLE `tb_rak`
  ADD PRIMARY KEY (`id_rak`);

--
-- Indexes for table `tb_sup`
--
ALTER TABLE `tb_sup`
  ADD PRIMARY KEY (`id_sup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `peminjamans`
--
ALTER TABLE `peminjamans`
  MODIFY `id_peminjaman` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tb_admin`
--
ALTER TABLE `tb_admin`
  MODIFY `id_admin` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `tb_ajuan`
--
ALTER TABLE `tb_ajuan`
  MODIFY `no_ajuan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=998;

--
-- AUTO_INCREMENT for table `tb_barang_in`
--
ALTER TABLE `tb_barang_in`
  MODIFY `id_brg_in` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=254125675;

--
-- AUTO_INCREMENT for table `tb_petugas`
--
ALTER TABLE `tb_petugas`
  MODIFY `id_petugas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `tb_rak`
--
ALTER TABLE `tb_rak`
  MODIFY `id_rak` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `tb_sup`
--
ALTER TABLE `tb_sup`
  MODIFY `id_sup` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
