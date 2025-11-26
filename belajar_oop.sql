-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 19, 2025 at 07:24 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `belajar_oop`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_barang`
--

CREATE TABLE `tb_barang` (
  `id_barang` int(11) NOT NULL,
  `kd_barang` varchar(100) NOT NULL,
  `nama_barang` varchar(255) DEFAULT NULL,
  `stok` int(11) DEFAULT NULL,
  `harga_beli` int(11) DEFAULT NULL,
  `harga_jual` int(11) DEFAULT NULL,
  `gambar_produk` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_barang`
--

INSERT INTO `tb_barang` (`id_barang`, `kd_barang`, `nama_barang`, `stok`, `harga_beli`, `harga_jual`, `gambar_produk`) VALUES
(2, 'BRG01', 'Samsung M30s', 7, 2520000, 2700000, '735-samsung m30s.jpg'),
(4, 'BRG02', 'Redmi Note 8', 20, 2200000, 2500000, '784-xiaomi-redmi-note-8-pro-f.jpg'),
(6, 'BRG03', 'Xiaomi Redmi Note 9 Pro', 11, 3200000, 3350000, '220-redmi note 9 pro.jpg'),
(9, 'BRG04', 'Xiaomi Redmi Note 8', 10, 2000000, 2050000, '340-redmi note 8.jpg'),
(10, 'BRG05', 'Vivo X70 Pro', 5, 1800000, 1850000, '1-VivoX70Pro.jpg'),
(11, 'BRG06', 'Asus Zenfone 7 Pro', 6, 3200000, 3350000, '224-asus zenphone 7 pro.png'),
(13, 'BRG07', 'Realme 5 Pro', 11, 3200000, 3350000, '509-realme_realme_5_pro.jpg'),
(15, 'BRG08', 'Axioo Venge Phone 4', 4, 1500000, 1550000, '961-AXIOO_VENGE_2_16GB.jpg'),
(26, 'BRG09', 'Xiaomi Redmi Note 11 Pro 6', 6, 3200000, 3300000, '498-Xiaomi-Redmi-Note.11.Pro-5G.jpg'),
(27, 'BRG10', 'Oppo Reno 6 Pro', 10, 1100000, 1110000, '945-Oppo-Reno-6-5G-FAQs.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int(10) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `tipe_user` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `username`, `password`, `tipe_user`) VALUES
(1, 'admin', 'admin', 'Administrator'),
(2, 'petugas', 'petugas', 'Petugas');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_barang`
--
ALTER TABLE `tb_barang`
  ADD PRIMARY KEY (`id_barang`),
  ADD UNIQUE KEY `kd_barang` (`kd_barang`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_barang`
--
ALTER TABLE `tb_barang`
  MODIFY `id_barang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
