-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 28, 2026 at 11:10 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_sipet`
--

-- --------------------------------------------------------

--
-- Table structure for table `guru`
--

CREATE TABLE `guru` (
  `id_guru` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `nomor_hp` varchar(20) DEFAULT NULL,
  `jurusan_binaan` varchar(50) DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `guru`
--

INSERT INTO `guru` (`id_guru`, `nama`, `nomor_hp`, `jurusan_binaan`, `id_user`) VALUES
(1, 'Guru Pembina RPL', '081234000001', 'RPL', 5),
(2, 'Guru Pembina TKJ', '081234000002', 'TKJ', NULL),
(3, 'Guru Pembina PRF', '081234000003', 'PRF', NULL),
(4, 'Guru Pembina DKV', '081234000004', 'DKV', NULL),
(5, 'Guru Pembina PM', '081234000005', 'PM', NULL),
(6, 'Guru Pembina TSM', '081234000006', 'TSM', NULL),
(7, 'Guru Pembina DPIB', '081234000007', 'DPIB', NULL),
(8, 'Guru Pembina TKP', '081234000008', 'TKP', NULL),
(9, 'Guru Pembina TITL', '081234000009', 'TITL', NULL),
(10, 'Guru Pembina TKR', '081234000010', 'TKR', NULL),
(11, 'Guru Pembina TPTUP', '081234000011', 'TPTUP', NULL),
(12, 'Guru Pembina TEIN', '081234000012', 'TEIN', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `jurusan`
--

CREATE TABLE `jurusan` (
  `id_jurusan` int(11) NOT NULL,
  `nama_jurusan` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jurusan`
--

INSERT INTO `jurusan` (`id_jurusan`, `nama_jurusan`) VALUES
(1, 'RPL'),
(3, 'TKJ'),
(4, 'PRF'),
(5, 'DKV'),
(6, 'PM'),
(7, 'TSM'),
(8, 'DPIB'),
(9, 'TKP'),
(10, 'TITL'),
(11, 'TKR'),
(12, 'TPTUP'),
(13, 'TEIN');

-- --------------------------------------------------------

--
-- Table structure for table `kelas`
--

CREATE TABLE `kelas` (
  `id_kelas` int(11) NOT NULL,
  `nama_kelas` varchar(50) DEFAULT NULL,
  `id_jurusan` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kelas`
--

INSERT INTO `kelas` (`id_kelas`, `nama_kelas`, `id_jurusan`) VALUES
(1, 'XI RPL 1', 1),
(2, 'XI RPL 2', 1),
(3, 'XI TKJ 1', 3),
(4, 'XI TKJ 2', 3),
(5, 'XI TKJ 3', 3),
(6, 'XI DKV 1', 5),
(7, 'XI DKV 2', 5),
(8, 'XI DKV 3', 5),
(9, 'XI PRF', 4),
(10, 'XI TSM 1', 7),
(11, 'XI TSM 2', 7),
(12, 'XI TEIN 1', 13),
(13, 'XI TEIN 2', 13),
(14, 'XI TKR 1', 11),
(15, 'XI TKR 2', 11),
(16, 'XI DPIB 1', 8),
(17, 'XI DPIB 2', 8),
(18, 'XI DPIB 3', 8),
(19, 'XI TKP 1', 9),
(20, 'XI TKP 2', 9),
(21, 'XI TKP 3', 9),
(22, 'XI TPTUP 1', 12),
(23, 'XI TPTUP 2', 12),
(24, 'XI TPTUP 3', 12),
(25, 'XI TITL 1', 10),
(26, 'XI TITL 2', 10),
(27, 'XI TITL 3', 10),
(28, 'XI PM 1', 6);

-- --------------------------------------------------------

--
-- Table structure for table `laporan_masalah`
--

CREATE TABLE `laporan_masalah` (
  `id_masalah` int(11) NOT NULL,
  `id_siswa` int(11) DEFAULT NULL,
  `id_kelas` int(11) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `foto_pelanggaran` varchar(255) DEFAULT NULL,
  `tanggal` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laporan_masalah`
--

INSERT INTO `laporan_masalah` (`id_masalah`, `id_siswa`, `id_kelas`, `deskripsi`, `foto_pelanggaran`, `tanggal`) VALUES
(27, NULL, NULL, 'kasuma ga piket', NULL, '2026-05-25'),
(28, NULL, NULL, 'ada yang ga piket', NULL, '2026-05-25');

-- --------------------------------------------------------

--
-- Table structure for table `laporan_piket`
--

CREATE TABLE `laporan_piket` (
  `id_laporan` int(11) NOT NULL,
  `id_siswa` int(11) DEFAULT NULL,
  `id_kelas` int(11) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `foto_sebelum` varchar(255) DEFAULT NULL,
  `foto_sesudah` varchar(255) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `status` enum('menunggu','disetujui','ditolak') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laporan_piket`
--

INSERT INTO `laporan_piket` (`id_laporan`, `id_siswa`, `id_kelas`, `tanggal`, `foto_sebelum`, `foto_sesudah`, `keterangan`, `foto`, `status`) VALUES
(4, 1, 1, '2026-05-17', '1779042813_1511439-cat-hd-wallpaper-and-background.png', NULL, 'g', NULL, 'disetujui'),
(15, NULL, NULL, '2026-05-24', '1779621687_6a12df375bfb7.gif', NULL, 'hai', NULL, 'disetujui'),
(16, 2, 1, '2026-05-24', '1779622286_6a12e18e56458.jpeg', NULL, 'gggg', NULL, 'disetujui'),
(17, NULL, NULL, '2026-05-24', '1779625690_6a12eeda3c8a4.png', NULL, 'njbdwjwbdjdw', NULL, 'disetujui'),
(18, NULL, NULL, '2026-05-24', '1779656079_6a13658f51112.jpeg', NULL, 'menyapu prf', NULL, 'disetujui'),
(19, NULL, NULL, '2026-05-24', '1779657769_6a136c29d7501.jpg', NULL, 'hai', NULL, 'disetujui'),
(20, NULL, NULL, '2026-05-24', '1779661674_6a137b6ac8513.jpeg', NULL, 'hai', NULL, 'disetujui'),
(21, NULL, NULL, '2026-05-24', '1779665319_6a1389a7bf005.jpeg', NULL, 'yazh', NULL, 'disetujui'),
(22, NULL, 17, '2026-05-25', '1779672294_6a13a4e6600d0.jpeg', NULL, 'gaaa', NULL, 'disetujui'),
(23, NULL, 18, '2026-05-25', '1779674655_6a13ae1f68b9b.png', NULL, 'haii', NULL, 'disetujui'),
(24, NULL, 6, '2026-05-25', '1779687359_6a13dfbf609d1.jpeg', NULL, 'mengepel', NULL, 'disetujui'),
(25, NULL, 1, '2026-05-25', '1779692159_6a13f27f4a616.jpeg', NULL, 'menyapu', NULL, 'ditolak');

-- --------------------------------------------------------

--
-- Table structure for table `perangkat_kelas`
--

CREATE TABLE `perangkat_kelas` (
  `id_perangkat` int(11) NOT NULL,
  `id_kelas` int(11) DEFAULT NULL,
  `ketua_kelas` varchar(100) DEFAULT NULL,
  `kontak_ketua` varchar(20) DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `perangkat_kelas`
--

INSERT INTO `perangkat_kelas` (`id_perangkat`, `id_kelas`, `ketua_kelas`, `kontak_ketua`, `id_user`, `no_hp`) VALUES
(4, 1, 'Ketua XI RPL 1', '08100000001', 4, NULL),
(5, 2, 'Ketua XI RPL 2', '08100000002', 11, NULL),
(6, 3, 'Ketua XI TKJ 1', '08100000003', 12, NULL),
(7, 4, 'Ketua XI TKJ 2', '08100000004', 13, NULL),
(8, 5, 'Ketua XI TKJ 3', '08100000005', 14, NULL),
(9, 6, 'Ketua XI DKV 1', '08100000006', 15, NULL),
(10, 7, 'Ketua XI DKV 2', '08100000007', 16, NULL),
(11, 8, 'Ketua XI DKV 3', '08100000008', 17, NULL),
(12, 9, 'Ketua XI PRF', '08100000009', 18, NULL),
(13, 10, 'Ketua XI TSM 1', '08100000010', 19, NULL),
(14, 11, 'Ketua XI TSM 2', '08100000011', 20, NULL),
(15, 12, 'Ketua XI TEIN 1', '08100000012', 21, NULL),
(16, 13, 'Ketua XI TEIN 2', '08100000013', 22, NULL),
(17, 14, 'Ketua XI TKR 1', '08100000014', 23, NULL),
(18, 15, 'Ketua XI TKR 2', '08100000015', 24, NULL),
(19, 16, 'Ketua XI DPIB 1', '08100000016', 25, NULL),
(20, 17, 'Ketua XI DPIB 2', '08100000017', 26, NULL),
(21, 18, 'Ketua XI DPIB 3', '08100000018', 27, NULL),
(22, 19, 'Ketua XI TKP 1', '08100000019', 28, NULL),
(23, 20, 'Ketua XI TKP 2', '08100000020', 29, NULL),
(24, 21, 'Ketua XI TKP 3', '08100000021', 30, NULL),
(25, 22, 'Ketua XI TPTUP 1', '08100000022', 31, NULL),
(26, 23, 'Ketua XI TPTUP 2', '08100000023', 32, NULL),
(27, 24, 'Ketua XI TPTUP 3', '08100000024', 33, NULL),
(28, 25, 'Ketua XI TITL 1', '08100000025', 34, NULL),
(29, 26, 'Ketua XI TITL 2', '08100000026', 35, NULL),
(30, 27, 'Ketua XI TITL 3', '08100000027', 36, NULL),
(31, 1, 'Kasuma', '081398765432', 4, NULL),
(32, 28, 'Ketua XI PM 1', NULL, 37, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `siswa`
--

CREATE TABLE `siswa` (
  `id_siswa` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `id_kelas` int(11) DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `siswa`
--

INSERT INTO `siswa` (`id_siswa`, `nama`, `id_kelas`, `id_user`, `no_hp`) VALUES
(1, 'Tristan Effendy', 1, 1, NULL),
(2, 'Kasuma', 1, 4, '081398765432');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `pin` varchar(10) DEFAULT NULL,
  `role` enum('siswa','ketua_kelas','guru') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `username`, `password`, `pin`, `role`) VALUES
(1, 'tristan', '32351', NULL, 'siswa'),
(4, 'kasuma', '32316', NULL, 'ketua_kelas'),
(5, 'guru', 'Smkn1Dps@2026', '9988', 'guru'),
(6, 'ketua_rpl1', '12345', NULL, 'ketua_kelas'),
(8, 'kasuma', '32316', NULL, 'ketua_kelas'),
(9, 'nuvo', '32570', NULL, 'ketua_kelas'),
(10, 'wahyu', '31935', NULL, 'ketua_kelas'),
(11, 'ketua_rpl2', '12345', NULL, 'ketua_kelas'),
(12, 'ketua_tkj1', '12345', NULL, 'ketua_kelas'),
(13, 'ketua_tkj2', '12345', NULL, 'ketua_kelas'),
(14, 'ketua_tkj3', '12345', NULL, 'ketua_kelas'),
(15, 'ketua_dkv1', '12345', NULL, 'ketua_kelas'),
(16, 'ketua_dkv2', '12345', NULL, 'ketua_kelas'),
(17, 'ketua_dkv3', '12345', NULL, 'ketua_kelas'),
(18, 'ketua_prf', '12345', NULL, 'ketua_kelas'),
(19, 'ketua_tsm1', '12345', NULL, 'ketua_kelas'),
(20, 'ketua_tsm2', '12345', NULL, 'ketua_kelas'),
(21, 'ketua_tein1', '12345', NULL, 'ketua_kelas'),
(22, 'ketua_tein2', '12345', NULL, 'ketua_kelas'),
(23, 'ketua_tkr1', '12345', NULL, 'ketua_kelas'),
(24, 'ketua_tkr2', '12345', NULL, 'ketua_kelas'),
(25, 'ketua_dpib1', '12345', NULL, 'ketua_kelas'),
(26, 'ketua_dpib2', '12345', NULL, 'ketua_kelas'),
(27, 'ketua_dpib3', '12345', NULL, 'ketua_kelas'),
(28, 'ketua_tkp1', '12345', NULL, 'ketua_kelas'),
(29, 'ketua_tkp2', '12345', NULL, 'ketua_kelas'),
(30, 'ketua_tkp3', '12345', NULL, 'ketua_kelas'),
(31, 'ketua_tptup1', '12345', NULL, 'ketua_kelas'),
(32, 'ketua_tptup2', '12345', NULL, 'ketua_kelas'),
(33, 'ketua_tptup3', '12345', NULL, 'ketua_kelas'),
(34, 'ketua_titl1', '12345', NULL, 'ketua_kelas'),
(35, 'ketua_titl2', '12345', NULL, 'ketua_kelas'),
(36, 'ketua_titl3', '12345', NULL, 'ketua_kelas'),
(37, 'ketua_pm1', '12345', NULL, 'ketua_kelas');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `guru`
--
ALTER TABLE `guru`
  ADD PRIMARY KEY (`id_guru`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `jurusan`
--
ALTER TABLE `jurusan`
  ADD PRIMARY KEY (`id_jurusan`);

--
-- Indexes for table `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id_kelas`),
  ADD KEY `id_jurusan` (`id_jurusan`);

--
-- Indexes for table `laporan_masalah`
--
ALTER TABLE `laporan_masalah`
  ADD PRIMARY KEY (`id_masalah`),
  ADD KEY `id_siswa` (`id_siswa`),
  ADD KEY `id_kelas` (`id_kelas`);

--
-- Indexes for table `laporan_piket`
--
ALTER TABLE `laporan_piket`
  ADD PRIMARY KEY (`id_laporan`),
  ADD KEY `id_siswa` (`id_siswa`),
  ADD KEY `id_kelas` (`id_kelas`);

--
-- Indexes for table `perangkat_kelas`
--
ALTER TABLE `perangkat_kelas`
  ADD PRIMARY KEY (`id_perangkat`),
  ADD KEY `id_kelas` (`id_kelas`),
  ADD KEY `perangkat_kelas_ibfk_2` (`id_user`);

--
-- Indexes for table `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`id_siswa`),
  ADD KEY `id_kelas` (`id_kelas`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `guru`
--
ALTER TABLE `guru`
  MODIFY `id_guru` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `jurusan`
--
ALTER TABLE `jurusan`
  MODIFY `id_jurusan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id_kelas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `laporan_masalah`
--
ALTER TABLE `laporan_masalah`
  MODIFY `id_masalah` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `laporan_piket`
--
ALTER TABLE `laporan_piket`
  MODIFY `id_laporan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `perangkat_kelas`
--
ALTER TABLE `perangkat_kelas`
  MODIFY `id_perangkat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `siswa`
--
ALTER TABLE `siswa`
  MODIFY `id_siswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `guru`
--
ALTER TABLE `guru`
  ADD CONSTRAINT `guru_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`) ON DELETE SET NULL;

--
-- Constraints for table `kelas`
--
ALTER TABLE `kelas`
  ADD CONSTRAINT `kelas_ibfk_1` FOREIGN KEY (`id_jurusan`) REFERENCES `jurusan` (`id_jurusan`);

--
-- Constraints for table `laporan_masalah`
--
ALTER TABLE `laporan_masalah`
  ADD CONSTRAINT `laporan_masalah_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`);

--
-- Constraints for table `laporan_piket`
--
ALTER TABLE `laporan_piket`
  ADD CONSTRAINT `laporan_piket_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`);

--
-- Constraints for table `perangkat_kelas`
--
ALTER TABLE `perangkat_kelas`
  ADD CONSTRAINT `perangkat_kelas_ibfk_1` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`),
  ADD CONSTRAINT `perangkat_kelas_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`);

--
-- Constraints for table `siswa`
--
ALTER TABLE `siswa`
  ADD CONSTRAINT `siswa_ibfk_1` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`),
  ADD CONSTRAINT `siswa_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
