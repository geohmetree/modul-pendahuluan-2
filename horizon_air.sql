-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Waktu pembuatan: 30 Okt 2025 pada 02.13
-- Versi server: 10.4.28-MariaDB
-- Versi PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `horizon air`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `Bagasi`
--

CREATE TABLE `Bagasi` (
  `id_bagasi` int(11) NOT NULL,
  `berat` int(11) NOT NULL,
  `ukuran` varchar(5) NOT NULL,
  `warna` varchar(255) NOT NULL,
  `jenis` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `Bagasi`
--

INSERT INTO `Bagasi` (`id_bagasi`, `berat`, `ukuran`, `warna`, `jenis`) VALUES
(1, 20, 'M', 'Hitam', 'Koper'),
(3, 25, 'L', 'Biru', 'Koper'),
(4, 10, 'S', 'Hijau', 'Ransel');

-- --------------------------------------------------------

--
-- Struktur dari tabel `Bandara`
--

CREATE TABLE `Bandara` (
  `id_bandara` int(11) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `kota` varchar(255) NOT NULL,
  `negara` varchar(255) NOT NULL,
  `kode_iata` char(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `Bandara`
--

INSERT INTO `Bandara` (`id_bandara`, `nama`, `kota`, `negara`, `kode_iata`) VALUES
(1, 'Soekarno-Hatta', 'Jakarta', 'Indonesia', 'CGK'),
(2, 'Ngurah Rai', 'Denpasar', 'Indonesia', 'DPS'),
(3, 'Changi', 'Singapore', 'Singapore', 'SIN'),
(4, 'Haneda', 'Tokyo', 'Japan', 'HND');

-- --------------------------------------------------------

--
-- Struktur dari tabel `Bandara_Penerbangan`
--

CREATE TABLE `Bandara_Penerbangan` (
  `id_bandara` int(11) NOT NULL,
  `id_penerbangan` char(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `Bandara_Penerbangan`
--

INSERT INTO `Bandara_Penerbangan` (`id_bandara`, `id_penerbangan`) VALUES
(1, 'FL0001'),
(2, 'FL0002'),
(4, 'FL0004');

-- --------------------------------------------------------

--
-- Struktur dari tabel `Maskapai`
--

CREATE TABLE `Maskapai` (
  `id_maskapai` char(6) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `negara_asal` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `Maskapai`
--

INSERT INTO `Maskapai` (`id_maskapai`, `nama`, `negara_asal`) VALUES
('GA123', 'Garuda Indonesia', 'Indonesia'),
('JL789', 'Japan Airlines', 'Japan'),
('QZ987', 'AirAsia', 'Malaysia'),
('SQ456', 'Singapore Airlines', 'Singapore');

-- --------------------------------------------------------

--
-- Struktur dari tabel `Penerbangan`
--

CREATE TABLE `Penerbangan` (
  `id_penerbangan` char(6) NOT NULL,
  `waktu_keberangkatan` datetime DEFAULT NULL,
  `waktu_sampai` datetime NOT NULL,
  `status_penerbangan` varchar(50) NOT NULL,
  `id_pesawat` char(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `Penerbangan`
--

INSERT INTO `Penerbangan` (`id_penerbangan`, `waktu_keberangkatan`, `waktu_sampai`, `status_penerbangan`, `id_pesawat`) VALUES
('FL0001', '2024-12-15 11:00:00', '2024-12-15 13:30:00', 'Jadwal', 'PKABC1'),
('FL0002', '2024-12-16 08:00:00', '2024-12-16 10:45:00', 'Jadwal', 'PKDEF2'),
('FL0004', '2024-12-18 18:00:00', '2024-12-18 20:30:00', 'Jadwal', 'PKJKL4');

-- --------------------------------------------------------

--
-- Struktur dari tabel `Penumpang`
--

CREATE TABLE `Penumpang` (
  `nik` char(16) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `tanggal_lahir` date NOT NULL,
  `alamat` varchar(255) NOT NULL,
  `no_telepon` varchar(13) NOT NULL,
  `jenis_kelamin` char(1) NOT NULL,
  `kewarganegaraan` varchar(255) NOT NULL,
  `id_bagasi` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `Penumpang`
--

INSERT INTO `Penumpang` (`nik`, `nama`, `tanggal_lahir`, `alamat`, `no_telepon`, `jenis_kelamin`, `kewarganegaraan`, `id_bagasi`) VALUES
('3201123456789012', 'Budi Santoso', '1990-04-15', 'Jl. Merdeka No. 1', '081234567890', 'L', 'Indonesia', 1),
('3403145678901234', 'John Tanaka', '1992-12-05', 'Shibuya, Tokyo', '080123456789', 'L', 'Japan', 3),
('3504156789012345', 'Li Wei', '1995-03-10', 'Orchard Rd, Singapore', '0658123456789', 'L', 'Singapore', 4);

-- --------------------------------------------------------

--
-- Struktur dari tabel `Pesawat`
--

CREATE TABLE `Pesawat` (
  `id_pesawat` char(6) NOT NULL,
  `model` varchar(255) NOT NULL,
  `kapasitas` int(11) NOT NULL,
  `tahun_produksi` char(4) NOT NULL,
  `status_pesawat` varchar(50) NOT NULL,
  `id_maskapai` char(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `Pesawat`
--

INSERT INTO `Pesawat` (`id_pesawat`, `model`, `kapasitas`, `tahun_produksi`, `status_pesawat`, `id_maskapai`) VALUES
('PKABC1', 'Boeing 737', 180, '2018', 'Aktif', 'GA123'),
('PKDEF2', 'Airbus A320', 150, '2020', 'Aktif', 'SQ456'),
('PKGHI3', 'Boeing', 250, '2019', 'Dalam Perawatan', 'JL789'),
('PKJKL4', 'Airbus A330', 280, '2021', 'Aktif', 'QZ987');

-- --------------------------------------------------------

--
-- Struktur dari tabel `Tiket`
--

CREATE TABLE `Tiket` (
  `id_tiket` char(6) NOT NULL,
  `nomor_kursi` char(3) NOT NULL,
  `harga` int(11) NOT NULL,
  `waktu_pembelian` datetime NOT NULL,
  `kelas_penerbangan` varchar(50) NOT NULL,
  `nik` char(16) NOT NULL,
  `id_penerbangan` char(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `Tiket`
--

INSERT INTO `Tiket` (`id_tiket`, `nomor_kursi`, `harga`, `waktu_pembelian`, `kelas_penerbangan`, `nik`, `id_penerbangan`) VALUES
('TIK001', '12A', 1200000, '2024-11-01 08:00:00', 'Ekonomi', '3201123456789012', 'FL0001');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `Bagasi`
--
ALTER TABLE `Bagasi`
  ADD PRIMARY KEY (`id_bagasi`);

--
-- Indeks untuk tabel `Bandara`
--
ALTER TABLE `Bandara`
  ADD PRIMARY KEY (`id_bandara`,`kode_iata`);

--
-- Indeks untuk tabel `Bandara_Penerbangan`
--
ALTER TABLE `Bandara_Penerbangan`
  ADD PRIMARY KEY (`id_bandara`,`id_penerbangan`),
  ADD KEY `id_penerbangan` (`id_penerbangan`);

--
-- Indeks untuk tabel `Maskapai`
--
ALTER TABLE `Maskapai`
  ADD PRIMARY KEY (`id_maskapai`);

--
-- Indeks untuk tabel `Penerbangan`
--
ALTER TABLE `Penerbangan`
  ADD PRIMARY KEY (`id_penerbangan`),
  ADD KEY `id_pesawat` (`id_pesawat`);

--
-- Indeks untuk tabel `Penumpang`
--
ALTER TABLE `Penumpang`
  ADD PRIMARY KEY (`nik`),
  ADD KEY `id_bagasi` (`id_bagasi`);

--
-- Indeks untuk tabel `Pesawat`
--
ALTER TABLE `Pesawat`
  ADD PRIMARY KEY (`id_pesawat`),
  ADD KEY `id_maskapai` (`id_maskapai`);

--
-- Indeks untuk tabel `Tiket`
--
ALTER TABLE `Tiket`
  ADD PRIMARY KEY (`id_tiket`),
  ADD KEY `nik` (`nik`),
  ADD KEY `id_penerbangan` (`id_penerbangan`);

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `Bandara_Penerbangan`
--
ALTER TABLE `Bandara_Penerbangan`
  ADD CONSTRAINT `bandara_penerbangan_ibfk_1` FOREIGN KEY (`id_bandara`) REFERENCES `bandara` (`id_bandara`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bandara_penerbangan_ibfk_2` FOREIGN KEY (`id_penerbangan`) REFERENCES `penerbangan` (`id_penerbangan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `Penerbangan`
--
ALTER TABLE `Penerbangan`
  ADD CONSTRAINT `penerbangan_ibfk_1` FOREIGN KEY (`id_pesawat`) REFERENCES `pesawat` (`id_pesawat`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `Penumpang`
--
ALTER TABLE `Penumpang`
  ADD CONSTRAINT `penumpang_ibfk_1` FOREIGN KEY (`id_bagasi`) REFERENCES `bagasi` (`id_bagasi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `Pesawat`
--
ALTER TABLE `Pesawat`
  ADD CONSTRAINT `pesawat_ibfk_1` FOREIGN KEY (`id_maskapai`) REFERENCES `maskapai` (`id_maskapai`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `Tiket`
--
ALTER TABLE `Tiket`
  ADD CONSTRAINT `tiket_ibfk_1` FOREIGN KEY (`nik`) REFERENCES `Penumpang` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tiket_ibfk_2` FOREIGN KEY (`id_penerbangan`) REFERENCES `penerbangan` (`id_penerbangan`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
