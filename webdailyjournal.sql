-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 11, 2026 at 08:39 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `webdailyjournal`
--

-- --------------------------------------------------------

--
-- Table structure for table `article`
--

CREATE TABLE `article` (
  `id` int NOT NULL,
  `judul` text CHARACTER SET latin1 COLLATE latin1_swedish_ci,
  `isi` text CHARACTER SET latin1 COLLATE latin1_swedish_ci,
  `gambar` text CHARACTER SET latin1 COLLATE latin1_swedish_ci,
  `tanggal` date DEFAULT NULL,
  `username` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `article`
--

INSERT INTO `article` (`id`, `judul`, `isi`, `gambar`, `tanggal`, `username`) VALUES
(1, 'Kampus Negeri Terbaik di Indonesia', 'Universitas Indonesia menduduki Rangking 250 Universitas terbaik di dunia', '20251211095016.jpg', '2025-12-11', 'admin'),
(2, 'Ruang Kelas', 'Ruang kelas yang nyaman untuk belajar', 'kelas.jpg', '2025-12-11', 'admin'),
(3, 'Kelompok Belajar', 'Kelompok belajar untuk meningkatkan kerjasama tim\r\n', 'kelompok.jpg', '2025-12-11', 'admin'),
(4, 'Ruang Lab Komputer', 'This card has supporting text below as a natural lead-in to additional content.', 'lab.jpg', '2025-12-11', 'admin'),
(5, 'Sport Car', 'AMG Mercedes terbaru', '20251211095620.jpg', '2025-12-11', 'admin'),
(6, 'Formula 1', 'Mobil Formula 1 Team Redbull milik Max Verstappen', '20251211094645.jpg', '2025-12-11', 'admin'),
(10, 'Batik ', 'Batik merupakan warisan budaya Indonesia yang telah diakui oleh UNSECO', '20251211095238.jpg', '2025-12-11', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int NOT NULL,
  `tanggal` date DEFAULT NULL,
  `gambar` text COLLATE utf8mb4_general_ci,
  `judul` text COLLATE utf8mb4_general_ci,
  `username` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gallery`
--

INSERT INTO `gallery` (`id`, `tanggal`, `gambar`, `judul`, `username`) VALUES
(1, '2025-01-01', 'gallery1.jpg', 'Kegiatan Belajar Mengajar', 'admin'),
(2, '2025-01-02', 'gallery2.jpg', 'Rapat Dosen', 'admin'),
(3, '2025-01-03', 'gallery3.jpg', 'Wisuda Angkatan 2024', 'admin'),
(4, '2026-01-11', '20260111150702.jpg', 'Kunjungan Industri', 'danny'),
(5, '2026-01-11', '20260111150646.jpg', 'Seminar Nasional', 'danny'),
(6, '2026-01-11', '20260111150636.jpg', 'Lomba Coding', 'danny'),
(7, '2026-01-11', '20260111150531.jpg', 'Max Verstappen', 'danny');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `password` text COLLATE utf8mb4_general_ci NOT NULL,
  `foto` text COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `foto`) VALUES
(1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '20260111150240.jpg'),
(2, 'danny', '21232f297a57a5a743894a0e4a801fc3', '20260111150352.jpg'),
(18, 'user1', '24c9e15e52afc47c225b757e7bee1f9d', ''),
(19, 'user2', '7e58d63b60197ceb55a1c487989a3720', ''),
(20, 'user3', '92877af70a45fd6a2ed7fe81e1236b78', ''),
(21, 'user4', '3f02ebe3d7929b091e3d8ccfde2f3bc6', ''),
(22, 'user5', '0a791842f52a0acfbb3a783378c066b8', ''),
(23, 'user6', 'e4e4ee06934f6d399f0f9f882e8fdb75', ''),
(24, 'user7', '3d82e4070908f2f8e8a1365b8b233f60', ''),
(25, 'user8', '7e9cfcf23743c09a01e85df65e3e8ddf', ''),
(26, 'user9', '23b7d00e50c8f54dbd2e9e273af5fcee', ''),
(27, 'user10', '09a30c41e43578aefd0e7bae30576b72', '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `article`
--
ALTER TABLE `article`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
