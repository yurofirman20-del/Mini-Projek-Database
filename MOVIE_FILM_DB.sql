-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: movie_film_db
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `genres`
--

DROP TABLE IF EXISTS `genres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genres` (
  `id_genre` int NOT NULL AUTO_INCREMENT,
  `nama_genre` varchar(100) NOT NULL,
  PRIMARY KEY (`id_genre`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `genres`
--

LOCK TABLES `genres` WRITE;
/*!40000 ALTER TABLE `genres` DISABLE KEYS */;
INSERT INTO `genres` VALUES (1,'Action'),(2,'Adventure'),(3,'Sci-Fi'),(4,'Horror'),(5,'Romance'),(6,'Drama'),(7,'Thriller'),(8,'Crime'),(9,'Animation'),(10,'Comedy');
/*!40000 ALTER TABLE `genres` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie_genres`
--

DROP TABLE IF EXISTS `movie_genres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie_genres` (
  `id_movie` int NOT NULL,
  `id_genre` int NOT NULL,
  PRIMARY KEY (`id_movie`,`id_genre`),
  KEY `id_genre` (`id_genre`),
  CONSTRAINT `movie_genres_ibfk_1` FOREIGN KEY (`id_movie`) REFERENCES `movies` (`id_movie`),
  CONSTRAINT `movie_genres_ibfk_2` FOREIGN KEY (`id_genre`) REFERENCES `genres` (`id_genre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie_genres`
--

LOCK TABLES `movie_genres` WRITE;
/*!40000 ALTER TABLE `movie_genres` DISABLE KEYS */;
INSERT INTO `movie_genres` VALUES (1,1),(5,1),(7,1),(8,1),(10,1),(11,1),(15,1),(1,2),(4,2),(8,2),(9,2),(10,2),(11,2),(14,2),(1,3),(4,3),(5,3),(8,3),(11,3),(2,4),(3,5),(9,5),(3,6),(4,6),(6,6),(12,6),(13,6),(14,6),(2,7),(5,7),(6,7),(7,7),(10,7),(12,7),(13,7),(15,7),(6,8),(7,8),(12,8),(15,8),(9,9),(14,9);
/*!40000 ALTER TABLE `movie_genres` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movies`
--

DROP TABLE IF EXISTS `movies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movies` (
  `id_movie` int NOT NULL AUTO_INCREMENT,
  `judul` varchar(150) NOT NULL,
  `tahun_rilis` int NOT NULL,
  `durasi` int NOT NULL,
  `rating` decimal(3,1) DEFAULT '0.0',
  PRIMARY KEY (`id_movie`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movies`
--

LOCK TABLES `movies` WRITE;
/*!40000 ALTER TABLE `movies` DISABLE KEYS */;
INSERT INTO `movies` VALUES (1,'Avengers Endgame',2019,181,9.5),(2,'The Conjuring',2013,112,8.2),(3,'Titanic',1997,194,9.0),(4,'Interstellar',2014,169,9.3),(5,'Inception',2010,148,9.0),(6,'Joker',2019,122,8.5),(7,'The Batman',2022,176,8.8),(8,'Spider-Man No Way Home',2021,148,8.7),(9,'Frozen',2013,102,8.3),(10,'Fast and Furious 7',2015,137,8.1),(11,'Avatar',2009,162,8.5),(12,'Parasite',2019,132,8.5),(13,'The Shawshank Redemption',1994,142,9.3),(14,'Coco',2017,105,8.4),(15,'John Wick',2014,101,8.2);
/*!40000 ALTER TABLE `movies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `id_review` int NOT NULL AUTO_INCREMENT,
  `id_user` int NOT NULL,
  `id_movie` int NOT NULL,
  `rating` decimal(3,1) NOT NULL,
  `komentar` text,
  `tanggal_review` date DEFAULT NULL,
  PRIMARY KEY (`id_review`),
  KEY `id_user` (`id_user`),
  KEY `id_movie` (`id_movie`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`),
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`id_movie`) REFERENCES `movies` (`id_movie`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (21,1,1,9.5,'Film Avengers sangat luar biasa!','2026-11-01'),(22,1,2,8.0,'Film horor yang sangat menyeramkan','2026-11-02'),(23,1,4,9.0,'Cerita luar angkasa yang keren','2026-11-03'),(24,2,1,9.0,'Action dan efek visualnya keren','2026-11-04'),(25,2,3,9.8,'Film romantis yang sangat menyentuh','2026-11-05'),(26,2,5,9.2,'Plot twist sangat bagus','2026-11-06'),(27,3,6,8.5,'Akting pemeran utamanya luar biasa','2026-11-07'),(28,3,7,9.0,'Batman dengan cerita yang menarik','2026-11-08'),(29,3,9,8.5,'Film animasi yang menyenangkan','2026-11-09'),(30,4,8,9.5,'Spider-Man sangat seru!','2026-11-10'),(31,4,10,8.0,'Adegan balap mobil sangat keren','2026-11-11'),(32,4,14,9.0,'Film Coco sangat mengharukan','2026-11-12'),(33,5,11,9.5,'Visual dunia Avatar sangat indah','2026-11-13'),(34,5,12,9.0,'Cerita Parasite sangat menarik','2026-11-14'),(35,5,13,10.0,'Salah satu film terbaik sepanjang masa','2026-11-15'),(36,6,15,9.0,'Adegan action John Wick sangat keren','2026-11-16'),(37,6,1,9.8,'Avengers tidak pernah mengecewakan','2026-11-17'),(38,7,3,9.5,'Titanic sangat emosional','2026-11-18'),(39,7,9,9.0,'Animasi dan musik Frozen bagus','2026-11-19'),(40,8,4,9.7,'Interstellar punya cerita yang luar biasa','2026-11-20');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id_user` int NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Andi Saputra','andi@gmail.com','password123'),(2,'Budi Santoso','budi@yaho.com','password123'),(3,'Citra Amelia','citra@gmail.com','password123'),(4,'Dewi Lestari','dewi@gmail.com','password123'),(5,'Euro Firmansyah','euroo@gmail.com','password123'),(6,'Fajar Ramadhan','fajar@yaho.com','password123'),(7,'Gita Permata','gita@gmail.com','password123'),(8,'Hendra Wijaya','hendra@gmail.com','password123'),(9,'Indah Sari','indah@gmail.com','password123'),(10,'Joko susilo','joko@gmail.com','password123');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-07 20:28:14
