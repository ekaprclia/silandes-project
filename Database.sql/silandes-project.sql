-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Des 8, 2025 at 08:03 AM
-- Server version: 10.1.38-MariaDB
-- PHP Version: 5.6.40

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `silandes-project`
--

CREATE TABLE `data_request_skd` (
  `id_request_skd` int(11) NOT NULL,
  `nik` varchar(16) NOT NULL,
  `tanggal_request` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `scan_ktp` text NOT NULL,
  `scan_kk` text NOT NULL,
  `keperluan` varchar(20) NOT NULL,
  `keterangan` varchar(50) NOT NULL DEFAULT 'Data sedang diperiksa oleh Staf',
  `request` varchar(20) NOT NULL DEFAULT 'DOMISILI',
  `status` int(11) NOT NULL DEFAULT '0',
  `acc` date NOT NULL,
  `no_surat` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `data_request_skd` (`id_request_skd`, `nik`, `tanggal_request`, `scan_ktp`, `scan_kk`, `keperluan`, `keterangan`, `request`, `status`, `acc`, `no_surat`) VALUES
(1, '1414', '2025-03-17 04:18:24', '511309290.jpg', '1966820797.jpg', 'Sekolah', 'Surat dicetak, bisa diambil!', 'DOMISILI', 3, '2025-03-17', '120');

CREATE TABLE `data_request_skp` (
  `id_request_skp` int(11) NOT NULL,
  `nik` varchar(16) NOT NULL,
  `tanggal_request` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `scan_ktp` text NOT NULL,
  `scan_kk` text NOT NULL,
  `keperluan` varchar(30) NOT NULL,
  `keterangan` varchar(50) NOT NULL DEFAULT 'Data sedang diperiksa oleh Staf',
  `request` varchar(20) NOT NULL DEFAULT 'LAINNYA',
  `status` int(11) NOT NULL DEFAULT '0',
  `acc` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

CREATE TABLE `data_request_sktm` (
  `id_request_sktm` int(11) NOT NULL,
  `nik` varchar(16) NOT NULL,
  `tanggal_request` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `scan_ktp` text NOT NULL,
  `scan_kk` text NOT NULL,
  `keperluan` varchar(30) NOT NULL,
  `request` varchar(20) NOT NULL DEFAULT 'TIDAK MAMPU',
  `keterangan` varchar(50) NOT NULL DEFAULT 'Data sedang diperiksa oleh Staf',
  `status` int(11) NOT NULL DEFAULT '0',
  `acc` date NOT NULL,
  `no_surat` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `data_request_sktm` (`id_request_sktm`, `nik`, `tanggal_request`, `scan_ktp`, `scan_kk`, `keperluan`, `request`, `keterangan`, `status`, `acc`, `no_surat`) VALUES
(51, '1414', '2025-03-16 23:50:18', '11462.jpg', '5255.jpg', 'Bantuan Anak Sekolah', 'TIDAK MAMPU', 'Surat dicetak, bisa diambil!', 3, '2025-03-17', '12');

CREATE TABLE `data_request_sku` (
  `id_request_sku` int(11) NOT NULL,
  `nik` varchar(16) NOT NULL,
  `tanggal_request` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `scan_ktp` text NOT NULL,
  `scan_kk` text NOT NULL,
  `usaha` varchar(30) NOT NULL,
  `keperluan` varchar(30) NOT NULL,
  `keterangan` varchar(50) NOT NULL DEFAULT 'Data sedang diperiksa oleh Staf',
  `request` varchar(20) NOT NULL DEFAULT 'USAHA',
  `status` int(11) NOT NULL DEFAULT '0',
  `acc` date NOT NULL,
  `no_surat` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `data_request_sku` (`id_request_sku`, `nik`, `tanggal_request`, `scan_ktp`, `scan_kk`, `usaha`, `keperluan`, `keterangan`, `request`, `status`, `acc`, `no_surat`) VALUES
(10, '1414', '2025-03-17 00:28:22', '9688.jpg', '7473.jpg', 'Ternak Ayam', 'Program Bantuan', 'Surat dicetak, bisa diambil!', 'USAHA', 3, '2025-03-17', '45');

CREATE TABLE `data_user` (
  `nik` varchar(16) NOT NULL,
  `password` varchar(225) NOT NULL,
  `hak_akses` varchar(225) NOT NULL,
  `nama` varchar(30) NOT NULL,
  `tanggal_lahir` date NOT NULL,
  `tempat_lahir` varchar(30) NOT NULL,
  `jekel` varchar(20) NOT NULL,
  `agama` varchar(20) NOT NULL,
  `alamat` text NOT NULL,
  `telepon` varchar(13) NOT NULL,
  `status_warga` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `data_user` (`nik`, `password`, `hak_akses`, `nama`, `tanggal_lahir`, `tempat_lahir`, `jekel`, `agama`, `alamat`, `telepon`, `status_warga`) VALUES
('1414', '112', 'Pemohon', 'Budiman', '2003-03-05', 'Yogyakarta', 'Laki-Laki', 'Islam', 'Sleman', '0865656565656', 'Kerja'),
('123', '123', 'Staf', 'Staf', '1999-03-10', 'Yogyakarta', 'Laki-Laki', '', 'Sleman', '081234567899', 'Kerja'),
('34', '123', 'Lurah', 'Wijaya', '1991-02-14', 'Yogyakarta', 'Laki-Laki', '', 'Sleman', '08232121212', 'Kerja');

CREATE TABLE `pengumuman` (
  `id_pengumuman` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `isi` text NOT NULL,
  `poto` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `pengumuman` (`id_pengumuman`, `judul`, `isi`, `poto`) VALUES
(1, 'Mengenal SilanDes', 'SiLanDes (Sistem Layanan Desa) adalah platform/aplikasi berbasis web yang digunakan untuk mempermudah pelayanan administrasi surat di tingkat desa. Sistem ini memungkinkan warga mengajukan permohonan pembuatan surat secara online tanpa harus datang ke kantor desa. Sementara administrasi desa (staff/lurah) dapat memeriksa permohonan, memverifikasi data, menerbitkan surat, dan mengarsipkan surat.', '1853936947.jpg'),
(2, 'Lebih Mengenal Sleman', 'Kabupaten Sleman merupakan salah satu wilayah di Daerah Istimewa Yogyakarta yang terletak di bagian utara kota. Sleman dikenal sebagai daerah yang maju dan berkembang pesat, dengan kombinasi antara kawasan pendidikan, pusat ekonomi, wisata alam, hingga lingkungan pedesaan yang tetap produktif. Wilayah ini memiliki 17 kecamatan dan menjadi salah satu pusat pertumbuhan terbesar di DIY.

Sleman juga dikenal sebagai daerah penghubung antara kawasan perkotaan Yogyakarta dan daerah pegunungan Merapi. Selain itu, banyak perguruan tinggi, pusat perdagangan, serta destinasi wisata budaya dan alam berada di Sleman, menjadikannya wilayah yang aktif dan dinamis. Produk unggulan daerah ini adalah salak pondoh yang telah menjadi ikon Sleman.

Dengan potensi wisata, pendidikan, ekonomi, dan budaya yang terus berkembang, Sleman menjadi salah satu wilayah yang modern namun tetap menjaga kearifan lokal. Inilah yang menjadikan Sleman sebagai tempat yang menarik untuk dikunjungi, dihuni, maupun dikembangkan.', '1774244367.jpg');

CREATE TABLE `profil` (
  `id_profil` int(11) NOT NULL,
  `text` text NOT NULL,
  `poto` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `profil` (`id_profil`, `text`, `poto`) VALUES
(1, 'Kabupaten Sleman merupakan salah satu wilayah di Daerah Istimewa Yogyakarta yang terletak di bagian utara kota. Sleman dikenal sebagai daerah yang maju dan berkembang pesat, dengan kombinasi antara kawasan pendidikan, pusat ekonomi, wisata alam, hingga lingkungan pedesaan yang tetap produktif. Wilayah ini memiliki 17 kecamatan dan menjadi salah satu pusat pertumbuhan terbesar di DIY. Sleman juga dikenal sebagai daerah penghubung antara kawasan perkotaan Yogyakarta dan daerah pegunungan Merapi. Selain itu, banyak perguruan tinggi, pusat perdagangan, serta destinasi wisata budaya dan alam berada di Sleman, menjadikannya wilayah yang aktif dan dinamis. Produk unggulan daerah ini adalah salak pondoh yang telah menjadi ikon Sleman. Dengan potensi wisata, pendidikan, ekonomi, dan budaya yang terus berkembang, Sleman menjadi salah satu wilayah yang modern namun tetap menjaga kearifan lokal. Inilah yang menjadikan Sleman sebagai tempat yang menarik untuk dikunjungi, dihuni, maupun dikembangkan.', '511956055.jpg'),
(2, 'Profil kedua', 'foto2.jpg');

ALTER TABLE `data_request_skd`
  ADD PRIMARY KEY (`id_request_skd`),
  ADD KEY `id_pemohon` (`nik`);

ALTER TABLE `data_request_skp`
  ADD PRIMARY KEY (`id_request_skp`),
  ADD KEY `id_pemohon` (`nik`);

ALTER TABLE `data_request_sktm`
  ADD PRIMARY KEY (`id_request_sktm`),
  ADD KEY `id_pemohon` (`nik`);

ALTER TABLE `data_request_sku`
  ADD PRIMARY KEY (`id_request_sku`),
  ADD KEY `id_pemohon` (`nik`);

ALTER TABLE `data_user`
  ADD PRIMARY KEY (`nik`);

ALTER TABLE `pengumuman`
  ADD PRIMARY KEY (`id_pengumuman`);

ALTER TABLE `profil`
  ADD PRIMARY KEY (`id_profil`);

ALTER TABLE `data_request_skd`
  MODIFY `id_request_skd` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

ALTER TABLE `data_request_skp`
  MODIFY `id_request_skp` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `data_request_sktm`
  MODIFY `id_request_sktm` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

ALTER TABLE `data_request_sku`
  MODIFY `id_request_sku` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

ALTER TABLE `pengumuman`
  MODIFY `id_pengumuman` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

ALTER TABLE `profil`
  MODIFY `id_profil` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

ALTER TABLE `data_request_skd`
  ADD CONSTRAINT `data_request_skd_ibfk_1` FOREIGN KEY (`nik`) REFERENCES `data_user` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `data_request_skp`
  ADD CONSTRAINT `data_request_skp_ibfk_1` FOREIGN KEY (`nik`) REFERENCES `data_user` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `data_request_sktm`
  ADD CONSTRAINT `data_request_sktm_ibfk_1` FOREIGN KEY (`nik`) REFERENCES `data_user` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `data_request_sku`
  ADD CONSTRAINT `data_request_sku_ibfk_1` FOREIGN KEY (`nik`) REFERENCES `data_user` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
