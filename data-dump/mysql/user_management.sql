-- MySQL dump 10.13  Distrib 8.4.13, for Linux (aarch64)
--
-- Host: localhost    Database: user_management
-- ------------------------------------------------------
-- Server version	8.4.13

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `created_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `used_at` datetime(6) DEFAULT NULL,
  `id` binary(16) NOT NULL,
  `user_id` binary(16) NOT NULL,
  `token_hash` varchar(128) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKajre85ybxavf1tt4omkrs5p6g` (`token_hash`),
  KEY `FKk3ndxg5xp6v7wd4gjyusp15gq` (`user_id`),
  CONSTRAINT `FKk3ndxg5xp6v7wd4gjyusp15gq` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
INSERT INTO `password_reset_tokens` VALUES ('2026-12-02 11:47:21.253191','2026-12-02 12:17:21.246832',NULL,0x8E2D35BA06F14852ADBF3D84062E719B,0x48DD3D38A6644802A7490B180A1D48ED,'5b15bf09404d042f2113dcacfcea11bb4abe0cd526ecbf70365252dd60d957d2');
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_accounts`
--

DROP TABLE IF EXISTS `social_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_accounts` (
  `linked_at` datetime(6) NOT NULL,
  `id` binary(16) NOT NULL,
  `user_id` binary(16) NOT NULL,
  `display_name` varchar(200) DEFAULT NULL,
  `avatar_url` varchar(500) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `provider_user_id` varchar(255) NOT NULL,
  `provider` enum('FACEBOOK','GITHUB','GOOGLE','LOCAL') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_social_provider_user` (`provider`,`provider_user_id`),
  KEY `FK6rmxxiton5yuvu7ph2hcq2xn7` (`user_id`),
  CONSTRAINT `FK6rmxxiton5yuvu7ph2hcq2xn7` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_accounts`
--

LOCK TABLES `social_accounts` WRITE;
/*!40000 ALTER TABLE `social_accounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_roles` (
  `user_id` binary(16) NOT NULL,
  `role` enum('ROLE_ADMIN','ROLE_USER') NOT NULL,
  PRIMARY KEY (`user_id`,`role`),
  CONSTRAINT `FKhfh9dx7w3ubf1co1vdev94g3f` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_roles`
--

LOCK TABLES `user_roles` WRITE;
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
INSERT INTO `user_roles` VALUES (0x419FD451DF374EBCAD1A92AD67D91301,'ROLE_USER'),(0x48DD3D38A6644802A7490B180A1D48ED,'ROLE_USER'),(0x6429F8CCAF424457B85D9649F033D20D,'ROLE_USER'),(0x755D4E104D184FB591E8124D40630D82,'ROLE_USER'),(0xA7494D229DDA4DB4BB67E57ABA92748B,'ROLE_USER'),(0xB5320D2AF3624364A28CCF5A0D9686A4,'ROLE_USER'),(0xC938C9EB6F7E4BFA866377A7A312E0B3,'ROLE_USER'),(0xC9437EDBC989422E9A50F7DCD0DA59CA,'ROLE_USER');
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `email_verified` bit(1) NOT NULL,
  `enabled` bit(1) NOT NULL,
  `failed_login_attempts` int NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `last_login_at` datetime(6) DEFAULT NULL,
  `lock_until` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) NOT NULL,
  `id` binary(16) NOT NULL,
  `phone_number` varchar(30) DEFAULT NULL,
  `postal_code` varchar(30) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `state` varchar(100) DEFAULT NULL,
  `avatar_url` varchar(500) DEFAULT NULL,
  `address_line1` varchar(255) DEFAULT NULL,
  `address_line2` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (0x00,0x01,0,'2026-12-01 18:47:10.104152','2026-12-01 18:47:10.126195',NULL,'2026-12-01 18:47:10.183582',0x419FD451DF374EBCAD1A92AD67D91301,'+1-555-0199',NULL,NULL,NULL,'Aarav','Mehta',NULL,NULL,NULL,NULL,'e2e.user.357d0f76@example.com','$2a$10$G9Ae.X5Zx4SwncMteZtGAeKjKJYk9b1JMQJAeJtbUHF8Sx95j8McC'),(0x00,0x01,0,'2026-12-02 11:47:20.898380','2026-12-02 11:47:21.024325',NULL,'2026-12-02 11:47:21.140355',0x48DD3D38A6644802A7490B180A1D48ED,'+1-555-0188',NULL,'Seattle',NULL,'Kabir','Verma','WA',NULL,NULL,NULL,'gw.user.23b2b268@example.com','$2a$10$5i0ouoH3xVKNeMx/1IQy.ufUUpOj9aUUXW4..vjC6bFkUAYZpaTsy'),(0x00,0x01,0,'2026-12-02 11:34:31.533604','2026-12-02 11:34:31.703889',NULL,'2026-12-02 11:34:31.801020',0x6429F8CCAF424457B85D9649F033D20D,'+1-555-0142',NULL,'Austin','USA','Riya','Sharma','TX',NULL,NULL,NULL,'audit.user.596ea7af@example.com','$2a$10$NU6/b5I3CPFlpIFStkNleepWIB4m1qeQP1R1kpcwZw8KxG5v2Uki2'),(0x00,0x01,0,'2026-11-30 18:11:04.626688','2026-11-30 18:11:04.626466',NULL,'2026-11-30 18:11:04.626688',0x755D4E104D184FB591E8124D40630D82,'+1-555-0100',NULL,NULL,NULL,'Alice','Smith',NULL,NULL,NULL,NULL,'alice@example.com','$2a$10$mZfjFUzFM3wCOtGMCNiDzu33EXfylRW7NQRygjx9VmAOhTL0NINQu'),(0x00,0x01,0,'2026-12-01 18:44:31.464131','2026-12-01 18:44:31.570986',NULL,'2026-12-01 18:44:31.629548',0xA7494D229DDA4DB4BB67E57ABA92748B,'+1-555-0199',NULL,NULL,NULL,'Aarav','Mehta',NULL,NULL,NULL,NULL,'e2e.user.218b9609@example.com','$2a$10$.CsLRc/digV0hxxoVzIA9uILRCRdYUKUfdnhTisEepLfEJiVnoaRW'),(0x00,0x01,0,'2026-12-01 18:44:44.503409','2026-12-01 18:44:44.523724',NULL,'2026-12-01 18:44:44.578431',0xB5320D2AF3624364A28CCF5A0D9686A4,'+1-555-0199',NULL,NULL,NULL,'Aarav','Mehta',NULL,NULL,NULL,NULL,'e2e.user.dc900aef@example.com','$2a$10$DJmUmYbjBfqzASYWm73hvOT/LjW43Q7D8AQrbVlCUmwZjg5otxLjG'),(0x00,0x01,0,'2026-11-30 18:10:01.857005','2026-11-30 18:13:09.522636',NULL,'2026-11-30 18:13:09.614229',0xC938C9EB6F7E4BFA866377A7A312E0B3,'+1-555-0101',NULL,NULL,NULL,'Bob','Builder',NULL,NULL,NULL,NULL,'bob@example.com','$2a$10$MfiSjypa/RTmSYlIfbzBZ.0GxX49cAT056bMkcNy5OrKaP9tw6PxS'),(0x00,0x01,0,'2026-12-02 11:34:55.066153','2026-12-02 11:34:55.084458',NULL,'2026-12-02 11:34:55.150735',0xC9437EDBC989422E9A50F7DCD0DA59CA,'+1-555-0142',NULL,'Austin','USA','Riya','Sharma','TX',NULL,NULL,NULL,'audit.user.41675766@example.com','$2a$10$EtDyVQVDV1fML9UgnFxhOOYRsZTPAmfUi8fKjYTyac2MyPikIDGlq');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'user_management'
--

--
-- Dumping routines for database 'user_management'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 10:46:08
