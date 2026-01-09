-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 08 Jan 2026 pada 19.00
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `warga_legenda`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `akun_warga`
--

CREATE TABLE `akun_warga` (
  `id` int(11) NOT NULL,
  `nik` char(16) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  `id_sekretaris` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `akun_warga`
--

INSERT INTO `akun_warga` (`id`, `nik`, `username`, `password`, `role`, `id_sekretaris`) VALUES
(2, '3171010100010002', 'SitiAminah', '3171010100010002', 'user', NULL),
(3, '3171010100010003', 'AndiSantoso', '3171010100010003', 'user', NULL),
(4, '3171010100010004', 'AyuSantoso', '3171010100010004', 'user', NULL),
(5, '3275010109000021', 'AndikaSaputra', '3275010109000021', 'user', NULL),
(6, '3275010109000022', 'YuniMarlina', '3275010109000022', 'user', NULL),
(7, '3275010109000023', 'RendiKurniawan', '3275010109000023', 'user', NULL),
(8, '3275010109000024', 'SalsaPutri', '3275010109000024', 'user', NULL),
(9, '3275010109000025', 'RianPratama', '3275010109000025', 'user', NULL),
(10, '3275010109000026', 'WulanSari', '3275010109000026', 'user', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `keluarga`
--

CREATE TABLE `keluarga` (
  `id_keluarga` int(11) NOT NULL,
  `no_kk` char(16) NOT NULL,
  `kepala_keluarga` varchar(50) NOT NULL,
  `alamat_domisil` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `keluarga`
--

INSERT INTO `keluarga` (`id_keluarga`, `no_kk`, `kepala_keluarga`, `alamat_domisil`) VALUES
(21, '1212121212121212', 'arif', 'Perumahan Legenda Blok A No 1'),
(23, '1245241524152451', 'Budi aja', 'batam'),
(1, '3171010100010000', 'Budi Santoso', 'Perumahan Legenda Blok A No 1'),
(2, '3275010109000021', 'Andika Saputra', 'Kosan Pak Jono No 21'),
(3, '3275010109000022', 'Yuni Marlina', 'Kosan Pak Jono No 22'),
(4, '3275010109000023', 'Rendi Kurniawan', 'Kosan Bu Rina No 23'),
(5, '3275010109000024', 'Salsa Putri', 'Kosan Bu Rina No 24'),
(6, '3275010109000025', 'Rian Pratama', 'Kosan Pak Darto No 25'),
(7, '3275010109000026', 'Wulan Sari', 'Kosan Pak Darto No 26');

-- --------------------------------------------------------

--
-- Struktur dari tabel `riwayat_administrasi`
--

CREATE TABLE `riwayat_administrasi` (
  `id_riwayat` int(11) NOT NULL,
  `id_surat` int(11) NOT NULL,
  `nama_pengaju` varchar(50) DEFAULT NULL,
  `tanggal_setuju` date DEFAULT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `tanggal_tolak` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `riwayat_administrasi`
--

INSERT INTO `riwayat_administrasi` (`id_riwayat`, `id_surat`, `nama_pengaju`, `tanggal_setuju`, `tanggal_selesai`, `tanggal_tolak`) VALUES
(1, 22, 'Siti Aminah', '2026-01-02', '2026-01-02', NULL),
(2, 20, 'Siti Aminah', '2026-01-02', '2026-01-02', NULL),
(3, 21, 'Siti Aminah', '2026-01-02', '2026-01-02', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `sekretaris_rt_rw`
--

CREATE TABLE `sekretaris_rt_rw` (
  `id_sekretaris` int(11) NOT NULL,
  `nama_sekretaris` varchar(50) NOT NULL,
  `nik_sekretaris` char(16) NOT NULL,
  `kk_sekretaris` char(16) NOT NULL,
  `alamat_sekretaris` varchar(100) NOT NULL,
  `no_telp` varchar(20) NOT NULL,
  `no_rt` char(3) DEFAULT NULL,
  `no_rw` char(3) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('rw','rt1','rt2','rt3') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `sekretaris_rt_rw`
--

INSERT INTO `sekretaris_rt_rw` (`id_sekretaris`, `nama_sekretaris`, `nik_sekretaris`, `kk_sekretaris`, `alamat_sekretaris`, `no_telp`, `no_rt`, `no_rw`, `username`, `password`, `role`) VALUES
(1, 'Andi Prasetyo', '3276011509980001', '3276011209980005', 'Jl. Melati Blok A1 No. 02', '081234567890', '03', '01', 'sekretarisrw', 'rw123', 'rw'),
(2, 'Budi Santosa', '3276012004010007', '3276011504010009', 'Jl. Melati Blok B2 No. 10', '082198765432', '01', '01', 'sekretarisrt1', 'rt1', 'rt1'),
(3, 'Citra Lestari', '3276011207850004', '3276010907850010', 'Jl. Melati Blok C3 No. 07', '083145672198', '02', '01', 'sekretarisrt2', 'rt2', 'rt2'),
(4, 'Dedi Hartanto', '3276013009930003', '3276012509930008', 'Jl. Melati Blok D4 No. 12', '085289771234', '03', '01', 'sekretarisrt3', 'rt3', 'rt3');

-- --------------------------------------------------------

--
-- Struktur dari tabel `surat_pengantar`
--

CREATE TABLE `surat_pengantar` (
  `id_surat` int(11) NOT NULL,
  `nik` char(16) NOT NULL,
  `tujuan_pengajuan` varchar(100) NOT NULL,
  `tanggal_pengajuan` date NOT NULL,
  `fc_ktp` varchar(255) NOT NULL,
  `fc_kk` varchar(255) NOT NULL,
  `status_pengajuan` enum('Diajukan','Disetujui RT','Ditolak RT',' Disetujui RW','Ditolak RW','selesai') NOT NULL,
  `id_sekretaris` int(11) DEFAULT NULL,
  `catatan_tolak` text DEFAULT NULL,
  `catatan_selesai` text DEFAULT NULL,
  `catatan_disetujui_rt` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `surat_pengantar`
--

INSERT INTO `surat_pengantar` (`id_surat`, `nik`, `tujuan_pengajuan`, `tanggal_pengajuan`, `fc_ktp`, `fc_kk`, `status_pengajuan`, `id_sekretaris`, `catatan_tolak`, `catatan_selesai`, `catatan_disetujui_rt`) VALUES
(20, '3171010100010002', 'Pembuatan SKCK', '2026-01-02', '../../storage/fotocopy/KTP/1.png', '../../storage/fotocopy/KK/1.jpg', 'selesai', 2, NULL, 'Silahkan Pilih aksi untuk mengunduh surat', 'Menunggu Persetujuan RW'),
(21, '3171010100010002', 'Pengurusan SKTM', '2026-01-02', '../../storage/fotocopy/KTP/1.jpg', '../../storage/fotocopy/KK/1.png', 'selesai', 2, NULL, 'Silahkan Pilih aksi untuk mengunduh surat', 'Menunggu Persetujuan RW'),
(22, '3171010100010002', 'Perubahan KK', '2026-01-02', '../../../storage/fotocopy/KTP/1.jpg', '../../../storage/fotocopy/KK/1.jpg', 'selesai', 2, NULL, 'Silahkan Pilih aksi untuk mengunduh surat', 'Menunggu Persetujuan RW');

-- --------------------------------------------------------

--
-- Struktur dari tabel `warga`
--

CREATE TABLE `warga` (
  `id` int(11) NOT NULL,
  `nik` char(16) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `umur` char(2) DEFAULT NULL,
  `no_telp` varchar(15) DEFAULT NULL,
  `no_rt` varchar(5) DEFAULT NULL,
  `no_rw` varchar(5) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `agama` varchar(30) DEFAULT NULL,
  `tempat_lahir` varchar(50) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` varchar(15) DEFAULT NULL,
  `NO_KK` char(16) DEFAULT NULL,
  `status` varchar(50) NOT NULL,
  `status_kepemilikan` varchar(50) NOT NULL,
  `kepemilikan` varchar(100) NOT NULL,
  `pendidikan` varchar(5) NOT NULL,
  `pekerjaan` varchar(100) NOT NULL,
  `kawin` varchar(20) NOT NULL,
  `hubungan` varchar(20) NOT NULL,
  `kewarganegaraan` varchar(10) NOT NULL,
  `no_paspor` varchar(15) NOT NULL,
  `KITAS` varchar(20) NOT NULL,
  `ayah` varchar(50) NOT NULL,
  `ibu` varchar(50) NOT NULL,
  `id_sekretaris` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `warga`
--

INSERT INTO `warga` (`id`, `nik`, `nama`, `umur`, `no_telp`, `no_rt`, `no_rw`, `alamat`, `agama`, `tempat_lahir`, `tanggal_lahir`, `jenis_kelamin`, `NO_KK`, `status`, `status_kepemilikan`, `kepemilikan`, `pendidikan`, `pekerjaan`, `kawin`, `hubungan`, `kewarganegaraan`, `no_paspor`, `KITAS`, `ayah`, `ibu`, `id_sekretaris`) VALUES
(27, '1234567891011121', 'arif', '0', '081200000002', '03', '01', 'Perumahan Legenda Blok A No 1', 'Islam', 'batam', '2026-01-02', 'Laki-laki', '1212121212121212', 'Meninggal', 'Warga Mengontrak', 'bhjsd', '', '', '', 'Kepala Keluarga', '', '', '', '', '', 1),
(28, '2109318398130933', 'Budi aja', '0', 'dsda', '03', '01', 'batam', 'Konghucu', 'Tanjung Pinang', '2026-01-02', 'Laki-Laki', '1245241524152451', 'Pindah', 'Warga Permanen', 'dada', 'SD', '', 'Kawin', 'Kepala Keluarga', 'WNI', '', '', '', '', 1),
(1, '3171010100010001', 'Budi Santoso', '40', '081200000002', '01', '01', 'Perumahan Legenda Blok A No 1', 'Islam', 'Batam', '1985-02-10', 'Laki-Laki', '3171010100010000', 'Aktif', 'Warga Permanen', 'Budi Santoso', 'SMA', 'PNS', 'Kawin', 'Kepala Keluarga', 'WNI', '-', '-', 'Budi Santosi', 'Siti Munaroh', NULL),
(2, '3171010100010002', 'Siti Aminah', '38', '081200000002', '01', '01', 'Perumahan Legenda Blok A No 1', 'Islam', 'Tanjung Pinang', '1987-05-12', 'Perempuan', '3171010100010000', 'Aktif', 'Warga Permanen', 'Budi Santoso', 'SMP', 'IBU RUMAH TANGGA', 'Kawin', 'Istri', 'WNI', '-', '-', 'abdul', 'yanti', NULL),
(3, '3171010100010003', 'Ani Santoso', '14', '081200000003', '01', '01', 'Perumahan Legenda Blok A No 1', 'Islam', 'Jakarta', '2010-08-20', 'Laki-Laki', '3171010100010000', 'Aktif', 'Warga Permanen', 'Budi Santoso', 'S1', 'Mahasiswa', 'Belum Kawin', 'Anak', 'WNI', '-', '-', 'Budi Santoso', 'Siti Aminah', NULL),
(4, '3171010100010004', 'Ayu Santoso', '11', '081200000004', '01', '01', 'Perumahan Legenda Blok A No 1', 'Islam', 'Jawa', '2013-09-25', 'Perempuan', '3171010100010000', 'Aktif', 'Warga Permanen', 'Budi Santoso', 'S2', 'mahasiswa', 'Belum Kawin', 'Anak', 'WNI', '-', '-', 'Budi Santoso', 'Siti Aminah', NULL),
(5, '3275010109000021', 'Andika Saputra', '31', '082345670021', '02', '01', 'Kosan Pak Jono No 21', 'Islam', 'Bandung', '1993-01-15', 'Laki-Laki', '3275010109000021', 'Aktif', 'Warga Mengontrak', 'Pak Jono', 'SD', '', 'Kawin', 'Kepala Keluarga', 'WNI', '', '', '', '', NULL),
(6, '3275010109000022', 'Yuni Marlina', '26', '082345670022', '02', '01', 'Kosan Pak Jono No 22', 'Islam', 'Surabaya', '1998-04-22', 'Perempuan', '3275010109000022', 'Aktif', 'Warga Mengontrak', 'Pak Jono', 'SD', '', 'Kawin', 'Kepala Keluarga', 'WNI', '', '', '', '', NULL),
(7, '3275010109000023', 'Rendi Kurniawan', '32', '082345670023', '02', '01', 'Kosan Bu Rina No 23', 'Kristen', 'Manado', '1992-09-11', 'Laki-Laki', '3275010109000023', 'Aktif', 'Warga Mengontrak', 'Bu Rina', 'SD', '', 'Kawin', 'Kepala Keluarga', 'WNI', '', '', '', '', NULL),
(8, '3275010109000024', 'Salsa Putri', '25', '082345670024', '02', '01', 'Kosan Bu Rina No 24', 'Islam', 'Makassar', '1999-12-03', 'Perempuan', '3275010109000024', 'Aktif', 'Warga Mengontrak', 'Bu Rina', 'SD', '', 'Kawin', 'Kepala Keluarga', 'WNI', '', '', '', '', NULL),
(9, '3275010109000025', 'Rian Pratama', '28', '082345670022', '03', '01', 'Kosan Pak Darto No 25', 'Islam', 'Medan', '1996-06-14', 'Laki-Laki', '3275010109000025', 'Aktif', 'Warga Mengontrak', 'Pak Darto', 'SD', '', 'Kawin', 'Kepala Keluarga', 'WNI', '', '', '', '', NULL),
(10, '3275010109000026', 'Wulan Sari', '27', '082345670026', '03', '01', 'Kosan Pak Darto No 26', 'Kristen', 'Palembang', '1997-02-27', 'Perempuan', '3275010109000026', 'Aktif', 'Warga Mengontrak', 'Pak Darto', 'SD', '', 'Kawin', 'Kepala Keluarga', 'WNI', '', '', '', '', NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `akun_warga`
--
ALTER TABLE `akun_warga`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `nik` (`nik`),
  ADD KEY `sekretaris` (`id_sekretaris`);

--
-- Indeks untuk tabel `keluarga`
--
ALTER TABLE `keluarga`
  ADD PRIMARY KEY (`no_kk`) USING BTREE,
  ADD UNIQUE KEY `id_keluarga` (`id_keluarga`) USING BTREE;

--
-- Indeks untuk tabel `riwayat_administrasi`
--
ALTER TABLE `riwayat_administrasi`
  ADD PRIMARY KEY (`id_riwayat`),
  ADD KEY `id_surat` (`id_surat`);

--
-- Indeks untuk tabel `sekretaris_rt_rw`
--
ALTER TABLE `sekretaris_rt_rw`
  ADD PRIMARY KEY (`id_sekretaris`),
  ADD UNIQUE KEY `nik_sekretaris` (`nik_sekretaris`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `surat_pengantar`
--
ALTER TABLE `surat_pengantar`
  ADD PRIMARY KEY (`id_surat`),
  ADD KEY `nik` (`nik`),
  ADD KEY `id_sekretaris` (`id_sekretaris`);

--
-- Indeks untuk tabel `warga`
--
ALTER TABLE `warga`
  ADD PRIMARY KEY (`nik`),
  ADD UNIQUE KEY `id` (`id`),
  ADD KEY `fk_no_kk` (`NO_KK`),
  ADD KEY `fk_id_sekretaris` (`id_sekretaris`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `akun_warga`
--
ALTER TABLE `akun_warga`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT untuk tabel `keluarga`
--
ALTER TABLE `keluarga`
  MODIFY `id_keluarga` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT untuk tabel `riwayat_administrasi`
--
ALTER TABLE `riwayat_administrasi`
  MODIFY `id_riwayat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `sekretaris_rt_rw`
--
ALTER TABLE `sekretaris_rt_rw`
  MODIFY `id_sekretaris` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `surat_pengantar`
--
ALTER TABLE `surat_pengantar`
  MODIFY `id_surat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT untuk tabel `warga`
--
ALTER TABLE `warga`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `akun_warga`
--
ALTER TABLE `akun_warga`
  ADD CONSTRAINT `akun_warga_ibfk_1` FOREIGN KEY (`nik`) REFERENCES `warga` (`nik`),
  ADD CONSTRAINT `sekretaris` FOREIGN KEY (`id_sekretaris`) REFERENCES `sekretaris_rt_rw` (`id_sekretaris`);

--
-- Ketidakleluasaan untuk tabel `riwayat_administrasi`
--
ALTER TABLE `riwayat_administrasi`
  ADD CONSTRAINT `riwayat_administrasi_ibfk_1` FOREIGN KEY (`id_surat`) REFERENCES `surat_pengantar` (`id_surat`);

--
-- Ketidakleluasaan untuk tabel `surat_pengantar`
--
ALTER TABLE `surat_pengantar`
  ADD CONSTRAINT `id_sekretaris` FOREIGN KEY (`id_sekretaris`) REFERENCES `sekretaris_rt_rw` (`id_sekretaris`),
  ADD CONSTRAINT `surat_pengantar_ibfk_1` FOREIGN KEY (`nik`) REFERENCES `warga` (`nik`);

--
-- Ketidakleluasaan untuk tabel `warga`
--
ALTER TABLE `warga`
  ADD CONSTRAINT `fk_id_sekretaris` FOREIGN KEY (`id_sekretaris`) REFERENCES `sekretaris_rt_rw` (`id_sekretaris`),
  ADD CONSTRAINT `fk_no_kk` FOREIGN KEY (`NO_KK`) REFERENCES `keluarga` (`no_kk`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
