/*
SQLyog Community v13.3.1 (64 bit)
MySQL - 8.0.30 : Database - konser_kita
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`konser_kita` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `konser_kita`;

/*Table structure for table `e_tiket` */

DROP TABLE IF EXISTS `e_tiket`;

CREATE TABLE `e_tiket` (
  `id_tiket` int NOT NULL AUTO_INCREMENT,
  `id_transaksi` int DEFAULT NULL,
  `id_kategori` int DEFAULT NULL,
  `kode_tiket` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_tiket`),
  KEY `id_transaksi` (`id_transaksi`),
  KEY `id_kategori` (`id_kategori`),
  CONSTRAINT `e_tiket_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`),
  CONSTRAINT `e_tiket_ibfk_2` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `e_tiket` */

insert  into `e_tiket`(`id_tiket`,`id_transaksi`,`id_kategori`,`kode_tiket`) values 
(1,1,1,'TIKET-BUDI-E1-VIP'),
(2,2,7,'TIKET-SITI-E2-PLAT'),
(3,3,13,'TIKET-ANDI-E3-GOLD'),
(4,4,20,'TIKET-DEWI-E4-REG'),
(5,5,21,'TIKET-EKO-E5-VIP'),
(6,6,21,'TIKET-RINA-E5-VIP'),
(7,7,26,'TIKET-FAJAR-E6-VIP'),
(8,8,32,'TIKET-GITA-E7-PLAT'),
(9,9,38,'TIKET-HENDRA-E8-GOLD'),
(10,10,45,'TIKET-INDAH-E9-REG'),
(11,11,46,'TIKET-JOKO-E10-VIP'),
(12,12,51,'TIKET-BUDI-E11-VIP'),
(13,13,57,'TIKET-SITI-E12-PLAT'),
(14,14,63,'TIKET-ANDI-E13-GOLD'),
(15,15,70,'TIKET-DEWI-E14-REG'),
(16,16,6,NULL);

/*Table structure for table `event` */

DROP TABLE IF EXISTS `event`;

CREATE TABLE `event` (
  `id_event` int NOT NULL AUTO_INCREMENT,
  `nama_event` varchar(255) DEFAULT NULL,
  `deskripsi` text,
  `tanggal` date DEFAULT NULL,
  `genre` varchar(100) DEFAULT NULL,
  `lokasi` varchar(255) DEFAULT NULL,
  `poster` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_event`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `event` */

insert  into `event`(`id_event`,`nama_event`,`deskripsi`,`tanggal`,`genre`,`lokasi`,`poster`) values 
(1,'Jakarta Pop Showcase','Sebagai perayaan budaya populer yang dinamis, Jakarta Pop Showcase berfungsi sebagai ruang kolaboratif bagi pelaku industri kreatif, komunitas, dan pencinta seni di Jakarta. Mengusung konsep interaktif yang kental dengan atmosfer urban, perhelatan ini mengintegrasikan berbagai elemen gaya hidup modern, mulai dari musik, seni rupa, fesyen, hingga kuliner.\r\nLebih dari sekadar ruang pertemuan, acara ini bertindak sebagai pusat pembauran budaya melalui pertunjukan panggung langsung, eksibisi musisi, dan pameran komunitas. Atmosfernya yang inklusif dan semarak menjadikannya daya tarik utama bagi generasi muda untuk memperluas jaringan profesional, mengeksplorasi tren terkini, sekaligus menikmati akhir pekan dengan pengalaman yang kreatif.\r\n','2026-08-02','Pop','Tennis Indoor','p6.jpg'),
(2,'Indie Wave Festival','Sebagai bentuk apresiasi terhadap skena independen, Indie Wave Festival menjadi wadah integrasi bagi para musisi, kreator seni, dan komunitas. Perhelatan ini dirancang untuk merayakan orisinalitas karya dalam atmosfer pertunjukan yang intim, inklusif, dan sarat akan eksplorasi musikal.\r\nSecara berkala, festival ini menyajikan panggung lintas genre yang mencakup indie pop, lo-fi, folk, hingga alternative rock. Tidak terbatas pada pertunjukan musik utama, acara ini juga dimeriahkan oleh pameran seni, pasar kreatif (creative market), serta ruang interaktif yang memfasilitasi pengunjung untuk menemukan talenta baru sekaligus membangun jejaring langsung dengan para seniman.\r\n','2026-08-10','Rock','Cibubur','p7.jpg'),
(3,'Steel Heart Metal','Sebagai festival musik cadas yang dedikatif, Steelheart Metal secara khusus menghadirkan panggung keagungan untuk genre heavy metal dan hard rock. Menggabungkan distorsi gitar yang bertenaga dengan karakter vokal bernada tinggi, perhelatan ini sukses menjadi daya tarik utama bagi para penikmat musik beraliran keras.\r\nSetiap penyelenggaraannya selalu berhasil menghidupkan kembali nostalgia era keemasan glam metal tahun 90-an yang dipadukan secara apik dengan energi modern. Penonton disuguhkan pengalaman emosional lewat lantunan lagu-lagu balada rock legendaris, sekaligus dipacu adrenalinnya lewat suguhan riff gitar yang agresif.\r\n','2026-08-18','Metal','Stadion Malang','p8.jpg'),
(4,'Blue Note Night','Sebagai perhelatan musik yang prestisius, Blue Note Night mengusung pertunjukan genre jazz, blues, soul, hingga funk dalam nuansa klub yang intim dan selektif. Mengadopsi warisan musik dari jaringan legendaris Blue Note Jazz Club internasional, acara ini secara konsisten menampilkan para musisi kelas dunia.\r\nAtmosfer yang dihadirkan begitu khas, memadukan suguhan improvisasi nada tingkat tinggi dengan pengalaman menyantap hidangan premium. Di berbagai belahan dunia, perhelatan ini sukses menjadi titik temu bagi penikmat musik lintas generasi yang mengapresiasi ritme dinamis dalam balutan suasana santai namun tetap mewah.','2026-08-25','Jazz','Plenary Hall','p9.jpg'),
(5,'Neon Beats EDM','Sebagai festival musik malam yang inovatif, Neon Beats secara apik mengintegrasikan dentuman Electronic Dance Music (EDM) dengan tata pencahayaan futuristik. Perhelatan ini menawarkan pengalaman pesta yang imersif, mengajak para pengunjung untuk berdansa sepanjang malam di bawah pendaran visual neon yang memukau serta resonansi bass yang mendalam.\r\nDidedikasikan bagi para pencinta irama elektronik, ajang ini menyelaraskan melodi energetik dengan estetika visual modern. Kehadiran komunitas musik dansa, desain panggung penuh warna, serta kurasi lagu yang memicu semangat memastikan malam yang dilewati akan menjadi momen yang tak terlupakan bagi audiens.','2026-09-01','EDM','Beach City Arena','p10.jpg'),
(6,'Nostalgia Pop 90an','Sebagai festival musik dan budaya yang tematik, Event Nostalgia Pop 90an dirancang secara khusus untuk merekonstruksi memori indah dari era keemasan dekade 1990-an. Perhelatan ini menyuguhkan pertunjukan langsung dari deretan musisi legendaris, eksibisi memorabilia antik, serta ragam kuliner tradisional. Acara ini berfungsi sebagai medium nostalgia yang ideal bagi keluarga maupun kerabat.\r\nAtmosfer festival dihidupkan melalui dekorasi ikonik, area permainan retro, serta zona mode yang mengusung estetika vintage. Para pengunjung diajak untuk mengapresiasi kembali karya musik hits lintas genre—dari pop, rock, hingga hip-hop—yang pernah mendominasi tangga lagu pada masanya. Ini merupakan momentum yang tepat untuk melepas kepenatan sekaligus merayakan kembali kehangatan masa muda.','2026-09-07','Pop','ICE BSD','p11.jpg'),
(7,'Garage Rock Attack','Sebagai sebuah perhelatan musik yang idealis, Garage Rock Attack konsisten menonjolkan energi murni serta semangat Do-It-Yourself (DIY). Festival ini mengurasi deretan grup musik yang berkarakter distorsi tebal, ritme drum yang menghentak, dan vokal yang ekspresif. Alih-alih mengadopsi konsep panggung megah yang konvensional, acara ini lebih memilih mengedepankan keintiman antara penampil dan audiens, sehingga melahirkan atmosfer pertunjukan yang organik dan atraktif.\r\nLebih dari sekadar panggung hiburan, Garage Rock Attack berfungsi sebagai ruang kolaboratif bagi komunitas skena independen. Para pencinta musik yang hadir tidak hanya disuguhkan oleh eksplorasi gitar listrik, melainkan juga diajak menyelami kebudayaan musik bawah tanah (underground) yang otentik dan sarat akan kebebasan ekspresi. Perhelatan ini menjadi medium yang representatif bagi musisi lokal untuk memamerkan karya sekaligus merayakan kebersamaan dalam ruang yang dinamis.','2026-09-15','Rock','Gor Saparua','p12.jpg'),
(8,'Symphony of Darkness','Sebagai sebuah pertunjukan teatrikal yang imersif, Symphony of Darkness secara apik menyelaraskan keindahan musik orkestra dengan estetika visual bernuansa gotik yang misterius. Mengadopsi inspirasi dari literatur dark fantasy serta seri video gim klasik, pagelaran ini berhasil membawa audiens menyelami atmosfer sebuah kastel megah yang diselimuti kabut dan narasi misteri.\r\nDi sepanjang perhelatan, penonton disuguhkan komposisi musik megah yang menggabungkan elemen simfoni klasik, jazz, dan rock yang dramatis. Pertunjukan ini tidak sekadar menonjolkan aspek auditori, melainkan juga menghadirkan pengalaman visual yang kuat melalui proyeksi tata cahaya teatrikal serta desain kostum pemain yang merepresentasikan aura kegelapan abadi.','2026-09-22','Metal','Medan Fair','p13.jpg'),
(9,'Smooth Jazz Harmony','Event Smooth Jazz Harmony adalah sebuah perayaan musikal yang memadukan kelembutan melodi jazz dengan sentuhan Pop dan R&B yang sangat menenangkan. Acara ini dirancang untuk menghadirkan atmosfer hangat dan intim, menjadikannya pelarian sempurna bagi penikmat musik yang ingin melepas penat setelah seharian beraktivitas di tengah hiruk-pikuk perkotaan.\r\nDi panggung Smooth Jazz Harmony, para penonton akan dimanjakan oleh alunan instrumen akustik, saksofon yang mendayu-dayu, serta vokal bersuara emas yang membawakan lirik-lirik puitis. Setiap set pertunjukan disusun untuk menciptakan harmoni yang menyembuhkan (healing), cocok untuk dinikmati baik bersama pasangan, sahabat, maupun saat menikmati me-time di tempat-tempat bersantap premium.','2026-10-01','Jazz','Semarang Fest','p14.jpg'),
(10,'Carnival EDM Party','Sebuah perhelatan akbar, Carnival EDM Party secara apik mengintegrasikan kemeriahan konsep karnaval dengan dinamika musik dansa elektronik. Perhelatan ini menawarkan pengalaman multi-sensori yang memukau, mengajak audiens untuk berdansa di tengah kemegahan instalasi seni serta stimulasi tata cahaya panggung yang spektakuler.\r\nFestival ini menghadirkan jajaran DJ lokal maupun internasional yang siap menyuguhkan variasi genre populer seperti House, Techno, hingga Dubstep. Atmosfer perayaan pun kian hidup dengan kehadiran para penampil berkostum tematik, fasilitas wahana permainan, serta antusiasme pengunjung yang tinggi. Acara ini menjadi momentum ideal untuk melepas kepenatan sekaligus merayakan kebersamaan yang penuh euforia.','2026-10-08','EDM','GWK Bali','p15.jpg'),
(11,'Heartbeat Pop Fest','Sebagai festival musik dan kebudayaan populer yang dinamis, Heartbeat Pop Fest mengintegrasikan hiburan panggung, eksibisi kreatif, serta aktivitas komunitas dalam satu ruang kolaboratif. Perhelatan ini dirancang secara khusus sebagai wadah ekspresi generasi muda dalam mengapresiasi musik, seni visual, dan gaya hidup modern.\r\nDengan mengusung konsep pertunjukan yang interaktif, festival ini menghadirkan keselarasan antara konser musik langsung (live music) dan berbagai aktivasi kreatif lainnya. Sepanjang acara, pengunjung difasilitasi untuk mengeksplorasi tren terbaru sekaligus membangun jejaring di lingkungan yang inklusif.','2026-10-15','Pop','JCC Senayan','p16.jpg'),
(12,'Authentic Rock Jam','Sebagai sebuah perhelatan musik yang inklusif, Authentic Rock Jam dirancang untuk mengintegrasikan para musisi, penggemar, serta komunitas rock dalam satu panggung yang dinamis. Mengombinasikan konsep konser klasik dengan semangat kolektif, acara ini berfungsi sebagai ruang ekspresi bagi talenta lokal dan regional dalam menyajikan melodi serta distorsi yang otentik.\r\nLebih dari sekadar panggung pertunjukan, perhelatan ini menawarkan pengalaman imersif melalui sesi jamming yang interaktif. Audiens diajak untuk menyelami atmosfer malam yang sarat akan lagu-lagu rock legendaris, membangkitkan memori masa lalu, sekaligus memperkuat solidaritas dan kecintaan terhadap genre musik cadas secara langsung.','2026-10-22','Rock','Gor Saparua','p17.jpg'),
(13,'Gothic Metal Night','Sebagai sebuah perhelatan musik yang tematik, Gothic Metal Knight secara apik mengintegrasikan musik cadas dengan kemegahan estetika abad pertengahan (medieval). Festival ini tidak hanya menyajikan pertunjukan dari band-band beraliran gothic metal, melainkan juga menghadirkan atmosfer teatrikal yang merepresentasikan pertempuran ksatria dalam nuansa yang gelap, memukau, dan energetik.\r\nAudiens akan disuguhkan pengalaman visual panggung yang dramatis melalui replika arsitektur kastil gotik dan tata pencahayaan temaram, selaras dengan performa musisi yang mengombinasikan vokal seriosa serta distorsi gitar yang berat. Perhelatan ini menjadi ruang berkumpul yang ideal bagi komunitas musik bawah tanah yang mengapresiasi tema-tema mistis, romansa kelam, serta konsep distopia','2026-10-29','Metal','Stadion Medan','p18.jpg'),
(14,'Urban Jazz Fusion','Sebagai sebuah eksibisi musik yang dinamis, Urban Jazz Fusion menyelaraskan kompleksitas harmoni jazz dengan ritme energetik dari aliran funk, rock, serta soul yang merepresentasikan karakteristik gaya hidup urban. Perhelatan ini menawarkan pengalaman konser yang elegan sekaligus interaktif, didedikasikan khusus bagi para pencinta pertunjukan musik berintensitas tinggi.\r\nSuasana acara dirancang dengan estetika modern, serta kerap memilih lokasi di tempat-tempat ikonis seperti hotel berbintang maupun kafe berkonsep lounge. Kolaborasi instrumental yang intens antara saksofon, gitar elektrik, dan drum bertempo cepat akan mendominasi panggung, yang kemudian diperkaya dengan sentuhan musik etnik serta elemen digital guna menciptakan malam pertunjukan yang intim dan berkesan','2026-11-05','Jazz','Solo Paragon','p19.jpg'),
(15,'Bass EDM Explosion','Sebagai festival musik elektronik yang dinamis, Bass EDM Explosion menawarkan sensasi audio berskala besar yang berpusat pada resonansi bass mendalam yang bertenaga. Berlokasi di area konser berskala masif, perhelatan ini mengintegrasikan aliran dubstep, trap, bass house, hingga drum and bass yang dipandu oleh jajaran DJ internasional ternama. Ribuan penggemar hadir secara kolektif untuk mengapresiasi getaran ritmis yang menghentak arena secara langsung.\r\nSelain keunggulan pada sektor audio, panggung utama Bass EDM Explosion juga dilengkapi dengan stimulasi visual megah, seperti animasi laser, pencahayaan dramatis, serta efek kembang api yang terkonfigurasi selaras dengan transisi lagu. Suasana malam yang penuh euforia ini menghadirkan momen magis saat terjadi drop lagu, menyatukan seluruh audiens dalam atmosfer rave yang berkesinambungan','2026-11-12','EDM','Stadion Palembang','p20.jpg');

/*Table structure for table `kategori` */

DROP TABLE IF EXISTS `kategori`;

CREATE TABLE `kategori` (
  `id_kategori` int NOT NULL AUTO_INCREMENT,
  `id_event` int DEFAULT NULL,
  `nama_kategori` varchar(100) DEFAULT NULL,
  `harga` int DEFAULT NULL,
  `kuota_total` int DEFAULT NULL,
  `kuota_sisa` int DEFAULT NULL,
  PRIMARY KEY (`id_kategori`),
  KEY `id_event` (`id_event`),
  CONSTRAINT `kategori_ibfk_1` FOREIGN KEY (`id_event`) REFERENCES `event` (`id_event`)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `kategori` */

insert  into `kategori`(`id_kategori`,`id_event`,`nama_kategori`,`harga`,`kuota_total`,`kuota_sisa`) values 
(1,1,'VIP',2000000,100,99),
(2,1,'Platinum',1500000,100,100),
(3,1,'Gold',1000000,100,100),
(4,1,'Silver',750000,100,100),
(5,1,'Reguler',500000,100,100),
(6,2,'VIP',2000000,100,99),
(7,2,'Platinum',1500000,100,99),
(8,2,'Gold',1000000,100,100),
(9,2,'Silver',750000,100,100),
(10,2,'Reguler',500000,100,100),
(11,3,'VIP',2000000,100,100),
(12,3,'Platinum',1500000,100,100),
(13,3,'Gold',1000000,100,99),
(14,3,'Silver',750000,100,100),
(15,3,'Reguler',500000,100,100),
(16,4,'VIP',2000000,100,100),
(17,4,'Platinum',1500000,100,100),
(18,4,'Gold',1000000,100,100),
(19,4,'Silver',750000,100,100),
(20,4,'Reguler',500000,100,99),
(21,5,'VIP',2000000,100,99),
(22,5,'Platinum',1500000,100,100),
(23,5,'Gold',1000000,100,100),
(24,5,'Silver',750000,100,100),
(25,5,'Reguler',500000,100,100),
(26,6,'VIP',2000000,100,99),
(27,6,'Platinum',1500000,100,100),
(28,6,'Gold',1000000,100,100),
(29,6,'Silver',750000,100,100),
(30,6,'Reguler',500000,100,100),
(31,7,'VIP',2000000,100,100),
(32,7,'Platinum',1500000,100,99),
(33,7,'Gold',1000000,100,100),
(34,7,'Silver',750000,100,100),
(35,7,'Reguler',500000,100,100),
(36,8,'VIP',2000000,100,100),
(37,8,'Platinum',1500000,100,100),
(38,8,'Gold',1000000,100,99),
(39,8,'Silver',750000,100,100),
(40,8,'Reguler',500000,100,100),
(41,9,'VIP',2000000,100,100),
(42,9,'Platinum',1500000,100,100),
(43,9,'Gold',1000000,100,100),
(44,9,'Silver',750000,100,100),
(45,9,'Reguler',500000,100,99),
(46,10,'VIP',2000000,100,99),
(47,10,'Platinum',1500000,100,100),
(48,10,'Gold',1000000,100,100),
(49,10,'Silver',750000,100,100),
(50,10,'Reguler',500000,100,100),
(51,11,'VIP',2000000,100,99),
(52,11,'Platinum',1500000,100,100),
(53,11,'Gold',1000000,100,100),
(54,11,'Silver',750000,100,100),
(55,11,'Reguler',500000,100,100),
(56,12,'VIP',2000000,100,100),
(57,12,'Platinum',1500000,100,99),
(58,12,'Gold',1000000,100,100),
(59,12,'Silver',750000,100,100),
(60,12,'Reguler',500000,100,100),
(61,13,'VIP',2000000,100,100),
(62,13,'Platinum',1500000,100,100),
(63,13,'Gold',1000000,100,99),
(64,13,'Silver',750000,100,100),
(65,13,'Reguler',500000,100,100),
(66,14,'VIP',2000000,0,0),
(67,14,'Platinum',1500000,0,0),
(68,14,'Gold',1000000,0,0),
(69,14,'Silver',750000,1,1),
(70,14,'Reguler',500000,0,0),
(71,15,'VIP',2000000,100,99),
(72,15,'Platinum',1500000,100,100),
(73,15,'Gold',1000000,100,100),
(74,15,'Silver',750000,100,100),
(75,15,'Reguler',500000,100,100);

/*Table structure for table `log_login` */

DROP TABLE IF EXISTS `log_login`;

CREATE TABLE `log_login` (
  `id_log` int NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `ROLE` enum('admin','user') NOT NULL,
  `waktu_login` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_log`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `log_login` */

/*Table structure for table `transaksi` */

DROP TABLE IF EXISTS `transaksi`;

CREATE TABLE `transaksi` (
  `id_transaksi` int NOT NULL AUTO_INCREMENT,
  `id_user` int DEFAULT NULL,
  `total_bayar` int DEFAULT NULL,
  `nomor_va` varchar(100) DEFAULT NULL,
  `STATUS` enum('pending','paid','cancelled') DEFAULT NULL,
  `tanggal_daftar` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_transaksi`),
  KEY `id_user` (`id_user`),
  CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `transaksi` */

insert  into `transaksi`(`id_transaksi`,`id_user`,`total_bayar`,`nomor_va`,`STATUS`,`tanggal_daftar`) values 
(1,3,2000000,'88012345678901','paid','2026-06-02 19:32:30'),
(2,4,1500000,'88012345678902','paid','2026-06-02 19:32:30'),
(3,5,1000000,'88012345678903','pending','2026-06-02 19:32:30'),
(4,6,500000,'88012345678904','paid','2026-06-02 19:32:30'),
(5,7,2000000,'88012345678905','cancelled','2026-06-02 19:32:30'),
(6,8,2000000,'88012345678906','paid','2026-06-02 19:32:30'),
(7,9,2000000,'88012345678907','paid','2026-06-02 19:32:30'),
(8,10,1500000,'88012345678908','pending','2026-06-02 19:32:30'),
(9,11,1000000,'88012345678909','paid','2026-06-02 19:32:30'),
(10,12,500000,'88012345678910','paid','2026-06-02 19:32:30'),
(11,13,2000000,'88012345678911','paid','2026-06-02 19:32:30'),
(12,3,2000000,'88012345678912','paid','2026-06-02 19:32:30'),
(13,4,1500000,'88012345678913','paid','2026-06-02 19:32:30'),
(14,5,1000000,'88012345678914','paid','2026-06-02 19:32:30'),
(15,6,500000,'88012345678915','paid','2026-06-02 19:32:30'),
(16,3,2000000,'QRIS_797669','paid','2026-06-02 12:37:16');

/*Table structure for table `user` */

DROP TABLE IF EXISTS `user`;

CREATE TABLE `user` (
  `id_user` int NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `PASSWORD` varchar(255) DEFAULT NULL,
  `ROLE` enum('admin','user') DEFAULT NULL,
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `user` */

insert  into `user`(`id_user`,`nama`,`email`,`PASSWORD`,`ROLE`) values 
(1,'Super Admin','admin1@konser.com','0192023a7bbd73250516f069df18b500','admin'),
(2,'Backup Admin','admin2@konser.com','0192023a7bbd73250516f069df18b500','admin'),
(3,'Budi Santoso','budi@gmail.com','25f9e794323b453885f5181f1b624d0b','user'),
(4,'Siti Rahma','siti@gmail.com','25f9e794323b453885f5181f1b624d0b','user'),
(5,'Andi Wijaya','andi@gmail.com','25f9e794323b453885f5181f1b624d0b','user'),
(6,'Dewi Lestari','dewi@gmail.com','25f9e794323b453885f5181f1b624d0b','user'),
(7,'Eko Prasetyo','eko@gmail.com','25f9e794323b453885f5181f1b624d0b','user'),
(8,'Rina Permata','rina@gmail.com','25f9e794323b453885f5181f1b624d0b','user'),
(9,'Fajar Nugraha','fajar@gmail.com','25f9e794323b453885f5181f1b624d0b','user'),
(10,'Gita Gutawa','gita@gmail.com','25f9e794323b453885f5181f1b624d0b','user'),
(11,'Hendra Setiawan','hendra@gmail.com','25f9e794323b453885f5181f1b624d0b','user'),
(12,'Indah Cahyani','indah@gmail.com','25f9e794323b453885f5181f1b624d0b','user'),
(13,'Joko Widodo','joko@gmail.com','25f9e794323b453885f5181f1b624d0b','user'),
(14,'Kevin Sanjaya','kevin@gmail.com','25f9e794323b453885f5181f1b624d0b','user'),
(15,'Larasati Putri','laras@gmail.com','25f9e794323b453885f5181f1b624d0b','user');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
