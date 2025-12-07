-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 24, 2022 at 10:56 AM
-- Server version: 10.4.14-MariaDB
-- PHP Version: 7.4.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `telkom`
--

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id_feedback` int(11) NOT NULL,
  `saran` text NOT NULL,
  `rate` varchar(13) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id_feedback`, `saran`, `rate`) VALUES
(12, 'Semoga teknisi bisa lebih cepat mengatasi masalah', '4');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id_pelanggan` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `code` mediumint(50) NOT NULL,
  `status` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`id_pelanggan`, `name`, `email`, `password`, `code`, `status`) VALUES
(16, 'lukman', 'lukmanwijaya077@gmail.com', '$2y$10$3MDYWXV8WxH8gJVZGRmMju./Pm/PsnKUpbszy0VhCnAmV9lBOGcB6', 0, 'verified'),
(17, 'Rizal', 'rizalpercoban1@gmail.com', '$2y$10$6zcJIzE2XmHWmGb25b4ry.iR81noYzCeF8SLL14VXejCtEzHZPkcO', 0, 'verified');

-- --------------------------------------------------------

--
-- Table structure for table `pengaduan`
--

CREATE TABLE `pengaduan` (
  `id_pengaduan` int(11) NOT NULL,
  `tgl_pengaduan` date DEFAULT current_timestamp(),
  `no_pelanggan` varchar(13) NOT NULL,
  `nama_pelanggan` varchar(50) NOT NULL,
  `telepon_pelanggan` varchar(13) NOT NULL,
  `alamat_pelanggan` varchar(200) NOT NULL,
  `isi_laporan` text NOT NULL,
  `foto` varchar(100) NOT NULL,
  `status` enum('0','Proses','Selesai') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pengaduan`
--

INSERT INTO `pengaduan` (`id_pengaduan`, `tgl_pengaduan`, `no_pelanggan`, `nama_pelanggan`, `telepon_pelanggan`, `alamat_pelanggan`, `isi_laporan`, `foto`, `status`) VALUES
(52, '2022-07-07', '161601235100', 'Aswan', '0821529004481', 'Pemangkat', 'Gangguan inet lost wifi', 'modem.jpg', 'Proses'),
(53, '2022-07-07', '162604303924', 'Aswari', '0821529144755', 'Jalan Hasanudin No 4 Pemangkat', 'Modem tulisan lost merah', 'MODEM ZTE.jpg', '0'),
(106, '2022-07-11', '161614204655', 'Anggi Kurniawan', '082153612703', 'Pemangkat jalan hasanudin no 4', 'Gangguan inet lost wifi', 'MODEM ZTE.jpg', 'Proses'),
(108, '2022-07-24', '162619200607', 'anggi', '0821524067171', 'Pemangkat', 'Modem tulisan lost merah', 'Aa.jpg', '0'),
(110, '2022-07-24', '162609204522', 'Ade', '089423432424', 'Pemangkat', 'Tidak ada koneksi inet', 'MODEM ZTE.jpg', '0'),
(112, '2022-07-24', '161601235100', 'Rizal', '082332456721', 'Pemangkat', 'Tidak ada koneksi inet', 'MODEM ZTE.jpg', '0');

-- --------------------------------------------------------

--
-- Table structure for table `petugas`
--

CREATE TABLE `petugas` (
  `id_petugas` int(11) NOT NULL,
  `nama_petugas` varchar(35) NOT NULL,
  `username` varchar(25) NOT NULL,
  `password` varchar(32) NOT NULL,
  `telepon` varchar(13) NOT NULL,
  `level` enum('admin','pimpinan') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `petugas`
--

INSERT INTO `petugas` (`id_petugas`, `nama_petugas`, `username`, `password`, `telepon`, `level`) VALUES
(5, 'Admin', 'admin', '123', '089654234516', 'admin'),
(13, 'Pimpinan', 'pimpinan', '123', '089666434234', 'pimpinan');

-- --------------------------------------------------------

--
-- Table structure for table `tanggapan`
--

CREATE TABLE `tanggapan` (
  `id_tanggapan` int(11) NOT NULL,
  `id_pengaduan` int(11) NOT NULL,
  `tgl_tanggapan` datetime NOT NULL,
  `tanggapan` text NOT NULL,
  `id_petugas` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tanggapan`
--

INSERT INTO `tanggapan` (`id_tanggapan`, `id_pengaduan`, `tgl_tanggapan`, `tanggapan`, `id_petugas`) VALUES
(9, 52, '2022-07-07 06:34:59', 'Teknisi segera kerumah anda', 5),
(10, 106, '2022-07-11 09:28:49', 'teknisi sedang menuju lokasi rumah anda', 5);

-- --------------------------------------------------------

--
-- Table structure for table `tb_datapelanggan`
--

CREATE TABLE `tb_datapelanggan` (
  `id_pelanggan` int(11) NOT NULL,
  `no_pelanggan` varchar(13) NOT NULL,
  `telepon_pelanggan` varchar(13) NOT NULL,
  `status` varchar(8) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `tb_datapelanggan`
--

INSERT INTO `tb_datapelanggan` (`id_pelanggan`, `no_pelanggan`, `telepon_pelanggan`, `status`) VALUES
(1, '162619200607', '0821524067171', 'verified'),
(2, '162619200607', '0821527729999', 'verified'),
(3, '161601235100', '0821529004481', 'verified'),
(4, '162604303924', '0821529144755', 'verified'),
(5, '161601240780', '0821530923181', 'verified'),
(6, '161601219774', '0821535312653', 'verified'),
(7, '161601218890', '0821535353198', 'verified'),
(8, '161614204655', '082153612703', 'verified'),
(9, '162609204522', '089530882060', 'verified'),
(10, '162609203681', '085750146763', 'verified');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id_feedback`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id_pelanggan`) USING BTREE;

--
-- Indexes for table `pengaduan`
--
ALTER TABLE `pengaduan`
  ADD PRIMARY KEY (`id_pengaduan`);

--
-- Indexes for table `petugas`
--
ALTER TABLE `petugas`
  ADD PRIMARY KEY (`id_petugas`);

--
-- Indexes for table `tanggapan`
--
ALTER TABLE `tanggapan`
  ADD PRIMARY KEY (`id_tanggapan`),
  ADD KEY `id_pengaduan` (`id_pengaduan`),
  ADD KEY `id_petugas` (`id_petugas`);

--
-- Indexes for table `tb_datapelanggan`
--
ALTER TABLE `tb_datapelanggan`
  ADD PRIMARY KEY (`id_pelanggan`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id_feedback` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `id_pelanggan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `pengaduan`
--
ALTER TABLE `pengaduan`
  MODIFY `id_pengaduan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=113;

--
-- AUTO_INCREMENT for table `petugas`
--
ALTER TABLE `petugas`
  MODIFY `id_petugas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tanggapan`
--
ALTER TABLE `tanggapan`
  MODIFY `id_tanggapan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tanggapan`
--
ALTER TABLE `tanggapan`
  ADD CONSTRAINT `tanggapan_ibfk_1` FOREIGN KEY (`id_petugas`) REFERENCES `petugas` (`id_petugas`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tanggapan_ibfk_2` FOREIGN KEY (`id_pengaduan`) REFERENCES `pengaduan` (`id_pengaduan`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
