-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 31, 2026 at 05:39 AM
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
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
