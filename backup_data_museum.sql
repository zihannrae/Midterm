/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.13-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: Existere_Museum
-- ------------------------------------------------------
-- Server version	10.11.13-MariaDB-0ubuntu0.24.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `koleksi_artefak`
--

DROP TABLE IF EXISTS `koleksi_artefak`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `koleksi_artefak` (
  `id_artefak` int(11) NOT NULL AUTO_INCREMENT,
  `kode_inventaris` varchar(50) DEFAULT NULL,
  `nama_artefak` varchar(100) DEFAULT NULL,
  `asal` varchar(200) DEFAULT NULL,
  `periode` varchar(100) DEFAULT NULL,
  `bahan` varchar(100) DEFAULT NULL,
  `kondisi` varchar(100) DEFAULT NULL,
  `lokasi_penyimpanan` varchar(100) DEFAULT NULL,
  `tanggal_masuk` date DEFAULT NULL,
  `status` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_artefak`),
  UNIQUE KEY `kode_inventaris` (`kode_inventaris`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `koleksi_artefak`
--

LOCK TABLES `koleksi_artefak` WRITE;
/*!40000 ALTER TABLE `koleksi_artefak` DISABLE KEYS */;
INSERT INTO `koleksi_artefak` VALUES
(1,'2021.11','Kardia Piesis','Laut dalam Pesmenos','Prasejarah','batuan beku','sempurna','Aula khusus','2021-09-11','Tersedia'),
(2,'1987.02','Necronomicon','Syria','klasik','buku (kertas dan kulit)','baik','sayap timur','1990-05-28','Tersedia'),
(3,'1898.20','Gerabah','Indonesia','Hindu-Budha','tanah liat','baik','aula utama','2016-10-08','tersedia'),
(4,'1672.10','Pedang','Inggris','klasik','besi','baik','aula utama','2019-07-29','tersedia'),
(5,'2001.01','keramik','Indonesia','Hindu-Buddha','tanah liat','baik','aula utama','2006-12-10','tersedia'),
(6,'2007.12','Fosil Pithecanthropus Erectus','Indonesia','prasejarah','tulang','baik','ruang fosil','2017-05-19','tersedia'),
(7,'2007.10','Fosil Meganthropus Palaojavanicus','Indonesia','prasejarah','tulang','baik','ruang fosil','2017-06-28','tersedia'),
(8,'1942.28','Star of Vienna','Austria','modern','mutiara, safir','baik','aula khusus','2024-03-26','tersedia'),
(9,'1991.15','Milagro Incomprensible','Argentina','modern','katun','baik','aula khusus','2025-02-17','tersedia'),
(10,'1980.9','Verteidige de Stasi','Republik Demokratis Jerman','modern','besi','baik','aula khusus','2022-07-28','tersedia');
/*!40000 ALTER TABLE `koleksi_artefak` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `peminjaman`
--

DROP TABLE IF EXISTS `peminjaman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `peminjaman` (
  `id_peminjaman` int(11) NOT NULL AUTO_INCREMENT,
  `id_artefak` int(11) NOT NULL,
  `nama_peminjam` varchar(200) DEFAULT NULL,
  `kontak_peminjam` varchar(200) DEFAULT NULL,
  `tanggal_pinjam` date DEFAULT NULL,
  `tanggal_kembali` date DEFAULT NULL,
  `tujuan_peminjaman` varchar(150) DEFAULT NULL,
  `status_pengembalian` varchar(100) DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  PRIMARY KEY (`id_peminjaman`),
  KEY `id_artefak` (`id_artefak`),
  CONSTRAINT `peminjaman_ibfk_1` FOREIGN KEY (`id_artefak`) REFERENCES `koleksi_artefak` (`id_artefak`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peminjaman`
--

LOCK TABLES `peminjaman` WRITE;
/*!40000 ALTER TABLE `peminjaman` DISABLE KEYS */;
INSERT INTO `peminjaman` VALUES
(1,1,'Athanasius Ocearides de Marition','0826152190','2025-08-19','2025-10-10','pameran','dipinjam','artefak harus tetap berada di kotak kaca');
/*!40000 ALTER TABLE `peminjaman` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sejarah`
--

DROP TABLE IF EXISTS `sejarah`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sejarah` (
  `id_sejarah` int(11) NOT NULL AUTO_INCREMENT,
  `id_artefak` int(11) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `tahun_asal` year(4) DEFAULT NULL,
  `catatan_tambahan` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id_sejarah`),
  KEY `id_artefak` (`id_artefak`),
  CONSTRAINT `sejarah_ibfk_1` FOREIGN KEY (`id_artefak`) REFERENCES `koleksi_artefak` (`id_artefak`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sejarah`
--

LOCK TABLES `sejarah` WRITE;
/*!40000 ALTER TABLE `sejarah` DISABLE KEYS */;
INSERT INTO `sejarah` VALUES
(1,1,'Sebuah batuan beku yang ditemukan di kedalaman ngarai lautan Pesmenos',2021,'tahun asli tidak diketahui'),
(4,2,'Buku orang mati yang ditulis Abdullah Alhazred',1981,'Nama asli penulis tidak diketahui'),
(5,3,'Sebuah gerabah yang ditemukan di situs peninggalan',1920,'Koleksi merupakan bagian dari kelompok koleksi lain'),
(6,4,'Sebuah Pedang besi dari zaman perunggu',1980,'Hasil sumbangan Museum lain'),
(7,5,'Sebuah keramik prasejarah',1967,'NULL'),
(8,6,'Fosil manusia purba',1932,''),
(9,7,'fosil manusia purba',1948,''),
(10,8,'Sebuah kalung yang pernah dimiliki oleh seorang penyanyi opera. Sebuah safir murni dengan bobot 326.37 karat',1914,'Koleksi pribadi keluarga Dittasdorf'),
(11,9,'Sebuah jubah yang disulam dengan puisi spanyol mengenai waktu, abu, batu nisan, bunga, keabadian, kematian, dan keajaiban.',1990,'Koleksi pribadi seorang penyair'),
(12,10,'Seperangkat alat saadap yang digunakan oleh Stasi untuk menjaga keamanan nasional',1980,'');
/*!40000 ALTER TABLE `sejarah` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-27 14:46:53
