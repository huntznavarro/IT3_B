-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: tigpaniid_db
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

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
-- Current Database: `tigpaniid_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `tigpaniid_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `tigpaniid_db`;

--
-- Table structure for table `accomplishments`
--

DROP TABLE IF EXISTS `accomplishments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `accomplishments` (
  `accomplishment_id` int(11) NOT NULL AUTO_INCREMENT,
  `agent_id` int(11) NOT NULL,
  `assignment_id` int(11) DEFAULT NULL,
  `accomplishment_description` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`accomplishment_id`),
  KEY `fk_accomplishments_agent` (`agent_id`),
  KEY `fk_accomplishments_assignment` (`assignment_id`),
  CONSTRAINT `fk_accomplishments_agent` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`agent_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_accomplishments_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accomplishments`
--

LOCK TABLES `accomplishments` WRITE;
/*!40000 ALTER TABLE `accomplishments` DISABLE KEYS */;
INSERT INTO `accomplishments` VALUES (1,5,6,'Completed assignment #6','2026-12-05 09:42:41'),(2,2,7,'Completed assignment #7','2026-12-05 10:52:24'),(3,5,8,'Completed assignment #8','2026-12-05 11:23:22'),(4,3,9,'Completed assignment #9','2026-12-06 07:02:01');
/*!40000 ALTER TABLE `accomplishments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `activity_logs`
--

DROP TABLE IF EXISTS `activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `activity_logs` (
  `activity_log_id` int(11) NOT NULL,
  `user_id` varchar(50) DEFAULT NULL,
  `user_email` varchar(50) DEFAULT NULL,
  `activity_log_action` varchar(50) NOT NULL,
  `activity_log_status` enum('success','failed') DEFAULT 'success',
  `activity_log_ip_address` varchar(45) DEFAULT NULL,
  `activity_log_user_agent` varchar(255) DEFAULT NULL,
  `activity_log_created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`activity_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_logs`
--

LOCK TABLES `activity_logs` WRITE;
/*!40000 ALTER TABLE `activity_logs` DISABLE KEYS */;
INSERT INTO `activity_logs` VALUES (0,'1','admin@example.com','view_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:09:58'),(1,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36','2026-12-01 09:58:51'),(2,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36','2026-12-01 10:00:05'),(3,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36','2026-12-01 10:00:58'),(4,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36','2026-12-01 10:08:29'),(5,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36','2026-12-01 10:16:33'),(6,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36','2026-12-01 11:51:44'),(7,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36','2026-12-01 12:05:58'),(8,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36','2026-12-01 12:06:11'),(9,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36','2026-12-01 14:02:28'),(10,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36','2026-12-02 00:28:55'),(11,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36','2026-12-02 13:58:25'),(12,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36','2026-12-02 14:02:49'),(13,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36','2026-12-02 14:02:57'),(14,'1','admin@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 06:23:41'),(15,'1','admin@example.com','view_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 06:23:41'),(16,'1','admin@example.com','view_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 06:23:47'),(17,'1','admin@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 06:23:51'),(18,'1','admin@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 06:23:52'),(19,'1','admin@example.com','view_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 06:23:52'),(20,'1','admin@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 06:23:54'),(21,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 06:24:28'),(22,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 07:49:12'),(23,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 07:50:34'),(24,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 07:50:48'),(25,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 08:00:15'),(26,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 08:02:44'),(27,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 08:03:00'),(28,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 08:05:03'),(29,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 08:05:12'),(30,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 08:13:49'),(31,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 08:55:13'),(32,'3','user@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 08:55:18'),(33,'3','user@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 08:57:23'),(34,'3','user@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 08:57:31'),(35,'3','user@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 08:57:48'),(36,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 08:59:41'),(37,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 08:59:53'),(38,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 09:10:52'),(39,'4','jelbier@email.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 09:11:50'),(40,'4','jelbier@email.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 09:13:01'),(41,'4','jelbier@email.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-12-05 09:13:13'),(42,'6','matt@email.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 09:18:44'),(43,'6','matt@email.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 09:18:55'),(44,'5','junbers@email.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 09:21:59'),(45,'5','junbers@email.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 09:33:16'),(46,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 09:33:27'),(47,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 09:35:48'),(48,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 09:36:40'),(49,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 09:42:47'),(50,'8','neric@gmail.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 09:43:47'),(51,'8','neric@gmail.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 09:44:01'),(52,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:27:56'),(53,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:28:00'),(54,'8','neric@gmail.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:35:46'),(55,'8','neric@gmail.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:35:55'),(56,'8','neric@gmail.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:36:07'),(57,'8','neric@gmail.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:36:10'),(58,'4','jelbier@email.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:36:30'),(59,'4','jelbier@email.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:36:37'),(60,'5','junbers@email.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:37:58'),(61,'5','junbers@email.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:38:08'),(62,'8','neric@gmail.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:38:17'),(63,'8','neric@gmail.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:38:55'),(64,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:42:01'),(65,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:42:52'),(66,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 10:43:02'),(67,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36','2026-12-05 10:52:08'),(68,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 10:52:15'),(69,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 11:06:49'),(70,'8','neric@gmail.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 11:06:55'),(71,'8','neric@gmail.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 11:22:29'),(72,'2','manager@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 11:22:36'),(73,'2','manager@example.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 11:23:25'),(74,'8','neric@gmail.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 11:23:31'),(75,'8','neric@gmail.com','logout','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:00:16'),(76,'1','admin@example.com','login','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:00:27'),(77,'1','admin@example.com','view_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:00:27'),(78,'1','admin@example.com','view_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:00:36'),(79,'1','admin@example.com','view_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:00:37'),(80,'1','admin@example.com','view_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:00:41'),(81,'1','admin@example.com','view_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:05:07'),(82,'1','admin@example.com','view_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:05:10'),(83,'1','admin@example.com','view_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:05:11'),(84,'1','admin@example.com','export_user_sessions','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:05:11'),(85,'1','admin@example.com','view_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:05:14'),(86,'1','admin@example.com','view_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:05:15'),(87,'1','admin@example.com','export_activity_logs','success','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-05 12:05:15');
/*!40000 ALTER TABLE `activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `agents`
--

DROP TABLE IF EXISTS `agents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `agents` (
  `agent_id` int(11) NOT NULL AUTO_INCREMENT,
  `agent_code` varchar(20) NOT NULL,
  `agent_first_name` varchar(50) NOT NULL,
  `agent_middle_name` varchar(50) DEFAULT NULL,
  `agent_last_name` varchar(50) NOT NULL,
  `agent_position` varchar(50) NOT NULL,
  `agent_contact_number` varchar(15) NOT NULL,
  `agent_email` varchar(100) DEFAULT NULL,
  `agent_address` varchar(150) DEFAULT NULL,
  `agent_status` enum('available','assigned','on_leave','inactive') NOT NULL DEFAULT 'available',
  `agent_created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `user_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`agent_id`),
  UNIQUE KEY `agent_code` (`agent_code`),
  KEY `fk_agents_user` (`user_id`),
  CONSTRAINT `fk_agents_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agents`
--

LOCK TABLES `agents` WRITE;
/*!40000 ALTER TABLE `agents` DISABLE KEYS */;
INSERT INTO `agents` VALUES (1,'AGT-001','bibing','bahaynon','bayantong','Tanod','09171234501','jelbier@email.com','Dahilayan','available','2026-12-02 14:14:55',4),(2,'AGT-002','junber','bahaynon','banyogan','Tanod','09171234502','junbers@email.com','Sankanan','available','2026-12-02 14:14:55',5),(3,'AGT-003','mattdong','oyong','ernane','Head Tanod','09171234503','matt@email.com','ticala','available','2026-12-02 14:14:55',6),(4,'AGT-004','jv','soco','espinosa','Tanod','09171234504','jv@email.com','lindaban','on_leave','2026-12-02 14:14:55',7),(5,'AGT-432C75','neric',NULL,'bahaynon','assettt','098787665','neric@gmail.com','zone 4','available','2026-12-05 08:06:44',8);
/*!40000 ALTER TABLE `agents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assignments`
--

DROP TABLE IF EXISTS `assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `assignments` (
  `assignment_id` int(11) NOT NULL AUTO_INCREMENT,
  `agent_id` int(11) NOT NULL,
  `baranggay_id` int(11) NOT NULL,
  `shift_name` enum('morning','afternoon','night','whole_day') NOT NULL,
  `assignment_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `assignment_end_date` timestamp NULL DEFAULT NULL,
  `assignment_status` enum('active','completed','cancelled') NOT NULL DEFAULT 'active',
  `assignment_cancel_reason` varchar(255) DEFAULT NULL,
  `assignment_updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `active_agent_id` int(11) GENERATED ALWAYS AS (if(`assignment_status` = 'active',`agent_id`,NULL)) VIRTUAL,
  PRIMARY KEY (`assignment_id`),
  UNIQUE KEY `uq_one_active_assignment` (`active_agent_id`),
  KEY `fk_assignment_agent` (`agent_id`),
  KEY `fk_assignment_baranggay` (`baranggay_id`),
  CONSTRAINT `fk_assignment_agent` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`agent_id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_assignment_baranggay` FOREIGN KEY (`baranggay_id`) REFERENCES `baranggay` (`baranggay_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignments`
--

LOCK TABLES `assignments` WRITE;
/*!40000 ALTER TABLE `assignments` DISABLE KEYS */;
INSERT INTO `assignments` VALUES (1,1,1,'morning','2026-12-04 16:00:00','2026-12-05 07:53:21','cancelled','cancelled by manager','2026-12-05 07:53:21',NULL),(2,2,2,'afternoon','2026-12-02 05:00:00','2026-12-05 06:25:10','cancelled','cancelled by manager','2026-12-05 06:25:10',NULL),(3,3,3,'night','2026-12-01 12:00:00','2026-12-01 15:00:00','completed',NULL,'2026-12-02 14:14:55',NULL),(4,3,4,'afternoon','2026-12-01 16:00:00','2026-12-02 15:08:24','cancelled','cancelled by manager','2026-12-02 15:08:24',NULL),(5,5,1,'whole_day','2026-12-04 16:00:00','2026-12-05 16:00:00','cancelled','cancelled by manager','2026-12-05 10:45:15',NULL),(6,5,2,'whole_day','2026-12-05 09:05:00','2026-12-05 09:42:41','completed',NULL,'2026-12-05 09:42:41',NULL),(7,2,4,'whole_day','2026-12-05 10:46:00','2026-12-05 10:52:24','completed',NULL,'2026-12-05 10:52:24',NULL),(8,5,3,'whole_day','2026-12-05 11:22:00','2026-12-05 11:23:22','completed',NULL,'2026-12-05 11:23:22',NULL),(9,3,4,'whole_day','2026-12-06 05:42:00','2026-12-06 07:02:01','completed',NULL,'2026-12-06 07:02:01',NULL);
/*!40000 ALTER TABLE `assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `baranggay`
--

DROP TABLE IF EXISTS `baranggay`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `baranggay` (
  `baranggay_id` int(11) NOT NULL AUTO_INCREMENT,
  `baranggay_name` varchar(50) NOT NULL,
  `baranggay_location` varchar(100) NOT NULL,
  `area_description` varchar(100) NOT NULL,
  `baranggay_captain` varchar(100) DEFAULT NULL,
  `baranggay_contact_number` varchar(15) DEFAULT NULL,
  `baranggay_created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`baranggay_id`),
  UNIQUE KEY `baranggay_name` (`baranggay_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `baranggay`
--

LOCK TABLES `baranggay` WRITE;
/*!40000 ALTER TABLE `baranggay` DISABLE KEYS */;
INSERT INTO `baranggay` VALUES (1,'dahilayan','North District','Residential area','Cap. Sagonlay','09181234561','2026-12-02 14:14:55'),(2,'Sankanan','South District','Commercial area','Cap. Salvo','09181234562','2026-12-02 14:14:55'),(3,'ticala','East District','Industrial area','Cap. barzaga','09181234563','2026-12-02 14:14:55'),(4,'lindaban','West District','Agricultural area','Cap.  Tolentino','091812344','2026-12-02 14:14:55');
/*!40000 ALTER TABLE `baranggay` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_sessions`
--

DROP TABLE IF EXISTS `user_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_sessions` (
  `session_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `session_start` datetime NOT NULL DEFAULT current_timestamp(),
  `session_end` datetime DEFAULT NULL,
  `session_duration` int(11) DEFAULT NULL,
  PRIMARY KEY (`session_id`),
  KEY `fk_user_sessions_user_id` (`user_id`),
  CONSTRAINT `fk_user_sessions_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_sessions`
--

LOCK TABLES `user_sessions` WRITE;
/*!40000 ALTER TABLE `user_sessions` DISABLE KEYS */;
INSERT INTO `user_sessions` VALUES (1,2,'2026-12-01 17:58:51','2026-12-01 18:00:05',74),(2,2,'2026-12-01 18:00:58','2026-12-01 18:08:29',451),(4,2,'2026-12-01 19:51:44','2026-12-01 20:05:58',854),(5,2,'2026-12-01 20:06:11','2026-12-01 22:02:28',6977),(7,2,'2026-12-02 21:58:25','2026-12-02 22:02:49',264),(9,1,'2026-12-05 14:23:41','2026-12-05 14:23:51',10),(10,1,'2026-12-05 14:23:52','2026-12-05 14:23:54',2),(12,2,'2026-12-05 15:49:12','2026-12-05 15:50:34',82),(13,2,'2026-12-05 15:50:48','2026-12-05 16:00:15',567),(14,2,'2026-12-05 16:02:44','2026-12-05 16:03:00',16),(15,2,'2026-12-05 16:05:03','2026-12-05 16:05:12',9),(16,2,'2026-12-05 16:13:49','2026-12-05 16:59:41',2752),(17,3,'2026-12-05 16:55:18','2026-12-05 16:57:23',125),(18,3,'2026-12-05 16:57:31','2026-12-05 16:57:48',17),(19,2,'2026-12-05 16:59:53','2026-12-05 17:10:52',659),(24,2,'2026-12-05 17:33:27','2026-12-05 17:35:48',141),(25,2,'2026-12-05 17:36:40','2026-12-05 17:42:47',367),(27,2,'2026-12-05 18:27:56','2026-12-05 18:28:00',4),(28,8,'2026-12-05 18:35:46','2026-12-05 18:35:55',9),(29,8,'2026-12-05 18:36:07','2026-12-05 18:36:10',3),(30,4,'2026-12-05 18:36:30','2026-12-05 18:36:37',7),(31,5,'2026-12-05 18:37:58','2026-12-05 18:38:08',10),(32,8,'2026-12-05 18:38:17','2026-12-05 18:38:55',38),(33,2,'2026-12-05 18:42:01','2026-12-05 18:42:52',51),(34,2,'2026-12-05 18:43:02','2026-12-05 18:52:08',546),(35,2,'2026-12-05 18:52:15','2026-12-05 19:06:49',874),(36,8,'2026-12-05 19:06:55','2026-12-05 19:22:29',934),(37,2,'2026-12-05 19:22:36','2026-12-05 19:23:25',49),(38,8,'2026-12-05 19:23:31','2026-12-05 20:00:16',2205),(39,1,'2026-12-05 20:00:27','2026-12-05 20:10:02',575),(40,2,'2026-12-05 20:16:30','2026-12-05 21:11:00',3270),(41,8,'2026-12-05 21:11:22','2026-12-05 21:40:05',1723),(42,5,'2026-12-05 21:40:13','2026-12-05 21:40:17',4),(43,4,'2026-12-05 21:40:27','2026-12-05 21:40:36',9),(44,8,'2026-12-05 21:40:42','2026-12-05 22:11:32',1850),(45,5,'2026-12-05 22:11:45','2026-12-05 22:11:52',7),(46,2,'2026-12-06 13:28:08','2026-12-06 13:43:47',939),(47,8,'2026-12-06 13:44:04',NULL,NULL),(48,2,'2026-12-06 13:57:52','2026-12-06 14:24:59',1627),(49,2,'2026-12-06 14:25:08','2026-12-06 14:55:51',1843),(50,2,'2026-12-06 14:55:58','2026-12-06 14:56:51',53),(51,1,'2026-12-06 14:57:02','2026-12-06 14:57:12',10),(52,2,'2026-12-06 14:58:16','2026-12-06 15:02:07',231),(53,6,'2026-12-06 15:02:39','2026-12-06 15:02:47',8),(54,2,'2026-12-06 15:02:55',NULL,NULL);
/*!40000 ALTER TABLE `user_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_email` varchar(50) NOT NULL,
  `user_username` varchar(20) NOT NULL,
  `user_password` varchar(255) NOT NULL,
  `user_role` enum('admin','manager','user') NOT NULL DEFAULT 'user',
  `user_created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `user_updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `user_email` (`user_email`),
  UNIQUE KEY `user_username` (`user_username`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin@example.com','admin','$2y$10$HNfhClczEWBxcFuJwP53iu2Y75Tba7IEtmX8vX.1tp0dZ5EVt9CbO','admin','2026-12-01 09:15:56','2026-12-01 09:15:56'),(2,'manager@example.com','manager','$2y$10$HNfhClczEWBxcFuJwP53iu2Y75Tba7IEtmX8vX.1tp0dZ5EVt9CbO','manager','2026-12-01 09:15:56','2026-12-01 09:15:56'),(3,'user@example.com','user','$2y$10$HNfhClczEWBxcFuJwP53iu2Y75Tba7IEtmX8vX.1tp0dZ5EVt9CbO','user','2026-12-01 09:15:56','2026-12-01 09:15:56'),(4,'jelbier@email.com','bibing','$2y$10$0u4Y6A9LA21mddM24brl8OSlYHjxlCd5iQR0Lwna5r1LoCQ41tdeG','user','2026-12-05 09:08:24','2026-12-05 10:32:53'),(5,'junbers@email.com','junber','$2y$10$0u4Y6A9LA21mddM24brl8OSlYHjxlCd5iQR0Lwna5r1LoCQ41tdeG','user','2026-12-05 09:08:24','2026-12-05 10:32:53'),(6,'matt@email.com','mattdong','$2y$10$0u4Y6A9LA21mddM24brl8OSlYHjxlCd5iQR0Lwna5r1LoCQ41tdeG','user','2026-12-05 09:08:24','2026-12-05 10:32:53'),(7,'jv@email.com','jv','$2y$10$0u4Y6A9LA21mddM24brl8OSlYHjxlCd5iQR0Lwna5r1LoCQ41tdeG','user','2026-12-05 09:08:24','2026-12-05 10:32:53'),(8,'neric@gmail.com','neric','$2y$10$0u4Y6A9LA21mddM24brl8OSlYHjxlCd5iQR0Lwna5r1LoCQ41tdeG','user','2026-12-05 09:08:24','2026-12-05 10:32:53');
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

-- Dump completed on 2026-12-06 15:22:33
