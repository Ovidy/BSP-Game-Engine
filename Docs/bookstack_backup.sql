/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.8-MariaDB, for Linux (aarch64)
--
-- Host: localhost    Database: bookstack
-- ------------------------------------------------------
-- Server version	11.8.8-MariaDB-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `activities`
--

DROP TABLE IF EXISTS `activities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `activities` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(191) NOT NULL,
  `detail` text NOT NULL,
  `user_id` int(11) NOT NULL,
  `ip` varchar(45) NOT NULL,
  `loggable_id` bigint(20) unsigned DEFAULT NULL,
  `loggable_type` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `activities_user_id_index` (`user_id`),
  KEY `activities_entity_id_index` (`loggable_id`),
  KEY `activities_key_index` (`type`),
  KEY `activities_created_at_index` (`created_at`),
  KEY `activities_ip_index` (`ip`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activities`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `activities` WRITE;
/*!40000 ALTER TABLE `activities` DISABLE KEYS */;
INSERT INTO `activities` VALUES
(1,'auth_login','standard; (1) Admin',1,'192.168.65.1',NULL,NULL,'2026-05-04 12:56:20','2026-05-04 12:56:20'),
(2,'bookshelf_create','BSP Game Engine',1,'192.168.65.1',NULL,NULL,'2026-05-04 13:04:49','2026-11-22 21:06:13'),
(3,'book_create','(2) Chapter 1 - Project Setup',1,'192.168.65.1',2,'book','2026-05-04 13:06:58','2026-05-04 13:06:58'),
(4,'bookshelf_update','BSP Game Engine',1,'192.168.65.1',NULL,NULL,'2026-05-04 13:06:58','2026-11-22 21:06:13'),
(5,'bookshelf_create','(3) Engine Fundamentals',1,'192.168.65.1',3,'bookshelf','2026-05-04 13:10:56','2026-05-04 13:10:56'),
(6,'bookshelf_delete','BSP Game Engine',1,'192.168.65.1',NULL,NULL,'2026-05-04 13:11:08','2026-11-22 21:06:13'),
(7,'book_update','(2) Project Setup',1,'192.168.65.1',2,'book','2026-05-04 13:11:26','2026-05-04 13:11:26'),
(8,'book_update','(2) Getting Started',1,'192.168.65.1',2,'book','2026-05-04 13:12:15','2026-05-04 13:12:15'),
(9,'book_update','(2) Getting Started',1,'192.168.65.1',2,'book','2026-05-04 13:13:13','2026-05-04 13:13:13'),
(10,'chapter_create','(4) Chapter 1: Project Structure',1,'192.168.65.1',4,'chapter','2026-05-04 13:58:02','2026-05-04 13:58:02'),
(11,'page_create','(5) Technologies',1,'192.168.65.1',5,'page','2026-05-04 13:58:31','2026-05-04 13:58:31'),
(12,'page_update','(5) Technologies',1,'192.168.65.1',5,'page','2026-05-04 14:01:01','2026-05-04 14:01:01'),
(13,'page_update','(5) Overview',1,'192.168.65.1',5,'page','2026-05-04 14:06:21','2026-05-04 14:06:21'),
(14,'chapter_update','(4) Chapter 1: Engine Structure',1,'192.168.65.1',4,'chapter','2026-05-04 14:06:57','2026-05-04 14:06:57'),
(15,'page_update','(5) Overview',1,'192.168.65.1',5,'page','2026-05-04 14:09:27','2026-05-04 14:09:27'),
(16,'page_create','(6) Directory Structure',1,'192.168.65.1',6,'page','2026-05-04 14:11:48','2026-05-04 14:11:48'),
(17,'page_update','(6) Directory Structure',1,'192.168.65.1',6,'page','2026-05-04 14:15:09','2026-05-04 14:15:09'),
(18,'settings_update','customization',1,'192.168.65.1',NULL,NULL,'2026-05-04 14:18:09','2026-05-04 14:18:09'),
(19,'page_update','(6) Directory Structure',1,'192.168.65.1',6,'page','2026-05-04 14:29:00','2026-05-04 14:29:00'),
(20,'page_create','(7) Setup',1,'192.168.65.1',7,'page','2026-05-04 14:51:38','2026-05-04 14:51:38'),
(21,'page_update','(7) Setup',1,'192.168.65.1',7,'page','2026-05-04 14:57:34','2026-05-04 14:57:34'),
(22,'settings_update','customization',1,'192.168.65.1',NULL,NULL,'2026-05-04 14:58:16','2026-05-04 14:58:16'),
(23,'page_update','(7) Setup',1,'192.168.65.1',7,'page','2026-05-04 14:59:35','2026-05-04 14:59:35'),
(24,'auth_login','standard; (1) Admin',1,'192.168.65.1',NULL,NULL,'2026-05-04 15:05:38','2026-05-04 15:05:38'),
(25,'settings_update','registration',1,'192.168.65.1',NULL,NULL,'2026-05-04 15:16:15','2026-05-04 15:16:15'),
(26,'auth_login','standard; (1) Admin',1,'192.168.65.1',NULL,NULL,'2026-05-04 15:16:34','2026-05-04 15:16:34'),
(27,'auth_login','standard; (1) Admin',1,'192.168.65.1',NULL,NULL,'2026-05-04 15:29:56','2026-05-04 15:29:56'),
(28,'page_update','(7) Setup',1,'192.168.65.1',7,'page','2026-05-04 15:45:09','2026-05-04 15:45:09'),
(29,'chapter_create','(8) Chapter 2: Hello World!',1,'192.168.65.1',8,'chapter','2026-05-04 15:46:34','2026-05-04 15:46:34'),
(30,'page_update','(7) Project Setup',1,'192.168.65.1',7,'page','2026-05-04 15:47:12','2026-05-04 15:47:12'),
(31,'page_move','(7) Project Setup',1,'192.168.65.1',7,'page','2026-05-04 15:47:16','2026-05-04 15:47:16'),
(32,'page_create','(9) Summary',1,'192.168.65.1',9,'page','2026-05-04 15:48:51','2026-05-04 15:48:51'),
(33,'page_update','(7) Project Setup',1,'192.168.65.1',7,'page','2026-05-05 05:49:51','2026-05-05 05:49:51'),
(34,'page_update','(7) Project Setup',1,'192.168.65.1',7,'page','2026-05-05 05:57:14','2026-05-05 05:57:14'),
(35,'page_create','(10) Creating a Simple Game',1,'192.168.65.1',10,'page','2026-05-05 05:58:21','2026-05-05 05:58:21'),
(36,'page_update','(10) Creating a Simple Game',1,'192.168.65.1',10,'page','2026-05-05 06:21:35','2026-05-05 06:21:35'),
(37,'page_update','(10) Creating a Simple Game',1,'192.168.65.1',10,'page','2026-05-05 06:30:26','2026-05-05 06:30:26'),
(38,'page_update','(10) Creating a Simple Game',1,'192.168.65.1',10,'page','2026-05-05 06:33:28','2026-05-05 06:33:28'),
(39,'page_update','(10) Creating a Simple Game',1,'192.168.65.1',10,'page','2026-05-05 06:38:11','2026-05-05 06:38:11'),
(40,'page_update','(10) Creating a Simple Game',1,'192.168.65.1',10,'page','2026-05-05 06:43:39','2026-05-05 06:43:39'),
(41,'page_update','(10) Creating a Simple Game',1,'192.168.65.1',10,'page','2026-05-07 13:32:10','2026-05-07 13:32:10'),
(42,'page_update','(10) Creating a Simple Game',1,'192.168.65.1',10,'page','2026-05-07 13:35:51','2026-05-07 13:35:51'),
(43,'page_update','(10) Creating a Simple Game',1,'192.168.65.1',10,'page','2026-05-07 13:38:21','2026-05-07 13:38:21'),
(44,'page_update','(10) Creating a Simple Game',1,'10.89.6.2',10,'page','2026-11-22 17:12:28','2026-11-22 17:12:28'),
(45,'book_delete','(2) Getting Started',1,'10.89.6.2',2,'book','2026-11-22 21:06:13','2026-11-22 21:06:13'),
(46,'book_create','(11) Getting Started',1,'10.89.6.2',11,'book','2026-11-22 21:06:29','2026-11-22 21:06:29'),
(47,'bookshelf_update','(3) Engine Fundamentals',1,'10.89.6.2',3,'bookshelf','2026-11-22 21:06:29','2026-11-22 21:06:29'),
(48,'chapter_create','(13) Chapter 1: Engine Structure',1,'10.89.6.2',13,'chapter','2026-11-22 21:07:14','2026-11-22 21:07:14'),
(49,'page_delete','(12) New Page',1,'10.89.6.2',12,'page','2026-11-22 21:07:26','2026-11-22 21:07:26'),
(50,'page_create','(14) Overview',1,'10.89.6.2',14,'page','2026-11-22 21:08:38','2026-11-22 21:08:38'),
(51,'page_create','(15) Directory Structure',1,'10.89.6.2',15,'page','2026-11-22 21:09:16','2026-11-22 21:09:16'),
(52,'page_update','(14) Overview',1,'10.89.6.2',14,'page','2026-11-22 21:09:37','2026-11-22 21:09:37'),
(53,'page_create','(16) Coordinate Systems & Conventions',1,'10.89.6.2',16,'page','2026-11-22 21:10:15','2026-11-22 21:10:15'),
(54,'page_create','(17) Summary',1,'10.89.6.2',17,'page','2026-11-22 21:10:36','2026-11-22 21:10:36'),
(55,'page_delete','(18) New Page',1,'10.89.6.2',18,'page','2026-11-22 21:11:24','2026-11-22 21:11:24'),
(56,'chapter_create','(19) Chapter 2: Hello World!',1,'10.89.6.2',19,'chapter','2026-11-22 21:11:37','2026-11-22 21:11:37'),
(57,'page_create','(20) Project Setup',1,'10.89.6.2',20,'page','2026-11-22 21:12:15','2026-11-22 21:12:15'),
(58,'page_create','(21) Creating a Simple Game',1,'10.89.6.2',21,'page','2026-11-22 21:13:12','2026-11-22 21:13:12'),
(59,'page_create','(22) Running & Controls Reference',1,'10.89.6.2',22,'page','2026-11-22 21:14:05','2026-11-22 21:14:05'),
(60,'bookshelf_update','(3) Engine Fundamentals',1,'10.89.6.2',3,'bookshelf','2026-11-22 21:33:01','2026-11-22 21:33:01'),
(61,'book_update','(11) Getting Started',1,'10.89.6.2',11,'book','2026-11-22 21:33:38','2026-11-22 21:33:38'),
(62,'chapter_update','(13) Chapter 1: Engine Structure',1,'10.89.6.2',13,'chapter','2026-11-22 21:34:00','2026-11-22 21:34:00'),
(63,'chapter_update','(19) Chapter 2: Hello World!',1,'10.89.6.2',19,'chapter','2026-11-22 21:34:20','2026-11-22 21:34:20');
/*!40000 ALTER TABLE `activities` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `api_tokens`
--

DROP TABLE IF EXISTS `api_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `api_tokens` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `token_id` varchar(191) NOT NULL,
  `secret` varchar(191) NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `expires_at` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `api_tokens_token_id_unique` (`token_id`),
  KEY `api_tokens_user_id_index` (`user_id`),
  KEY `api_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `api_tokens`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `api_tokens` WRITE;
/*!40000 ALTER TABLE `api_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `api_tokens` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `attachments`
--

DROP TABLE IF EXISTS `attachments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `attachments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `path` text NOT NULL,
  `extension` varchar(20) NOT NULL,
  `uploaded_to` bigint(20) unsigned NOT NULL,
  `external` tinyint(1) NOT NULL,
  `order` int(11) NOT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `updated_by` int(10) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `attachments_uploaded_to_index` (`uploaded_to`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attachments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `attachments` WRITE;
/*!40000 ALTER TABLE `attachments` DISABLE KEYS */;
/*!40000 ALTER TABLE `attachments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `bookshelves_books`
--

DROP TABLE IF EXISTS `bookshelves_books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookshelves_books` (
  `bookshelf_id` bigint(20) unsigned NOT NULL,
  `book_id` bigint(20) unsigned NOT NULL,
  `order` int(10) unsigned NOT NULL,
  PRIMARY KEY (`bookshelf_id`,`book_id`),
  KEY `bookshelves_books_book_id_foreign` (`book_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookshelves_books`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `bookshelves_books` WRITE;
/*!40000 ALTER TABLE `bookshelves_books` DISABLE KEYS */;
INSERT INTO `bookshelves_books` VALUES
(3,11,0);
/*!40000 ALTER TABLE `bookshelves_books` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(191) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  UNIQUE KEY `cache_key_unique` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `commentable_id` bigint(20) unsigned NOT NULL,
  `commentable_type` varchar(191) NOT NULL,
  `html` longtext DEFAULT NULL,
  `parent_id` int(10) unsigned DEFAULT NULL,
  `local_id` int(10) unsigned DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `updated_by` int(10) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `content_ref` varchar(191) NOT NULL,
  `archived` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `comments_entity_id_entity_type_index` (`commentable_id`,`commentable_type`),
  KEY `comments_local_id_index` (`local_id`),
  KEY `comments_archived_index` (`archived`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `deletions`
--

DROP TABLE IF EXISTS `deletions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `deletions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `deleted_by` int(10) unsigned DEFAULT NULL,
  `deletable_type` varchar(100) NOT NULL,
  `deletable_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `deletions_deleted_by_index` (`deleted_by`),
  KEY `deletions_deletable_type_index` (`deletable_type`),
  KEY `deletions_deletable_id_index` (`deletable_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deletions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `deletions` WRITE;
/*!40000 ALTER TABLE `deletions` DISABLE KEYS */;
INSERT INTO `deletions` VALUES
(2,1,'book',2,'2026-11-22 21:06:13','2026-11-22 21:06:13'),
(3,1,'page',12,'2026-11-22 21:07:26','2026-11-22 21:07:26'),
(4,1,'page',18,'2026-11-22 21:11:24','2026-11-22 21:11:24');
/*!40000 ALTER TABLE `deletions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `email_confirmations`
--

DROP TABLE IF EXISTS `email_confirmations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_confirmations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `email_confirmations_user_id_index` (`user_id`),
  KEY `email_confirmations_token_index` (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_confirmations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `email_confirmations` WRITE;
/*!40000 ALTER TABLE `email_confirmations` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_confirmations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `entities`
--

DROP TABLE IF EXISTS `entities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `entities` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(10) NOT NULL,
  `name` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `book_id` bigint(20) unsigned DEFAULT NULL,
  `chapter_id` bigint(20) unsigned DEFAULT NULL,
  `priority` int(10) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `updated_by` int(10) unsigned DEFAULT NULL,
  `owned_by` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`,`type`),
  KEY `entities_type_index` (`type`),
  KEY `entities_slug_index` (`slug`),
  KEY `entities_book_id_index` (`book_id`),
  KEY `entities_chapter_id_index` (`chapter_id`),
  KEY `entities_updated_at_index` (`updated_at`),
  KEY `entities_deleted_at_index` (`deleted_at`),
  KEY `entities_owned_by_index` (`owned_by`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entities`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `entities` WRITE;
/*!40000 ALTER TABLE `entities` DISABLE KEYS */;
INSERT INTO `entities` VALUES
(2,'book','Getting Started','getting-started',NULL,NULL,NULL,'2026-05-04 13:06:58','2026-11-22 21:06:13','2026-11-22 21:06:13',1,1,1),
(3,'bookshelf','Engine Fundamentals','engine-fundamentals',NULL,NULL,NULL,'2026-05-04 13:10:56','2026-11-22 21:33:01',NULL,1,1,1),
(4,'chapter','Chapter 1: Engine Structure','chapter-1-engine-structure',2,NULL,2,'2026-05-04 13:58:02','2026-11-22 21:06:13','2026-11-22 21:06:13',1,1,1),
(5,'page','Overview','overview',2,4,1,'2026-05-04 13:58:10','2026-11-22 21:06:13','2026-11-22 21:06:13',1,1,1),
(6,'page','Directory Structure','directory-structure',2,4,2,'2026-05-04 14:10:03','2026-11-22 21:06:13','2026-11-22 21:06:13',1,1,1),
(7,'page','Project Setup','project-setup',2,8,3,'2026-05-04 14:39:17','2026-11-22 21:06:13','2026-11-22 21:06:13',1,1,1),
(8,'chapter','Chapter 2: Hello World!','chapter-2-hello-world',2,NULL,3,'2026-05-04 15:46:34','2026-11-22 21:06:13','2026-11-22 21:06:13',1,1,1),
(9,'page','Summary','summary',2,4,3,'2026-05-04 15:47:32','2026-11-22 21:06:13','2026-11-22 21:06:13',1,1,1),
(10,'page','Creating a Simple Game','creating-a-simple-game',2,8,4,'2026-05-05 05:57:55','2026-11-22 21:06:13','2026-11-22 21:06:13',1,1,1),
(11,'book','Getting Started','getting-started',NULL,NULL,NULL,'2026-11-22 21:06:29','2026-11-22 21:33:38',NULL,1,1,1),
(12,'page','New Page','',11,NULL,NULL,'2026-11-22 21:06:30','2026-11-22 21:07:26','2026-11-22 21:07:26',1,1,1),
(13,'chapter','Chapter 1: Engine Structure','chapter-1-engine-structure',11,NULL,2,'2026-11-22 21:07:14','2026-11-22 21:34:00',NULL,1,1,1),
(14,'page','Overview','overview',11,13,1,'2026-11-22 21:07:29','2026-11-22 21:09:37',NULL,1,1,1),
(15,'page','Directory Structure','directory-structure',11,13,2,'2026-11-22 21:08:46','2026-11-22 21:09:16',NULL,1,1,1),
(16,'page','Coordinate Systems & Conventions','coordinate-systems-conventions',11,13,3,'2026-11-22 21:09:45','2026-11-22 21:10:15',NULL,1,1,1),
(17,'page','Summary','summary',11,13,4,'2026-11-22 21:10:20','2026-11-22 21:10:36',NULL,1,1,1),
(18,'page','New Page','',11,NULL,NULL,'2026-11-22 21:11:00','2026-11-22 21:11:24','2026-11-22 21:11:24',1,1,1),
(19,'chapter','Chapter 2: Hello World!','chapter-2-hello-world',11,NULL,3,'2026-11-22 21:11:37','2026-11-22 21:34:20',NULL,1,1,1),
(20,'page','Project Setup','project-setup',11,19,1,'2026-11-22 21:11:44','2026-11-22 21:12:15',NULL,1,1,1),
(21,'page','Creating a Simple Game','creating-a-simple-game',11,19,2,'2026-11-22 21:12:20','2026-11-22 21:13:12',NULL,1,1,1),
(22,'page','Running & Controls Reference','running-controls-reference',11,19,3,'2026-11-22 21:13:34','2026-11-22 21:14:05',NULL,1,1,1);
/*!40000 ALTER TABLE `entities` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `entity_container_data`
--

DROP TABLE IF EXISTS `entity_container_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `entity_container_data` (
  `entity_id` bigint(20) unsigned NOT NULL,
  `entity_type` varchar(10) NOT NULL,
  `description` text NOT NULL,
  `description_html` text NOT NULL,
  `default_template_id` bigint(20) unsigned DEFAULT NULL,
  `image_id` int(10) unsigned DEFAULT NULL,
  `sort_rule_id` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`entity_id`,`entity_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entity_container_data`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `entity_container_data` WRITE;
/*!40000 ALTER TABLE `entity_container_data` DISABLE KEYS */;
INSERT INTO `entity_container_data` VALUES
(2,'book','This book describes how to set up a environment setup for the engine.\r\n','<p>This book describes how to set up a environment setup for the engine.</p><p><br></p>',NULL,NULL,NULL),
(3,'bookshelf','Core concepts, architecture, setup guides, and deep dives into every subsystem of BSP Game Engine—from project structure and your first playable scene to ECS, Binary Space Partitioning, 3D rendering, physics, and input.','<p><span>Core concepts, architecture, setup guides, and deep dives into every subsystem of BSP Game Engine—from project structure and your first playable scene to ECS, Binary Space Partitioning, 3D rendering, physics, and input.</span><br></p>',NULL,NULL,NULL),
(4,'chapter','This chapter explains the main project structure of the engine, main technologies, and how they are related to one another.\r\n','<p>This chapter explains the main project structure of the engine, main technologies, and how they are related to one another.</p><p><br></p>',NULL,NULL,NULL),
(8,'chapter','Create a basic project with a prepared world map and objects.\r\n','<p>Create a basic project with a prepared world map and objects.</p><p><br></p>',NULL,NULL,NULL),
(11,'book','Everything you need to understand the engine\'s layout, compile the workspace on Windows, macOS, or Linux, and build your first playable 3D BSP scene in `main.cpp`.','<p><span>Everything you need to understand the engine\'s layout, compile the workspace on Windows, macOS, or Linux, and build your first playable 3D BSP scene in </span><span>`main.cpp`</span><span>.</span></p>',NULL,NULL,NULL),
(13,'chapter','High-level overview of BSP Game Engine\'s goals, technology stack, repository layout, and 2D/3D coordinate conventions.','<p><span>High-level overview of BSP Game Engine\'s goals, technology stack, repository layout, and 2D/3D coordinate conventions.</span></p>',NULL,NULL,NULL),
(19,'chapter','Step-by-step instructions to generate build files with Premake5, compile the engine, build a playable scene from scratch in `main.cpp`, and explore the built-in controls.','<p><span>Step-by-step instructions to generate build files with Premake5, compile the engine, build a playable scene from scratch in </span><span>`main.cpp`</span><span>, and explore the built-in controls.</span></p>',NULL,NULL,NULL);
/*!40000 ALTER TABLE `entity_container_data` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `entity_page_data`
--

DROP TABLE IF EXISTS `entity_page_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `entity_page_data` (
  `page_id` bigint(20) unsigned NOT NULL,
  `draft` tinyint(1) NOT NULL,
  `template` tinyint(1) NOT NULL,
  `revision_count` int(10) unsigned NOT NULL,
  `editor` varchar(50) NOT NULL,
  `html` longtext NOT NULL,
  `text` longtext NOT NULL,
  `markdown` longtext NOT NULL,
  PRIMARY KEY (`page_id`),
  KEY `entity_page_data_draft_index` (`draft`),
  KEY `entity_page_data_template_index` (`template`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entity_page_data`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `entity_page_data` WRITE;
/*!40000 ALTER TABLE `entity_page_data` DISABLE KEYS */;
INSERT INTO `entity_page_data` VALUES
(5,0,0,4,'wysiwyg','<p id=\"bkmrk-the%C2%A0\">The project is a Low Level, Binary Space Partitioning (BSP) based game engine.</p>\r\n<p id=\"bkmrk-there-are-multiple-t\">There are multiple technologies included to implement this technology (development and build wise):</p>\r\n<ul id=\"bkmrk-c%2B%2B---main-programmi\">\r\n<li><strong>C++</strong> - Main programming language for the engine</li>\r\n<li><strong>RayLib</strong> - An open-source, cross-platform, graphics library for creating games/game engines</li>\r\n<li><strong>GLM</strong> - An OpenGL Mathematics library<br></li>\r\n<li><strong>EarCut</strong> - A single-header library that implements Ear Clipping for BSP floor &amp; ceiling calculations<br></li>\r\n<li><strong>PreMake</strong> - A cross-platform, project management tool used for creating the project structure on every environment<br></li>\r\n</ul>\r\n<p id=\"bkmrk-the-engine-is-mainly\">The engine is mainly compiled into a library C++ file that can be used everywhere.</p>\r\n<p id=\"bkmrk-%C2%A0\">&nbsp;</p>','The project is a Low Level, Binary Space Partitioning (BSP) based game engine.\nThere are multiple technologies included to implement this technology (development and build wise):\n\nC++ - Main programming language for the engine\nRayLib - An open-source, cross-platform, graphics library for creating games/game engines\nGLM - An OpenGL Mathematics library\nEarCut - A single-header library that implements Ear Clipping for BSP floor & ceiling calculations\nPreMake - A cross-platform, project management tool used for creating the project structure on every environment\n\nThe engine is mainly compiled into a library C++ file that can be used everywhere.\n ',''),
(6,0,0,3,'wysiwyg','<p id=\"bkmrk-you-can-find-the-sou\">You can find the source code on <a title=\"GitHub - BSP Game Engine\" href=\"https://github.com/Ovidy/BSP-Game-Engine\" target=\"_blank\" rel=\"noopener\">GitHub</a>, feel free. to look it up and play with it.</p>\r\n<p id=\"bkmrk-%C2%A0\"></p>\r\n<h4 id=\"bkmrk-%C2%A0-1\">Main Directory</h4>\r\n<p id=\"bkmrk-there-are-multiple-d\">There are multiple directories that manages the whole project:</p>\r\n<p id=\"bkmrk-\"><a href=\"http://localhost:6875/uploads/images/gallery/2026-05/352image.png\" target=\"_blank\" rel=\"noopener\"><img src=\"http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/352image.png\" alt=\"image.png\" width=\"233\" height=\"368\"></a></p>\r\n<ul id=\"bkmrk-docs---documentation\">\r\n<li><strong>Docs</strong> - Documentation website (the one you\'re reading in right now :) )</li>\r\n<li><strong>Engine</strong> - Game Engine\'s source code</li>\r\n<li><strong>Game&nbsp;</strong>- Game example</li>\r\n<li><strong>build</strong> - build tools for creating the project and using it (premake5 executables)</li>\r\n<li><strong>premake5.lua</strong> - PreMake project configuration</li>\r\n</ul>\r\n<p id=\"bkmrk-%C2%A0-2\"></p>\r\n<h4 id=\"bkmrk-%C2%A0-3\">Engine &amp; Game Example Directories</h4>\r\n<p id=\"bkmrk-the-engine-and-game-\">The engine and game example directories are managed in a similar way:</p>\r\n<p id=\"bkmrk--1\"><a href=\"http://localhost:6875/uploads/images/gallery/2026-05/rFaimage.png\" target=\"_blank\" rel=\"noopener\"><img src=\"http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/rFaimage.png\" alt=\"image.png\" width=\"138\" height=\"103\"></a></p>\r\n<p id=\"bkmrk--2\"><a href=\"http://localhost:6875/uploads/images/gallery/2026-05/JL6image.png\" target=\"_blank\" rel=\"noopener\"><img src=\"http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/JL6image.png\" alt=\"image.png\" width=\"141\" height=\"86\"></a></p>\r\n<ul id=\"bkmrk-include---c%2B%2B-header\">\r\n<li><strong>include</strong> - C++ header files (can be also added to the game and will be explained later on)</li>\r\n<li><strong>src</strong> - C++ source files</li>\r\n<li><strong>resources</strong> - Game resources (such as images, fonts, and sounds)</li>\r\n</ul>\r\n<p id=\"bkmrk-%C2%A0-4\">&nbsp;</p>','You can find the source code on GitHub, feel free. to look it up and play with it.\n\nMain Directory\nThere are multiple directories that manages the whole project:\n\n\nDocs - Documentation website (the one you\'re reading in right now :) )\nEngine - Game Engine\'s source code\nGame - Game example\nbuild - build tools for creating the project and using it (premake5 executables)\npremake5.lua - PreMake project configuration\n\n\nEngine & Game Example Directories\nThe engine and game example directories are managed in a similar way:\n\n\n\ninclude - C++ header files (can be also added to the game and will be explained later on)\nsrc - C++ source files\nresources - Game resources (such as images, fonts, and sounds)\n\n ',''),
(7,0,0,7,'markdown','<p id=\"bkmrk-now-we%27ll-go-through\">Now we\'ll go through the setup process.</p>\n<p id=\"bkmrk-most-of-the-setup-is\">Most of the setup is based on <a href=\"https://github.com/raylib-extras/raylib-quickstart\" title=\"RayLib\'s Quickstart Project\">RayLib\'s Quickstart Project</a></p>\n<h4 id=\"bkmrk-requirements\">Requirements</h4>\n<ul id=\"bkmrk-build-tools-%28such-as\">\n<li>Build Tools (Such as Make, MinGW, VS Builder, etc...)</li>\n<li>Premake5 (Included in <strong>build</strong> directory)</li>\n</ul>\n<h4 id=\"bkmrk-add-project\">Add Project</h4>\n<p id=\"bkmrk-before-building-the-\">Before building the environment we should create a new project.</p>\n<p id=\"bkmrk-clone-the-repository\">Clone the repository to your local machine.</p>\n<p id=\"bkmrk-go-to-premake5.lua-f\">Go to <strong>premake5.lua</strong> file in the repository and add the following lines:</p>\n<pre id=\"bkmrk----%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D\"><code class=\"language-lua\">    -- ========================================================\n    -- PROJECT 3: THE GAME (Executable)\n    -- ========================================================\n    project (workspaceName)\n        kind \"ConsoleApp\"\n        language \"C++\"\n        targetdir \"bin/%{cfg.buildcfg}\"\n        objdir \"obj/%{cfg.buildcfg}/Game\"\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\n            kind \"WindowedApp\"\n            buildoptions { \"-Wl,--subsystem,windows\" }\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\n            kind \"WindowedApp\"\n            entrypoint \"mainCRTStartup\"\n\n        filter \"action:vs*\"\n            debugdir \"$(SolutionDir)\"\n        filter {}\n        \n        vpaths \n        {\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\n        }\n\n        -- Grab source code ONLY from the Game folder\n        files {\n            \"Game/src/**.c\",\n            \"Game/src/**.cpp\",\n            \"Game/include/**.h\", \n            \"Game/include/**.hpp\"\n        }\n        \n        filter {\"system:windows\", \"action:vs*\"}\n            files {\"Game/resources/**\"}\n        filter{}\n        \n        -- The Game needs to see the Engine\'s headers!\n        includedirs { \n            \"Engine/include\",\n            \"Game/include\",\n            \"external/glm\", \n            raylib_dir .. \"/src\" \n        }\n\n        -- LINKING: The Game links to the Engine AND Raylib\n        links {\"BSPEngine\", \"raylib\"}\n\n        cdialect \"C17\"\n        cppdialect \"C++17\"\n        platform_defines()\n\n        filter \"action:vs*\"\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\n            characterset (\"Unicode\")\n            buildoptions { \"/Zc:__cplusplus\" }\n\n        -- OS SPECIFIC SYSTEM LINKS\n        filter \"system:windows\"\n            defines{\"_WIN32\"}\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\n            libdirs {\"bin/%{cfg.buildcfg}\"}\n\n        filter \"system:linux\"\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\n\n        filter {\"system:linux\", \"options:wayland=off\"}\n            links {\"X11\"}\n\n        filter {\"system:linux\", \"options:wayland=on\"}\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\n\n        filter \"system:macosx\"\n            buildoptions { \"-stdlib=libc++\" }\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\n        filter{}\n\n</code></pre>\n<p id=\"bkmrk-make-sure-that-you-r\">Make sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a <code>src</code> (<code>include</code> and `resources are recommended too).</p>\n<h4 id=\"bkmrk-build-environment\">Build Environment</h4>\n<p id=\"bkmrk-to-build-the-project\">To build the project\'s environment you should use PreMake. To run PreMake for your environment, check out the build section<br>\nin <a href=\"https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files\" title=\"RayLib\'s Build Quickstart Page\">RayLib\'s Quickstart Page</a>.</p>\n<p id=\"bkmrk-example-of-environme\">Example of environment build:</p>\n<pre id=\"bkmrk-premake5-gmake\"><code class=\"language-bash\">premake5 gmake\n</code></pre>\n<p id=\"bkmrk-note%3A-if-you-use-pre\"><strong>Note:</strong> If you use <code>premake5</code> from the <code>build</code> directory you should run the executable from the main directory by moving to this directory and refencing the premake executable as such:</p>\n<pre id=\"bkmrk-.%2Fbuild%2Fpremake5-gma\"><code class=\"language-bash\">./build/premake5 gmake\n</code></pre>\n<p id=\"bkmrk-this-will-build-the-\">This will build the project using the <code>premake5.lua</code> configuration file from the main directory.</p>\n<p id=\"bkmrk-important-note%3A-make\"><strong><strong>Important Note:</strong></strong> Make sure you run environment build everytime you want to add code file to your project.</p>\n<h4 id=\"bkmrk-build-the-project\">Build the Project</h4>\n<p id=\"bkmrk-note%3A-in-this-articl\"><strong>Note</strong>: In this article we assume you have <code>make</code> on your machine. Meaning, it haven\'t been tested on Visual Studio environment and such.</p>\n<p id=\"bkmrk-to-build-the-project-1\">To build the project, just use the following command in the main directory:</p>\n<pre id=\"bkmrk-make\"><code class=\"language-bash\">make\n</code></pre>\n<p id=\"bkmrk-for-now-it-won%27t-do-\">For now it won\'t do much because we haven\'t created any code file, in the next page we\'ll learn how to create and run an example game.</p>\n','Now we\'ll go through the setup process.\nMost of the setup is based on RayLib\'s Quickstart Project\nRequirements\n\nBuild Tools (Such as Make, MinGW, VS Builder, etc...)\nPremake5 (Included in build directory)\n\nAdd Project\nBefore building the environment we should create a new project.\nClone the repository to your local machine.\nGo to premake5.lua file in the repository and add the following lines:\n    -- ========================================================\n    -- PROJECT 3: THE GAME (Executable)\n    -- ========================================================\n    project (workspaceName)\n        kind \"ConsoleApp\"\n        language \"C++\"\n        targetdir \"bin/%{cfg.buildcfg}\"\n        objdir \"obj/%{cfg.buildcfg}/Game\"\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\n            kind \"WindowedApp\"\n            buildoptions { \"-Wl,--subsystem,windows\" }\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\n            kind \"WindowedApp\"\n            entrypoint \"mainCRTStartup\"\n\n        filter \"action:vs*\"\n            debugdir \"$(SolutionDir)\"\n        filter {}\n        \n        vpaths \n        {\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\n        }\n\n        -- Grab source code ONLY from the Game folder\n        files {\n            \"Game/src/**.c\",\n            \"Game/src/**.cpp\",\n            \"Game/include/**.h\", \n            \"Game/include/**.hpp\"\n        }\n        \n        filter {\"system:windows\", \"action:vs*\"}\n            files {\"Game/resources/**\"}\n        filter{}\n        \n        -- The Game needs to see the Engine\'s headers!\n        includedirs { \n            \"Engine/include\",\n            \"Game/include\",\n            \"external/glm\", \n            raylib_dir .. \"/src\" \n        }\n\n        -- LINKING: The Game links to the Engine AND Raylib\n        links {\"BSPEngine\", \"raylib\"}\n\n        cdialect \"C17\"\n        cppdialect \"C++17\"\n        platform_defines()\n\n        filter \"action:vs*\"\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\n            characterset (\"Unicode\")\n            buildoptions { \"/Zc:__cplusplus\" }\n\n        -- OS SPECIFIC SYSTEM LINKS\n        filter \"system:windows\"\n            defines{\"_WIN32\"}\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\n            libdirs {\"bin/%{cfg.buildcfg}\"}\n\n        filter \"system:linux\"\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\n\n        filter {\"system:linux\", \"options:wayland=off\"}\n            links {\"X11\"}\n\n        filter {\"system:linux\", \"options:wayland=on\"}\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\n\n        filter \"system:macosx\"\n            buildoptions { \"-stdlib=libc++\" }\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\n        filter{}\n\n\nMake sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a src (include and `resources are recommended too).\nBuild Environment\nTo build the project\'s environment you should use PreMake. To run PreMake for your environment, check out the build section\nin RayLib\'s Quickstart Page.\nExample of environment build:\npremake5 gmake\n\nNote: If you use premake5 from the build directory you should run the executable from the main directory by moving to this directory and refencing the premake executable as such:\n./build/premake5 gmake\n\nThis will build the project using the premake5.lua configuration file from the main directory.\nImportant Note: Make sure you run environment build everytime you want to add code file to your project.\nBuild the Project\nNote: In this article we assume you have make on your machine. Meaning, it haven\'t been tested on Visual Studio environment and such.\nTo build the project, just use the following command in the main directory:\nmake\n\nFor now it won\'t do much because we haven\'t created any code file, in the next page we\'ll learn how to create and run an example game.\n','Now we\'ll go through the setup process.\r\n\r\nMost of the setup is based on [RayLib\'s Quickstart Project](https://github.com/raylib-extras/raylib-quickstart \"RayLib\'s Quickstart Project\")\r\n\r\n#### Requirements\r\n\r\n- Build Tools (Such as Make, MinGW, VS Builder, etc...)\r\n- Premake5 (Included in **build** directory)\r\n\r\n#### Add Project\r\n\r\nBefore building the environment we should create a new project.\r\n\r\nClone the repository to your local machine.\r\n\r\nGo to **premake5.lua** file in the repository and add the following lines:\r\n\r\n```lua\r\n    -- ========================================================\r\n    -- PROJECT 3: THE GAME (Executable)\r\n    -- ========================================================\r\n    project (workspaceName)\r\n        kind \"ConsoleApp\"\r\n        language \"C++\"\r\n        targetdir \"bin/%{cfg.buildcfg}\"\r\n        objdir \"obj/%{cfg.buildcfg}/Game\"\r\n\r\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\r\n            kind \"WindowedApp\"\r\n            buildoptions { \"-Wl,--subsystem,windows\" }\r\n\r\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\r\n            kind \"WindowedApp\"\r\n            entrypoint \"mainCRTStartup\"\r\n\r\n        filter \"action:vs*\"\r\n            debugdir \"$(SolutionDir)\"\r\n        filter {}\r\n        \r\n        vpaths \r\n        {\r\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\r\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\r\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\r\n        }\r\n\r\n        -- Grab source code ONLY from the Game folder\r\n        files {\r\n            \"Game/src/**.c\",\r\n            \"Game/src/**.cpp\",\r\n            \"Game/include/**.h\", \r\n            \"Game/include/**.hpp\"\r\n        }\r\n        \r\n        filter {\"system:windows\", \"action:vs*\"}\r\n            files {\"Game/resources/**\"}\r\n        filter{}\r\n        \r\n        -- The Game needs to see the Engine\'s headers!\r\n        includedirs { \r\n            \"Engine/include\",\r\n            \"Game/include\",\r\n            \"external/glm\", \r\n            raylib_dir .. \"/src\" \r\n        }\r\n\r\n        -- LINKING: The Game links to the Engine AND Raylib\r\n        links {\"BSPEngine\", \"raylib\"}\r\n\r\n        cdialect \"C17\"\r\n        cppdialect \"C++17\"\r\n        platform_defines()\r\n\r\n        filter \"action:vs*\"\r\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\r\n            characterset (\"Unicode\")\r\n            buildoptions { \"/Zc:__cplusplus\" }\r\n\r\n        -- OS SPECIFIC SYSTEM LINKS\r\n        filter \"system:windows\"\r\n            defines{\"_WIN32\"}\r\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\r\n            libdirs {\"bin/%{cfg.buildcfg}\"}\r\n\r\n        filter \"system:linux\"\r\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\r\n\r\n        filter {\"system:linux\", \"options:wayland=off\"}\r\n            links {\"X11\"}\r\n\r\n        filter {\"system:linux\", \"options:wayland=on\"}\r\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\r\n\r\n        filter \"system:macosx\"\r\n            buildoptions { \"-stdlib=libc++\" }\r\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\r\n        filter{}\r\n\r\n```\r\n\r\nMake sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a `src` (`include` and `resources are recommended too).\r\n\r\n#### Build Environment\r\n\r\nTo build the project\'s environment you should use PreMake. To run PreMake for your environment, check out the build section  \r\nin [RayLib\'s Quickstart Page](https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files \"RayLib\'s Build Quickstart Page\").\r\n\r\nExample of environment build:\r\n```bash\r\npremake5 gmake\r\n```\r\n**Note:** If you use `premake5` from the `build` directory you should run the executable from the main directory by moving to this directory and refencing the premake executable as such:\r\n```bash\r\n./build/premake5 gmake\r\n```\r\n\r\nThis will build the project using the `premake5.lua` configuration file from the main directory.\r\n\r\n****Important Note:**** Make sure you run environment build everytime you want to add code file to your project.\r\n\r\n#### Build the Project\r\n**Note**: In this article we assume you have `make` on your machine. Meaning, it haven\'t been tested on Visual Studio environment and such.\r\n\r\nTo build the project, just use the following command in the main directory:\r\n```bash\r\nmake\r\n```\r\n\r\nFor now it won\'t do much because we haven\'t created any code file, in the next page we\'ll learn how to create and run an example game.'),
(9,0,0,1,'markdown','<p id=\"bkmrk-in-this-chapter-we-l\">In this chapter we learned the main project directory structure and the main technologies used for building and developing the engine.</p>\n<p id=\"bkmrk-in-the-next-chapter-\">In the next chapter we\'ll learn how to setup and create are first project!</p>\n','In this chapter we learned the main project directory structure and the main technologies used for building and developing the engine.\nIn the next chapter we\'ll learn how to setup and create are first project!\n','In this chapter we learned the main project directory structure and the main technologies used for building and developing the engine.\r\n\r\nIn the next chapter we\'ll learn how to setup and create are first project!'),
(10,0,0,10,'markdown','<h4 id=\"bkmrk-introduction\">Introduction</h4>\n<p id=\"bkmrk-we%27re-going-to-creat\">We\'re going to create a simple game only in our <code>main.cpp</code> file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.</p>\n<p id=\"bkmrk-all-of-the-used-reso\">All of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.</p>\n<p id=\"bkmrk-we%27ll-walk-through-e\">We\'ll walk through each step of creating the engine.</p>\n<h4 id=\"bkmrk-include-headers\">Include Headers</h4>\n<pre id=\"bkmrk-%2F%2F-1.-entity-compone\"><code class=\"language-c++\">// 1. Entity Component System (ECS)\n#include &lt;ecs/entity.h&gt;\n\n// 2. RayLib-Related Code\n#include &lt;raylib.h&gt;\n#include &lt;resource_dir.h&gt;\n\n// 3. Engine Cores\n#include &lt;bsp/bsp_manager.h&gt;\n#include &lt;render/renderer_3d.h&gt;\n#include &lt;input/input_handler.h&gt;\n\n// 4. Physics and BSP related components and systems\n#include &lt;physics/components.h&gt;\n#include &lt;physics/systems.h&gt;\n#include &lt;bsp/components.h&gt;\n\n// 5. Example Level data\n#include &lt;test/level.h&gt;\n\n</code></pre>\n<ol id=\"bkmrk-entity-component-sys\">\n<li>Entity Component System (ECS) - Entity class for handling components for each entity.</li>\n<li>RayLib-Related Code - For basic configurations (such as window and <code>resources</code> folder finding).</li>\n<li>Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters</li>\n<li>Physics and BSP related components and systems</li>\n<li>Example Level - Provided by the engine for testing</li>\n</ol>\n<p id=\"bkmrk-from-now-on-all-of-t\">From now on all of the code will be placed in the main function:</p>\n<pre id=\"bkmrk-int-main-%28%29-%7B-...-yo\"><code class=\"language-c++\">int main () {\n  ... Your code ...\n}\n</code></pre>\n<h4 id=\"bkmrk-raylib-initializatio\">RayLib Initializations</h4>\n<pre id=\"bkmrk-%2F%2F-optional%3A-tell-th\"><code class=\"language-c++\">  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\n</code></pre>\n<h4 id=\"bkmrk-engine-initializatio\">Engine Initializations</h4>\n<pre id=\"bkmrk-%2F%2F-set-game-delta-ti\"><code class=\"language-c++\">  // Set Game Delta-Time for fixed camera, world, and objects movement\n  glm::float32_t deltaTime = 0.0f;\n\n  // Core systems initialization\n  Scene scene(test_level_sectors, test_level_sprites, test_level_textures);\n  BspManager bsp_manager;\n  Renderer3D renderer;\n  InputHandler input_handler;\n\n</code></pre>\n<h4 id=\"bkmrk-resources-loading\">Resources Loading</h4>\n<pre id=\"bkmrk-%2F%2F-set-resources-dir\"><code class=\"language-c++\">  // Set resources directory:\n  SearchAndSetResourceDir(\"Game/resources\");\n\n  // Load textures from scene to the renderer:\n  for (const auto &amp;[id, path] : scene.get_textures())\n  {\n      renderer.load_texture(id, path);\n  }\n\n</code></pre>\n<h4 id=\"bkmrk-delta-time-clamp-pre\">Delta-Time Clamp Prevention (recommended)</h4>\n<p id=\"bkmrk-first-we%27ll-add-the-\">First we\'ll add the function declaration at the top of the file below the includes:</p>\n<pre id=\"bkmrk-void-prevent_dt_clam\"><code class=\"language-c++\">void prevent_dt_clamp(glm::float32_t&amp; deltaTime);\n</code></pre>\n<p id=\"bkmrk-now-below-the-main-f\">Now below the main function we\'ll add this:</p>\n<pre id=\"bkmrk-void-prevent_dt_clam-1\"><code class=\"language-c++\">void prevent_dt_clamp(glm::float32_t&amp; deltaTime) {\n  if (deltaTime &gt; 0.05f) {\n    deltaTime = 0.0166f; \n  }\n}\n\n</code></pre>\n<p id=\"bkmrk-we%27ll-use-it-soon.\">We\'ll use it soon.</p>\n<h4 id=\"bkmrk-main-game-loop-%26-win\">Main Game Loop &amp; Window Management</h4>\n<pre id=\"bkmrk-%2F%2F-game-loop-%28run-un\"><code class=\"language-c++\">  // Game Loop (run until the window is closed)\n  while (!WindowShouldClose())\n  {\n    // Update and calculate Delta-Time:\n    deltaTime = GetFrameTime();\n    prevent_dt_clamp(deltaTime);\n    camera.pre_update(deltaTime);\n    input_handler.update(camera, render_handler.get_map_renderer());\n    \n    // Ask the BSP tree what is nearby\n    std::vector&lt;bsp::Sector&gt; nearby_sectors = bsp_handler.get_nearby_sectors(\n        camera.get_pos_2d(), \n        camera.get_player_radius()\n    );\n\n    // Update Camera, BSP Tree, and BSP Traverser \n    camera.update(deltaTime, nearby_sectors);\n    bsp_handler.update(camera.get_pos_2d());\n\n    // Render Everything\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\n  }\n</code></pre>\n<p id=\"bkmrk-at-the-end-of-the-ma\">At the end of the main function add this:</p>\n<pre id=\"bkmrk-%2F%2F-destroy-the-windo\"><code class=\"language-c++\">  // Destroy the window and cleanup the OpenGL context\n  CloseWindow();\n  return 0;\n</code></pre>\n<p id=\"bkmrk-you-should-see-this-\">You should see this resulting game if done right:</p>\n<p id=\"bkmrk-\"><a href=\"http://localhost:6875/uploads/images/gallery/2026-05/image-1778161088033.png\"><img src=\"http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/image-1778161088033.png\" alt=\"\"></a></p>\n','Introduction\nWe\'re going to create a simple game only in our \nmain.cpp file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\nWe\'ll walk through each step of creating the engine.\nInclude Headers\n// 1. Entity Component System (ECS)\n#include <ecs/entity.h>\n// 2. RayLib-Related Code\n#include <raylib.h>\n#include <resource_dir.h>\n// 3. Engine Cores\n#include <bsp/bsp_manager.h>\n#include <render/renderer_3d.h>\n#include <input/input_handler.h>\n// 4. Physics and BSP related components and systems\n#include <physics/components.h>\n#include <physics/systems.h>\n#include <bsp/components.h>\n// 5. Example Level data\n#include <test/level.h>\nEntity Component System (ECS) - Entity class for handling components for each entity.\nRayLib-Related Code - For basic configurations (such as window and \nresources folder finding).\nEngine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\nPhysics and BSP related components and systems\nExample Level - Provided by the engine for testing\nFrom now on all of the code will be placed in the main function:\nint main () {\n  ... Your code ...\n}\nRayLib Initializations\n  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\nEngine Initializations\n  // Set Game Delta-Time for fixed camera, world, and objects movement\n  glm::float32_t deltaTime = 0.0f;\n  // Core systems initialization\n  Scene scene(test_level_sectors, test_level_sprites, test_level_textures);\n  BspManager bsp_manager;\n  Renderer3D renderer;\n  InputHandler input_handler;\nResources Loading\n  // Set resources directory:\n  SearchAndSetResourceDir(\"Game/resources\");\n  // Load textures from scene to the renderer:\n  for (const auto &[id, path] : scene.get_textures())\n  {\n      renderer.load_texture(id, path);\n  }\nDelta-Time Clamp Prevention (recommended)\nFirst we\'ll add the function declaration at the top of the file below the includes:\nvoid prevent_dt_clamp(glm::float32_t& deltaTime);\nNow below the main function we\'ll add this:\nvoid prevent_dt_clamp(glm::float32_t& deltaTime) {\n  if (deltaTime > 0.05f) {\n    deltaTime = 0.0166f; \n  }\n}\nWe\'ll use it soon.\nMain Game Loop & Window Management\n  // Game Loop (run until the window is closed)\n  while (!WindowShouldClose())\n  {\n    // Update and calculate Delta-Time:\n    deltaTime = GetFrameTime();\n    prevent_dt_clamp(deltaTime);\n    camera.pre_update(deltaTime);\n    input_handler.update(camera, render_handler.get_map_renderer());\n    \n    // Ask the BSP tree what is nearby\n    std::vector<bsp::Sector> nearby_sectors = bsp_handler.get_nearby_sectors(\n        camera.get_pos_2d(), \n        camera.get_player_radius()\n    );\n    // Update Camera, BSP Tree, and BSP Traverser \n    camera.update(deltaTime, nearby_sectors);\n    bsp_handler.update(camera.get_pos_2d());\n    // Render Everything\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\n  }\nAt the end of the main function add this:\n  // Destroy the window and cleanup the OpenGL context\n  CloseWindow();\n  return 0;\nYou should see this resulting game if done right:','#### Introduction\r\nWe\'re going to create a simple game only in our `main.cpp` file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\r\n\r\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\r\n\r\nWe\'ll walk through each step of creating the engine.\r\n\r\n#### Include Headers\r\n```c++\r\n// 1. Entity Component System (ECS)\r\n#include <ecs/entity.h>\r\n\r\n// 2. RayLib-Related Code\r\n#include <raylib.h>\r\n#include <resource_dir.h>\r\n\r\n// 3. Engine Cores\r\n#include <bsp/bsp_manager.h>\r\n#include <render/renderer_3d.h>\r\n#include <input/input_handler.h>\r\n\r\n// 4. Physics and BSP related components and systems\r\n#include <physics/components.h>\r\n#include <physics/systems.h>\r\n#include <bsp/components.h>\r\n\r\n// 5. Example Level data\r\n#include <test/level.h>\r\n\r\n```\r\n1. Entity Component System (ECS) - Entity class for handling components for each entity.\r\n2. RayLib-Related Code - For basic configurations (such as window and `resources` folder finding).\r\n3. Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\r\n4. Physics and BSP related components and systems\r\n5. Example Level - Provided by the engine for testing\r\n\r\nFrom now on all of the code will be placed in the main function:\r\n```c++\r\nint main () {\r\n  ... Your code ...\r\n}\r\n```\r\n\r\n#### RayLib Initializations\r\n```c++\r\n  // Optional: Tell the window to use vsync and work on high DPI displays\r\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\r\n\r\n  // Must: Create the window and OpenGL context\r\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\r\n\r\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\r\n  SetTargetFPS(60);\r\n\r\n  // Must: Disable cursor for camera lookaround with 3D Camera\r\n  DisableCursor();\r\n```\r\n\r\n#### Engine Initializations\r\n```c++\r\n  // Set Game Delta-Time for fixed camera, world, and objects movement\r\n  glm::float32_t deltaTime = 0.0f;\r\n\r\n  // Core systems initialization\r\n  Scene scene(test_level_sectors, test_level_sprites, test_level_textures);\r\n  BspManager bsp_manager;\r\n  Renderer3D renderer;\r\n  InputHandler input_handler;\r\n\r\n```\r\n\r\n#### Resources Loading\r\n```c++\r\n  // Set resources directory:\r\n  SearchAndSetResourceDir(\"Game/resources\");\r\n\r\n  // Load textures from scene to the renderer:\r\n  for (const auto &[id, path] : scene.get_textures())\r\n  {\r\n      renderer.load_texture(id, path);\r\n  }\r\n\r\n```\r\n\r\n#### Delta-Time Clamp Prevention (recommended)\r\nFirst we\'ll add the function declaration at the top of the file below the includes:\r\n```c++\r\nvoid prevent_dt_clamp(glm::float32_t& deltaTime);\r\n```\r\n\r\nNow below the main function we\'ll add this:\r\n```c++\r\nvoid prevent_dt_clamp(glm::float32_t& deltaTime) {\r\n  if (deltaTime > 0.05f) {\r\n    deltaTime = 0.0166f; \r\n  }\r\n}\r\n\r\n```\r\n\r\nWe\'ll use it soon.\r\n\r\n#### Main Game Loop & Window Management\r\n```c++\r\n  // Game Loop (run until the window is closed)\r\n  while (!WindowShouldClose())\r\n  {\r\n    // Update and calculate Delta-Time:\r\n    deltaTime = GetFrameTime();\r\n    prevent_dt_clamp(deltaTime);\r\n    camera.pre_update(deltaTime);\r\n    input_handler.update(camera, render_handler.get_map_renderer());\r\n    \r\n    // Ask the BSP tree what is nearby\r\n    std::vector<bsp::Sector> nearby_sectors = bsp_handler.get_nearby_sectors(\r\n        camera.get_pos_2d(), \r\n        camera.get_player_radius()\r\n    );\r\n\r\n    // Update Camera, BSP Tree, and BSP Traverser \r\n    camera.update(deltaTime, nearby_sectors);\r\n    bsp_handler.update(camera.get_pos_2d());\r\n\r\n    // Render Everything\r\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\r\n  }\r\n```\r\n\r\nAt the end of the main function add this:\r\n```c++\r\n  // Destroy the window and cleanup the OpenGL context\r\n  CloseWindow();\r\n  return 0;\r\n```\r\n\r\nYou should see this resulting game if done right:\r\n\r\n[![](http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/image-1778161088033.png)](http://localhost:6875/uploads/images/gallery/2026-05/image-1778161088033.png)'),
(12,1,0,0,'markdown','','',''),
(14,0,0,2,'markdown','<h3 id=\"bkmrk-what-is-bsp-game-eng\">What is BSP Game Engine?</h3>\n<p id=\"bkmrk-bsp-game-engine-is-a\"><strong>BSP Game Engine</strong> is a low-level, cross-platform C++17 game engine built around <strong>2D Binary Space Partitioning (BSP)</strong> and compiled as a standalone static library (<code>BSPEngine</code>). Rather than forcing you into a heavyweight editor or monolithic framework, it gives you direct, transparent control over your game loop, spatial data, entities, and rendering pipeline.</p>\n<p id=\"bkmrk-the-engine-blends-cl\">The engine blends classic architectural techniques with modern C++ game-engine design:</p>\n<ul id=\"bkmrk-classic-2d-bsp-%26-sec\">\n<li><strong>Classic 2D BSP &amp; Sector Architecture:</strong> Levels are defined as 2D polygonal <strong>sectors</strong> with independent floor and ceiling heights—allowing rooms-over-rooms, sunken trenches, balconies, and floating platforms—partitioned into an optimized BSP tree for spatial queries and traversal ordering.</li>\n<li><strong>Modern Entity Component System (ECS):</strong> Game objects (the player, cameras, billboard sprites, and any custom gameplay entities) are composed from lightweight data components managed by <strong>EnTT</strong>.</li>\n<li><strong>Hardware-Accelerated 3D Rendering:</strong> Instead of software raycasting, the engine extrudes BSP walls into texture-batched GPU meshes, triangulates arbitrary concave floors and ceilings with <strong>EarCut</strong>, and renders everything through <strong>Raylib</strong> (OpenGL).</li>\n</ul>\n<hr id=\"bkmrk-\">\n<h3 id=\"bkmrk-core-technologies\">Core Technologies</h3>\n<table id=\"bkmrk-technology-role-in-t\">\n<thead>\n<tr>\n<th align=\"left\">Technology</th>\n<th align=\"left\">Role in the Engine</th>\n<th align=\"left\">Location</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td align=\"left\"><strong>C++17 / C17</strong></td>\n<td align=\"left\">Core language for <code>BSPEngine</code> and <code>Game</code> (<code>raylib</code> compiles as C17)</td>\n<td align=\"left\"><code>Engine/</code>, <code>Game/</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong>Raylib</strong></td>\n<td align=\"left\">Window management, OpenGL rendering backend, 3D models/billboards, textures, and raw input</td>\n<td align=\"left\"><code>external/raylib-master</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong>GLM</strong></td>\n<td align=\"left\">OpenGL Mathematics library for 2D/3D vectors, dot/cross products, and transforms</td>\n<td align=\"left\"><code>external/glm</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong>EnTT</strong></td>\n<td align=\"left\">Header-only, sparse-set Entity Component System powering <code>Scene</code> and <code>Entity</code></td>\n<td align=\"left\"><code>external/entt</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong>Mapbox EarCut</strong></td>\n<td align=\"left\">Single-header ear-clipping triangulator for turning sector wall loops into 3D floor &amp; ceiling meshes</td>\n<td align=\"left\"><code>external/earcut</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong>Premake5</strong></td>\n<td align=\"left\">Cross-platform build generator (Makefiles, Visual Studio, MinGW) and automatic dependency downloader</td>\n<td align=\"left\"><code>build/</code>, <code>premake5.lua</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong>ECC</strong></td>\n<td align=\"left\">Premake module that exports <code>compile_commands.json</code> for <code>clangd</code> and IDE IntelliSense</td>\n<td align=\"left\"><code>build/ecc</code></td>\n</tr>\n</tbody>\n</table>\n<hr id=\"bkmrk--1\">\n<h3 id=\"bkmrk-high-level-architect\">High-Level Architecture</h3>\n<p id=\"bkmrk-the-workspace-compil\">The workspace compiles into three targets: two static libraries (<strong><code>BSPEngine</code></strong> and <strong><code>raylib</code></strong>) linked into your game executable (<strong><code>Game</code></strong>).</p>\n<pre id=\"bkmrk-%2B-------------------\"><code class=\"language-text\">+-------------------------------------------------------------------+\n|                        Game Executable                            |\n|               (Game/src/main.cpp + Custom Gameplay)               |\n+---------------------------------+---------------------------------+\n                                  | links\n                 +----------------+----------------+\n                 v                                 v\n+----------------------------------+   +----------------------------+\n|     BSPEngine (StaticLib)        |   |     raylib (StaticLib)     |\n|  - ecs/      (Scene, Entity)     |   |  - Window &amp; OpenGL Context |\n|  - bsp/      (BspManager, Tree)  |   |  - Mesh/Model &amp; Textures   |\n|  - render/   (Renderer3D, Map)   |   |  - Keyboard &amp; Mouse Input  |\n|  - physics/  (Collider, Systems) |   +----------------------------+\n|  - input/    (InputHandler)      |\n+----------------------------------+\n</code></pre>\n<p id=\"bkmrk-at-runtime%2C-a-typica\">At runtime, a typical frame flows cleanly through four stages:</p>\n<pre id=\"bkmrk-1.-input-%28inputhandl\"><code class=\"language-text\">1. Input (InputHandler)\n     │  Reads mouse/keyboard → updates Velocity, Camera angles &amp; toggles\n     ▼\n2. Physics (BspManager broad-phase + character_controller_update)\n     │  Queries nearby sectors → resolves 2D wall push-out &amp; vertical bounds\n     ▼\n3. Camera &amp; BSP Sync (CameraComponent + BspManager::update)\n     │  Syncs Raylib Camera3D to Transform → traverses BSP tree from camera\n     ▼\n4. Render (Renderer3D)\n        Draws batched 3D walls/floors/ceilings + sorted ECS billboards + 2D BSP map &amp; HUD\n</code></pre>\n<p id=\"bkmrk-every-engine-type-li\">Every engine type lives under <strong><code>namespace engine</code></strong>, keeping the global namespace clean when integrating third-party or game-specific code.</p>\n','What is BSP Game Engine?\nBSP Game Engine is a low-level, cross-platform C++17 game engine built around 2D Binary Space Partitioning (BSP) and compiled as a standalone static library (\nBSPEngine). Rather than forcing you into a heavyweight editor or monolithic framework, it gives you direct, transparent control over your game loop, spatial data, entities, and rendering pipeline.\nThe engine blends classic architectural techniques with modern C++ game-engine design:\nClassic 2D BSP & Sector Architecture: Levels are defined as 2D polygonal sectors with independent floor and ceiling heights—allowing rooms-over-rooms, sunken trenches, balconies, and floating platforms—partitioned into an optimized BSP tree for spatial queries and traversal ordering.\nModern Entity Component System (ECS): Game objects (the player, cameras, billboard sprites, and any custom gameplay entities) are composed from lightweight data components managed by EnTT.\nHardware-Accelerated 3D Rendering: Instead of software raycasting, the engine extrudes BSP walls into texture-batched GPU meshes, triangulates arbitrary concave floors and ceilings with EarCut, and renders everything through Raylib (OpenGL).\nCore Technologies\nTechnology\nRole in the Engine\nLocation\nC++17 / C17\nCore language for \nBSPEngine and \nGame (\nraylib compiles as C17)\nEngine/, \nGame/\nRaylib\nWindow management, OpenGL rendering backend, 3D models/billboards, textures, and raw input\nexternal/raylib-master\nGLM\nOpenGL Mathematics library for 2D/3D vectors, dot/cross products, and transforms\nexternal/glm\nEnTT\nHeader-only, sparse-set Entity Component System powering \nScene and \nEntity\nexternal/entt\nMapbox EarCut\nSingle-header ear-clipping triangulator for turning sector wall loops into 3D floor & ceiling meshes\nexternal/earcut\nPremake5\nCross-platform build generator (Makefiles, Visual Studio, MinGW) and automatic dependency downloader\nbuild/, \npremake5.lua\nECC\nPremake module that exports \ncompile_commands.json for \nclangd and IDE IntelliSense\nbuild/ecc\nHigh-Level Architecture\nThe workspace compiles into three targets: two static libraries (\nBSPEngine and \nraylib) linked into your game executable (\nGame).\n+-------------------------------------------------------------------+\n|                        Game Executable                            |\n|               (Game/src/main.cpp + Custom Gameplay)               |\n+---------------------------------+---------------------------------+\n                                  | links\n                 +----------------+----------------+\n                 v                                 v\n+----------------------------------+   +----------------------------+\n|     BSPEngine (StaticLib)        |   |     raylib (StaticLib)     |\n|  - ecs/      (Scene, Entity)     |   |  - Window & OpenGL Context |\n|  - bsp/      (BspManager, Tree)  |   |  - Mesh/Model & Textures   |\n|  - render/   (Renderer3D, Map)   |   |  - Keyboard & Mouse Input  |\n|  - physics/  (Collider, Systems) |   +----------------------------+\n|  - input/    (InputHandler)      |\n+----------------------------------+\nAt runtime, a typical frame flows cleanly through four stages:\n1. Input (InputHandler)\n     │  Reads mouse/keyboard → updates Velocity, Camera angles & toggles\n     ▼\n2. Physics (BspManager broad-phase + character_controller_update)\n     │  Queries nearby sectors → resolves 2D wall push-out & vertical bounds\n     ▼\n3. Camera & BSP Sync (CameraComponent + BspManager::update)\n     │  Syncs Raylib Camera3D to Transform → traverses BSP tree from camera\n     ▼\n4. Render (Renderer3D)\n        Draws batched 3D walls/floors/ceilings + sorted ECS billboards + 2D BSP map & HUD\nEvery engine type lives under \nnamespace engine, keeping the global namespace clean when integrating third-party or game-specific code.','### What is BSP Game Engine?\r\n\r\n**BSP Game Engine** is a low-level, cross-platform C++17 game engine built around **2D Binary Space Partitioning (BSP)** and compiled as a standalone static library (`BSPEngine`). Rather than forcing you into a heavyweight editor or monolithic framework, it gives you direct, transparent control over your game loop, spatial data, entities, and rendering pipeline.\r\n\r\nThe engine blends classic architectural techniques with modern C++ game-engine design:\r\n\r\n* **Classic 2D BSP & Sector Architecture:** Levels are defined as 2D polygonal **sectors** with independent floor and ceiling heights—allowing rooms-over-rooms, sunken trenches, balconies, and floating platforms—partitioned into an optimized BSP tree for spatial queries and traversal ordering.\r\n* **Modern Entity Component System (ECS):** Game objects (the player, cameras, billboard sprites, and any custom gameplay entities) are composed from lightweight data components managed by **EnTT**.\r\n* **Hardware-Accelerated 3D Rendering:** Instead of software raycasting, the engine extrudes BSP walls into texture-batched GPU meshes, triangulates arbitrary concave floors and ceilings with **EarCut**, and renders everything through **Raylib** (OpenGL).\r\n\r\n---\r\n\r\n### Core Technologies\r\n\r\n| Technology | Role in the Engine | Location |\r\n| :--- | :--- | :--- |\r\n| **C++17 / C17** | Core language for `BSPEngine` and `Game` (`raylib` compiles as C17) | `Engine/`, `Game/` |\r\n| **Raylib** | Window management, OpenGL rendering backend, 3D models/billboards, textures, and raw input | `external/raylib-master` |\r\n| **GLM** | OpenGL Mathematics library for 2D/3D vectors, dot/cross products, and transforms | `external/glm` |\r\n| **EnTT** | Header-only, sparse-set Entity Component System powering `Scene` and `Entity` | `external/entt` |\r\n| **Mapbox EarCut** | Single-header ear-clipping triangulator for turning sector wall loops into 3D floor & ceiling meshes | `external/earcut` |\r\n| **Premake5** | Cross-platform build generator (Makefiles, Visual Studio, MinGW) and automatic dependency downloader | `build/`, `premake5.lua` |\r\n| **ECC** | Premake module that exports `compile_commands.json` for `clangd` and IDE IntelliSense | `build/ecc` |\r\n\r\n---\r\n\r\n### High-Level Architecture\r\n\r\nThe workspace compiles into three targets: two static libraries (**`BSPEngine`** and **`raylib`**) linked into your game executable (**`Game`**).\r\n\r\n```text\r\n+-------------------------------------------------------------------+\r\n|                        Game Executable                            |\r\n|               (Game/src/main.cpp + Custom Gameplay)               |\r\n+---------------------------------+---------------------------------+\r\n                                  | links\r\n                 +----------------+----------------+\r\n                 v                                 v\r\n+----------------------------------+   +----------------------------+\r\n|     BSPEngine (StaticLib)        |   |     raylib (StaticLib)     |\r\n|  - ecs/      (Scene, Entity)     |   |  - Window & OpenGL Context |\r\n|  - bsp/      (BspManager, Tree)  |   |  - Mesh/Model & Textures   |\r\n|  - render/   (Renderer3D, Map)   |   |  - Keyboard & Mouse Input  |\r\n|  - physics/  (Collider, Systems) |   +----------------------------+\r\n|  - input/    (InputHandler)      |\r\n+----------------------------------+\r\n```\r\n\r\nAt runtime, a typical frame flows cleanly through four stages:\r\n\r\n```text\r\n1. Input (InputHandler)\r\n     │  Reads mouse/keyboard → updates Velocity, Camera angles & toggles\r\n     ▼\r\n2. Physics (BspManager broad-phase + character_controller_update)\r\n     │  Queries nearby sectors → resolves 2D wall push-out & vertical bounds\r\n     ▼\r\n3. Camera & BSP Sync (CameraComponent + BspManager::update)\r\n     │  Syncs Raylib Camera3D to Transform → traverses BSP tree from camera\r\n     ▼\r\n4. Render (Renderer3D)\r\n        Draws batched 3D walls/floors/ceilings + sorted ECS billboards + 2D BSP map & HUD\r\n```\r\n\r\nEvery engine type lives under **`namespace engine`**, keeping the global namespace clean when integrating third-party or game-specific code.'),
(15,0,0,1,'markdown','<p id=\"bkmrk-you-can-browse-the-f\">You can browse the full repository on <a href=\"https://github.com/Ovidy/BSP-Game-Engine\">GitHub</a>. Understanding where each file lives makes it easy to navigate engine internals, build your own game target, and maintain documentation.</p>\n<h3 id=\"bkmrk-root-directory-layou\">Root Directory Layout</h3>\n<pre id=\"bkmrk-bsp-game-engine%2F-%E2%94%9C%E2%94%80%E2%94%80\"><code class=\"language-text\">BSP-Game-Engine/\n├── Engine/                 # Core engine library (compiles to libBSPEngine.a / BSPEngine.lib)\n│   ├── include/            # Public C++ headers exposed to Game projects\n│   └── src/                # Engine implementation (.cpp) and Windows app resources\n├── Game/                   # Example game executable linking against BSPEngine\n│   ├── src/                # Game entry point (main.cpp) and game-specific sources\n│   └── resources/          # Runtime assets (wall textures, sprite PNGs)\n├── Docs/                   # Self-hosted BookStack documentation (Docker/Podman + backups)\n├── build/                  # Bundled Premake5 executables (Linux, macOS, Windows) &amp; ECC module\n├── external/               # Third-party libraries (auto-downloaded by Premake5)\n│   ├── earcut/\n│   ├── entt/\n│   ├── glm/\n│   └── raylib-master/\n├── bin/                    # Compiled binaries and static libraries (bin/Debug/, bin/Release/)\n├── obj/                    # Intermediate compiler object files\n├── premake5.lua            # Master workspace and build configuration\n└── build-*.bat             # Windows helper scripts (Visual Studio 2022/2026 &amp; MinGW-W64)\n</code></pre>\n<hr id=\"bkmrk-\">\n<h3 id=\"bkmrk-inside-engine%2F\">Inside <code>Engine/</code></h3>\n<p id=\"bkmrk-both-engine%2Finclude%2F\">Both <code>Engine/include/</code> and <code>Engine/src/</code> mirror the same modular subsystem layout:</p>\n<table id=\"bkmrk-directory-responsibi\">\n<thead>\n<tr>\n<th align=\"left\">Directory</th>\n<th align=\"left\">Responsibility</th>\n<th align=\"left\">Key Files</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td align=\"left\"><strong><code>bsp/</code></strong></td>\n<td align=\"left\">BSP data types, multithreaded tree builder, traversal, spatial collision queries, and 3D camera component</td>\n<td align=\"left\"><code>bsp_manager.h</code>, <code>tree_builder.h</code>, <code>tree_traverser.h</code>, <code>data_types.h</code>, <code>camera.h</code>, <code>components.h</code>, <code>utils.h</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>ecs/</code></strong></td>\n<td align=\"left\">EnTT registry ownership, level data storage, and ergonomic entity wrapper</td>\n<td align=\"left\"><code>scene.h</code>, <code>entity.h</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>render/</code></strong></td>\n<td align=\"left\">3D/2D rendering facade, batched mesh generation, EarCut triangulation, texture caching, and 2D BSP debug map</td>\n<td align=\"left\"><code>renderer_3d.h</code>, <code>view_renderer.h</code>, <code>texture_manager.h</code>, <code>map_renderer.h</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>physics/</code></strong></td>\n<td align=\"left\">Transform/velocity components, circle-vs-segment wall collision, multi-height sector bounds, and character controller system</td>\n<td align=\"left\"><code>components.h</code>, <code>collider.h</code>, <code>systems.h</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>input/</code></strong></td>\n<td align=\"left\">Mouse-look, keyboard movement, jump/noclip, and debug keybinds</td>\n<td align=\"left\"><code>input_handler.h</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>test/</code></strong></td>\n<td align=\"left\">Built-in test level with multi-height sectors, sprites, and texture mappings</td>\n<td align=\"left\"><code>level.h</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>resource_dir.h</code></strong></td>\n<td align=\"left\">Raylib-extras helper that locates <code>Game/resources</code> relative to the executable or working directory</td>\n<td align=\"left\"><code>Engine/include/resource_dir.h</code></td>\n</tr>\n</tbody>\n</table>\n<blockquote id=\"bkmrk-tip%3A-engine%2Finclude%2F\">\n<p><strong>Tip:</strong> <code>Engine/include/</code> is added to the <code>Game</code> project\'s include paths in <code>premake5.lua</code>, so your game code includes engine headers with angle brackets—for example <code>#include &lt;bsp/bsp_manager.h&gt;</code> or <code>#include &lt;ecs/entity.h&gt;</code>.</p>\n</blockquote>\n<hr id=\"bkmrk--1\">\n<h3 id=\"bkmrk-inside-game%2F\">Inside <code>Game/</code></h3>\n<p id=\"bkmrk-the-game%2F-directory-\">The <code>Game/</code> directory follows the same convention and is ready to grow as your project expands:</p>\n<ul id=\"bkmrk-game%2Fsrc%2F-%E2%80%94-starts-w\">\n<li><strong><code>Game/src/</code></strong> — Starts with <code>main.cpp</code> and holds your game loop and gameplay systems.</li>\n<li><strong><code>Game/include/</code></strong> <em>(optional)</em> — Automatically picked up by <code>premake5.lua</code> whenever you add custom game headers and components.</li>\n<li><strong><code>Game/resources/</code></strong> — Holds PNG textures and sprites loaded at runtime via <code>SearchAndSetResourceDir(\"Game/resources\")</code>.</li>\n</ul>\n','You can browse the full repository on GitHub. Understanding where each file lives makes it easy to navigate engine internals, build your own game target, and maintain documentation.\nRoot Directory Layout\nBSP-Game-Engine/\n├── Engine/                 # Core engine library (compiles to libBSPEngine.a / BSPEngine.lib)\n│   ├── include/            # Public C++ headers exposed to Game projects\n│   └── src/                # Engine implementation (.cpp) and Windows app resources\n├── Game/                   # Example game executable linking against BSPEngine\n│   ├── src/                # Game entry point (main.cpp) and game-specific sources\n│   └── resources/          # Runtime assets (wall textures, sprite PNGs)\n├── Docs/                   # Self-hosted BookStack documentation (Docker/Podman + backups)\n├── build/                  # Bundled Premake5 executables (Linux, macOS, Windows) & ECC module\n├── external/               # Third-party libraries (auto-downloaded by Premake5)\n│   ├── earcut/\n│   ├── entt/\n│   ├── glm/\n│   └── raylib-master/\n├── bin/                    # Compiled binaries and static libraries (bin/Debug/, bin/Release/)\n├── obj/                    # Intermediate compiler object files\n├── premake5.lua            # Master workspace and build configuration\n└── build-*.bat             # Windows helper scripts (Visual Studio 2022/2026 & MinGW-W64)\nInside \nEngine/\nBoth \nEngine/include/ and \nEngine/src/ mirror the same modular subsystem layout:\nDirectory\nResponsibility\nKey Files\nbsp/\nBSP data types, multithreaded tree builder, traversal, spatial collision queries, and 3D camera component\nbsp_manager.h, \ntree_builder.h, \ntree_traverser.h, \ndata_types.h, \ncamera.h, \ncomponents.h, \nutils.h\necs/\nEnTT registry ownership, level data storage, and ergonomic entity wrapper\nscene.h, \nentity.h\nrender/\n3D/2D rendering facade, batched mesh generation, EarCut triangulation, texture caching, and 2D BSP debug map\nrenderer_3d.h, \nview_renderer.h, \ntexture_manager.h, \nmap_renderer.h\nphysics/\nTransform/velocity components, circle-vs-segment wall collision, multi-height sector bounds, and character controller system\ncomponents.h, \ncollider.h, \nsystems.h\ninput/\nMouse-look, keyboard movement, jump/noclip, and debug keybinds\ninput_handler.h\ntest/\nBuilt-in test level with multi-height sectors, sprites, and texture mappings\nlevel.h\nresource_dir.h\nRaylib-extras helper that locates \nGame/resources relative to the executable or working directory\nEngine/include/resource_dir.h\nTip: \nEngine/include/ is added to the \nGame project\'s include paths in \npremake5.lua, so your game code includes engine headers with angle brackets—for example \n#include <bsp/bsp_manager.h> or \n#include <ecs/entity.h>.\nInside \nGame/\nThe \nGame/ directory follows the same convention and is ready to grow as your project expands:\nGame/src/ — Starts with \nmain.cpp and holds your game loop and gameplay systems.\nGame/include/ (optional) — Automatically picked up by \npremake5.lua whenever you add custom game headers and components.\nGame/resources/ — Holds PNG textures and sprites loaded at runtime via \nSearchAndSetResourceDir(\"Game/resources\").','You can browse the full repository on [GitHub](https://github.com/Ovidy/BSP-Game-Engine). Understanding where each file lives makes it easy to navigate engine internals, build your own game target, and maintain documentation.\r\n\r\n### Root Directory Layout\r\n\r\n```text\r\nBSP-Game-Engine/\r\n├── Engine/                 # Core engine library (compiles to libBSPEngine.a / BSPEngine.lib)\r\n│   ├── include/            # Public C++ headers exposed to Game projects\r\n│   └── src/                # Engine implementation (.cpp) and Windows app resources\r\n├── Game/                   # Example game executable linking against BSPEngine\r\n│   ├── src/                # Game entry point (main.cpp) and game-specific sources\r\n│   └── resources/          # Runtime assets (wall textures, sprite PNGs)\r\n├── Docs/                   # Self-hosted BookStack documentation (Docker/Podman + backups)\r\n├── build/                  # Bundled Premake5 executables (Linux, macOS, Windows) & ECC module\r\n├── external/               # Third-party libraries (auto-downloaded by Premake5)\r\n│   ├── earcut/\r\n│   ├── entt/\r\n│   ├── glm/\r\n│   └── raylib-master/\r\n├── bin/                    # Compiled binaries and static libraries (bin/Debug/, bin/Release/)\r\n├── obj/                    # Intermediate compiler object files\r\n├── premake5.lua            # Master workspace and build configuration\r\n└── build-*.bat             # Windows helper scripts (Visual Studio 2022/2026 & MinGW-W64)\r\n```\r\n\r\n---\r\n\r\n### Inside `Engine/`\r\n\r\nBoth `Engine/include/` and `Engine/src/` mirror the same modular subsystem layout:\r\n\r\n| Directory | Responsibility | Key Files |\r\n| :--- | :--- | :--- |\r\n| **`bsp/`** | BSP data types, multithreaded tree builder, traversal, spatial collision queries, and 3D camera component | `bsp_manager.h`, `tree_builder.h`, `tree_traverser.h`, `data_types.h`, `camera.h`, `components.h`, `utils.h` |\r\n| **`ecs/`** | EnTT registry ownership, level data storage, and ergonomic entity wrapper | `scene.h`, `entity.h` |\r\n| **`render/`** | 3D/2D rendering facade, batched mesh generation, EarCut triangulation, texture caching, and 2D BSP debug map | `renderer_3d.h`, `view_renderer.h`, `texture_manager.h`, `map_renderer.h` |\r\n| **`physics/`** | Transform/velocity components, circle-vs-segment wall collision, multi-height sector bounds, and character controller system | `components.h`, `collider.h`, `systems.h` |\r\n| **`input/`** | Mouse-look, keyboard movement, jump/noclip, and debug keybinds | `input_handler.h` |\r\n| **`test/`** | Built-in test level with multi-height sectors, sprites, and texture mappings | `level.h` |\r\n| **`resource_dir.h`** | Raylib-extras helper that locates `Game/resources` relative to the executable or working directory | `Engine/include/resource_dir.h` |\r\n\r\n> **Tip:** `Engine/include/` is added to the `Game` project\'s include paths in `premake5.lua`, so your game code includes engine headers with angle brackets—for example `#include <bsp/bsp_manager.h>` or `#include <ecs/entity.h>`.\r\n\r\n---\r\n\r\n### Inside `Game/`\r\n\r\nThe `Game/` directory follows the same convention and is ready to grow as your project expands:\r\n\r\n* **`Game/src/`** — Starts with `main.cpp` and holds your game loop and gameplay systems.\r\n* **`Game/include/`** *(optional)* — Automatically picked up by `premake5.lua` whenever you add custom game headers and components.\r\n* **`Game/resources/`** — Holds PNG textures and sprites loaded at runtime via `SearchAndSetResourceDir(\"Game/resources\")`.'),
(16,0,0,1,'markdown','<p id=\"bkmrk-because-bsp-game-eng\">Because BSP Game Engine pairs a <strong>2D top-down BSP space</strong> with a <strong>3D Raylib world</strong>, understanding how coordinates map between them is essential before authoring levels or writing physics code.</p>\n<h3 id=\"bkmrk-1.-3d-world-space-vs\">1. 3D World Space vs. 2D BSP Space</h3>\n<p id=\"bkmrk-the-engine-uses-rayl\">The engine uses <strong>Raylib / OpenGL\'s Y-up 3D coordinate system</strong>:</p>\n<ul id=\"bkmrk-%2Bx-%E2%80%94-right-%28horizont\">\n<li><strong><code>+X</code></strong> — Right (horizontal)</li>\n<li><strong><code>+Y</code></strong> — Up (vertical height: floors, ceilings, jumping, gravity)</li>\n<li><strong><code>+Z</code></strong> — Depth (horizontal)</li>\n</ul>\n<p id=\"bkmrk-meanwhile%2C-bsp-segme\">Meanwhile, BSP segments (<code>Segment</code>), sectors (<code>Sector</code>), and 2D collision checks operate strictly on the horizontal floor plane using <code>glm::vec2</code>:</p>\n<pre id=\"bkmrk-3d-world-%28glm%3A%3Avec3%29\"><code class=\"language-text\">   3D World (glm::vec3)              2D BSP Plane (glm::vec2)\n  ──────────────────────            ──────────────────────────\n   position.x  ───────────────────►  bsp_pos.x\n   position.y  (vertical height)     (stored on Sector: floor_height / ceiling_height)\n   position.z  ───────────────────►  bsp_pos.y\n</code></pre>\n<p id=\"bkmrk-whenever-you-convert\">Whenever you convert a 3D entity position into a 2D BSP position, use the helper on <code>TransformComponent</code> (<code>Engine/include/physics/components.h</code>):</p>\n<pre id=\"bkmrk-constexpr-glm%3A%3Avec2-\"><code class=\"language-cpp\">constexpr glm::vec2 get_bsp_position() { return {position.x, position.z}; }\n</code></pre>\n<blockquote id=\"bkmrk-watch-out%3A-inside-bs\">\n<p><strong>Watch out:</strong> Inside <code>bsp/</code> and <code>render/map_renderer.cpp</code>, a 2D point\'s <code>.y</code> field corresponds to world <strong>Z</strong>, <em>not</em> world vertical height <strong>Y</strong>.</p>\n</blockquote>\n<hr id=\"bkmrk-\">\n<h3 id=\"bkmrk-2.-glm-%E2%86%94-raylib-type\">2. GLM ↔ Raylib Type Conversion</h3>\n<p id=\"bkmrk-engine-internals-use\">Engine internals use <strong>GLM</strong> (<code>glm::vec2</code>, <code>glm::vec3</code>, <code>glm::int32_t</code>, <code>glm::float32_t</code>) for math consistency, while <strong>Raylib</strong> expects its own <code>Vector2</code> and <code>Vector3</code> structs. Conversion helpers live in <code>Engine/include/bsp/utils.h</code>:</p>\n<table id=\"bkmrk-function-conversion-\">\n<thead>\n<tr>\n<th align=\"left\">Function</th>\n<th align=\"left\">Conversion</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td align=\"left\"><code>engine::v3_rtg(const glm::vec3&amp;)</code></td>\n<td align=\"left\"><code>glm::vec3</code> → Raylib <code>Vector3</code></td>\n</tr>\n<tr>\n<td align=\"left\"><code>engine::v2_rtg(const glm::vec2&amp;)</code></td>\n<td align=\"left\"><code>glm::vec2</code> → Raylib <code>Vector2</code></td>\n</tr>\n<tr>\n<td align=\"left\"><code>engine::rtg_v2(const Vector2&amp;)</code></td>\n<td align=\"left\">Raylib <code>Vector2</code> → <code>glm::vec2</code></td>\n</tr>\n</tbody>\n</table>\n<hr id=\"bkmrk--1\">\n<h3 id=\"bkmrk-3.-wall-direction%2C-h\">3. Wall Direction, Half-Spaces, and Normals</h3>\n<p id=\"bkmrk-every-wall-is-a-dire\">Every wall is a directed 2D <code>Segment</code> from <code>start</code> ($p_0$) to <code>end</code> ($p_1$) with direction vector $\\vec{d} = p_1 - p_0$:</p>\n<ul id=\"bkmrk-2d-cross-product-%28en\">\n<li><strong>2D Cross Product (<code>engine::cross(a, b)</code>):</strong> Computes $a_x b_y - b_x a_y$.</li>\n<li><strong>Front vs. Back Classification (<code>is_on_front</code> / <code>is_on_back</code>):</strong> Given a camera or test point $C$, the engine evaluates <code>is_on_front(C - start, direction)</code> (true when <code>(C - start).x * dir.y &lt; dir.x * (C - start).y</code>).</li>\n<li><strong>3D Wall Normal:</strong> In <code>ViewRenderer::load_models</code>, the vertical quad\'s outward normal is computed from the segment delta $(dx, 0, dz)$ as <code>normalize(-dz, 0, dx)</code>.</li>\n<li><strong>Visualizing Normals:</strong> Press <strong><code>M</code></strong> in-game to open the 2D debug map—blue arrows point along each wall\'s normal so you can immediately verify segment winding order.</li>\n</ul>\n<hr id=\"bkmrk--2\">\n<h3 id=\"bkmrk-4.-key-engine-consta\">4. Key Engine Constants (<code>Engine/include/bsp/utils.h</code>)</h3>\n<table id=\"bkmrk-constant-default-val\">\n<thead>\n<tr>\n<th align=\"left\">Constant</th>\n<th align=\"left\">Default Value</th>\n<th align=\"left\">Purpose</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td align=\"left\"><code>WINDOW_WIDTH</code> / <code>WINDOW_HEIGHT</code></td>\n<td align=\"left\"><code>1024</code> / <code>600</code></td>\n<td align=\"left\">Default window resolution (<code>WINDOW_RESOLUTION</code>)</td>\n</tr>\n<tr>\n<td align=\"left\"><code>EPSILON</code></td>\n<td align=\"left\"><code>0.00001f</code></td>\n<td align=\"left\">Floating-point tolerance for collinear/parallel BSP checks</td>\n</tr>\n<tr>\n<td align=\"left\"><code>CAM_HEIGHT</code></td>\n<td align=\"left\"><code>1.0f</code></td>\n<td align=\"left\">Default player eye height above the floor</td>\n</tr>\n</tbody>\n</table>\n','Because BSP Game Engine pairs a 2D top-down BSP space with a 3D Raylib world, understanding how coordinates map between them is essential before authoring levels or writing physics code.\n1. 3D World Space vs. 2D BSP Space\nThe engine uses Raylib / OpenGL\'s Y-up 3D coordinate system:\n+X — Right (horizontal)\n+Y — Up (vertical height: floors, ceilings, jumping, gravity)\n+Z — Depth (horizontal)\nMeanwhile, BSP segments (\nSegment), sectors (\nSector), and 2D collision checks operate strictly on the horizontal floor plane using \nglm::vec2:\n   3D World (glm::vec3)              2D BSP Plane (glm::vec2)\n  ──────────────────────            ──────────────────────────\n   position.x  ───────────────────►  bsp_pos.x\n   position.y  (vertical height)     (stored on Sector: floor_height / ceiling_height)\n   position.z  ───────────────────►  bsp_pos.y\nWhenever you convert a 3D entity position into a 2D BSP position, use the helper on \nTransformComponent (\nEngine/include/physics/components.h):\nconstexpr glm::vec2 get_bsp_position() { return {position.x, position.z}; }\nWatch out: Inside \nbsp/ and \nrender/map_renderer.cpp, a 2D point\'s \n.y field corresponds to world Z, not world vertical height Y.\n2. GLM ↔ Raylib Type Conversion\nEngine internals use GLM (\nglm::vec2, \nglm::vec3, \nglm::int32_t, \nglm::float32_t) for math consistency, while Raylib expects its own \nVector2 and \nVector3 structs. Conversion helpers live in \nEngine/include/bsp/utils.h:\nFunction\nConversion\nengine::v3_rtg(const glm::vec3&)\nglm::vec3 → Raylib \nVector3\nengine::v2_rtg(const glm::vec2&)\nglm::vec2 → Raylib \nVector2\nengine::rtg_v2(const Vector2&)\nRaylib \nVector2 → \nglm::vec2\n3. Wall Direction, Half-Spaces, and Normals\nEvery wall is a directed 2D \nSegment from \nstart ($p_0$) to \nend ($p_1$) with direction vector $\\vec{d} = p_1 - p_0$:\n2D Cross Product (\nengine::cross(a, b)): Computes $a_x b_y - b_x a_y$.\nFront vs. Back Classification (\nis_on_front / \nis_on_back): Given a camera or test point $C$, the engine evaluates \nis_on_front(C - start, direction) (true when \n(C - start).x * dir.y < dir.x * (C - start).y).\n3D Wall Normal: In \nViewRenderer::load_models, the vertical quad\'s outward normal is computed from the segment delta $(dx, 0, dz)$ as \nnormalize(-dz, 0, dx).\nVisualizing Normals: Press \nM in-game to open the 2D debug map—blue arrows point along each wall\'s normal so you can immediately verify segment winding order.\n4. Key Engine Constants (\nEngine/include/bsp/utils.h)\nConstant\nDefault Value\nPurpose\nWINDOW_WIDTH / \nWINDOW_HEIGHT\n1024 / \n600\nDefault window resolution (\nWINDOW_RESOLUTION)\nEPSILON\n0.00001f\nFloating-point tolerance for collinear/parallel BSP checks\nCAM_HEIGHT\n1.0f\nDefault player eye height above the floor','Because BSP Game Engine pairs a **2D top-down BSP space** with a **3D Raylib world**, understanding how coordinates map between them is essential before authoring levels or writing physics code.\r\n\r\n### 1. 3D World Space vs. 2D BSP Space\r\n\r\nThe engine uses **Raylib / OpenGL\'s Y-up 3D coordinate system**:\r\n\r\n* **`+X`** — Right (horizontal)\r\n* **`+Y`** — Up (vertical height: floors, ceilings, jumping, gravity)\r\n* **`+Z`** — Depth (horizontal)\r\n\r\nMeanwhile, BSP segments (`Segment`), sectors (`Sector`), and 2D collision checks operate strictly on the horizontal floor plane using `glm::vec2`:\r\n\r\n```text\r\n   3D World (glm::vec3)              2D BSP Plane (glm::vec2)\r\n  ──────────────────────            ──────────────────────────\r\n   position.x  ───────────────────►  bsp_pos.x\r\n   position.y  (vertical height)     (stored on Sector: floor_height / ceiling_height)\r\n   position.z  ───────────────────►  bsp_pos.y\r\n```\r\n\r\nWhenever you convert a 3D entity position into a 2D BSP position, use the helper on `TransformComponent` (`Engine/include/physics/components.h`):\r\n\r\n```cpp\r\nconstexpr glm::vec2 get_bsp_position() { return {position.x, position.z}; }\r\n```\r\n\r\n> **Watch out:** Inside `bsp/` and `render/map_renderer.cpp`, a 2D point\'s `.y` field corresponds to world **Z**, *not* world vertical height **Y**.\r\n\r\n---\r\n\r\n### 2. GLM ↔ Raylib Type Conversion\r\n\r\nEngine internals use **GLM** (`glm::vec2`, `glm::vec3`, `glm::int32_t`, `glm::float32_t`) for math consistency, while **Raylib** expects its own `Vector2` and `Vector3` structs. Conversion helpers live in `Engine/include/bsp/utils.h`:\r\n\r\n| Function | Conversion |\r\n| :--- | :--- |\r\n| `engine::v3_rtg(const glm::vec3&)` | `glm::vec3` → Raylib `Vector3` |\r\n| `engine::v2_rtg(const glm::vec2&)` | `glm::vec2` → Raylib `Vector2` |\r\n| `engine::rtg_v2(const Vector2&)` | Raylib `Vector2` → `glm::vec2` |\r\n\r\n---\r\n\r\n### 3. Wall Direction, Half-Spaces, and Normals\r\n\r\nEvery wall is a directed 2D `Segment` from `start` ($p_0$) to `end` ($p_1$) with direction vector $\\vec{d} = p_1 - p_0$:\r\n\r\n* **2D Cross Product (`engine::cross(a, b)`):** Computes $a_x b_y - b_x a_y$.\r\n* **Front vs. Back Classification (`is_on_front` / `is_on_back`):** Given a camera or test point $C$, the engine evaluates `is_on_front(C - start, direction)` (true when `(C - start).x * dir.y < dir.x * (C - start).y`).\r\n* **3D Wall Normal:** In `ViewRenderer::load_models`, the vertical quad\'s outward normal is computed from the segment delta $(dx, 0, dz)$ as `normalize(-dz, 0, dx)`.\r\n* **Visualizing Normals:** Press **`M`** in-game to open the 2D debug map—blue arrows point along each wall\'s normal so you can immediately verify segment winding order.\r\n\r\n---\r\n\r\n### 4. Key Engine Constants (`Engine/include/bsp/utils.h`)\r\n\r\n| Constant | Default Value | Purpose |\r\n| :--- | :--- | :--- |\r\n| `WINDOW_WIDTH` / `WINDOW_HEIGHT` | `1024` / `600` | Default window resolution (`WINDOW_RESOLUTION`) |\r\n| `EPSILON` | `0.00001f` | Floating-point tolerance for collinear/parallel BSP checks |\r\n| `CAM_HEIGHT` | `1.0f` | Default player eye height above the floor |'),
(17,0,0,1,'markdown','<p id=\"bkmrk-in-this-chapter%2C-you\">In this chapter, you learned:</p>\n<ul id=\"bkmrk-what-bsp-game-engine\">\n<li><strong>What BSP Game Engine is:</strong> A C++17 static-library engine combining 2D BSP spatial partitioning, an EnTT Entity Component System, and hardware-accelerated Raylib 3D rendering.</li>\n<li><strong>How the repository is organized:</strong> Separate <code>Engine/</code> and <code>Game/</code> folders managed by <code>premake5.lua</code>, with modular subsystems (<code>bsp</code>, <code>ecs</code>, <code>render</code>, <code>physics</code>, <code>input</code>, <code>test</code>).</li>\n<li><strong>How coordinates work:</strong> Y-up 3D world space <code>(X, Y, Z)</code> maps onto the 2D BSP plane <code>(X, Z)</code> via <code>TransformComponent::get_bsp_position()</code>.</li>\n</ul>\n<p id=\"bkmrk-in-chapter-2%3A-hello-\">In <strong>Chapter 2: Hello World!</strong>, you\'ll configure your build environment, compile the engine, and walk through creating your first playable 3D scene in <code>main.cpp</code>.</p>\n','In this chapter, you learned:\nWhat BSP Game Engine is: A C++17 static-library engine combining 2D BSP spatial partitioning, an EnTT Entity Component System, and hardware-accelerated Raylib 3D rendering.\nHow the repository is organized: Separate \nEngine/ and \nGame/ folders managed by \npremake5.lua, with modular subsystems (\nbsp, \necs, \nrender, \nphysics, \ninput, \ntest).\nHow coordinates work: Y-up 3D world space \n(X, Y, Z) maps onto the 2D BSP plane \n(X, Z) via \nTransformComponent::get_bsp_position().\nIn Chapter 2: Hello World!, you\'ll configure your build environment, compile the engine, and walk through creating your first playable 3D scene in \nmain.cpp.','In this chapter, you learned:\r\n\r\n* **What BSP Game Engine is:** A C++17 static-library engine combining 2D BSP spatial partitioning, an EnTT Entity Component System, and hardware-accelerated Raylib 3D rendering.\r\n* **How the repository is organized:** Separate `Engine/` and `Game/` folders managed by `premake5.lua`, with modular subsystems (`bsp`, `ecs`, `render`, `physics`, `input`, `test`).\r\n* **How coordinates work:** Y-up 3D world space `(X, Y, Z)` maps onto the 2D BSP plane `(X, Z)` via `TransformComponent::get_bsp_position()`.\r\n\r\nIn **Chapter 2: Hello World!**, you\'ll configure your build environment, compile the engine, and walk through creating your first playable 3D scene in `main.cpp`.'),
(18,1,0,0,'markdown','','',''),
(20,0,0,1,'markdown','<p id=\"bkmrk-the-build-pipeline-i\">The build pipeline is powered by <strong>Premake5</strong> (inspired by <a href=\"https://github.com/raylib-extras/raylib-quickstart\">raylib-quickstart</a>). Premake5 generates native project files for your OS and <strong>automatically downloads</strong> <code>raylib</code>, <code>glm</code>, <code>earcut</code>, and <code>entt</code> into <code>external/</code> the first time you run it.</p>\n<h3 id=\"bkmrk-prerequisites\">Prerequisites</h3>\n<ul id=\"bkmrk-git-%28to-clone-the-re\">\n<li><strong>Git</strong> (to clone the repository)</li>\n<li><strong>A C++17 toolchain:</strong>\n<ul>\n<li><strong>Windows:</strong> Visual Studio 2022 / 2026 (Desktop Development with C++) <strong>or</strong> MinGW-W64 (<code>g++</code> + <code>mingw32-make</code>)</li>\n<li><strong>macOS:</strong> Xcode Command Line Tools (<code>xcode-select --install</code>)</li>\n<li><strong>Linux:</strong> <code>g++</code> or <code>clang++</code>, <code>make</code>, and X11/OpenGL dev libraries (or Wayland dev libraries + <code>wayland-scanner</code> if building with <code>--wayland=on</code>)</li>\n</ul>\n</li>\n<li><strong>Premake5:</strong> Already bundled in <code>build/</code> (<code>premake5.exe</code>, <code>premake5.osx</code>, and Linux <code>premake5</code>)—no separate install required.</li>\n</ul>\n<hr id=\"bkmrk-\">\n<h3 id=\"bkmrk-step-1%3A-clone-the-re\">Step 1: Clone the Repository</h3>\n<pre id=\"bkmrk-git-clone-https%3A%2F%2Fgi\"><code class=\"language-bash\">git clone https://github.com/Ovidy/BSP-Game-Engine.git\ncd BSP-Game-Engine\n</code></pre>\n<hr id=\"bkmrk--1\">\n<h3 id=\"bkmrk-step-2%3A-generate-bui\">Step 2: Generate Build Files &amp; Compile</h3>\n<p id=\"bkmrk-choose-the-instructi\">Choose the instructions for your platform:</p>\n<h4 id=\"bkmrk-macos-%28apple-silicon\">macOS (Apple Silicon or Intel)</h4>\n<pre id=\"bkmrk-.%2Fbuild%2Fpremake5.osx\"><code class=\"language-bash\">./build/premake5.osx gmake\n</code></pre>\n<p id=\"bkmrk-then-compile-%28use-de\">Then compile (use <code>debug_arm64</code> / <code>release_arm64</code> on Apple Silicon, or <code>debug_x64</code> / <code>release_x64</code> on Intel):</p>\n<pre id=\"bkmrk-%23-apple-silicon-%28m1%2F\"><code class=\"language-bash\"># Apple Silicon (M1/M2/M3/M4)\nmake config=debug_arm64\n\n# Intel Mac\nmake config=debug_x64\n</code></pre>\n<p id=\"bkmrk-run-the-executable%3A\">Run the executable:</p>\n<pre id=\"bkmrk-.%2Fbin%2Fdebug%2Fgame\"><code class=\"language-bash\">./bin/Debug/Game\n</code></pre>\n<h4 id=\"bkmrk-linux\">Linux</h4>\n<pre id=\"bkmrk-.%2Fbuild%2Fpremake5-gma\"><code class=\"language-bash\">./build/premake5 gmake\nmake config=debug_x64\n./bin/Debug/Game\n</code></pre>\n<blockquote id=\"bkmrk-wayland-users%3A-pass-\">\n<p><strong>Wayland users:</strong> Pass <code>--wayland=on</code> to Premake (<code>./build/premake5 gmake --wayland=on</code>). Premake will invoke <code>wayland-scanner</code> automatically before building <code>raylib</code>.</p>\n</blockquote>\n<h4 id=\"bkmrk-windows-%E2%80%94-visual-stu\">Windows — Visual Studio 2022 / 2026</h4>\n<p id=\"bkmrk-run-the-included-bat\">Run the included batch script from the repository root:</p>\n<pre id=\"bkmrk-build-visualstudio20\"><code class=\"language-bat\">build-VisualStudio2022.bat\n:: or\nbuild-VisualStudio2026.bat\n</code></pre>\n<p id=\"bkmrk-open-the-generated-g\">Open the generated <code>Game.sln</code> in Visual Studio, set <code>Game</code> as the Startup Project (already configured by <code>startproject</code>), and press <strong>F5</strong>.</p>\n<h4 id=\"bkmrk-windows-%E2%80%94-mingw-w64\">Windows — MinGW-W64</h4>\n<pre id=\"bkmrk-build-mingw-w64.bat-\"><code class=\"language-bat\">build-MinGW-W64.bat\nmingw32-make config=debug_x64\nbin\\Debug\\Game.exe\n</code></pre>\n<hr id=\"bkmrk--2\">\n<h3 id=\"bkmrk-optional%3A-customizin\">Optional: Customizing <code>premake5.lua</code> for Your Own Game Target</h3>\n<p id=\"bkmrk-if-you-want-to-renam\">If you want to rename <code>Game</code> or add a second executable target in <code>premake5.lua</code>, ensure your project includes <strong>all</strong> required headers (including EnTT!) and links both static libraries:</p>\n<pre id=\"bkmrk-project-%22mygame%22-kin\"><code class=\"language-lua\">project \"MyGame\"\n    kind \"ConsoleApp\"\n    language \"C++\"\n    targetdir \"bin/%{cfg.buildcfg}\"\n    objdir \"obj/%{cfg.buildcfg}/MyGame\"\n\n    files {\n        \"MyGame/src/**.c\",\n        \"MyGame/src/**.cpp\",\n        \"MyGame/include/**.h\",\n        \"MyGame/include/**.hpp\"\n    }\n\n    includedirs {\n        \"Engine/include\",\n        \"MyGame/include\",\n        \"external/glm\",\n        \"external/entt/single_include\",\n        raylib_dir .. \"/src\"\n    }\n\n    links { \"BSPEngine\", \"raylib\" }\n\n    cdialect \"C17\"\n    cppdialect \"C++17\"\n    platform_defines()\n</code></pre>\n<blockquote id=\"bkmrk-note%3A-remember-to-ke\">\n<p><strong>Note:</strong> Remember to keep the OS-specific <code>filter \"system:windows\"</code>, <code>filter \"system:linux\"</code>, and <code>filter \"system:macosx\"</code> link blocks from the existing <code>Game</code> project in <code>premake5.lua</code> so OpenGL and platform frameworks link properly.</p>\n</blockquote>\n<hr id=\"bkmrk--3\">\n<h3 id=\"bkmrk-optional%3A-generating\">Optional: Generating <code>compile_commands.json</code> for <code>clangd</code> / VS Code</h3>\n<p id=\"bkmrk-premake5.lua-loads-t\"><code>premake5.lua</code> loads the bundled <code>ecc</code> module (<code>require \"ecc/ecc\"</code>). Run:</p>\n<pre id=\"bkmrk-.%2Fbuild%2Fpremake5.osx-1\"><code class=\"language-bash\">./build/premake5.osx ecc   # macOS (or ./build/premake5 ecc on Linux)\n</code></pre>\n<p id=\"bkmrk-this-generates-compi\">This generates <code>compile_commands.json</code> so editors using <code>clangd</code> get accurate autocomplete, jump-to-definition, and diagnostics across <code>Engine/</code>, <code>Game/</code>, and <code>external/</code>.</p>\n','The build pipeline is powered by Premake5 (inspired by raylib-quickstart). Premake5 generates native project files for your OS and automatically downloads \nraylib, \nglm, \nearcut, and \nentt into \nexternal/ the first time you run it.\nPrerequisites\nGit (to clone the repository)\nA C++17 toolchain:\nWindows: Visual Studio 2022 / 2026 (Desktop Development with C++) or MinGW-W64 (\ng++ + \nmingw32-make)\nmacOS: Xcode Command Line Tools (\nxcode-select --install)\nLinux: \ng++ or \nclang++, \nmake, and X11/OpenGL dev libraries (or Wayland dev libraries + \nwayland-scanner if building with \n--wayland=on)\nPremake5: Already bundled in \nbuild/ (\npremake5.exe, \npremake5.osx, and Linux \npremake5)—no separate install required.\nStep 1: Clone the Repository\ngit clone https://github.com/Ovidy/BSP-Game-Engine.git\ncd BSP-Game-Engine\nStep 2: Generate Build Files & Compile\nChoose the instructions for your platform:\nmacOS (Apple Silicon or Intel)\n./build/premake5.osx gmake\nThen compile (use \ndebug_arm64 / \nrelease_arm64 on Apple Silicon, or \ndebug_x64 / \nrelease_x64 on Intel):\n# Apple Silicon (M1/M2/M3/M4)\nmake config=debug_arm64\n# Intel Mac\nmake config=debug_x64\nRun the executable:\n./bin/Debug/Game\nLinux\n./build/premake5 gmake\nmake config=debug_x64\n./bin/Debug/Game\nWayland users: Pass \n--wayland=on to Premake (\n./build/premake5 gmake --wayland=on). Premake will invoke \nwayland-scanner automatically before building \nraylib.\nWindows — Visual Studio 2022 / 2026\nRun the included batch script from the repository root:\nbuild-VisualStudio2022.bat\n:: or\nbuild-VisualStudio2026.bat\nOpen the generated \nGame.sln in Visual Studio, set \nGame as the Startup Project (already configured by \nstartproject), and press F5.\nWindows — MinGW-W64\nbuild-MinGW-W64.bat\nmingw32-make config=debug_x64\nbin\\Debug\\Game.exe\nOptional: Customizing \npremake5.lua for Your Own Game Target\nIf you want to rename \nGame or add a second executable target in \npremake5.lua, ensure your project includes all required headers (including EnTT!) and links both static libraries:\nproject \"MyGame\"\n    kind \"ConsoleApp\"\n    language \"C++\"\n    targetdir \"bin/%{cfg.buildcfg}\"\n    objdir \"obj/%{cfg.buildcfg}/MyGame\"\n    files {\n        \"MyGame/src/**.c\",\n        \"MyGame/src/**.cpp\",\n        \"MyGame/include/**.h\",\n        \"MyGame/include/**.hpp\"\n    }\n    includedirs {\n        \"Engine/include\",\n        \"MyGame/include\",\n        \"external/glm\",\n        \"external/entt/single_include\",\n        raylib_dir .. \"/src\"\n    }\n    links { \"BSPEngine\", \"raylib\" }\n    cdialect \"C17\"\n    cppdialect \"C++17\"\n    platform_defines()\nNote: Remember to keep the OS-specific \nfilter \"system:windows\", \nfilter \"system:linux\", and \nfilter \"system:macosx\" link blocks from the existing \nGame project in \npremake5.lua so OpenGL and platform frameworks link properly.\nOptional: Generating \ncompile_commands.json for \nclangd / VS Code\npremake5.lua loads the bundled \necc module (\nrequire \"ecc/ecc\"). Run:\n./build/premake5.osx ecc   # macOS (or ./build/premake5 ecc on Linux)\nThis generates \ncompile_commands.json so editors using \nclangd get accurate autocomplete, jump-to-definition, and diagnostics across \nEngine/, \nGame/, and \nexternal/.','The build pipeline is powered by **Premake5** (inspired by [raylib-quickstart](https://github.com/raylib-extras/raylib-quickstart)). Premake5 generates native project files for your OS and **automatically downloads** `raylib`, `glm`, `earcut`, and `entt` into `external/` the first time you run it.\r\n\r\n### Prerequisites\r\n\r\n* **Git** (to clone the repository)\r\n* **A C++17 toolchain:**\r\n  * **Windows:** Visual Studio 2022 / 2026 (Desktop Development with C++) **or** MinGW-W64 (`g++` + `mingw32-make`)\r\n  * **macOS:** Xcode Command Line Tools (`xcode-select --install`)\r\n  * **Linux:** `g++` or `clang++`, `make`, and X11/OpenGL dev libraries (or Wayland dev libraries + `wayland-scanner` if building with `--wayland=on`)\r\n* **Premake5:** Already bundled in `build/` (`premake5.exe`, `premake5.osx`, and Linux `premake5`)—no separate install required.\r\n\r\n---\r\n\r\n### Step 1: Clone the Repository\r\n\r\n```bash\r\ngit clone https://github.com/Ovidy/BSP-Game-Engine.git\r\ncd BSP-Game-Engine\r\n```\r\n\r\n---\r\n\r\n### Step 2: Generate Build Files & Compile\r\n\r\nChoose the instructions for your platform:\r\n\r\n#### macOS (Apple Silicon or Intel)\r\n\r\n```bash\r\n./build/premake5.osx gmake\r\n```\r\n\r\nThen compile (use `debug_arm64` / `release_arm64` on Apple Silicon, or `debug_x64` / `release_x64` on Intel):\r\n\r\n```bash\r\n# Apple Silicon (M1/M2/M3/M4)\r\nmake config=debug_arm64\r\n\r\n# Intel Mac\r\nmake config=debug_x64\r\n```\r\n\r\nRun the executable:\r\n\r\n```bash\r\n./bin/Debug/Game\r\n```\r\n\r\n#### Linux\r\n\r\n```bash\r\n./build/premake5 gmake\r\nmake config=debug_x64\r\n./bin/Debug/Game\r\n```\r\n\r\n> **Wayland users:** Pass `--wayland=on` to Premake (`./build/premake5 gmake --wayland=on`). Premake will invoke `wayland-scanner` automatically before building `raylib`.\r\n\r\n#### Windows — Visual Studio 2022 / 2026\r\n\r\nRun the included batch script from the repository root:\r\n\r\n```bat\r\nbuild-VisualStudio2022.bat\r\n:: or\r\nbuild-VisualStudio2026.bat\r\n```\r\n\r\nOpen the generated `Game.sln` in Visual Studio, set `Game` as the Startup Project (already configured by `startproject`), and press **F5**.\r\n\r\n#### Windows — MinGW-W64\r\n\r\n```bat\r\nbuild-MinGW-W64.bat\r\nmingw32-make config=debug_x64\r\nbin\\Debug\\Game.exe\r\n```\r\n\r\n---\r\n\r\n### Optional: Customizing `premake5.lua` for Your Own Game Target\r\n\r\nIf you want to rename `Game` or add a second executable target in `premake5.lua`, ensure your project includes **all** required headers (including EnTT!) and links both static libraries:\r\n\r\n```lua\r\nproject \"MyGame\"\r\n    kind \"ConsoleApp\"\r\n    language \"C++\"\r\n    targetdir \"bin/%{cfg.buildcfg}\"\r\n    objdir \"obj/%{cfg.buildcfg}/MyGame\"\r\n\r\n    files {\r\n        \"MyGame/src/**.c\",\r\n        \"MyGame/src/**.cpp\",\r\n        \"MyGame/include/**.h\",\r\n        \"MyGame/include/**.hpp\"\r\n    }\r\n\r\n    includedirs {\r\n        \"Engine/include\",\r\n        \"MyGame/include\",\r\n        \"external/glm\",\r\n        \"external/entt/single_include\",\r\n        raylib_dir .. \"/src\"\r\n    }\r\n\r\n    links { \"BSPEngine\", \"raylib\" }\r\n\r\n    cdialect \"C17\"\r\n    cppdialect \"C++17\"\r\n    platform_defines()\r\n```\r\n\r\n> **Note:** Remember to keep the OS-specific `filter \"system:windows\"`, `filter \"system:linux\"`, and `filter \"system:macosx\"` link blocks from the existing `Game` project in `premake5.lua` so OpenGL and platform frameworks link properly.\r\n\r\n---\r\n\r\n### Optional: Generating `compile_commands.json` for `clangd` / VS Code\r\n\r\n`premake5.lua` loads the bundled `ecc` module (`require \"ecc/ecc\"`). Run:\r\n\r\n```bash\r\n./build/premake5.osx ecc   # macOS (or ./build/premake5 ecc on Linux)\r\n```\r\n\r\nThis generates `compile_commands.json` so editors using `clangd` get accurate autocomplete, jump-to-definition, and diagnostics across `Engine/`, `Game/`, and `external/`.'),
(21,0,0,1,'markdown','<p id=\"bkmrk-in-this-walkthrough%2C\">In this walkthrough, we will build a complete playable 3D scene in <code>Game/src/main.cpp</code> using the built-in test level (<code>Engine/include/test/level.h</code>) and assets in <code>Game/resources/</code>. You will see how every major engine subsystem plugs together in roughly 100 lines of C++.</p>\n<hr id=\"bkmrk-\">\n<h3 id=\"bkmrk-1.-include-engine-%26-\">1. Include Engine &amp; Raylib Headers</h3>\n<p id=\"bkmrk-start-game%2Fsrc%2Fmain.\">Start <code>Game/src/main.cpp</code> by pulling in the ECS, Raylib, core engine managers, components/systems, and the example level:</p>\n<pre id=\"bkmrk-%23include-%3Cecs%2Fentity\"><code class=\"language-cpp\">#include &lt;ecs/entity.h&gt;\n\n#include &lt;raylib.h&gt;\n#include &lt;resource_dir.h&gt;\n\n#include &lt;bsp/bsp_manager.h&gt;\n#include &lt;render/renderer_3d.h&gt;\n#include &lt;input/input_handler.h&gt;\n\n#include &lt;physics/components.h&gt;\n#include &lt;physics/systems.h&gt;\n#include &lt;bsp/components.h&gt;\n\n#include &lt;test/level.h&gt;\n\nusing namespace engine;\n</code></pre>\n<ul id=\"bkmrk-ecs%2Fentity.h-%E2%80%94-bring\">\n<li><strong><code>ecs/entity.h</code></strong> — Brings in <code>Scene</code> and the <code>Entity</code> wrapper.</li>\n<li><strong><code>raylib.h</code> &amp; <code>resource_dir.h</code></strong> — Window lifecycle, frame timing, and asset directory resolution.</li>\n<li><strong><code>bsp_manager.h</code>, <code>renderer_3d.h</code>, <code>input_handler.h</code></strong> — The three high-level engine subsystems.</li>\n<li><strong><code>physics/components.h</code>, <code>physics/systems.h</code>, <code>bsp/components.h</code></strong> — Transform, velocity, character controller, sprite components, and the physics update system.</li>\n<li><strong><code>test/level.h</code></strong> — Provides <code>test_level_sectors</code>, <code>test_level_sprites</code>, and <code>test_level_textures</code>.</li>\n</ul>\n<hr id=\"bkmrk--1\">\n<h3 id=\"bkmrk-2.-initialize-the-wi\">2. Initialize the Window &amp; OpenGL Context</h3>\n<p id=\"bkmrk-inside-int-main%28%29%2C-c\">Inside <code>int main()</code>, configure and create the Raylib window <strong>before</strong> instantiating GPU resources or loading textures:</p>\n<pre id=\"bkmrk-int-main%28%29-%7B-%2F%2F-wind\"><code class=\"language-cpp\">int main()\n{\n    // Window and context initialization\n    SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n    InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n    SetTargetFPS(60);\n    DisableCursor();\n\n    glm::float32_t delta_time = 0.0f;\n</code></pre>\n<ul id=\"bkmrk-flag_window_highdpi-\">\n<li><code>FLAG_WINDOW_HIGHDPI</code> ensures crisp rendering on Retina / HiDPI displays.</li>\n<li><code>WINDOW_RESOLUTION</code> defaults to <code>1024 x 600</code> (defined in <code>bsp/utils.h</code>).</li>\n<li><code>DisableCursor()</code> locks and hides the mouse cursor for first-person lookaround (toggleable in-game with <strong><code>TAB</code></strong>).</li>\n</ul>\n<hr id=\"bkmrk--2\">\n<h3 id=\"bkmrk-3.-instantiate-core-\">3. Instantiate Core Systems &amp; Create the Player Entity</h3>\n<p id=\"bkmrk-next%2C-create-the-sce\">Next, create the <code>Scene</code> and engine subsystems, then assemble the player by attaching ECS components:</p>\n<pre id=\"bkmrk-%2F%2F-core-systems-init\"><code class=\"language-cpp\">    // Core systems initialization\n    Scene scene(test_level_sectors, test_level_sprites, test_level_textures);\n    BspManager bsp_manager;\n    Renderer3D renderer;\n    InputHandler input_handler;\n\n    // Setup player entity and camera\n    Entity player = scene.create_main_camera(\n        glm::vec3(6.0f, CAM_HEIGHT + 2.0f, 5.0f),\n        0.0f,   // pitch\n        0.0f,   // yaw\n        60.0f   // vertical FOV (degrees)\n    );\n\n    // Setup player physics components\n    player.add_component&lt;TransformComponent&gt;(glm::vec3(6.0f, CAM_HEIGHT + 2.0f, 5.0f));\n    player.add_component&lt;VelocityComponent&gt;();\n\n    // Setup player character controller component\n    auto &amp;controller = player.add_component&lt;CharacterControllerComponent&gt;();\n    controller.radius = 0.5f;\n    controller.height = CAM_HEIGHT;\n    controller.speed = 5.0f;\n    controller.sensitivity = 9.0f;\n</code></pre>\n<p id=\"bkmrk-notice-the-ecs-desig\">Notice the ECS design in action:</p>\n<ul id=\"bkmrk-scene.create_main_ca\">\n<li><code>scene.create_main_camera(...)</code> creates an entity with a <code>CameraComponent</code> and registers it as the scene\'s active camera.</li>\n<li>Position is <strong>not</strong> stored inside <code>CameraComponent</code>—it lives in <code>TransformComponent</code>, shared cleanly by physics, BSP queries, and camera synchronization.</li>\n<li>Adding <code>VelocityComponent</code> and <code>CharacterControllerComponent</code> opts the player into <code>InputHandler</code> and <code>character_controller_update</code>.</li>\n</ul>\n<hr id=\"bkmrk--3\">\n<h3 id=\"bkmrk-4.-load-textures%2C-sp\">4. Load Textures, Spawn Sprites &amp; Build the BSP Level</h3>\n<p id=\"bkmrk-now-locate-game%2Freso\">Now locate <code>Game/resources</code>, upload textures to VRAM, spawn sprite entities into the ECS, build the BSP tree, and bake the 3D batched geometry:</p>\n<pre id=\"bkmrk-%2F%2F-resource-loading-\"><code class=\"language-cpp\">    // Resource loading\n    SearchAndSetResourceDir(\"Game/resources\");\n\n    for (const auto &amp;[id, path] : scene.get_textures())\n    {\n        renderer.load_texture(id, path);\n    }\n\n    // Spawn level sprites as ECS entities\n    for (const auto &amp;sprite : scene.get_sprites())\n    {\n        Entity sprite_entity = scene.create_entity();\n        sprite_entity.add_component&lt;TransformComponent&gt;(\n            sprite.position,\n            glm::vec3(0.0f),\n            glm::vec3(1.0f)\n        );\n        sprite_entity.add_component&lt;SpriteComponent&gt;(sprite.texture_id, sprite.tint);\n    }\n\n    // Initialize BSP level data and bake 3D GPU meshes\n    bsp_manager.load_level(scene.get_sectors());\n    renderer.load_segments(\n        bsp_manager.get_segments(),\n        bsp_manager.get_segments(),\n        scene.get_sectors(),\n        WINDOW_RESOLUTION\n    );\n</code></pre>\n<blockquote id=\"bkmrk-order-matters%3A-alway\">\n<p><strong>Order matters:</strong> Always call <code>renderer.load_texture(...)</code> <strong>before</strong> <code>renderer.load_segments(...)</code>. When <code>ViewRenderer</code> batches walls, floors, and ceilings into Raylib <code>Model</code>s, it binds each mesh\'s diffuse texture immediately from <code>TextureManager</code> (generating a cached procedural checkerboard for any missing or <code>-1</code> texture ID).</p>\n</blockquote>\n<hr id=\"bkmrk--4\">\n<h3 id=\"bkmrk-5.-write-the-main-ga\">5. Write the Main Game Loop</h3>\n<p id=\"bkmrk-each-frame-runs-four\">Each frame runs four clearly separated phases—<strong>Input → Physics → Camera &amp; BSP Sync → Render</strong>:</p>\n<pre id=\"bkmrk-%2F%2F-main-game-loop-wh\"><code class=\"language-cpp\">    // Main game loop\n    while (!WindowShouldClose())\n    {\n        delta_time = GetFrameTime();\n\n        // --- 1. Input ---\n        input_handler.update(player, delta_time);\n\n        if (IsKeyPressed(KEY_M))\n        {\n            renderer.get_map_renderer().toggle();\n        }\n\n        // --- 2. Physics ---\n        CameraComponent &amp;camera = player.get_component&lt;CameraComponent&gt;();\n        auto &amp;transform = player.get_component&lt;TransformComponent&gt;();\n\n        std::vector&lt;Sector&gt; nearby_sectors = bsp_manager.get_nearby_sectors(\n            glm::vec2(transform.position.x, transform.position.z),\n            player.get_component&lt;CharacterControllerComponent&gt;().radius\n        );\n\n        character_controller_update(&amp;scene, delta_time, nearby_sectors);\n\n        // --- 3. Camera Sync &amp; BSP Traversal ---\n        camera.refresh_raylib(transform.position);\n        bsp_manager.update(transform.get_bsp_position());\n\n        // --- 4. Render ---\n        renderer.render(\n            camera.get_raylib_camera(),\n            transform.get_bsp_position(),\n            bsp_manager.get_segment_ids_to_render(),\n            &amp;scene\n        );\n    }\n\n    CloseWindow();\n    return 0;\n}\n</code></pre>\n<h4 id=\"bkmrk-why-this-order%3F\">Why This Order?</h4>\n<ol id=\"bkmrk-input-first-sets-des\">\n<li><strong>Input first</strong> sets desired horizontal velocity, jump impulse, and updated camera yaw/pitch.</li>\n<li><strong>Physics second</strong> queries <code>bsp_manager.get_nearby_sectors(...)</code> (broad-phase) and runs <code>character_controller_update(...)</code> (gravity, wall push-out, floor/ceiling snapping) to produce the final valid <code>transform.position</code>.</li>\n<li><strong>Camera &amp; BSP sync third</strong> aligns Raylib\'s <code>Camera3D</code> to the post-collision position (eliminating jitter when sliding against walls) and traverses the BSP tree from the new 2D coordinates.</li>\n<li><strong>Render last</strong> draws the 3D world, distance-sorted ECS billboard sprites, and 2D overlays (FPS counter, controls HUD, and optional BSP debug map).</li>\n</ol>\n<blockquote id=\"bkmrk-tip-%28delta-time-safe\">\n<p><strong>Tip (Delta-Time Safety):</strong> During debugging (e.g., hitting a breakpoint or dragging the window), <code>GetFrameTime()</code> can spike and cause large physics steps. In production games, consider clamping <code>delta_time = std::min(GetFrameTime(), 0.05f);</code>.</p>\n</blockquote>\n','In this walkthrough, we will build a complete playable 3D scene in \nGame/src/main.cpp using the built-in test level (\nEngine/include/test/level.h) and assets in \nGame/resources/. You will see how every major engine subsystem plugs together in roughly 100 lines of C++.\n1. Include Engine & Raylib Headers\nStart \nGame/src/main.cpp by pulling in the ECS, Raylib, core engine managers, components/systems, and the example level:\n#include <ecs/entity.h>\n#include <raylib.h>\n#include <resource_dir.h>\n#include <bsp/bsp_manager.h>\n#include <render/renderer_3d.h>\n#include <input/input_handler.h>\n#include <physics/components.h>\n#include <physics/systems.h>\n#include <bsp/components.h>\n#include <test/level.h>\nusing namespace engine;\necs/entity.h — Brings in \nScene and the \nEntity wrapper.\nraylib.h & \nresource_dir.h — Window lifecycle, frame timing, and asset directory resolution.\nbsp_manager.h, \nrenderer_3d.h, \ninput_handler.h — The three high-level engine subsystems.\nphysics/components.h, \nphysics/systems.h, \nbsp/components.h — Transform, velocity, character controller, sprite components, and the physics update system.\ntest/level.h — Provides \ntest_level_sectors, \ntest_level_sprites, and \ntest_level_textures.\n2. Initialize the Window & OpenGL Context\nInside \nint main(), configure and create the Raylib window before instantiating GPU resources or loading textures:\nint main()\n{\n    // Window and context initialization\n    SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n    InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n    SetTargetFPS(60);\n    DisableCursor();\n    glm::float32_t delta_time = 0.0f;\nFLAG_WINDOW_HIGHDPI ensures crisp rendering on Retina / HiDPI displays.\nWINDOW_RESOLUTION defaults to \n1024 x 600 (defined in \nbsp/utils.h).\nDisableCursor() locks and hides the mouse cursor for first-person lookaround (toggleable in-game with \nTAB).\n3. Instantiate Core Systems & Create the Player Entity\nNext, create the \nScene and engine subsystems, then assemble the player by attaching ECS components:\n    // Core systems initialization\n    Scene scene(test_level_sectors, test_level_sprites, test_level_textures);\n    BspManager bsp_manager;\n    Renderer3D renderer;\n    InputHandler input_handler;\n    // Setup player entity and camera\n    Entity player = scene.create_main_camera(\n        glm::vec3(6.0f, CAM_HEIGHT + 2.0f, 5.0f),\n        0.0f,   // pitch\n        0.0f,   // yaw\n        60.0f   // vertical FOV (degrees)\n    );\n    // Setup player physics components\n    player.add_component<TransformComponent>(glm::vec3(6.0f, CAM_HEIGHT + 2.0f, 5.0f));\n    player.add_component<VelocityComponent>();\n    // Setup player character controller component\n    auto &controller = player.add_component<CharacterControllerComponent>();\n    controller.radius = 0.5f;\n    controller.height = CAM_HEIGHT;\n    controller.speed = 5.0f;\n    controller.sensitivity = 9.0f;\nNotice the ECS design in action:\nscene.create_main_camera(...) creates an entity with a \nCameraComponent and registers it as the scene\'s active camera.\nPosition is not stored inside \nCameraComponent—it lives in \nTransformComponent, shared cleanly by physics, BSP queries, and camera synchronization.\nAdding \nVelocityComponent and \nCharacterControllerComponent opts the player into \nInputHandler and \ncharacter_controller_update.\n4. Load Textures, Spawn Sprites & Build the BSP Level\nNow locate \nGame/resources, upload textures to VRAM, spawn sprite entities into the ECS, build the BSP tree, and bake the 3D batched geometry:\n    // Resource loading\n    SearchAndSetResourceDir(\"Game/resources\");\n    for (const auto &[id, path] : scene.get_textures())\n    {\n        renderer.load_texture(id, path);\n    }\n    // Spawn level sprites as ECS entities\n    for (const auto &sprite : scene.get_sprites())\n    {\n        Entity sprite_entity = scene.create_entity();\n        sprite_entity.add_component<TransformComponent>(\n            sprite.position,\n            glm::vec3(0.0f),\n            glm::vec3(1.0f)\n        );\n        sprite_entity.add_component<SpriteComponent>(sprite.texture_id, sprite.tint);\n    }\n    // Initialize BSP level data and bake 3D GPU meshes\n    bsp_manager.load_level(scene.get_sectors());\n    renderer.load_segments(\n        bsp_manager.get_segments(),\n        bsp_manager.get_segments(),\n        scene.get_sectors(),\n        WINDOW_RESOLUTION\n    );\nOrder matters: Always call \nrenderer.load_texture(...) before \nrenderer.load_segments(...). When \nViewRenderer batches walls, floors, and ceilings into Raylib \nModels, it binds each mesh\'s diffuse texture immediately from \nTextureManager (generating a cached procedural checkerboard for any missing or \n-1 texture ID).\n5. Write the Main Game Loop\nEach frame runs four clearly separated phases—Input → Physics → Camera & BSP Sync → Render:\n    // Main game loop\n    while (!WindowShouldClose())\n    {\n        delta_time = GetFrameTime();\n        // --- 1. Input ---\n        input_handler.update(player, delta_time);\n        if (IsKeyPressed(KEY_M))\n        {\n            renderer.get_map_renderer().toggle();\n        }\n        // --- 2. Physics ---\n        CameraComponent &camera = player.get_component<CameraComponent>();\n        auto &transform = player.get_component<TransformComponent>();\n        std::vector<Sector> nearby_sectors = bsp_manager.get_nearby_sectors(\n            glm::vec2(transform.position.x, transform.position.z),\n            player.get_component<CharacterControllerComponent>().radius\n        );\n        character_controller_update(&scene, delta_time, nearby_sectors);\n        // --- 3. Camera Sync & BSP Traversal ---\n        camera.refresh_raylib(transform.position);\n        bsp_manager.update(transform.get_bsp_position());\n        // --- 4. Render ---\n        renderer.render(\n            camera.get_raylib_camera(),\n            transform.get_bsp_position(),\n            bsp_manager.get_segment_ids_to_render(),\n            &scene\n        );\n    }\n    CloseWindow();\n    return 0;\n}\nWhy This Order?\nInput first sets desired horizontal velocity, jump impulse, and updated camera yaw/pitch.\nPhysics second queries \nbsp_manager.get_nearby_sectors(...) (broad-phase) and runs \ncharacter_controller_update(...) (gravity, wall push-out, floor/ceiling snapping) to produce the final valid \ntransform.position.\nCamera & BSP sync third aligns Raylib\'s \nCamera3D to the post-collision position (eliminating jitter when sliding against walls) and traverses the BSP tree from the new 2D coordinates.\nRender last draws the 3D world, distance-sorted ECS billboard sprites, and 2D overlays (FPS counter, controls HUD, and optional BSP debug map).\nTip (Delta-Time Safety): During debugging (e.g., hitting a breakpoint or dragging the window), \nGetFrameTime() can spike and cause large physics steps. In production games, consider clamping \ndelta_time = std::min(GetFrameTime(), 0.05f);.','In this walkthrough, we will build a complete playable 3D scene in `Game/src/main.cpp` using the built-in test level (`Engine/include/test/level.h`) and assets in `Game/resources/`. You will see how every major engine subsystem plugs together in roughly 100 lines of C++.\r\n\r\n---\r\n\r\n### 1. Include Engine & Raylib Headers\r\n\r\nStart `Game/src/main.cpp` by pulling in the ECS, Raylib, core engine managers, components/systems, and the example level:\r\n\r\n```cpp\r\n#include <ecs/entity.h>\r\n\r\n#include <raylib.h>\r\n#include <resource_dir.h>\r\n\r\n#include <bsp/bsp_manager.h>\r\n#include <render/renderer_3d.h>\r\n#include <input/input_handler.h>\r\n\r\n#include <physics/components.h>\r\n#include <physics/systems.h>\r\n#include <bsp/components.h>\r\n\r\n#include <test/level.h>\r\n\r\nusing namespace engine;\r\n```\r\n\r\n* **`ecs/entity.h`** — Brings in `Scene` and the `Entity` wrapper.\r\n* **`raylib.h` & `resource_dir.h`** — Window lifecycle, frame timing, and asset directory resolution.\r\n* **`bsp_manager.h`, `renderer_3d.h`, `input_handler.h`** — The three high-level engine subsystems.\r\n* **`physics/components.h`, `physics/systems.h`, `bsp/components.h`** — Transform, velocity, character controller, sprite components, and the physics update system.\r\n* **`test/level.h`** — Provides `test_level_sectors`, `test_level_sprites`, and `test_level_textures`.\r\n\r\n---\r\n\r\n### 2. Initialize the Window & OpenGL Context\r\n\r\nInside `int main()`, configure and create the Raylib window **before** instantiating GPU resources or loading textures:\r\n\r\n```cpp\r\nint main()\r\n{\r\n    // Window and context initialization\r\n    SetConfigFlags(FLAG_WINDOW_HIGHDPI);\r\n    InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\r\n    SetTargetFPS(60);\r\n    DisableCursor();\r\n\r\n    glm::float32_t delta_time = 0.0f;\r\n```\r\n\r\n* `FLAG_WINDOW_HIGHDPI` ensures crisp rendering on Retina / HiDPI displays.\r\n* `WINDOW_RESOLUTION` defaults to `1024 x 600` (defined in `bsp/utils.h`).\r\n* `DisableCursor()` locks and hides the mouse cursor for first-person lookaround (toggleable in-game with **`TAB`**).\r\n\r\n---\r\n\r\n### 3. Instantiate Core Systems & Create the Player Entity\r\n\r\nNext, create the `Scene` and engine subsystems, then assemble the player by attaching ECS components:\r\n\r\n```cpp\r\n    // Core systems initialization\r\n    Scene scene(test_level_sectors, test_level_sprites, test_level_textures);\r\n    BspManager bsp_manager;\r\n    Renderer3D renderer;\r\n    InputHandler input_handler;\r\n\r\n    // Setup player entity and camera\r\n    Entity player = scene.create_main_camera(\r\n        glm::vec3(6.0f, CAM_HEIGHT + 2.0f, 5.0f),\r\n        0.0f,   // pitch\r\n        0.0f,   // yaw\r\n        60.0f   // vertical FOV (degrees)\r\n    );\r\n\r\n    // Setup player physics components\r\n    player.add_component<TransformComponent>(glm::vec3(6.0f, CAM_HEIGHT + 2.0f, 5.0f));\r\n    player.add_component<VelocityComponent>();\r\n\r\n    // Setup player character controller component\r\n    auto &controller = player.add_component<CharacterControllerComponent>();\r\n    controller.radius = 0.5f;\r\n    controller.height = CAM_HEIGHT;\r\n    controller.speed = 5.0f;\r\n    controller.sensitivity = 9.0f;\r\n```\r\n\r\nNotice the ECS design in action:\r\n\r\n* `scene.create_main_camera(...)` creates an entity with a `CameraComponent` and registers it as the scene\'s active camera.\r\n* Position is **not** stored inside `CameraComponent`—it lives in `TransformComponent`, shared cleanly by physics, BSP queries, and camera synchronization.\r\n* Adding `VelocityComponent` and `CharacterControllerComponent` opts the player into `InputHandler` and `character_controller_update`.\r\n\r\n---\r\n\r\n### 4. Load Textures, Spawn Sprites & Build the BSP Level\r\n\r\nNow locate `Game/resources`, upload textures to VRAM, spawn sprite entities into the ECS, build the BSP tree, and bake the 3D batched geometry:\r\n\r\n```cpp\r\n    // Resource loading\r\n    SearchAndSetResourceDir(\"Game/resources\");\r\n\r\n    for (const auto &[id, path] : scene.get_textures())\r\n    {\r\n        renderer.load_texture(id, path);\r\n    }\r\n\r\n    // Spawn level sprites as ECS entities\r\n    for (const auto &sprite : scene.get_sprites())\r\n    {\r\n        Entity sprite_entity = scene.create_entity();\r\n        sprite_entity.add_component<TransformComponent>(\r\n            sprite.position,\r\n            glm::vec3(0.0f),\r\n            glm::vec3(1.0f)\r\n        );\r\n        sprite_entity.add_component<SpriteComponent>(sprite.texture_id, sprite.tint);\r\n    }\r\n\r\n    // Initialize BSP level data and bake 3D GPU meshes\r\n    bsp_manager.load_level(scene.get_sectors());\r\n    renderer.load_segments(\r\n        bsp_manager.get_segments(),\r\n        bsp_manager.get_segments(),\r\n        scene.get_sectors(),\r\n        WINDOW_RESOLUTION\r\n    );\r\n```\r\n\r\n> **Order matters:** Always call `renderer.load_texture(...)` **before** `renderer.load_segments(...)`. When `ViewRenderer` batches walls, floors, and ceilings into Raylib `Model`s, it binds each mesh\'s diffuse texture immediately from `TextureManager` (generating a cached procedural checkerboard for any missing or `-1` texture ID).\r\n\r\n---\r\n\r\n### 5. Write the Main Game Loop\r\n\r\nEach frame runs four clearly separated phases—**Input → Physics → Camera & BSP Sync → Render**:\r\n\r\n```cpp\r\n    // Main game loop\r\n    while (!WindowShouldClose())\r\n    {\r\n        delta_time = GetFrameTime();\r\n\r\n        // --- 1. Input ---\r\n        input_handler.update(player, delta_time);\r\n\r\n        if (IsKeyPressed(KEY_M))\r\n        {\r\n            renderer.get_map_renderer().toggle();\r\n        }\r\n\r\n        // --- 2. Physics ---\r\n        CameraComponent &camera = player.get_component<CameraComponent>();\r\n        auto &transform = player.get_component<TransformComponent>();\r\n\r\n        std::vector<Sector> nearby_sectors = bsp_manager.get_nearby_sectors(\r\n            glm::vec2(transform.position.x, transform.position.z),\r\n            player.get_component<CharacterControllerComponent>().radius\r\n        );\r\n\r\n        character_controller_update(&scene, delta_time, nearby_sectors);\r\n\r\n        // --- 3. Camera Sync & BSP Traversal ---\r\n        camera.refresh_raylib(transform.position);\r\n        bsp_manager.update(transform.get_bsp_position());\r\n\r\n        // --- 4. Render ---\r\n        renderer.render(\r\n            camera.get_raylib_camera(),\r\n            transform.get_bsp_position(),\r\n            bsp_manager.get_segment_ids_to_render(),\r\n            &scene\r\n        );\r\n    }\r\n\r\n    CloseWindow();\r\n    return 0;\r\n}\r\n```\r\n\r\n#### Why This Order?\r\n\r\n1. **Input first** sets desired horizontal velocity, jump impulse, and updated camera yaw/pitch.\r\n2. **Physics second** queries `bsp_manager.get_nearby_sectors(...)` (broad-phase) and runs `character_controller_update(...)` (gravity, wall push-out, floor/ceiling snapping) to produce the final valid `transform.position`.\r\n3. **Camera & BSP sync third** aligns Raylib\'s `Camera3D` to the post-collision position (eliminating jitter when sliding against walls) and traverses the BSP tree from the new 2D coordinates.\r\n4. **Render last** draws the 3D world, distance-sorted ECS billboard sprites, and 2D overlays (FPS counter, controls HUD, and optional BSP debug map).\r\n\r\n> **Tip (Delta-Time Safety):** During debugging (e.g., hitting a breakpoint or dragging the window), `GetFrameTime()` can spike and cause large physics steps. In production games, consider clamping `delta_time = std::min(GetFrameTime(), 0.05f);`.'),
(22,0,0,1,'markdown','<p id=\"bkmrk-once-you-build-and-l\">Once you build and launch <code>bin/Debug/Game</code>, you spawn inside the built-in test level (<code>Engine/include/test/level.h</code>), which showcases:</p>\n<ul id=\"bkmrk-sector-0%3A-large-main\">\n<li><strong>Sector 0:</strong> Large main hall (<code>floor = 0.0</code>, <code>ceiling = 6.0</code>)</li>\n<li><strong>Sector 1:</strong> Textured claustrophobic diamond room (<code>floor = 0.0</code>, <code>ceiling = 2.0</code>)</li>\n<li><strong>Sector 2:</strong> Mid-air balcony (<code>floor = 2.0</code>, <code>ceiling = 4.0</code>)</li>\n<li><strong>Sector 3:</strong> Sunken trench (<code>floor = -3.0</code>, <code>ceiling = 0.0</code>)</li>\n<li><strong>Sector 4:</strong> High floating triangle platform (<code>floor = 4.0</code>, <code>ceiling = 6.0</code>) with a billboard sprite on top</li>\n<li><strong>Sector 5:</strong> Distant detached triangle sector (<code>floor = 0.0</code>, <code>ceiling = 6.0</code>)</li>\n</ul>\n<h3 id=\"bkmrk-built-in-controls\">Built-In Controls</h3>\n<table id=\"bkmrk-key-%2F-input-action-n\">\n<thead>\n<tr>\n<th align=\"left\">Key / Input</th>\n<th align=\"left\">Action</th>\n<th align=\"left\">Notes</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td align=\"left\"><strong><code>W</code> / <code>A</code> / <code>S</code> / <code>D</code></strong></td>\n<td align=\"left\">Move forward, left, backward, right</td>\n<td align=\"left\">Relative to camera\'s flattened XZ forward vector</td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>Mouse</code></strong></td>\n<td align=\"left\">Look around (yaw &amp; pitch)</td>\n<td align=\"left\">Pitch is clamped to <code>[-89.9°, 89.9°]</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>Arrow Keys</code></strong></td>\n<td align=\"left\">Fallback look around</td>\n<td align=\"left\">Rotates yaw/pitch at <code>100°/s</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>Space</code></strong></td>\n<td align=\"left\">Jump <em>(Normal mode)</em> / Fly Up <em>(Noclip)</em></td>\n<td align=\"left\">Requires <code>is_grounded == true</code> in normal mode</td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>Left Shift</code></strong></td>\n<td align=\"left\">Fly Down <em>(Noclip mode only)</em></td>\n<td align=\"left\">Moves straight down along <code>-Y</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>C</code></strong></td>\n<td align=\"left\">Toggle <strong>Creative / Noclip</strong> mode</td>\n<td align=\"left\">Disables gravity and wall/sector collisions</td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>M</code></strong></td>\n<td align=\"left\">Toggle <strong>2D BSP Debug Map</strong></td>\n<td align=\"left\">Dims 3D scene and animates BSP traversal in real time</td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>F</code></strong></td>\n<td align=\"left\">Toggle <strong>Free View</strong> flag</td>\n<td align=\"left\">Toggles <code>CameraComponent::free_view</code> state</td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>TAB</code></strong></td>\n<td align=\"left\">Toggle Mouse Cursor Lock</td>\n<td align=\"left\">Switches between <code>DisableCursor()</code> and <code>EnableCursor()</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>F11</code></strong></td>\n<td align=\"left\">Toggle Fullscreen</td>\n<td align=\"left\">Calls Raylib <code>ToggleFullscreen()</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>ESC</code></strong></td>\n<td align=\"left\">Close Application</td>\n<td align=\"left\">Default Raylib exit key (<code>WindowShouldClose()</code>)</td>\n</tr>\n</tbody>\n</table>\n<h3 id=\"bkmrk-inspecting-the-bsp-t\">Inspecting the BSP Tree Live</h3>\n<p id=\"bkmrk-press-m-while-standi\">Press <strong><code>M</code></strong> while standing still, then take a step:</p>\n<ul id=\"bkmrk-dark-brown-lines-%26-g\">\n<li><strong>Dark brown lines &amp; gray dots:</strong> Original level wall segments and endpoints.</li>\n<li><strong>Blue arrows:</strong> Outward wall normals (useful for verifying segment orientation).</li>\n<li><strong>Green circle &amp; dark-green arrow:</strong> Your 2D position and facing vector.</li>\n<li><strong>Red lines (animated):</strong> Segments returned by <code>TreeTraverser::traverse</code> in front-to-back visibility order, drawn one every <code>0.1s</code> whenever you move so you can watch the BSP traversal order unfold live.</li>\n</ul>\n<hr id=\"bkmrk-\">\n<p id=\"bkmrk-next-book%3A-continue-\"><strong>Next Book:</strong> Continue to <strong><code>Engine Fundamentals → Engine Core Systems</code></strong> to dive into the internals of the EnTT ECS, BSP tree builder &amp; traverser, 3D rendering pipeline, and physics engine.</p>\n','Once you build and launch \nbin/Debug/Game, you spawn inside the built-in test level (\nEngine/include/test/level.h), which showcases:\nSector 0: Large main hall (\nfloor = 0.0, \nceiling = 6.0)\nSector 1: Textured claustrophobic diamond room (\nfloor = 0.0, \nceiling = 2.0)\nSector 2: Mid-air balcony (\nfloor = 2.0, \nceiling = 4.0)\nSector 3: Sunken trench (\nfloor = -3.0, \nceiling = 0.0)\nSector 4: High floating triangle platform (\nfloor = 4.0, \nceiling = 6.0) with a billboard sprite on top\nSector 5: Distant detached triangle sector (\nfloor = 0.0, \nceiling = 6.0)\nBuilt-In Controls\nKey / Input\nAction\nNotes\nW / \nA / \nS / \nD\nMove forward, left, backward, right\nRelative to camera\'s flattened XZ forward vector\nMouse\nLook around (yaw & pitch)\nPitch is clamped to \n[-89.9°, 89.9°]\nArrow Keys\nFallback look around\nRotates yaw/pitch at \n100°/s\nSpace\nJump (Normal mode) / Fly Up (Noclip)\nRequires \nis_grounded == true in normal mode\nLeft Shift\nFly Down (Noclip mode only)\nMoves straight down along \n-Y\nC\nToggle Creative / Noclip mode\nDisables gravity and wall/sector collisions\nM\nToggle 2D BSP Debug Map\nDims 3D scene and animates BSP traversal in real time\nF\nToggle Free View flag\nToggles \nCameraComponent::free_view state\nTAB\nToggle Mouse Cursor Lock\nSwitches between \nDisableCursor() and \nEnableCursor()\nF11\nToggle Fullscreen\nCalls Raylib \nToggleFullscreen()\nESC\nClose Application\nDefault Raylib exit key (\nWindowShouldClose())\nInspecting the BSP Tree Live\nPress \nM while standing still, then take a step:\nDark brown lines & gray dots: Original level wall segments and endpoints.\nBlue arrows: Outward wall normals (useful for verifying segment orientation).\nGreen circle & dark-green arrow: Your 2D position and facing vector.\nRed lines (animated): Segments returned by \nTreeTraverser::traverse in front-to-back visibility order, drawn one every \n0.1s whenever you move so you can watch the BSP traversal order unfold live.\nNext Book: Continue to \nEngine Fundamentals → Engine Core Systems to dive into the internals of the EnTT ECS, BSP tree builder & traverser, 3D rendering pipeline, and physics engine.','Once you build and launch `bin/Debug/Game`, you spawn inside the built-in test level (`Engine/include/test/level.h`), which showcases:\r\n\r\n* **Sector 0:** Large main hall (`floor = 0.0`, `ceiling = 6.0`)\r\n* **Sector 1:** Textured claustrophobic diamond room (`floor = 0.0`, `ceiling = 2.0`)\r\n* **Sector 2:** Mid-air balcony (`floor = 2.0`, `ceiling = 4.0`)\r\n* **Sector 3:** Sunken trench (`floor = -3.0`, `ceiling = 0.0`)\r\n* **Sector 4:** High floating triangle platform (`floor = 4.0`, `ceiling = 6.0`) with a billboard sprite on top\r\n* **Sector 5:** Distant detached triangle sector (`floor = 0.0`, `ceiling = 6.0`)\r\n\r\n### Built-In Controls\r\n\r\n| Key / Input | Action | Notes |\r\n| :--- | :--- | :--- |\r\n| **`W` / `A` / `S` / `D`** | Move forward, left, backward, right | Relative to camera\'s flattened XZ forward vector |\r\n| **`Mouse`** | Look around (yaw & pitch) | Pitch is clamped to `[-89.9°, 89.9°]` |\r\n| **`Arrow Keys`** | Fallback look around | Rotates yaw/pitch at `100°/s` |\r\n| **`Space`** | Jump *(Normal mode)* / Fly Up *(Noclip)* | Requires `is_grounded == true` in normal mode |\r\n| **`Left Shift`** | Fly Down *(Noclip mode only)* | Moves straight down along `-Y` |\r\n| **`C`** | Toggle **Creative / Noclip** mode | Disables gravity and wall/sector collisions |\r\n| **`M`** | Toggle **2D BSP Debug Map** | Dims 3D scene and animates BSP traversal in real time |\r\n| **`F`** | Toggle **Free View** flag | Toggles `CameraComponent::free_view` state |\r\n| **`TAB`** | Toggle Mouse Cursor Lock | Switches between `DisableCursor()` and `EnableCursor()` |\r\n| **`F11`** | Toggle Fullscreen | Calls Raylib `ToggleFullscreen()` |\r\n| **`ESC`** | Close Application | Default Raylib exit key (`WindowShouldClose()`) |\r\n\r\n### Inspecting the BSP Tree Live\r\n\r\nPress **`M`** while standing still, then take a step:\r\n\r\n* **Dark brown lines & gray dots:** Original level wall segments and endpoints.\r\n* **Blue arrows:** Outward wall normals (useful for verifying segment orientation).\r\n* **Green circle & dark-green arrow:** Your 2D position and facing vector.\r\n* **Red lines (animated):** Segments returned by `TreeTraverser::traverse` in front-to-back visibility order, drawn one every `0.1s` whenever you move so you can watch the BSP traversal order unfold live.\r\n\r\n---\r\n\r\n**Next Book:** Continue to **`Engine Fundamentals → Engine Core Systems`** to dive into the internals of the EnTT ECS, BSP tree builder & traverser, 3D rendering pipeline, and physics engine.');
/*!40000 ALTER TABLE `entity_page_data` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `entity_permissions`
--

DROP TABLE IF EXISTS `entity_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `entity_permissions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `entity_id` bigint(20) unsigned NOT NULL,
  `entity_type` varchar(25) NOT NULL,
  `role_id` int(10) unsigned NOT NULL,
  `view` tinyint(1) NOT NULL DEFAULT 0,
  `create` tinyint(1) NOT NULL DEFAULT 0,
  `update` tinyint(1) NOT NULL DEFAULT 0,
  `delete` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `new_entity_permissions_entity_id_entity_type_index` (`entity_id`,`entity_type`),
  KEY `new_entity_permissions_role_id_index` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entity_permissions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `entity_permissions` WRITE;
/*!40000 ALTER TABLE `entity_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `entity_permissions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `favourites`
--

DROP TABLE IF EXISTS `favourites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `favourites` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `favouritable_id` bigint(20) unsigned NOT NULL,
  `favouritable_type` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `favouritable_index` (`favouritable_id`,`favouritable_type`),
  KEY `favourites_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favourites`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `favourites` WRITE;
/*!40000 ALTER TABLE `favourites` DISABLE KEYS */;
/*!40000 ALTER TABLE `favourites` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `images`
--

DROP TABLE IF EXISTS `images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `images` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `url` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `updated_by` int(10) unsigned DEFAULT NULL,
  `path` varchar(400) NOT NULL,
  `type` varchar(191) NOT NULL,
  `uploaded_to` bigint(20) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `images_type_index` (`type`),
  KEY `images_uploaded_to_index` (`uploaded_to`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `images`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `images` WRITE;
/*!40000 ALTER TABLE `images` DISABLE KEYS */;
INSERT INTO `images` VALUES
(1,'image.png','http://localhost:6875/uploads/images/gallery/2026-05/352image.png','2026-05-04 14:12:52','2026-05-04 14:12:52',1,1,'/uploads/images/gallery/2026-05/352image.png','gallery',6),
(2,'image.png','http://localhost:6875/uploads/images/gallery/2026-05/rFaimage.png','2026-05-04 14:20:18','2026-05-04 14:20:18',1,1,'/uploads/images/gallery/2026-05/rFaimage.png','gallery',6),
(3,'image.png','http://localhost:6875/uploads/images/gallery/2026-05/JL6image.png','2026-05-04 14:20:41','2026-05-04 14:20:41',1,1,'/uploads/images/gallery/2026-05/JL6image.png','gallery',6),
(4,'image-1778160938534.png','http://localhost:6875/uploads/images/gallery/2026-05/image-1778160938534.png','2026-05-07 13:35:38','2026-05-07 13:35:38',1,1,'/uploads/images/gallery/2026-05/image-1778160938534.png','gallery',10),
(5,'image-1778160963486.png','http://localhost:6875/uploads/images/gallery/2026-05/image-1778160963486.png','2026-05-07 13:36:03','2026-05-07 13:36:03',1,1,'/uploads/images/gallery/2026-05/image-1778160963486.png','gallery',10),
(6,'image-1778160972037.png','http://localhost:6875/uploads/images/gallery/2026-05/image-1778160972037.png','2026-05-07 13:36:12','2026-05-07 13:36:12',1,1,'/uploads/images/gallery/2026-05/image-1778160972037.png','gallery',10),
(7,'image-1778161057317.png','http://localhost:6875/uploads/images/gallery/2026-05/image-1778161057317.png','2026-05-07 13:37:37','2026-05-07 13:37:37',1,1,'/uploads/images/gallery/2026-05/image-1778161057317.png','gallery',10),
(8,'image-1778161088033.png','http://localhost:6875/uploads/images/gallery/2026-05/image-1778161088033.png','2026-05-07 13:38:08','2026-05-07 13:38:08',1,1,'/uploads/images/gallery/2026-05/image-1778161088033.png','gallery',10);
/*!40000 ALTER TABLE `images` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `imports`
--

DROP TABLE IF EXISTS `imports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `imports` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `path` varchar(191) NOT NULL,
  `size` int(11) NOT NULL,
  `type` varchar(191) NOT NULL,
  `metadata` longtext NOT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `imports_created_by_index` (`created_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `imports`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `imports` WRITE;
/*!40000 ALTER TABLE `imports` DISABLE KEYS */;
/*!40000 ALTER TABLE `imports` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `joint_permissions`
--

DROP TABLE IF EXISTS `joint_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `joint_permissions` (
  `role_id` int(11) NOT NULL,
  `entity_type` varchar(191) NOT NULL,
  `entity_id` bigint(20) unsigned NOT NULL,
  `status` tinyint(3) unsigned NOT NULL,
  `owner_id` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`role_id`,`entity_type`,`entity_id`),
  KEY `joint_permissions_entity_id_entity_type_index` (`entity_id`,`entity_type`),
  KEY `joint_permissions_role_id_index` (`role_id`),
  KEY `joint_permissions_status_index` (`status`),
  KEY `joint_permissions_owner_id_index` (`owner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `joint_permissions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `joint_permissions` WRITE;
/*!40000 ALTER TABLE `joint_permissions` DISABLE KEYS */;
INSERT INTO `joint_permissions` VALUES
(1,'book',2,3,1),
(1,'book',11,3,1),
(1,'bookshelf',3,3,1),
(1,'chapter',4,3,1),
(1,'chapter',8,3,1),
(1,'chapter',13,3,1),
(1,'chapter',19,3,1),
(1,'page',5,3,1),
(1,'page',6,3,1),
(1,'page',7,3,1),
(1,'page',9,3,1),
(1,'page',10,3,1),
(1,'page',12,3,1),
(1,'page',14,3,1),
(1,'page',15,3,1),
(1,'page',16,3,1),
(1,'page',17,3,1),
(1,'page',18,3,1),
(1,'page',20,3,1),
(1,'page',21,3,1),
(1,'page',22,3,1),
(2,'book',2,1,1),
(2,'book',11,1,1),
(2,'bookshelf',3,1,1),
(2,'chapter',4,1,1),
(2,'chapter',8,1,1),
(2,'chapter',13,1,1),
(2,'chapter',19,1,1),
(2,'page',5,1,1),
(2,'page',6,1,1),
(2,'page',7,1,1),
(2,'page',9,1,1),
(2,'page',10,1,1),
(2,'page',12,1,1),
(2,'page',14,1,1),
(2,'page',15,1,1),
(2,'page',16,1,1),
(2,'page',17,1,1),
(2,'page',18,1,1),
(2,'page',20,1,1),
(2,'page',21,1,1),
(2,'page',22,1,1),
(3,'book',2,1,1),
(3,'book',11,1,1),
(3,'bookshelf',3,1,1),
(3,'chapter',4,1,1),
(3,'chapter',8,1,1),
(3,'chapter',13,1,1),
(3,'chapter',19,1,1),
(3,'page',5,1,1),
(3,'page',6,1,1),
(3,'page',7,1,1),
(3,'page',9,1,1),
(3,'page',10,1,1),
(3,'page',12,1,1),
(3,'page',14,1,1),
(3,'page',15,1,1),
(3,'page',16,1,1),
(3,'page',17,1,1),
(3,'page',18,1,1),
(3,'page',20,1,1),
(3,'page',21,1,1),
(3,'page',22,1,1),
(4,'book',2,1,1),
(4,'book',11,1,1),
(4,'bookshelf',3,1,1),
(4,'chapter',4,1,1),
(4,'chapter',8,1,1),
(4,'chapter',13,1,1),
(4,'chapter',19,1,1),
(4,'page',5,1,1),
(4,'page',6,1,1),
(4,'page',7,1,1),
(4,'page',9,1,1),
(4,'page',10,1,1),
(4,'page',12,1,1),
(4,'page',14,1,1),
(4,'page',15,1,1),
(4,'page',16,1,1),
(4,'page',17,1,1),
(4,'page',18,1,1),
(4,'page',20,1,1),
(4,'page',21,1,1),
(4,'page',22,1,1);
/*!40000 ALTER TABLE `joint_permissions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `mention_history`
--

DROP TABLE IF EXISTS `mention_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `mention_history` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `mentionable_type` varchar(50) NOT NULL,
  `mentionable_id` bigint(20) unsigned NOT NULL,
  `from_user_id` int(10) unsigned NOT NULL,
  `to_user_id` int(10) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mention_history_mentionable_type_index` (`mentionable_type`),
  KEY `mention_history_mentionable_id_index` (`mentionable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mention_history`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `mention_history` WRITE;
/*!40000 ALTER TABLE `mention_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `mention_history` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `mfa_values`
--

DROP TABLE IF EXISTS `mfa_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `mfa_values` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `method` varchar(20) NOT NULL,
  `value` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mfa_values_user_id_index` (`user_id`),
  KEY `mfa_values_method_index` (`method`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mfa_values`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `mfa_values` WRITE;
/*!40000 ALTER TABLE `mfa_values` DISABLE KEYS */;
/*!40000 ALTER TABLE `mfa_values` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES
(1,'2014_10_12_000000_create_users_table',1),
(2,'2014_10_12_100000_create_password_resets_table',1),
(3,'2015_07_12_114933_create_books_table',1),
(4,'2015_07_12_190027_create_pages_table',1),
(5,'2015_07_13_172121_create_images_table',1),
(6,'2015_07_27_172342_create_chapters_table',1),
(7,'2015_08_08_200447_add_users_to_entities',1),
(8,'2015_08_09_093534_create_page_revisions_table',1),
(9,'2015_08_16_142133_create_activities_table',1),
(10,'2015_08_29_105422_add_roles_and_permissions',1),
(11,'2015_08_30_125859_create_settings_table',1),
(12,'2015_08_31_175240_add_search_indexes',1),
(13,'2015_09_04_165821_create_social_accounts_table',1),
(14,'2015_09_05_164707_add_email_confirmation_table',1),
(15,'2015_11_21_145609_create_views_table',1),
(16,'2015_11_26_221857_add_entity_indexes',1),
(17,'2015_12_05_145049_fulltext_weighting',1),
(18,'2015_12_07_195238_add_image_upload_types',1),
(19,'2015_12_09_195748_add_user_avatars',1),
(20,'2016_01_11_210908_add_external_auth_to_users',1),
(21,'2016_02_25_184030_add_slug_to_revisions',1),
(22,'2016_02_27_120329_update_permissions_and_roles',1),
(23,'2016_02_28_084200_add_entity_access_controls',1),
(24,'2016_03_09_203143_add_page_revision_types',1),
(25,'2016_03_13_082138_add_page_drafts',1),
(26,'2016_03_25_123157_add_markdown_support',1),
(27,'2016_04_09_100730_add_view_permissions_to_roles',1),
(28,'2016_04_20_192649_create_joint_permissions_table',1),
(29,'2016_05_06_185215_create_tags_table',1),
(30,'2016_07_07_181521_add_summary_to_page_revisions',1),
(31,'2016_09_29_101449_remove_hidden_roles',1),
(32,'2016_10_09_142037_create_attachments_table',1),
(33,'2017_01_21_163556_create_cache_table',1),
(34,'2017_01_21_163602_create_sessions_table',1),
(35,'2017_03_19_091553_create_search_index_table',1),
(36,'2017_04_20_185112_add_revision_counts',1),
(37,'2017_07_02_152834_update_db_encoding_to_ut8mb4',1),
(38,'2017_08_01_130541_create_comments_table',1),
(39,'2017_08_29_102650_add_cover_image_display',1),
(40,'2018_07_15_173514_add_role_external_auth_id',1),
(41,'2018_08_04_115700_create_bookshelves_table',1),
(42,'2019_07_07_112515_add_template_support',1),
(43,'2019_08_17_140214_add_user_invites_table',1),
(44,'2019_12_29_120917_add_api_auth',1),
(45,'2020_08_04_111754_drop_joint_permissions_id',1),
(46,'2020_08_04_131052_remove_role_name_field',1),
(47,'2020_09_19_094251_add_activity_indexes',1),
(48,'2020_09_27_210059_add_entity_soft_deletes',1),
(49,'2020_09_27_210528_create_deletions_table',1),
(50,'2020_11_07_232321_simplify_activities_table',1),
(51,'2020_12_30_173528_add_owned_by_field_to_entities',1),
(52,'2021_01_30_225441_add_settings_type_column',1),
(53,'2021_03_08_215138_add_user_slug',1),
(54,'2021_05_15_173110_create_favourites_table',1),
(55,'2021_06_30_173111_create_mfa_values_table',1),
(56,'2021_07_03_085038_add_mfa_enforced_to_roles_table',1),
(57,'2021_08_28_161743_add_export_role_permission',1),
(58,'2021_09_26_044614_add_activities_ip_column',1),
(59,'2021_11_26_070438_add_index_for_user_ip',1),
(60,'2021_12_07_111343_create_webhooks_table',1),
(61,'2021_12_13_152024_create_jobs_table',1),
(62,'2021_12_13_152120_create_failed_jobs_table',1),
(63,'2022_01_03_154041_add_webhooks_timeout_error_columns',1),
(64,'2022_04_17_101741_add_editor_change_field_and_permission',1),
(65,'2022_04_25_140741_update_polymorphic_types',1),
(66,'2022_07_16_170051_drop_joint_permission_type',1),
(67,'2022_08_17_092941_create_references_table',1),
(68,'2022_09_02_082910_fix_shelf_cover_image_types',1),
(69,'2022_10_07_091406_flatten_entity_permissions_table',1),
(70,'2022_10_08_104202_drop_entity_restricted_field',1),
(71,'2023_01_24_104625_refactor_joint_permissions_storage',1),
(72,'2023_01_28_141230_copy_color_settings_for_dark_mode',1),
(73,'2023_02_20_093655_increase_attachments_path_length',1),
(74,'2023_02_23_200227_add_updated_at_index_to_pages',1),
(75,'2023_06_10_071823_remove_guest_user_secondary_roles',1),
(76,'2023_06_25_181952_remove_bookshelf_create_entity_permissions',1),
(77,'2023_07_25_124945_add_receive_notifications_role_permissions',1),
(78,'2023_07_31_104430_create_watches_table',1),
(79,'2023_08_21_174248_increase_cache_size',1),
(80,'2023_12_02_104541_add_default_template_to_books',1),
(81,'2023_12_17_140913_add_description_html_to_entities',1),
(82,'2024_01_01_104542_add_default_template_to_chapters',1),
(83,'2024_02_04_141358_add_views_updated_index',1),
(84,'2024_05_04_154409_rename_activity_relation_columns',1),
(85,'2024_09_29_140340_ensure_editor_value_set',1),
(86,'2024_10_29_114420_add_import_role_permission',1),
(87,'2024_11_02_160700_create_imports_table',1),
(88,'2024_11_27_171039_add_instance_id_setting',1),
(89,'2025_01_29_180933_create_sort_rules_table',1),
(90,'2025_02_05_150842_add_sort_rule_id_to_books',1),
(91,'2025_04_18_215145_add_content_refs_and_archived_to_comments',1),
(92,'2025_09_02_111542_remove_unused_columns',1),
(93,'2025_09_15_132850_create_entities_table',1),
(94,'2025_09_15_134701_migrate_entity_data',1),
(95,'2025_09_15_134751_update_entity_relation_columns',1),
(96,'2025_09_15_134813_drop_old_entity_tables',1),
(97,'2025_10_18_163331_clean_user_id_references',1),
(98,'2025_10_22_134507_update_comments_relation_field_names',1),
(99,'2025_11_23_161812_create_slug_history_table',1),
(100,'2025_12_15_140219_create_mention_history_table',1),
(101,'2025_12_19_103417_add_views_viewable_type_index',1),
(102,'2026_04_19_141616_add_revision_view_all_permission',2),
(103,'2026_07_27_201402_update_users_external_auth_id_collation',2);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `page_revisions`
--

DROP TABLE IF EXISTS `page_revisions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `page_revisions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `page_id` bigint(20) unsigned NOT NULL,
  `name` varchar(191) NOT NULL,
  `html` longtext NOT NULL,
  `text` longtext NOT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `slug` varchar(191) NOT NULL,
  `book_slug` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL DEFAULT 'version',
  `markdown` longtext NOT NULL DEFAULT '',
  `summary` varchar(191) DEFAULT NULL,
  `revision_number` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `page_revisions_page_id_index` (`page_id`),
  KEY `page_revisions_slug_index` (`slug`),
  KEY `page_revisions_book_slug_index` (`book_slug`),
  KEY `page_revisions_type_index` (`type`),
  KEY `page_revisions_revision_number_index` (`revision_number`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `page_revisions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `page_revisions` WRITE;
/*!40000 ALTER TABLE `page_revisions` DISABLE KEYS */;
INSERT INTO `page_revisions` VALUES
(1,5,'Technologies','','',1,'2026-05-04 13:58:31','2026-05-04 13:58:31','technologies','getting-started','version','','Initial publish',1),
(2,5,'Technologies','<p id=\"bkmrk-the%C2%A0\">The&nbsp;</p>','The ',1,'2026-05-04 14:01:01','2026-05-04 14:01:01','technologies','getting-started','version','','',2),
(4,5,'Overview','<p id=\"bkmrk-the%C2%A0\">The project is a Low Level, Binary Space Partitioning (BSP) based game engine.</p>\r\n<p id=\"bkmrk-%C2%A0\">&nbsp;</p>\r\n<p id=\"bkmrk-there-are-multiple-t\">There are multiple technologies included to implement this technology:</p>\r\n<ul id=\"bkmrk-c%2B%2B---main-programmi\">\r\n<li><strong>C++</strong> - Main programming language for the engine</li>\r\n<li><strong>RayLib</strong> - An open-source, cross-platform, graphics library for creating games/game engines</li>\r\n<li><strong>GLM</strong> - An OpenGL Mathematics library<br></li>\r\n<li><strong>EarCut</strong> - A single-header library that implements Ear Clipping for BSP floor &amp; ceiling calculations<br></li>\r\n</ul>\r\n<p id=\"bkmrk-%C2%A0-1\">&nbsp;</p>','The project is a Low Level, Binary Space Partitioning (BSP) based game engine.\n \nThere are multiple technologies included to implement this technology:\n\nC++ - Main programming language for the engine\nRayLib - An open-source, cross-platform, graphics library for creating games/game engines\nGLM - An OpenGL Mathematics library\nEarCut - A single-header library that implements Ear Clipping for BSP floor & ceiling calculations\n\n ',1,'2026-05-04 14:06:21','2026-05-04 14:06:21','overview','getting-started','version','','',3),
(6,5,'Overview','<p id=\"bkmrk-the%C2%A0\">The project is a Low Level, Binary Space Partitioning (BSP) based game engine.</p>\r\n<p id=\"bkmrk-there-are-multiple-t\">There are multiple technologies included to implement this technology (development and build wise):</p>\r\n<ul id=\"bkmrk-c%2B%2B---main-programmi\">\r\n<li><strong>C++</strong> - Main programming language for the engine</li>\r\n<li><strong>RayLib</strong> - An open-source, cross-platform, graphics library for creating games/game engines</li>\r\n<li><strong>GLM</strong> - An OpenGL Mathematics library<br></li>\r\n<li><strong>EarCut</strong> - A single-header library that implements Ear Clipping for BSP floor &amp; ceiling calculations<br></li>\r\n<li><strong>PreMake</strong> - A cross-platform, project management tool used for creating the project structure on every environment<br></li>\r\n</ul>\r\n<p id=\"bkmrk-the-engine-is-mainly\">The engine is mainly compiled into a library C++ file that can be used everywhere.</p>\r\n<p id=\"bkmrk-%C2%A0\">&nbsp;</p>','The project is a Low Level, Binary Space Partitioning (BSP) based game engine.\nThere are multiple technologies included to implement this technology (development and build wise):\n\nC++ - Main programming language for the engine\nRayLib - An open-source, cross-platform, graphics library for creating games/game engines\nGLM - An OpenGL Mathematics library\nEarCut - A single-header library that implements Ear Clipping for BSP floor & ceiling calculations\nPreMake - A cross-platform, project management tool used for creating the project structure on every environment\n\nThe engine is mainly compiled into a library C++ file that can be used everywhere.\n ',1,'2026-05-04 14:09:27','2026-05-04 14:09:27','overview','getting-started','version','','',4),
(7,6,'Directory Structure','<p id=\"bkmrk-you-can-find-the-sou\">You can find the source code on <a title=\"GitHub - BSP Game Engine\" href=\"https://github.com/Ovidy/BSP-Game-Engine\" target=\"_blank\" rel=\"noopener\">GitHub</a>, feel free. to look it up and play with it.</p>\r\n<p id=\"bkmrk-%C2%A0\">&nbsp;</p>\r\n<p id=\"bkmrk-%C2%A0-1\">&nbsp;</p>','You can find the source code on GitHub, feel free. to look it up and play with it.\n \n ',1,'2026-05-04 14:11:48','2026-05-04 14:11:48','directory-structure','getting-started','version','','Initial publish',1),
(9,6,'Directory Structure','<p id=\"bkmrk-you-can-find-the-sou\">You can find the source code on <a title=\"GitHub - BSP Game Engine\" href=\"https://github.com/Ovidy/BSP-Game-Engine\" target=\"_blank\" rel=\"noopener\">GitHub</a>, feel free. to look it up and play with it.</p>\r\n<p id=\"bkmrk-%C2%A0\"></p>\r\n<h4 id=\"bkmrk-%C2%A0-1\">Main Directory</h4>\r\n<p id=\"bkmrk-there-are-multiple-d\">There are multiple directories that manages the whole project:</p>\r\n<p id=\"bkmrk-\"><a href=\"http://localhost:6875/uploads/images/gallery/2026-05/352image.png\" target=\"_blank\" rel=\"noopener\"><img src=\"http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/352image.png\" alt=\"image.png\" width=\"233\" height=\"368\"></a></p>\r\n<ul id=\"bkmrk-docs---documentation\">\r\n<li><strong>Docs</strong> - Documentation website (the one you\'re reading in right now :) )</li>\r\n<li><strong>Engine</strong> - Game Engine\'s source code</li>\r\n<li><strong>Game&nbsp;</strong>- Game example</li>\r\n<li><strong>build</strong> - build tools for creating the project and using it (premake5 executables)</li>\r\n<li><strong>premake5.lua</strong> - PreMake project configuration</li>\r\n</ul>\r\n<p id=\"bkmrk-%C2%A0-2\">&nbsp;</p>\r\n<p id=\"bkmrk-%C2%A0-3\">&nbsp;</p>','You can find the source code on GitHub, feel free. to look it up and play with it.\n\nMain Directory\nThere are multiple directories that manages the whole project:\n\n\nDocs - Documentation website (the one you\'re reading in right now :) )\nEngine - Game Engine\'s source code\nGame - Game example\nbuild - build tools for creating the project and using it (premake5 executables)\npremake5.lua - PreMake project configuration\n\n \n ',1,'2026-05-04 14:15:09','2026-05-04 14:15:09','directory-structure','getting-started','version','','',2),
(11,6,'Directory Structure','<p id=\"bkmrk-you-can-find-the-sou\">You can find the source code on <a title=\"GitHub - BSP Game Engine\" href=\"https://github.com/Ovidy/BSP-Game-Engine\" target=\"_blank\" rel=\"noopener\">GitHub</a>, feel free. to look it up and play with it.</p>\r\n<p id=\"bkmrk-%C2%A0\"></p>\r\n<h4 id=\"bkmrk-%C2%A0-1\">Main Directory</h4>\r\n<p id=\"bkmrk-there-are-multiple-d\">There are multiple directories that manages the whole project:</p>\r\n<p id=\"bkmrk-\"><a href=\"http://localhost:6875/uploads/images/gallery/2026-05/352image.png\" target=\"_blank\" rel=\"noopener\"><img src=\"http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/352image.png\" alt=\"image.png\" width=\"233\" height=\"368\"></a></p>\r\n<ul id=\"bkmrk-docs---documentation\">\r\n<li><strong>Docs</strong> - Documentation website (the one you\'re reading in right now :) )</li>\r\n<li><strong>Engine</strong> - Game Engine\'s source code</li>\r\n<li><strong>Game&nbsp;</strong>- Game example</li>\r\n<li><strong>build</strong> - build tools for creating the project and using it (premake5 executables)</li>\r\n<li><strong>premake5.lua</strong> - PreMake project configuration</li>\r\n</ul>\r\n<p id=\"bkmrk-%C2%A0-2\"></p>\r\n<h4 id=\"bkmrk-%C2%A0-3\">Engine &amp; Game Example Directories</h4>\r\n<p id=\"bkmrk-the-engine-and-game-\">The engine and game example directories are managed in a similar way:</p>\r\n<p id=\"bkmrk--1\"><a href=\"http://localhost:6875/uploads/images/gallery/2026-05/rFaimage.png\" target=\"_blank\" rel=\"noopener\"><img src=\"http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/rFaimage.png\" alt=\"image.png\" width=\"138\" height=\"103\"></a></p>\r\n<p id=\"bkmrk--2\"><a href=\"http://localhost:6875/uploads/images/gallery/2026-05/JL6image.png\" target=\"_blank\" rel=\"noopener\"><img src=\"http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/JL6image.png\" alt=\"image.png\" width=\"141\" height=\"86\"></a></p>\r\n<ul id=\"bkmrk-include---c%2B%2B-header\">\r\n<li><strong>include</strong> - C++ header files (can be also added to the game and will be explained later on)</li>\r\n<li><strong>src</strong> - C++ source files</li>\r\n<li><strong>resources</strong> - Game resources (such as images, fonts, and sounds)</li>\r\n</ul>\r\n<p id=\"bkmrk-%C2%A0-4\">&nbsp;</p>','You can find the source code on GitHub, feel free. to look it up and play with it.\n\nMain Directory\nThere are multiple directories that manages the whole project:\n\n\nDocs - Documentation website (the one you\'re reading in right now :) )\nEngine - Game Engine\'s source code\nGame - Game example\nbuild - build tools for creating the project and using it (premake5 executables)\npremake5.lua - PreMake project configuration\n\n\nEngine & Game Example Directories\nThe engine and game example directories are managed in a similar way:\n\n\n\ninclude - C++ header files (can be also added to the game and will be explained later on)\nsrc - C++ source files\nresources - Game resources (such as images, fonts, and sounds)\n\n ',1,'2026-05-04 14:29:00','2026-05-04 14:29:00','directory-structure','getting-started','version','','',3),
(12,7,'Setup','<p id=\"bkmrk-now-we%27ll-go-through\">Now we\'ll go through the setup process.</p>\r\n<p id=\"bkmrk-most-of-the-setup-is\">Most of the setup is based on <a title=\"RayLib\'s Quickstart Project\" href=\"https://github.com/raylib-extras/raylib-quickstart\" target=\"_blank\" rel=\"noopener\">RayLib\'s Quickstart Project</a></p>\r\n<p id=\"bkmrk-%C2%A0\">&nbsp;</p>\r\n<h4 id=\"bkmrk-requirements\">Requirements</h4>\r\n<ul id=\"bkmrk-build-tools-%28such-as\">\r\n<li>Build Tools (Such as Make, MinGW, VS Builder, etc...)</li>\r\n<li>Premake5 (Included in&nbsp;<strong>build</strong> directory)</li>\r\n</ul>\r\n<p id=\"bkmrk-%C2%A0-1\">&nbsp;</p>\r\n<h4 id=\"bkmrk-build-environment\">Build Environment</h4>\r\n<p id=\"bkmrk-to-build-the-project\">To build the project you should use PreMake. To run PreMake for your environment, check out the build section<br>in <a title=\"RayLib\'s Build Quickstart Page\" href=\"https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files\" target=\"_blank\" rel=\"noopener\">RayLib\'s Quickstart Page</a>.</p>\r\n<p id=\"bkmrk-%C2%A0-2\">&nbsp;</p>\r\n<p id=\"bkmrk-%C2%A0-3\">&nbsp;</p>','Now we\'ll go through the setup process.\nMost of the setup is based on RayLib\'s Quickstart Project\n \nRequirements\n\nBuild Tools (Such as Make, MinGW, VS Builder, etc...)\nPremake5 (Included in build directory)\n\n \nBuild Environment\nTo build the project you should use PreMake. To run PreMake for your environment, check out the build sectionin RayLib\'s Quickstart Page.\n \n ',1,'2026-05-04 14:51:38','2026-05-04 14:51:38','setup','getting-started','version','','Initial publish',1),
(14,7,'Setup','<p id=\"bkmrk-now-we%27ll-go-through\">Now we\'ll go through the setup process.</p>\r\n<p id=\"bkmrk-most-of-the-setup-is\">Most of the setup is based on <a title=\"RayLib\'s Quickstart Project\" href=\"https://github.com/raylib-extras/raylib-quickstart\" target=\"_blank\" rel=\"noopener\">RayLib\'s Quickstart Project</a></p>\r\n<p id=\"bkmrk-%C2%A0\"></p>\r\n<h4 id=\"bkmrk-requirements\">Requirements</h4>\r\n<ul id=\"bkmrk-build-tools-%28such-as\">\r\n<li>Build Tools (Such as Make, MinGW, VS Builder, etc...)</li>\r\n<li>Premake5 (Included in&nbsp;<strong>build</strong> directory)</li>\r\n</ul>\r\n<p id=\"bkmrk-%C2%A0-1\"></p>\r\n<h4 id=\"bkmrk-add-project\">Add Project</h4>\r\n<p id=\"bkmrk-before-building-the-\">Before building the environment we should create a new project.</p>\r\n<p id=\"bkmrk-clone-the-repository\">Clone the repository to your local machine.</p>\r\n<p id=\"bkmrk-go-to%C2%A0premake5.lua-f\">Go to&nbsp;<strong>premake5.lua</strong> file in the repository and add the following lines:<br></p>\r\n<table style=\"border-collapse: collapse; width: 100%;\" border=\"1\" id=\"bkmrk-project-%28workspacena\"><colgroup><col style=\"width: 99.881%;\"></colgroup>\r\n<tbody>\r\n<tr>\r\n<td>\r\n<div>\r\n<div>project (workspaceName)</div>\r\n<div>kind \"ConsoleApp\"</div>\r\n<div>language \"C++\"</div>\r\n<div>targetdir \"bin/%{cfg.buildcfg}\"</div>\r\n<div>objdir \"obj/%{cfg.buildcfg}/Game\"</div>\r\n<br>\r\n<div>filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}</div>\r\n<div>kind \"WindowedApp\"</div>\r\n<div>buildoptions { \"-Wl,--subsystem,windows\" }</div>\r\n<br>\r\n<div>filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}</div>\r\n<div>kind \"WindowedApp\"</div>\r\n<div>entrypoint \"mainCRTStartup\"</div>\r\n<br>\r\n<div>filter \"action:vs*\"</div>\r\n<div>debugdir \"$(SolutionDir)\"</div>\r\n<div>filter {}</div>\r\n<div><br></div>\r\n<div>vpaths</div>\r\n<div>{</div>\r\n<div>[\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },</div>\r\n<div>[\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },</div>\r\n<div>[\"Game Resource Files/*\"] = { \"Game/resources/**\" }</div>\r\n<div>}</div>\r\n<br>\r\n<div>-- Grab source code ONLY from the Game folder</div>\r\n<div>files {</div>\r\n<div>\"Game/src/**.c\",</div>\r\n<div>\"Game/src/**.cpp\",</div>\r\n<div>\"Game/include/**.h\",</div>\r\n<div>\"Game/include/**.hpp\"</div>\r\n<div>}</div>\r\n<div><br></div>\r\n<div>filter {\"system:windows\", \"action:vs*\"}</div>\r\n<div>files {\"Game/resources/**\"}</div>\r\n<div>filter{}</div>\r\n<div><br></div>\r\n<div>-- The Game needs to see the Engine\'s headers!</div>\r\n<div>includedirs {</div>\r\n<div>\"Engine/include\",</div>\r\n<div>\"Game/include\",</div>\r\n<div>\"external/glm\",</div>\r\n<div>raylib_dir .. \"/src\"</div>\r\n<div>}</div>\r\n<br>\r\n<div>-- LINKING: The Game links to the Engine AND Raylib</div>\r\n<div>links {\"BSPEngine\", \"raylib\"}</div>\r\n<br>\r\n<div>cdialect \"C17\"</div>\r\n<div>cppdialect \"C++17\"</div>\r\n<div>platform_defines()</div>\r\n<br>\r\n<div>filter \"action:vs*\"</div>\r\n<div>defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}</div>\r\n<div>characterset (\"Unicode\")</div>\r\n<div>buildoptions { \"/Zc:__cplusplus\" }</div>\r\n<br>\r\n<div>-- OS SPECIFIC SYSTEM LINKS</div>\r\n<div>filter \"system:windows\"</div>\r\n<div>defines{\"_WIN32\"}</div>\r\n<div>links {\"winmm\", \"gdi32\", \"opengl32\"}</div>\r\n<div>libdirs {\"bin/%{cfg.buildcfg}\"}</div>\r\n<br>\r\n<div>filter \"system:linux\"</div>\r\n<div>links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}</div>\r\n<br>\r\n<div>filter {\"system:linux\", \"options:wayland=off\"}</div>\r\n<div>links {\"X11\"}</div>\r\n<br>\r\n<div>filter {\"system:linux\", \"options:wayland=on\"}</div>\r\n<div>links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}</div>\r\n<br>\r\n<div>filter \"system:macosx\"</div>\r\n<div>buildoptions { \"-stdlib=libc++\" }</div>\r\n<div>links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}</div>\r\n<div>filter{}</div>\r\n</div>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<p id=\"bkmrk-make-sure-that-you-r\">Make sure that you replace \"Game\" with your project directory name.</p>\r\n<p id=\"bkmrk-%C2%A0-2\">&nbsp;</p>\r\n<h4 id=\"bkmrk-build-environment\">Build Environment</h4>\r\n<p id=\"bkmrk-to-build-the-project\">To build the project you should use PreMake. To run PreMake for your environment, check out the build section<br>in <a title=\"RayLib\'s Build Quickstart Page\" href=\"https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files\" target=\"_blank\" rel=\"noopener\">RayLib\'s Quickstart Page</a>.</p>\r\n<p id=\"bkmrk-%C2%A0-3\"></p>','Now we\'ll go through the setup process.\nMost of the setup is based on RayLib\'s Quickstart Project\n\nRequirements\n\nBuild Tools (Such as Make, MinGW, VS Builder, etc...)\nPremake5 (Included in build directory)\n\n\nAdd Project\nBefore building the environment we should create a new project.\nClone the repository to your local machine.\nGo to premake5.lua file in the repository and add the following lines:\n\n\n\n\n\nproject (workspaceName)\nkind \"ConsoleApp\"\nlanguage \"C++\"\ntargetdir \"bin/%{cfg.buildcfg}\"\nobjdir \"obj/%{cfg.buildcfg}/Game\"\n\nfilter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\nkind \"WindowedApp\"\nbuildoptions { \"-Wl,--subsystem,windows\" }\n\nfilter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\nkind \"WindowedApp\"\nentrypoint \"mainCRTStartup\"\n\nfilter \"action:vs*\"\ndebugdir \"$(SolutionDir)\"\nfilter {}\n\nvpaths\n{\n[\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\n[\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\n[\"Game Resource Files/*\"] = { \"Game/resources/**\" }\n}\n\n-- Grab source code ONLY from the Game folder\nfiles {\n\"Game/src/**.c\",\n\"Game/src/**.cpp\",\n\"Game/include/**.h\",\n\"Game/include/**.hpp\"\n}\n\nfilter {\"system:windows\", \"action:vs*\"}\nfiles {\"Game/resources/**\"}\nfilter{}\n\n-- The Game needs to see the Engine\'s headers!\nincludedirs {\n\"Engine/include\",\n\"Game/include\",\n\"external/glm\",\nraylib_dir .. \"/src\"\n}\n\n-- LINKING: The Game links to the Engine AND Raylib\nlinks {\"BSPEngine\", \"raylib\"}\n\ncdialect \"C17\"\ncppdialect \"C++17\"\nplatform_defines()\n\nfilter \"action:vs*\"\ndefines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\ncharacterset (\"Unicode\")\nbuildoptions { \"/Zc:__cplusplus\" }\n\n-- OS SPECIFIC SYSTEM LINKS\nfilter \"system:windows\"\ndefines{\"_WIN32\"}\nlinks {\"winmm\", \"gdi32\", \"opengl32\"}\nlibdirs {\"bin/%{cfg.buildcfg}\"}\n\nfilter \"system:linux\"\nlinks {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\n\nfilter {\"system:linux\", \"options:wayland=off\"}\nlinks {\"X11\"}\n\nfilter {\"system:linux\", \"options:wayland=on\"}\nlinks {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\n\nfilter \"system:macosx\"\nbuildoptions { \"-stdlib=libc++\" }\nlinks {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\nfilter{}\n\n\n\n\n\nMake sure that you replace \"Game\" with your project directory name.\n \nBuild Environment\nTo build the project you should use PreMake. To run PreMake for your environment, check out the build sectionin RayLib\'s Quickstart Page.\n',1,'2026-05-04 14:57:34','2026-05-04 14:57:34','setup','getting-started','version','','',2),
(16,7,'Setup','<p id=\"bkmrk-now-we%27ll-go-through\">Now we\'ll go through the setup process.</p>\n<p id=\"bkmrk-most-of-the-setup-is\">Most of the setup is based on <a href=\"https://github.com/raylib-extras/raylib-quickstart\" title=\"RayLib\'s Quickstart Project\">RayLib\'s Quickstart Project</a></p>\n<h4 id=\"bkmrk-requirements\">Requirements</h4>\n<ul id=\"bkmrk-build-tools-%28such-as\">\n<li>Build Tools (Such as Make, MinGW, VS Builder, etc...)</li>\n<li>Premake5 (Included in <strong>build</strong> directory)</li>\n</ul>\n<h4 id=\"bkmrk-add-project\">Add Project</h4>\n<p id=\"bkmrk-before-building-the-\">Before building the environment we should create a new project.</p>\n<p id=\"bkmrk-clone-the-repository\">Clone the repository to your local machine.</p>\n<p id=\"bkmrk-go-to-premake5.lua-f\">Go to <strong>premake5.lua</strong> file in the repository and add the following lines:</p>\n<pre id=\"bkmrk----%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D\"><code class=\"language-lua\">    -- ========================================================\n    -- PROJECT 3: THE GAME (Executable)\n    -- ========================================================\n    project (workspaceName)\n        kind \"ConsoleApp\"\n        language \"C++\"\n        targetdir \"bin/%{cfg.buildcfg}\"\n        objdir \"obj/%{cfg.buildcfg}/Game\"\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\n            kind \"WindowedApp\"\n            buildoptions { \"-Wl,--subsystem,windows\" }\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\n            kind \"WindowedApp\"\n            entrypoint \"mainCRTStartup\"\n\n        filter \"action:vs*\"\n            debugdir \"$(SolutionDir)\"\n        filter {}\n        \n        vpaths \n        {\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\n        }\n\n        -- Grab source code ONLY from the Game folder\n        files {\n            \"Game/src/**.c\",\n            \"Game/src/**.cpp\",\n            \"Game/include/**.h\", \n            \"Game/include/**.hpp\"\n        }\n        \n        filter {\"system:windows\", \"action:vs*\"}\n            files {\"Game/resources/**\"}\n        filter{}\n        \n        -- The Game needs to see the Engine\'s headers!\n        includedirs { \n            \"Engine/include\",\n            \"Game/include\",\n            \"external/glm\", \n            raylib_dir .. \"/src\" \n        }\n\n        -- LINKING: The Game links to the Engine AND Raylib\n        links {\"BSPEngine\", \"raylib\"}\n\n        cdialect \"C17\"\n        cppdialect \"C++17\"\n        platform_defines()\n\n        filter \"action:vs*\"\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\n            characterset (\"Unicode\")\n            buildoptions { \"/Zc:__cplusplus\" }\n\n        -- OS SPECIFIC SYSTEM LINKS\n        filter \"system:windows\"\n            defines{\"_WIN32\"}\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\n            libdirs {\"bin/%{cfg.buildcfg}\"}\n\n        filter \"system:linux\"\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\n\n        filter {\"system:linux\", \"options:wayland=off\"}\n            links {\"X11\"}\n\n        filter {\"system:linux\", \"options:wayland=on\"}\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\n\n        filter \"system:macosx\"\n            buildoptions { \"-stdlib=libc++\" }\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\n        filter{}\n</code></pre>\n<p id=\"bkmrk-make-sure-that-you-r\">Make sure that you replace \"Game\" with your project directory name.</p>\n<h4 id=\"bkmrk-build-environment\">Build Environment</h4>\n<p id=\"bkmrk-to-build-the-project\">To build the project you should use PreMake. To run PreMake for your environment, check out the build section<br>\nin <a href=\"https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files\" title=\"RayLib\'s Build Quickstart Page\">RayLib\'s Quickstart Page</a>.</p>\n','Now we\'ll go through the setup process.\nMost of the setup is based on RayLib\'s Quickstart Project\nRequirements\n\nBuild Tools (Such as Make, MinGW, VS Builder, etc...)\nPremake5 (Included in build directory)\n\nAdd Project\nBefore building the environment we should create a new project.\nClone the repository to your local machine.\nGo to premake5.lua file in the repository and add the following lines:\n    -- ========================================================\n    -- PROJECT 3: THE GAME (Executable)\n    -- ========================================================\n    project (workspaceName)\n        kind \"ConsoleApp\"\n        language \"C++\"\n        targetdir \"bin/%{cfg.buildcfg}\"\n        objdir \"obj/%{cfg.buildcfg}/Game\"\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\n            kind \"WindowedApp\"\n            buildoptions { \"-Wl,--subsystem,windows\" }\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\n            kind \"WindowedApp\"\n            entrypoint \"mainCRTStartup\"\n\n        filter \"action:vs*\"\n            debugdir \"$(SolutionDir)\"\n        filter {}\n        \n        vpaths \n        {\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\n        }\n\n        -- Grab source code ONLY from the Game folder\n        files {\n            \"Game/src/**.c\",\n            \"Game/src/**.cpp\",\n            \"Game/include/**.h\", \n            \"Game/include/**.hpp\"\n        }\n        \n        filter {\"system:windows\", \"action:vs*\"}\n            files {\"Game/resources/**\"}\n        filter{}\n        \n        -- The Game needs to see the Engine\'s headers!\n        includedirs { \n            \"Engine/include\",\n            \"Game/include\",\n            \"external/glm\", \n            raylib_dir .. \"/src\" \n        }\n\n        -- LINKING: The Game links to the Engine AND Raylib\n        links {\"BSPEngine\", \"raylib\"}\n\n        cdialect \"C17\"\n        cppdialect \"C++17\"\n        platform_defines()\n\n        filter \"action:vs*\"\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\n            characterset (\"Unicode\")\n            buildoptions { \"/Zc:__cplusplus\" }\n\n        -- OS SPECIFIC SYSTEM LINKS\n        filter \"system:windows\"\n            defines{\"_WIN32\"}\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\n            libdirs {\"bin/%{cfg.buildcfg}\"}\n\n        filter \"system:linux\"\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\n\n        filter {\"system:linux\", \"options:wayland=off\"}\n            links {\"X11\"}\n\n        filter {\"system:linux\", \"options:wayland=on\"}\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\n\n        filter \"system:macosx\"\n            buildoptions { \"-stdlib=libc++\" }\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\n        filter{}\n\nMake sure that you replace \"Game\" with your project directory name.\nBuild Environment\nTo build the project you should use PreMake. To run PreMake for your environment, check out the build section\nin RayLib\'s Quickstart Page.\n',1,'2026-05-04 14:59:35','2026-05-04 14:59:35','setup','getting-started','version','Now we\'ll go through the setup process.\r\n\r\nMost of the setup is based on [RayLib\'s Quickstart Project](https://github.com/raylib-extras/raylib-quickstart \"RayLib\'s Quickstart Project\")\r\n\r\n#### Requirements\r\n\r\n- Build Tools (Such as Make, MinGW, VS Builder, etc...)\r\n- Premake5 (Included in **build** directory)\r\n\r\n#### Add Project\r\n\r\nBefore building the environment we should create a new project.\r\n\r\nClone the repository to your local machine.\r\n\r\nGo to **premake5.lua** file in the repository and add the following lines:\r\n\r\n```lua\r\n    -- ========================================================\r\n    -- PROJECT 3: THE GAME (Executable)\r\n    -- ========================================================\r\n    project (workspaceName)\r\n        kind \"ConsoleApp\"\r\n        language \"C++\"\r\n        targetdir \"bin/%{cfg.buildcfg}\"\r\n        objdir \"obj/%{cfg.buildcfg}/Game\"\r\n\r\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\r\n            kind \"WindowedApp\"\r\n            buildoptions { \"-Wl,--subsystem,windows\" }\r\n\r\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\r\n            kind \"WindowedApp\"\r\n            entrypoint \"mainCRTStartup\"\r\n\r\n        filter \"action:vs*\"\r\n            debugdir \"$(SolutionDir)\"\r\n        filter {}\r\n        \r\n        vpaths \r\n        {\r\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\r\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\r\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\r\n        }\r\n\r\n        -- Grab source code ONLY from the Game folder\r\n        files {\r\n            \"Game/src/**.c\",\r\n            \"Game/src/**.cpp\",\r\n            \"Game/include/**.h\", \r\n            \"Game/include/**.hpp\"\r\n        }\r\n        \r\n        filter {\"system:windows\", \"action:vs*\"}\r\n            files {\"Game/resources/**\"}\r\n        filter{}\r\n        \r\n        -- The Game needs to see the Engine\'s headers!\r\n        includedirs { \r\n            \"Engine/include\",\r\n            \"Game/include\",\r\n            \"external/glm\", \r\n            raylib_dir .. \"/src\" \r\n        }\r\n\r\n        -- LINKING: The Game links to the Engine AND Raylib\r\n        links {\"BSPEngine\", \"raylib\"}\r\n\r\n        cdialect \"C17\"\r\n        cppdialect \"C++17\"\r\n        platform_defines()\r\n\r\n        filter \"action:vs*\"\r\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\r\n            characterset (\"Unicode\")\r\n            buildoptions { \"/Zc:__cplusplus\" }\r\n\r\n        -- OS SPECIFIC SYSTEM LINKS\r\n        filter \"system:windows\"\r\n            defines{\"_WIN32\"}\r\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\r\n            libdirs {\"bin/%{cfg.buildcfg}\"}\r\n\r\n        filter \"system:linux\"\r\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\r\n\r\n        filter {\"system:linux\", \"options:wayland=off\"}\r\n            links {\"X11\"}\r\n\r\n        filter {\"system:linux\", \"options:wayland=on\"}\r\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\r\n\r\n        filter \"system:macosx\"\r\n            buildoptions { \"-stdlib=libc++\" }\r\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\r\n        filter{}\r\n```\r\n\r\nMake sure that you replace \"Game\" with your project directory name.\r\n\r\n#### Build Environment\r\n\r\nTo build the project you should use PreMake. To run PreMake for your environment, check out the build section  \r\nin [RayLib\'s Quickstart Page](https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files \"RayLib\'s Build Quickstart Page\").','',3),
(18,7,'Setup','<p id=\"bkmrk-now-we%27ll-go-through\">Now we\'ll go through the setup process.</p>\n<p id=\"bkmrk-most-of-the-setup-is\">Most of the setup is based on <a href=\"https://github.com/raylib-extras/raylib-quickstart\" title=\"RayLib\'s Quickstart Project\">RayLib\'s Quickstart Project</a></p>\n<h4 id=\"bkmrk-requirements\">Requirements</h4>\n<ul id=\"bkmrk-build-tools-%28such-as\">\n<li>Build Tools (Such as Make, MinGW, VS Builder, etc...)</li>\n<li>Premake5 (Included in <strong>build</strong> directory)</li>\n</ul>\n<h4 id=\"bkmrk-add-project\">Add Project</h4>\n<p id=\"bkmrk-before-building-the-\">Before building the environment we should create a new project.</p>\n<p id=\"bkmrk-clone-the-repository\">Clone the repository to your local machine.</p>\n<p id=\"bkmrk-go-to-premake5.lua-f\">Go to <strong>premake5.lua</strong> file in the repository and add the following lines:</p>\n<pre id=\"bkmrk----%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D\"><code class=\"language-lua\">    -- ========================================================\n    -- PROJECT 3: THE GAME (Executable)\n    -- ========================================================\n    project (workspaceName)\n        kind \"ConsoleApp\"\n        language \"C++\"\n        targetdir \"bin/%{cfg.buildcfg}\"\n        objdir \"obj/%{cfg.buildcfg}/Game\"\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\n            kind \"WindowedApp\"\n            buildoptions { \"-Wl,--subsystem,windows\" }\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\n            kind \"WindowedApp\"\n            entrypoint \"mainCRTStartup\"\n\n        filter \"action:vs*\"\n            debugdir \"$(SolutionDir)\"\n        filter {}\n        \n        vpaths \n        {\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\n        }\n\n        -- Grab source code ONLY from the Game folder\n        files {\n            \"Game/src/**.c\",\n            \"Game/src/**.cpp\",\n            \"Game/include/**.h\", \n            \"Game/include/**.hpp\"\n        }\n        \n        filter {\"system:windows\", \"action:vs*\"}\n            files {\"Game/resources/**\"}\n        filter{}\n        \n        -- The Game needs to see the Engine\'s headers!\n        includedirs { \n            \"Engine/include\",\n            \"Game/include\",\n            \"external/glm\", \n            raylib_dir .. \"/src\" \n        }\n\n        -- LINKING: The Game links to the Engine AND Raylib\n        links {\"BSPEngine\", \"raylib\"}\n\n        cdialect \"C17\"\n        cppdialect \"C++17\"\n        platform_defines()\n\n        filter \"action:vs*\"\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\n            characterset (\"Unicode\")\n            buildoptions { \"/Zc:__cplusplus\" }\n\n        -- OS SPECIFIC SYSTEM LINKS\n        filter \"system:windows\"\n            defines{\"_WIN32\"}\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\n            libdirs {\"bin/%{cfg.buildcfg}\"}\n\n        filter \"system:linux\"\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\n\n        filter {\"system:linux\", \"options:wayland=off\"}\n            links {\"X11\"}\n\n        filter {\"system:linux\", \"options:wayland=on\"}\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\n\n        filter \"system:macosx\"\n            buildoptions { \"-stdlib=libc++\" }\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\n        filter{}\n</code></pre>\n<p id=\"bkmrk-make-sure-that-you-r\">Make sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a <code>src</code> (<code>include</code> and `resources are recommended too).</p>\n<h4 id=\"bkmrk-build-environment\">Build Environment</h4>\n<p id=\"bkmrk-to-build-the-project\">To build the project you should use PreMake. To run PreMake for your environment, check out the build section<br>\nin <a href=\"https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files\" title=\"RayLib\'s Build Quickstart Page\">RayLib\'s Quickstart Page</a>.</p>\n','Now we\'ll go through the setup process.\nMost of the setup is based on RayLib\'s Quickstart Project\nRequirements\n\nBuild Tools (Such as Make, MinGW, VS Builder, etc...)\nPremake5 (Included in build directory)\n\nAdd Project\nBefore building the environment we should create a new project.\nClone the repository to your local machine.\nGo to premake5.lua file in the repository and add the following lines:\n    -- ========================================================\n    -- PROJECT 3: THE GAME (Executable)\n    -- ========================================================\n    project (workspaceName)\n        kind \"ConsoleApp\"\n        language \"C++\"\n        targetdir \"bin/%{cfg.buildcfg}\"\n        objdir \"obj/%{cfg.buildcfg}/Game\"\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\n            kind \"WindowedApp\"\n            buildoptions { \"-Wl,--subsystem,windows\" }\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\n            kind \"WindowedApp\"\n            entrypoint \"mainCRTStartup\"\n\n        filter \"action:vs*\"\n            debugdir \"$(SolutionDir)\"\n        filter {}\n        \n        vpaths \n        {\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\n        }\n\n        -- Grab source code ONLY from the Game folder\n        files {\n            \"Game/src/**.c\",\n            \"Game/src/**.cpp\",\n            \"Game/include/**.h\", \n            \"Game/include/**.hpp\"\n        }\n        \n        filter {\"system:windows\", \"action:vs*\"}\n            files {\"Game/resources/**\"}\n        filter{}\n        \n        -- The Game needs to see the Engine\'s headers!\n        includedirs { \n            \"Engine/include\",\n            \"Game/include\",\n            \"external/glm\", \n            raylib_dir .. \"/src\" \n        }\n\n        -- LINKING: The Game links to the Engine AND Raylib\n        links {\"BSPEngine\", \"raylib\"}\n\n        cdialect \"C17\"\n        cppdialect \"C++17\"\n        platform_defines()\n\n        filter \"action:vs*\"\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\n            characterset (\"Unicode\")\n            buildoptions { \"/Zc:__cplusplus\" }\n\n        -- OS SPECIFIC SYSTEM LINKS\n        filter \"system:windows\"\n            defines{\"_WIN32\"}\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\n            libdirs {\"bin/%{cfg.buildcfg}\"}\n\n        filter \"system:linux\"\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\n\n        filter {\"system:linux\", \"options:wayland=off\"}\n            links {\"X11\"}\n\n        filter {\"system:linux\", \"options:wayland=on\"}\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\n\n        filter \"system:macosx\"\n            buildoptions { \"-stdlib=libc++\" }\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\n        filter{}\n\nMake sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a src (include and `resources are recommended too).\nBuild Environment\nTo build the project you should use PreMake. To run PreMake for your environment, check out the build section\nin RayLib\'s Quickstart Page.\n',1,'2026-05-04 15:45:09','2026-05-04 15:45:09','setup','getting-started','version','Now we\'ll go through the setup process.\r\n\r\nMost of the setup is based on [RayLib\'s Quickstart Project](https://github.com/raylib-extras/raylib-quickstart \"RayLib\'s Quickstart Project\")\r\n\r\n#### Requirements\r\n\r\n- Build Tools (Such as Make, MinGW, VS Builder, etc...)\r\n- Premake5 (Included in **build** directory)\r\n\r\n#### Add Project\r\n\r\nBefore building the environment we should create a new project.\r\n\r\nClone the repository to your local machine.\r\n\r\nGo to **premake5.lua** file in the repository and add the following lines:\r\n\r\n```lua\r\n    -- ========================================================\r\n    -- PROJECT 3: THE GAME (Executable)\r\n    -- ========================================================\r\n    project (workspaceName)\r\n        kind \"ConsoleApp\"\r\n        language \"C++\"\r\n        targetdir \"bin/%{cfg.buildcfg}\"\r\n        objdir \"obj/%{cfg.buildcfg}/Game\"\r\n\r\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\r\n            kind \"WindowedApp\"\r\n            buildoptions { \"-Wl,--subsystem,windows\" }\r\n\r\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\r\n            kind \"WindowedApp\"\r\n            entrypoint \"mainCRTStartup\"\r\n\r\n        filter \"action:vs*\"\r\n            debugdir \"$(SolutionDir)\"\r\n        filter {}\r\n        \r\n        vpaths \r\n        {\r\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\r\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\r\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\r\n        }\r\n\r\n        -- Grab source code ONLY from the Game folder\r\n        files {\r\n            \"Game/src/**.c\",\r\n            \"Game/src/**.cpp\",\r\n            \"Game/include/**.h\", \r\n            \"Game/include/**.hpp\"\r\n        }\r\n        \r\n        filter {\"system:windows\", \"action:vs*\"}\r\n            files {\"Game/resources/**\"}\r\n        filter{}\r\n        \r\n        -- The Game needs to see the Engine\'s headers!\r\n        includedirs { \r\n            \"Engine/include\",\r\n            \"Game/include\",\r\n            \"external/glm\", \r\n            raylib_dir .. \"/src\" \r\n        }\r\n\r\n        -- LINKING: The Game links to the Engine AND Raylib\r\n        links {\"BSPEngine\", \"raylib\"}\r\n\r\n        cdialect \"C17\"\r\n        cppdialect \"C++17\"\r\n        platform_defines()\r\n\r\n        filter \"action:vs*\"\r\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\r\n            characterset (\"Unicode\")\r\n            buildoptions { \"/Zc:__cplusplus\" }\r\n\r\n        -- OS SPECIFIC SYSTEM LINKS\r\n        filter \"system:windows\"\r\n            defines{\"_WIN32\"}\r\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\r\n            libdirs {\"bin/%{cfg.buildcfg}\"}\r\n\r\n        filter \"system:linux\"\r\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\r\n\r\n        filter {\"system:linux\", \"options:wayland=off\"}\r\n            links {\"X11\"}\r\n\r\n        filter {\"system:linux\", \"options:wayland=on\"}\r\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\r\n\r\n        filter \"system:macosx\"\r\n            buildoptions { \"-stdlib=libc++\" }\r\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\r\n        filter{}\r\n```\r\n\r\nMake sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a `src` (`include` and `resources are recommended too).\r\n\r\n#### Build Environment\r\n\r\nTo build the project you should use PreMake. To run PreMake for your environment, check out the build section  \r\nin [RayLib\'s Quickstart Page](https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files \"RayLib\'s Build Quickstart Page\").','',4),
(19,7,'Project Setup','<p id=\"bkmrk-now-we%27ll-go-through\">Now we\'ll go through the setup process.</p>\n<p id=\"bkmrk-most-of-the-setup-is\">Most of the setup is based on <a href=\"https://github.com/raylib-extras/raylib-quickstart\" title=\"RayLib\'s Quickstart Project\">RayLib\'s Quickstart Project</a></p>\n<h4 id=\"bkmrk-requirements\">Requirements</h4>\n<ul id=\"bkmrk-build-tools-%28such-as\">\n<li>Build Tools (Such as Make, MinGW, VS Builder, etc...)</li>\n<li>Premake5 (Included in <strong>build</strong> directory)</li>\n</ul>\n<h4 id=\"bkmrk-add-project\">Add Project</h4>\n<p id=\"bkmrk-before-building-the-\">Before building the environment we should create a new project.</p>\n<p id=\"bkmrk-clone-the-repository\">Clone the repository to your local machine.</p>\n<p id=\"bkmrk-go-to-premake5.lua-f\">Go to <strong>premake5.lua</strong> file in the repository and add the following lines:</p>\n<pre id=\"bkmrk----%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D\"><code class=\"language-lua\">    -- ========================================================\n    -- PROJECT 3: THE GAME (Executable)\n    -- ========================================================\n    project (workspaceName)\n        kind \"ConsoleApp\"\n        language \"C++\"\n        targetdir \"bin/%{cfg.buildcfg}\"\n        objdir \"obj/%{cfg.buildcfg}/Game\"\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\n            kind \"WindowedApp\"\n            buildoptions { \"-Wl,--subsystem,windows\" }\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\n            kind \"WindowedApp\"\n            entrypoint \"mainCRTStartup\"\n\n        filter \"action:vs*\"\n            debugdir \"$(SolutionDir)\"\n        filter {}\n        \n        vpaths \n        {\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\n        }\n\n        -- Grab source code ONLY from the Game folder\n        files {\n            \"Game/src/**.c\",\n            \"Game/src/**.cpp\",\n            \"Game/include/**.h\", \n            \"Game/include/**.hpp\"\n        }\n        \n        filter {\"system:windows\", \"action:vs*\"}\n            files {\"Game/resources/**\"}\n        filter{}\n        \n        -- The Game needs to see the Engine\'s headers!\n        includedirs { \n            \"Engine/include\",\n            \"Game/include\",\n            \"external/glm\", \n            raylib_dir .. \"/src\" \n        }\n\n        -- LINKING: The Game links to the Engine AND Raylib\n        links {\"BSPEngine\", \"raylib\"}\n\n        cdialect \"C17\"\n        cppdialect \"C++17\"\n        platform_defines()\n\n        filter \"action:vs*\"\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\n            characterset (\"Unicode\")\n            buildoptions { \"/Zc:__cplusplus\" }\n\n        -- OS SPECIFIC SYSTEM LINKS\n        filter \"system:windows\"\n            defines{\"_WIN32\"}\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\n            libdirs {\"bin/%{cfg.buildcfg}\"}\n\n        filter \"system:linux\"\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\n\n        filter {\"system:linux\", \"options:wayland=off\"}\n            links {\"X11\"}\n\n        filter {\"system:linux\", \"options:wayland=on\"}\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\n\n        filter \"system:macosx\"\n            buildoptions { \"-stdlib=libc++\" }\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\n        filter{}\n</code></pre>\n<p id=\"bkmrk-make-sure-that-you-r\">Make sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a <code>src</code> (<code>include</code> and `resources are recommended too).</p>\n<h4 id=\"bkmrk-build-environment\">Build Environment</h4>\n<p id=\"bkmrk-to-build-the-project\">To build the project you should use PreMake. To run PreMake for your environment, check out the build section<br>\nin <a href=\"https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files\" title=\"RayLib\'s Build Quickstart Page\">RayLib\'s Quickstart Page</a>.</p>\n','Now we\'ll go through the setup process.\nMost of the setup is based on RayLib\'s Quickstart Project\nRequirements\n\nBuild Tools (Such as Make, MinGW, VS Builder, etc...)\nPremake5 (Included in build directory)\n\nAdd Project\nBefore building the environment we should create a new project.\nClone the repository to your local machine.\nGo to premake5.lua file in the repository and add the following lines:\n    -- ========================================================\n    -- PROJECT 3: THE GAME (Executable)\n    -- ========================================================\n    project (workspaceName)\n        kind \"ConsoleApp\"\n        language \"C++\"\n        targetdir \"bin/%{cfg.buildcfg}\"\n        objdir \"obj/%{cfg.buildcfg}/Game\"\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\n            kind \"WindowedApp\"\n            buildoptions { \"-Wl,--subsystem,windows\" }\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\n            kind \"WindowedApp\"\n            entrypoint \"mainCRTStartup\"\n\n        filter \"action:vs*\"\n            debugdir \"$(SolutionDir)\"\n        filter {}\n        \n        vpaths \n        {\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\n        }\n\n        -- Grab source code ONLY from the Game folder\n        files {\n            \"Game/src/**.c\",\n            \"Game/src/**.cpp\",\n            \"Game/include/**.h\", \n            \"Game/include/**.hpp\"\n        }\n        \n        filter {\"system:windows\", \"action:vs*\"}\n            files {\"Game/resources/**\"}\n        filter{}\n        \n        -- The Game needs to see the Engine\'s headers!\n        includedirs { \n            \"Engine/include\",\n            \"Game/include\",\n            \"external/glm\", \n            raylib_dir .. \"/src\" \n        }\n\n        -- LINKING: The Game links to the Engine AND Raylib\n        links {\"BSPEngine\", \"raylib\"}\n\n        cdialect \"C17\"\n        cppdialect \"C++17\"\n        platform_defines()\n\n        filter \"action:vs*\"\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\n            characterset (\"Unicode\")\n            buildoptions { \"/Zc:__cplusplus\" }\n\n        -- OS SPECIFIC SYSTEM LINKS\n        filter \"system:windows\"\n            defines{\"_WIN32\"}\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\n            libdirs {\"bin/%{cfg.buildcfg}\"}\n\n        filter \"system:linux\"\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\n\n        filter {\"system:linux\", \"options:wayland=off\"}\n            links {\"X11\"}\n\n        filter {\"system:linux\", \"options:wayland=on\"}\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\n\n        filter \"system:macosx\"\n            buildoptions { \"-stdlib=libc++\" }\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\n        filter{}\n\nMake sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a src (include and `resources are recommended too).\nBuild Environment\nTo build the project you should use PreMake. To run PreMake for your environment, check out the build section\nin RayLib\'s Quickstart Page.\n',1,'2026-05-04 15:47:12','2026-05-04 15:47:12','project-setup','getting-started','version','Now we\'ll go through the setup process.\r\n\r\nMost of the setup is based on [RayLib\'s Quickstart Project](https://github.com/raylib-extras/raylib-quickstart \"RayLib\'s Quickstart Project\")\r\n\r\n#### Requirements\r\n\r\n- Build Tools (Such as Make, MinGW, VS Builder, etc...)\r\n- Premake5 (Included in **build** directory)\r\n\r\n#### Add Project\r\n\r\nBefore building the environment we should create a new project.\r\n\r\nClone the repository to your local machine.\r\n\r\nGo to **premake5.lua** file in the repository and add the following lines:\r\n\r\n```lua\r\n    -- ========================================================\r\n    -- PROJECT 3: THE GAME (Executable)\r\n    -- ========================================================\r\n    project (workspaceName)\r\n        kind \"ConsoleApp\"\r\n        language \"C++\"\r\n        targetdir \"bin/%{cfg.buildcfg}\"\r\n        objdir \"obj/%{cfg.buildcfg}/Game\"\r\n\r\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\r\n            kind \"WindowedApp\"\r\n            buildoptions { \"-Wl,--subsystem,windows\" }\r\n\r\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\r\n            kind \"WindowedApp\"\r\n            entrypoint \"mainCRTStartup\"\r\n\r\n        filter \"action:vs*\"\r\n            debugdir \"$(SolutionDir)\"\r\n        filter {}\r\n        \r\n        vpaths \r\n        {\r\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\r\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\r\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\r\n        }\r\n\r\n        -- Grab source code ONLY from the Game folder\r\n        files {\r\n            \"Game/src/**.c\",\r\n            \"Game/src/**.cpp\",\r\n            \"Game/include/**.h\", \r\n            \"Game/include/**.hpp\"\r\n        }\r\n        \r\n        filter {\"system:windows\", \"action:vs*\"}\r\n            files {\"Game/resources/**\"}\r\n        filter{}\r\n        \r\n        -- The Game needs to see the Engine\'s headers!\r\n        includedirs { \r\n            \"Engine/include\",\r\n            \"Game/include\",\r\n            \"external/glm\", \r\n            raylib_dir .. \"/src\" \r\n        }\r\n\r\n        -- LINKING: The Game links to the Engine AND Raylib\r\n        links {\"BSPEngine\", \"raylib\"}\r\n\r\n        cdialect \"C17\"\r\n        cppdialect \"C++17\"\r\n        platform_defines()\r\n\r\n        filter \"action:vs*\"\r\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\r\n            characterset (\"Unicode\")\r\n            buildoptions { \"/Zc:__cplusplus\" }\r\n\r\n        -- OS SPECIFIC SYSTEM LINKS\r\n        filter \"system:windows\"\r\n            defines{\"_WIN32\"}\r\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\r\n            libdirs {\"bin/%{cfg.buildcfg}\"}\r\n\r\n        filter \"system:linux\"\r\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\r\n\r\n        filter {\"system:linux\", \"options:wayland=off\"}\r\n            links {\"X11\"}\r\n\r\n        filter {\"system:linux\", \"options:wayland=on\"}\r\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\r\n\r\n        filter \"system:macosx\"\r\n            buildoptions { \"-stdlib=libc++\" }\r\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\r\n        filter{}\r\n```\r\n\r\nMake sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a `src` (`include` and `resources are recommended too).\r\n\r\n#### Build Environment\r\n\r\nTo build the project you should use PreMake. To run PreMake for your environment, check out the build section  \r\nin [RayLib\'s Quickstart Page](https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files \"RayLib\'s Build Quickstart Page\").','',5),
(20,9,'Summary','<p id=\"bkmrk-in-this-chapter-we-l\">In this chapter we learned the main project directory structure and the main technologies used for building and developing the engine.</p>\n<p id=\"bkmrk-in-the-next-chapter-\">In the next chapter we\'ll learn how to setup and create are first project!</p>\n','In this chapter we learned the main project directory structure and the main technologies used for building and developing the engine.\nIn the next chapter we\'ll learn how to setup and create are first project!\n',1,'2026-05-04 15:48:51','2026-05-04 15:48:51','summary','getting-started','version','In this chapter we learned the main project directory structure and the main technologies used for building and developing the engine.\r\n\r\nIn the next chapter we\'ll learn how to setup and create are first project!','Initial publish',1),
(22,7,'Project Setup','<p id=\"bkmrk-now-we%27ll-go-through\">Now we\'ll go through the setup process.</p>\n<p id=\"bkmrk-most-of-the-setup-is\">Most of the setup is based on <a href=\"https://github.com/raylib-extras/raylib-quickstart\" title=\"RayLib\'s Quickstart Project\">RayLib\'s Quickstart Project</a></p>\n<h4 id=\"bkmrk-requirements\">Requirements</h4>\n<ul id=\"bkmrk-build-tools-%28such-as\">\n<li>Build Tools (Such as Make, MinGW, VS Builder, etc...)</li>\n<li>Premake5 (Included in <strong>build</strong> directory)</li>\n</ul>\n<h4 id=\"bkmrk-add-project\">Add Project</h4>\n<p id=\"bkmrk-before-building-the-\">Before building the environment we should create a new project.</p>\n<p id=\"bkmrk-clone-the-repository\">Clone the repository to your local machine.</p>\n<p id=\"bkmrk-go-to-premake5.lua-f\">Go to <strong>premake5.lua</strong> file in the repository and add the following lines:</p>\n<pre id=\"bkmrk----%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D\"><code class=\"language-lua\">    -- ========================================================\n    -- PROJECT 3: THE GAME (Executable)\n    -- ========================================================\n    project (workspaceName)\n        kind \"ConsoleApp\"\n        language \"C++\"\n        targetdir \"bin/%{cfg.buildcfg}\"\n        objdir \"obj/%{cfg.buildcfg}/Game\"\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\n            kind \"WindowedApp\"\n            buildoptions { \"-Wl,--subsystem,windows\" }\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\n            kind \"WindowedApp\"\n            entrypoint \"mainCRTStartup\"\n\n        filter \"action:vs*\"\n            debugdir \"$(SolutionDir)\"\n        filter {}\n        \n        vpaths \n        {\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\n        }\n\n        -- Grab source code ONLY from the Game folder\n        files {\n            \"Game/src/**.c\",\n            \"Game/src/**.cpp\",\n            \"Game/include/**.h\", \n            \"Game/include/**.hpp\"\n        }\n        \n        filter {\"system:windows\", \"action:vs*\"}\n            files {\"Game/resources/**\"}\n        filter{}\n        \n        -- The Game needs to see the Engine\'s headers!\n        includedirs { \n            \"Engine/include\",\n            \"Game/include\",\n            \"external/glm\", \n            raylib_dir .. \"/src\" \n        }\n\n        -- LINKING: The Game links to the Engine AND Raylib\n        links {\"BSPEngine\", \"raylib\"}\n\n        cdialect \"C17\"\n        cppdialect \"C++17\"\n        platform_defines()\n\n        filter \"action:vs*\"\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\n            characterset (\"Unicode\")\n            buildoptions { \"/Zc:__cplusplus\" }\n\n        -- OS SPECIFIC SYSTEM LINKS\n        filter \"system:windows\"\n            defines{\"_WIN32\"}\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\n            libdirs {\"bin/%{cfg.buildcfg}\"}\n\n        filter \"system:linux\"\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\n\n        filter {\"system:linux\", \"options:wayland=off\"}\n            links {\"X11\"}\n\n        filter {\"system:linux\", \"options:wayland=on\"}\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\n\n        filter \"system:macosx\"\n            buildoptions { \"-stdlib=libc++\" }\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\n        filter{}\n\n</code></pre>\n<p id=\"bkmrk-make-sure-that-you-r\">Make sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a <code>src</code> (<code>include</code> and `resources are recommended too).</p>\n<h4 id=\"bkmrk-build-environment\">Build Environment</h4>\n<p id=\"bkmrk-to-build-the-project\">To build the project\'s environment you should use PreMake. To run PreMake for your environment, check out the build section<br>\nin <a href=\"https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files\" title=\"RayLib\'s Build Quickstart Page\">RayLib\'s Quickstart Page</a>.</p>\n<p id=\"bkmrk-example-of-environme\">Example of environment build:</p>\n<pre id=\"bkmrk-premake5-gmake\"><code class=\"language-bash\">premake5 gmake\n</code></pre>\n<p id=\"bkmrk-note%3A-if-you-use-pre\">Note: If you use <code>premake5</code> from the <code>build</code> directory you should run the executable from the main directory by moving to this directory and refencing the premake executable as such:</p>\n<pre id=\"bkmrk-.%2Fbuild%2Fpremake5-gma\"><code class=\"language-bash\">./build/premake5 gmake\n</code></pre>\n<p id=\"bkmrk-this-will-build-the-\">This will build the project using the <code>premake5.lua</code> configuration file from the main directory.</p>\n','Now we\'ll go through the setup process.\nMost of the setup is based on RayLib\'s Quickstart Project\nRequirements\n\nBuild Tools (Such as Make, MinGW, VS Builder, etc...)\nPremake5 (Included in build directory)\n\nAdd Project\nBefore building the environment we should create a new project.\nClone the repository to your local machine.\nGo to premake5.lua file in the repository and add the following lines:\n    -- ========================================================\n    -- PROJECT 3: THE GAME (Executable)\n    -- ========================================================\n    project (workspaceName)\n        kind \"ConsoleApp\"\n        language \"C++\"\n        targetdir \"bin/%{cfg.buildcfg}\"\n        objdir \"obj/%{cfg.buildcfg}/Game\"\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\n            kind \"WindowedApp\"\n            buildoptions { \"-Wl,--subsystem,windows\" }\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\n            kind \"WindowedApp\"\n            entrypoint \"mainCRTStartup\"\n\n        filter \"action:vs*\"\n            debugdir \"$(SolutionDir)\"\n        filter {}\n        \n        vpaths \n        {\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\n        }\n\n        -- Grab source code ONLY from the Game folder\n        files {\n            \"Game/src/**.c\",\n            \"Game/src/**.cpp\",\n            \"Game/include/**.h\", \n            \"Game/include/**.hpp\"\n        }\n        \n        filter {\"system:windows\", \"action:vs*\"}\n            files {\"Game/resources/**\"}\n        filter{}\n        \n        -- The Game needs to see the Engine\'s headers!\n        includedirs { \n            \"Engine/include\",\n            \"Game/include\",\n            \"external/glm\", \n            raylib_dir .. \"/src\" \n        }\n\n        -- LINKING: The Game links to the Engine AND Raylib\n        links {\"BSPEngine\", \"raylib\"}\n\n        cdialect \"C17\"\n        cppdialect \"C++17\"\n        platform_defines()\n\n        filter \"action:vs*\"\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\n            characterset (\"Unicode\")\n            buildoptions { \"/Zc:__cplusplus\" }\n\n        -- OS SPECIFIC SYSTEM LINKS\n        filter \"system:windows\"\n            defines{\"_WIN32\"}\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\n            libdirs {\"bin/%{cfg.buildcfg}\"}\n\n        filter \"system:linux\"\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\n\n        filter {\"system:linux\", \"options:wayland=off\"}\n            links {\"X11\"}\n\n        filter {\"system:linux\", \"options:wayland=on\"}\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\n\n        filter \"system:macosx\"\n            buildoptions { \"-stdlib=libc++\" }\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\n        filter{}\n\n\nMake sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a src (include and `resources are recommended too).\nBuild Environment\nTo build the project\'s environment you should use PreMake. To run PreMake for your environment, check out the build section\nin RayLib\'s Quickstart Page.\nExample of environment build:\npremake5 gmake\n\nNote: If you use premake5 from the build directory you should run the executable from the main directory by moving to this directory and refencing the premake executable as such:\n./build/premake5 gmake\n\nThis will build the project using the premake5.lua configuration file from the main directory.\n',1,'2026-05-05 05:49:51','2026-05-05 05:49:51','project-setup','getting-started','version','Now we\'ll go through the setup process.\r\n\r\nMost of the setup is based on [RayLib\'s Quickstart Project](https://github.com/raylib-extras/raylib-quickstart \"RayLib\'s Quickstart Project\")\r\n\r\n#### Requirements\r\n\r\n- Build Tools (Such as Make, MinGW, VS Builder, etc...)\r\n- Premake5 (Included in **build** directory)\r\n\r\n#### Add Project\r\n\r\nBefore building the environment we should create a new project.\r\n\r\nClone the repository to your local machine.\r\n\r\nGo to **premake5.lua** file in the repository and add the following lines:\r\n\r\n```lua\r\n    -- ========================================================\r\n    -- PROJECT 3: THE GAME (Executable)\r\n    -- ========================================================\r\n    project (workspaceName)\r\n        kind \"ConsoleApp\"\r\n        language \"C++\"\r\n        targetdir \"bin/%{cfg.buildcfg}\"\r\n        objdir \"obj/%{cfg.buildcfg}/Game\"\r\n\r\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\r\n            kind \"WindowedApp\"\r\n            buildoptions { \"-Wl,--subsystem,windows\" }\r\n\r\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\r\n            kind \"WindowedApp\"\r\n            entrypoint \"mainCRTStartup\"\r\n\r\n        filter \"action:vs*\"\r\n            debugdir \"$(SolutionDir)\"\r\n        filter {}\r\n        \r\n        vpaths \r\n        {\r\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\r\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\r\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\r\n        }\r\n\r\n        -- Grab source code ONLY from the Game folder\r\n        files {\r\n            \"Game/src/**.c\",\r\n            \"Game/src/**.cpp\",\r\n            \"Game/include/**.h\", \r\n            \"Game/include/**.hpp\"\r\n        }\r\n        \r\n        filter {\"system:windows\", \"action:vs*\"}\r\n            files {\"Game/resources/**\"}\r\n        filter{}\r\n        \r\n        -- The Game needs to see the Engine\'s headers!\r\n        includedirs { \r\n            \"Engine/include\",\r\n            \"Game/include\",\r\n            \"external/glm\", \r\n            raylib_dir .. \"/src\" \r\n        }\r\n\r\n        -- LINKING: The Game links to the Engine AND Raylib\r\n        links {\"BSPEngine\", \"raylib\"}\r\n\r\n        cdialect \"C17\"\r\n        cppdialect \"C++17\"\r\n        platform_defines()\r\n\r\n        filter \"action:vs*\"\r\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\r\n            characterset (\"Unicode\")\r\n            buildoptions { \"/Zc:__cplusplus\" }\r\n\r\n        -- OS SPECIFIC SYSTEM LINKS\r\n        filter \"system:windows\"\r\n            defines{\"_WIN32\"}\r\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\r\n            libdirs {\"bin/%{cfg.buildcfg}\"}\r\n\r\n        filter \"system:linux\"\r\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\r\n\r\n        filter {\"system:linux\", \"options:wayland=off\"}\r\n            links {\"X11\"}\r\n\r\n        filter {\"system:linux\", \"options:wayland=on\"}\r\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\r\n\r\n        filter \"system:macosx\"\r\n            buildoptions { \"-stdlib=libc++\" }\r\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\r\n        filter{}\r\n\r\n```\r\n\r\nMake sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a `src` (`include` and `resources are recommended too).\r\n\r\n#### Build Environment\r\n\r\nTo build the project\'s environment you should use PreMake. To run PreMake for your environment, check out the build section  \r\nin [RayLib\'s Quickstart Page](https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files \"RayLib\'s Build Quickstart Page\").\r\n\r\nExample of environment build:\r\n```bash\r\npremake5 gmake\r\n```\r\nNote: If you use `premake5` from the `build` directory you should run the executable from the main directory by moving to this directory and refencing the premake executable as such:\r\n```bash\r\n./build/premake5 gmake\r\n```\r\n\r\nThis will build the project using the `premake5.lua` configuration file from the main directory.','',6),
(24,7,'Project Setup','<p id=\"bkmrk-now-we%27ll-go-through\">Now we\'ll go through the setup process.</p>\n<p id=\"bkmrk-most-of-the-setup-is\">Most of the setup is based on <a href=\"https://github.com/raylib-extras/raylib-quickstart\" title=\"RayLib\'s Quickstart Project\">RayLib\'s Quickstart Project</a></p>\n<h4 id=\"bkmrk-requirements\">Requirements</h4>\n<ul id=\"bkmrk-build-tools-%28such-as\">\n<li>Build Tools (Such as Make, MinGW, VS Builder, etc...)</li>\n<li>Premake5 (Included in <strong>build</strong> directory)</li>\n</ul>\n<h4 id=\"bkmrk-add-project\">Add Project</h4>\n<p id=\"bkmrk-before-building-the-\">Before building the environment we should create a new project.</p>\n<p id=\"bkmrk-clone-the-repository\">Clone the repository to your local machine.</p>\n<p id=\"bkmrk-go-to-premake5.lua-f\">Go to <strong>premake5.lua</strong> file in the repository and add the following lines:</p>\n<pre id=\"bkmrk----%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D\"><code class=\"language-lua\">    -- ========================================================\n    -- PROJECT 3: THE GAME (Executable)\n    -- ========================================================\n    project (workspaceName)\n        kind \"ConsoleApp\"\n        language \"C++\"\n        targetdir \"bin/%{cfg.buildcfg}\"\n        objdir \"obj/%{cfg.buildcfg}/Game\"\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\n            kind \"WindowedApp\"\n            buildoptions { \"-Wl,--subsystem,windows\" }\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\n            kind \"WindowedApp\"\n            entrypoint \"mainCRTStartup\"\n\n        filter \"action:vs*\"\n            debugdir \"$(SolutionDir)\"\n        filter {}\n        \n        vpaths \n        {\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\n        }\n\n        -- Grab source code ONLY from the Game folder\n        files {\n            \"Game/src/**.c\",\n            \"Game/src/**.cpp\",\n            \"Game/include/**.h\", \n            \"Game/include/**.hpp\"\n        }\n        \n        filter {\"system:windows\", \"action:vs*\"}\n            files {\"Game/resources/**\"}\n        filter{}\n        \n        -- The Game needs to see the Engine\'s headers!\n        includedirs { \n            \"Engine/include\",\n            \"Game/include\",\n            \"external/glm\", \n            raylib_dir .. \"/src\" \n        }\n\n        -- LINKING: The Game links to the Engine AND Raylib\n        links {\"BSPEngine\", \"raylib\"}\n\n        cdialect \"C17\"\n        cppdialect \"C++17\"\n        platform_defines()\n\n        filter \"action:vs*\"\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\n            characterset (\"Unicode\")\n            buildoptions { \"/Zc:__cplusplus\" }\n\n        -- OS SPECIFIC SYSTEM LINKS\n        filter \"system:windows\"\n            defines{\"_WIN32\"}\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\n            libdirs {\"bin/%{cfg.buildcfg}\"}\n\n        filter \"system:linux\"\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\n\n        filter {\"system:linux\", \"options:wayland=off\"}\n            links {\"X11\"}\n\n        filter {\"system:linux\", \"options:wayland=on\"}\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\n\n        filter \"system:macosx\"\n            buildoptions { \"-stdlib=libc++\" }\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\n        filter{}\n\n</code></pre>\n<p id=\"bkmrk-make-sure-that-you-r\">Make sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a <code>src</code> (<code>include</code> and `resources are recommended too).</p>\n<h4 id=\"bkmrk-build-environment\">Build Environment</h4>\n<p id=\"bkmrk-to-build-the-project\">To build the project\'s environment you should use PreMake. To run PreMake for your environment, check out the build section<br>\nin <a href=\"https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files\" title=\"RayLib\'s Build Quickstart Page\">RayLib\'s Quickstart Page</a>.</p>\n<p id=\"bkmrk-example-of-environme\">Example of environment build:</p>\n<pre id=\"bkmrk-premake5-gmake\"><code class=\"language-bash\">premake5 gmake\n</code></pre>\n<p id=\"bkmrk-note%3A-if-you-use-pre\"><strong>Note:</strong> If you use <code>premake5</code> from the <code>build</code> directory you should run the executable from the main directory by moving to this directory and refencing the premake executable as such:</p>\n<pre id=\"bkmrk-.%2Fbuild%2Fpremake5-gma\"><code class=\"language-bash\">./build/premake5 gmake\n</code></pre>\n<p id=\"bkmrk-this-will-build-the-\">This will build the project using the <code>premake5.lua</code> configuration file from the main directory.</p>\n<p id=\"bkmrk-important-note%3A-make\"><strong><strong>Important Note:</strong></strong> Make sure you run environment build everytime you want to add code file to your project.</p>\n<h4 id=\"bkmrk-build-the-project\">Build the Project</h4>\n<p id=\"bkmrk-note%3A-in-this-articl\"><strong>Note</strong>: In this article we assume you have <code>make</code> on your machine. Meaning, it haven\'t been tested on Visual Studio environment and such.</p>\n<p id=\"bkmrk-to-build-the-project-1\">To build the project, just use the following command in the main directory:</p>\n<pre id=\"bkmrk-make\"><code class=\"language-bash\">make\n</code></pre>\n<p id=\"bkmrk-for-now-it-won%27t-do-\">For now it won\'t do much because we haven\'t created any code file, in the next page we\'ll learn how to create and run an example game.</p>\n','Now we\'ll go through the setup process.\nMost of the setup is based on RayLib\'s Quickstart Project\nRequirements\n\nBuild Tools (Such as Make, MinGW, VS Builder, etc...)\nPremake5 (Included in build directory)\n\nAdd Project\nBefore building the environment we should create a new project.\nClone the repository to your local machine.\nGo to premake5.lua file in the repository and add the following lines:\n    -- ========================================================\n    -- PROJECT 3: THE GAME (Executable)\n    -- ========================================================\n    project (workspaceName)\n        kind \"ConsoleApp\"\n        language \"C++\"\n        targetdir \"bin/%{cfg.buildcfg}\"\n        objdir \"obj/%{cfg.buildcfg}/Game\"\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\n            kind \"WindowedApp\"\n            buildoptions { \"-Wl,--subsystem,windows\" }\n\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\n            kind \"WindowedApp\"\n            entrypoint \"mainCRTStartup\"\n\n        filter \"action:vs*\"\n            debugdir \"$(SolutionDir)\"\n        filter {}\n        \n        vpaths \n        {\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\n        }\n\n        -- Grab source code ONLY from the Game folder\n        files {\n            \"Game/src/**.c\",\n            \"Game/src/**.cpp\",\n            \"Game/include/**.h\", \n            \"Game/include/**.hpp\"\n        }\n        \n        filter {\"system:windows\", \"action:vs*\"}\n            files {\"Game/resources/**\"}\n        filter{}\n        \n        -- The Game needs to see the Engine\'s headers!\n        includedirs { \n            \"Engine/include\",\n            \"Game/include\",\n            \"external/glm\", \n            raylib_dir .. \"/src\" \n        }\n\n        -- LINKING: The Game links to the Engine AND Raylib\n        links {\"BSPEngine\", \"raylib\"}\n\n        cdialect \"C17\"\n        cppdialect \"C++17\"\n        platform_defines()\n\n        filter \"action:vs*\"\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\n            characterset (\"Unicode\")\n            buildoptions { \"/Zc:__cplusplus\" }\n\n        -- OS SPECIFIC SYSTEM LINKS\n        filter \"system:windows\"\n            defines{\"_WIN32\"}\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\n            libdirs {\"bin/%{cfg.buildcfg}\"}\n\n        filter \"system:linux\"\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\n\n        filter {\"system:linux\", \"options:wayland=off\"}\n            links {\"X11\"}\n\n        filter {\"system:linux\", \"options:wayland=on\"}\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\n\n        filter \"system:macosx\"\n            buildoptions { \"-stdlib=libc++\" }\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\n        filter{}\n\n\nMake sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a src (include and `resources are recommended too).\nBuild Environment\nTo build the project\'s environment you should use PreMake. To run PreMake for your environment, check out the build section\nin RayLib\'s Quickstart Page.\nExample of environment build:\npremake5 gmake\n\nNote: If you use premake5 from the build directory you should run the executable from the main directory by moving to this directory and refencing the premake executable as such:\n./build/premake5 gmake\n\nThis will build the project using the premake5.lua configuration file from the main directory.\nImportant Note: Make sure you run environment build everytime you want to add code file to your project.\nBuild the Project\nNote: In this article we assume you have make on your machine. Meaning, it haven\'t been tested on Visual Studio environment and such.\nTo build the project, just use the following command in the main directory:\nmake\n\nFor now it won\'t do much because we haven\'t created any code file, in the next page we\'ll learn how to create and run an example game.\n',1,'2026-05-05 05:57:14','2026-05-05 05:57:14','project-setup','getting-started','version','Now we\'ll go through the setup process.\r\n\r\nMost of the setup is based on [RayLib\'s Quickstart Project](https://github.com/raylib-extras/raylib-quickstart \"RayLib\'s Quickstart Project\")\r\n\r\n#### Requirements\r\n\r\n- Build Tools (Such as Make, MinGW, VS Builder, etc...)\r\n- Premake5 (Included in **build** directory)\r\n\r\n#### Add Project\r\n\r\nBefore building the environment we should create a new project.\r\n\r\nClone the repository to your local machine.\r\n\r\nGo to **premake5.lua** file in the repository and add the following lines:\r\n\r\n```lua\r\n    -- ========================================================\r\n    -- PROJECT 3: THE GAME (Executable)\r\n    -- ========================================================\r\n    project (workspaceName)\r\n        kind \"ConsoleApp\"\r\n        language \"C++\"\r\n        targetdir \"bin/%{cfg.buildcfg}\"\r\n        objdir \"obj/%{cfg.buildcfg}/Game\"\r\n\r\n        filter {\"system:windows\", \"configurations:Release\", \"action:gmake*\"}\r\n            kind \"WindowedApp\"\r\n            buildoptions { \"-Wl,--subsystem,windows\" }\r\n\r\n        filter {\"system:windows\", \"configurations:Release\", \"action:vs*\"}\r\n            kind \"WindowedApp\"\r\n            entrypoint \"mainCRTStartup\"\r\n\r\n        filter \"action:vs*\"\r\n            debugdir \"$(SolutionDir)\"\r\n        filter {}\r\n        \r\n        vpaths \r\n        {\r\n            [\"Header Files/*\"] = { \"Game/include/**.h\", \"Game/include/**.hpp\" },\r\n            [\"Source Files/*\"] = { \"Game/src/**.c\", \"Game/src/**.cpp\" },\r\n            [\"Game Resource Files/*\"] = { \"Game/resources/**\" }\r\n        }\r\n\r\n        -- Grab source code ONLY from the Game folder\r\n        files {\r\n            \"Game/src/**.c\",\r\n            \"Game/src/**.cpp\",\r\n            \"Game/include/**.h\", \r\n            \"Game/include/**.hpp\"\r\n        }\r\n        \r\n        filter {\"system:windows\", \"action:vs*\"}\r\n            files {\"Game/resources/**\"}\r\n        filter{}\r\n        \r\n        -- The Game needs to see the Engine\'s headers!\r\n        includedirs { \r\n            \"Engine/include\",\r\n            \"Game/include\",\r\n            \"external/glm\", \r\n            raylib_dir .. \"/src\" \r\n        }\r\n\r\n        -- LINKING: The Game links to the Engine AND Raylib\r\n        links {\"BSPEngine\", \"raylib\"}\r\n\r\n        cdialect \"C17\"\r\n        cppdialect \"C++17\"\r\n        platform_defines()\r\n\r\n        filter \"action:vs*\"\r\n            defines{\"_WINSOCK_DEPRECATED_NO_WARNINGS\", \"_CRT_SECURE_NO_WARNINGS\"}\r\n            characterset (\"Unicode\")\r\n            buildoptions { \"/Zc:__cplusplus\" }\r\n\r\n        -- OS SPECIFIC SYSTEM LINKS\r\n        filter \"system:windows\"\r\n            defines{\"_WIN32\"}\r\n            links {\"winmm\", \"gdi32\", \"opengl32\"}\r\n            libdirs {\"bin/%{cfg.buildcfg}\"}\r\n\r\n        filter \"system:linux\"\r\n            links {\"stdc++\", \"pthread\", \"m\", \"dl\", \"rt\"}\r\n\r\n        filter {\"system:linux\", \"options:wayland=off\"}\r\n            links {\"X11\"}\r\n\r\n        filter {\"system:linux\", \"options:wayland=on\"}\r\n            links {\"wayland-client\", \"wayland-cursor\", \"wayland-egl\", \"xkbcommon\"}\r\n\r\n        filter \"system:macosx\"\r\n            buildoptions { \"-stdlib=libc++\" }\r\n            links {\"c++\", \"OpenGL.framework\", \"Cocoa.framework\", \"IOKit.framework\", \"CoreFoundation.framework\", \"CoreAudio.framework\", \"CoreVideo.framework\", \"AudioToolbox.framework\"}\r\n        filter{}\r\n\r\n```\r\n\r\nMake sure that you replace \"Game\" with your project directory name. Also, make sure that the project directory has at list a `src` (`include` and `resources are recommended too).\r\n\r\n#### Build Environment\r\n\r\nTo build the project\'s environment you should use PreMake. To run PreMake for your environment, check out the build section  \r\nin [RayLib\'s Quickstart Page](https://github.com/raylib-extras/raylib-quickstart#:~:text=MacOS-,VSCode%20Users%20(all%20platforms),you%20are%20good%20to%20go,-Output%20files \"RayLib\'s Build Quickstart Page\").\r\n\r\nExample of environment build:\r\n```bash\r\npremake5 gmake\r\n```\r\n**Note:** If you use `premake5` from the `build` directory you should run the executable from the main directory by moving to this directory and refencing the premake executable as such:\r\n```bash\r\n./build/premake5 gmake\r\n```\r\n\r\nThis will build the project using the `premake5.lua` configuration file from the main directory.\r\n\r\n****Important Note:**** Make sure you run environment build everytime you want to add code file to your project.\r\n\r\n#### Build the Project\r\n**Note**: In this article we assume you have `make` on your machine. Meaning, it haven\'t been tested on Visual Studio environment and such.\r\n\r\nTo build the project, just use the following command in the main directory:\r\n```bash\r\nmake\r\n```\r\n\r\nFor now it won\'t do much because we haven\'t created any code file, in the next page we\'ll learn how to create and run an example game.','',7),
(25,10,'Creating a Simple Game','','',1,'2026-05-05 05:58:21','2026-05-05 05:58:21','creating-a-simple-game','getting-started','version','','Initial publish',1),
(27,10,'Creating a Simple Game','<h4 id=\"bkmrk-introduction\">Introduction</h4>\n<p id=\"bkmrk-we%27re-going-to-creat\">We\'re going to create a simple game only in our <code>main.cpp</code> file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.</p>\n<p id=\"bkmrk-all-of-the-used-reso\">All of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.</p>\n<p id=\"bkmrk-we%27ll-walk-through-e\">We\'ll walk through each step of creating the engine.</p>\n<h4 id=\"bkmrk-include-headers\">Include Headers</h4>\n<pre id=\"bkmrk-%2F%2F-standard-printing\"><code class=\"language-c++\">// Standard printing (for debugging)\n#include &lt;iostream&gt;\n\n// Engine Cores\n#include &lt;bsp/handler.h&gt;\n#include &lt;render/handler.h&gt;\n#include &lt;input/handler.h&gt;\n\n// Game Camera\n#include &lt;bsp/camera.h&gt;\n\n// Example level for testing\n#include &lt;test/level.h&gt;\n\n// raylib related code\n#include &lt;raylib.h&gt;\n#include &lt;resource_dir.h&gt;\n\n</code></pre>\n','Introduction\nWe\'re going to create a simple game only in our main.cpp file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\nWe\'ll walk through each step of creating the engine.\nInclude Headers\n// Standard printing (for debugging)\n#include <iostream>\n\n// Engine Cores\n#include <bsp/handler.h>\n#include <render/handler.h>\n#include <input/handler.h>\n\n// Game Camera\n#include <bsp/camera.h>\n\n// Example level for testing\n#include <test/level.h>\n\n// raylib related code\n#include <raylib.h>\n#include <resource_dir.h>\n\n\n',1,'2026-05-05 06:21:35','2026-05-05 06:21:35','creating-a-simple-game','getting-started','version','#### Introduction\r\nWe\'re going to create a simple game only in our `main.cpp` file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\r\n\r\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\r\n\r\nWe\'ll walk through each step of creating the engine.\r\n\r\n#### Include Headers\r\n```c++\r\n// Standard printing (for debugging)\r\n#include <iostream>\r\n\r\n// Engine Cores\r\n#include <bsp/handler.h>\r\n#include <render/handler.h>\r\n#include <input/handler.h>\r\n\r\n// Game Camera\r\n#include <bsp/camera.h>\r\n\r\n// Example level for testing\r\n#include <test/level.h>\r\n\r\n// raylib related code\r\n#include <raylib.h>\r\n#include <resource_dir.h>\r\n\r\n```','',2),
(29,10,'Creating a Simple Game','<h4 id=\"bkmrk-introduction\">Introduction</h4>\n<p id=\"bkmrk-we%27re-going-to-creat\">We\'re going to create a simple game only in our <code>main.cpp</code> file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.</p>\n<p id=\"bkmrk-all-of-the-used-reso\">All of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.</p>\n<p id=\"bkmrk-we%27ll-walk-through-e\">We\'ll walk through each step of creating the engine.</p>\n<h4 id=\"bkmrk-include-headers\">Include Headers</h4>\n<pre id=\"bkmrk-%2F%2F-1.-standard-io-st\"><code class=\"language-c++\">// 1. Standard IO Stream\n#include &lt;iostream&gt;\n\n// 2. Engine Cores\n#include &lt;bsp/handler.h&gt;\n#include &lt;render/handler.h&gt;\n#include &lt;input/handler.h&gt;\n\n// 3. Game Camera\n#include &lt;bsp/camera.h&gt;\n\n// 4. Example Level\n#include &lt;test/level.h&gt;\n\n// 5. RayLib-Related Code\n#include &lt;raylib.h&gt;\n#include &lt;resource_dir.h&gt;\n\n</code></pre>\n<ol id=\"bkmrk-standard-io-stream--\">\n<li>Standard IO Stream - Debugging</li>\n<li>Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters</li>\n<li>Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)</li>\n<li>Example Level - Provided by the engine for testing</li>\n<li>RayLib-Related Code - For basic configurations (such as window and <code>resources</code> folder finding)</li>\n</ol>\n','Introduction\nWe\'re going to create a simple game only in our main.cpp file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\nWe\'ll walk through each step of creating the engine.\nInclude Headers\n// 1. Standard IO Stream\n#include <iostream>\n\n// 2. Engine Cores\n#include <bsp/handler.h>\n#include <render/handler.h>\n#include <input/handler.h>\n\n// 3. Game Camera\n#include <bsp/camera.h>\n\n// 4. Example Level\n#include <test/level.h>\n\n// 5. RayLib-Related Code\n#include <raylib.h>\n#include <resource_dir.h>\n\n\n\nStandard IO Stream - Debugging\nEngine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\nGame Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\nExample Level - Provided by the engine for testing\nRayLib-Related Code - For basic configurations (such as window and resources folder finding)\n\n',1,'2026-05-05 06:30:26','2026-05-05 06:30:26','creating-a-simple-game','getting-started','version','#### Introduction\r\nWe\'re going to create a simple game only in our `main.cpp` file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\r\n\r\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\r\n\r\nWe\'ll walk through each step of creating the engine.\r\n\r\n#### Include Headers\r\n```c++\r\n// 1. Standard IO Stream\r\n#include <iostream>\r\n\r\n// 2. Engine Cores\r\n#include <bsp/handler.h>\r\n#include <render/handler.h>\r\n#include <input/handler.h>\r\n\r\n// 3. Game Camera\r\n#include <bsp/camera.h>\r\n\r\n// 4. Example Level\r\n#include <test/level.h>\r\n\r\n// 5. RayLib-Related Code\r\n#include <raylib.h>\r\n#include <resource_dir.h>\r\n\r\n```\r\n1. Standard IO Stream - Debugging\r\n2. Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\r\n3. Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\r\n4. Example Level - Provided by the engine for testing\r\n5. RayLib-Related Code - For basic configurations (such as window and `resources` folder finding)','',3),
(31,10,'Creating a Simple Game','<h4 id=\"bkmrk-introduction\">Introduction</h4>\n<p id=\"bkmrk-we%27re-going-to-creat\">We\'re going to create a simple game only in our <code>main.cpp</code> file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.</p>\n<p id=\"bkmrk-all-of-the-used-reso\">All of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.</p>\n<p id=\"bkmrk-we%27ll-walk-through-e\">We\'ll walk through each step of creating the engine.</p>\n<h4 id=\"bkmrk-include-headers\">Include Headers</h4>\n<pre id=\"bkmrk-%2F%2F-1.-standard-io-st\"><code class=\"language-c++\">// 1. Standard IO Stream\n#include &lt;iostream&gt;\n\n// 2. Engine Cores\n#include &lt;bsp/handler.h&gt;\n#include &lt;render/handler.h&gt;\n#include &lt;input/handler.h&gt;\n\n// 3. Game Camera\n#include &lt;bsp/camera.h&gt;\n\n// 4. Example Level\n#include &lt;test/level.h&gt;\n\n// 5. RayLib-Related Code\n#include &lt;raylib.h&gt;\n#include &lt;resource_dir.h&gt;\n\n</code></pre>\n<ol id=\"bkmrk-standard-io-stream--\">\n<li>Standard IO Stream - Debugging</li>\n<li>Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters</li>\n<li>Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)</li>\n<li>Example Level - Provided by the engine for testing</li>\n<li>RayLib-Related Code - For basic configurations (such as window and <code>resources</code> folder finding)</li>\n</ol>\n<h4 id=\"bkmrk-raylib-initializatio\">RayLib Initializations</h4>\n<h4 id=\"bkmrk-engine-initializatio\">Engine Initializations</h4>\n<h4 id=\"bkmrk-resources-loading\">Resources Loading</h4>\n<h4 id=\"bkmrk-delta-time-clamp-pre\">Delta-Time Clamp Prevention</h4>\n<h4 id=\"bkmrk-main-game-loop-%26-win\">Main Game Loop &amp; Window Management</h4>\n','Introduction\nWe\'re going to create a simple game only in our main.cpp file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\nWe\'ll walk through each step of creating the engine.\nInclude Headers\n// 1. Standard IO Stream\n#include <iostream>\n\n// 2. Engine Cores\n#include <bsp/handler.h>\n#include <render/handler.h>\n#include <input/handler.h>\n\n// 3. Game Camera\n#include <bsp/camera.h>\n\n// 4. Example Level\n#include <test/level.h>\n\n// 5. RayLib-Related Code\n#include <raylib.h>\n#include <resource_dir.h>\n\n\n\nStandard IO Stream - Debugging\nEngine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\nGame Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\nExample Level - Provided by the engine for testing\nRayLib-Related Code - For basic configurations (such as window and resources folder finding)\n\nRayLib Initializations\nEngine Initializations\nResources Loading\nDelta-Time Clamp Prevention\nMain Game Loop & Window Management\n',1,'2026-05-05 06:33:28','2026-05-05 06:33:28','creating-a-simple-game','getting-started','version','#### Introduction\r\nWe\'re going to create a simple game only in our `main.cpp` file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\r\n\r\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\r\n\r\nWe\'ll walk through each step of creating the engine.\r\n\r\n#### Include Headers\r\n```c++\r\n// 1. Standard IO Stream\r\n#include <iostream>\r\n\r\n// 2. Engine Cores\r\n#include <bsp/handler.h>\r\n#include <render/handler.h>\r\n#include <input/handler.h>\r\n\r\n// 3. Game Camera\r\n#include <bsp/camera.h>\r\n\r\n// 4. Example Level\r\n#include <test/level.h>\r\n\r\n// 5. RayLib-Related Code\r\n#include <raylib.h>\r\n#include <resource_dir.h>\r\n\r\n```\r\n1. Standard IO Stream - Debugging\r\n2. Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\r\n3. Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\r\n4. Example Level - Provided by the engine for testing\r\n5. RayLib-Related Code - For basic configurations (such as window and `resources` folder finding)\r\n\r\n#### RayLib Initializations\r\n\r\n#### Engine Initializations\r\n\r\n#### Resources Loading\r\n\r\n#### Delta-Time Clamp Prevention\r\n\r\n#### Main Game Loop & Window Management','',4),
(33,10,'Creating a Simple Game','<h4 id=\"bkmrk-introduction\">Introduction</h4>\n<p id=\"bkmrk-we%27re-going-to-creat\">We\'re going to create a simple game only in our <code>main.cpp</code> file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.</p>\n<p id=\"bkmrk-all-of-the-used-reso\">All of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.</p>\n<p id=\"bkmrk-we%27ll-walk-through-e\">We\'ll walk through each step of creating the engine.</p>\n<h4 id=\"bkmrk-include-headers\">Include Headers</h4>\n<pre id=\"bkmrk-%2F%2F-1.-standard-io-st\"><code class=\"language-c++\">// 1. Standard IO Stream\n#include &lt;iostream&gt;\n\n// 2. Engine Cores\n#include &lt;bsp/handler.h&gt;\n#include &lt;render/handler.h&gt;\n#include &lt;input/handler.h&gt;\n\n// 3. Game Camera\n#include &lt;bsp/camera.h&gt;\n\n// 4. Example Level\n#include &lt;test/level.h&gt;\n\n// 5. RayLib-Related Code\n#include &lt;raylib.h&gt;\n#include &lt;resource_dir.h&gt;\n\n</code></pre>\n<ol id=\"bkmrk-standard-io-stream--\">\n<li>Standard IO Stream - Debugging</li>\n<li>Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters</li>\n<li>Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)</li>\n<li>Example Level - Provided by the engine for testing</li>\n<li>RayLib-Related Code - For basic configurations (such as window and <code>resources</code> folder finding)</li>\n</ol>\n<p id=\"bkmrk-from-now-on-all-of-t\">From now on all of the code will be placed in the main function:</p>\n<pre id=\"bkmrk-int-main-%28%29-%7B-...-yo\"><code class=\"language-c++\">int main () {\n  ... Your code ...\n}\n</code></pre>\n<h4 id=\"bkmrk-raylib-initializatio\">RayLib Initializations</h4>\n<pre id=\"bkmrk-%2F%2F-optional%3A-tell-th\"><code class=\"language-c++\">  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\n</code></pre>\n<h4 id=\"bkmrk-engine-initializatio\">Engine Initializations</h4>\n<pre id=\"bkmrk-%23%23%23%23-resources-loadi\"><code class=\"language-c++\">\n#### Resources Loading\n\n#### Delta-Time Clamp Prevention\n\n#### Main Game Loop &amp; Window Management\n</code></pre>\n','Introduction\nWe\'re going to create a simple game only in our main.cpp file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\nWe\'ll walk through each step of creating the engine.\nInclude Headers\n// 1. Standard IO Stream\n#include <iostream>\n\n// 2. Engine Cores\n#include <bsp/handler.h>\n#include <render/handler.h>\n#include <input/handler.h>\n\n// 3. Game Camera\n#include <bsp/camera.h>\n\n// 4. Example Level\n#include <test/level.h>\n\n// 5. RayLib-Related Code\n#include <raylib.h>\n#include <resource_dir.h>\n\n\n\nStandard IO Stream - Debugging\nEngine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\nGame Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\nExample Level - Provided by the engine for testing\nRayLib-Related Code - For basic configurations (such as window and resources folder finding)\n\nFrom now on all of the code will be placed in the main function:\nint main () {\n  ... Your code ...\n}\n\nRayLib Initializations\n  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\n\nEngine Initializations\n\n#### Resources Loading\n\n#### Delta-Time Clamp Prevention\n\n#### Main Game Loop & Window Management\n\n',1,'2026-05-05 06:38:11','2026-05-05 06:38:11','creating-a-simple-game','getting-started','version','#### Introduction\r\nWe\'re going to create a simple game only in our `main.cpp` file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\r\n\r\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\r\n\r\nWe\'ll walk through each step of creating the engine.\r\n\r\n#### Include Headers\r\n```c++\r\n// 1. Standard IO Stream\r\n#include <iostream>\r\n\r\n// 2. Engine Cores\r\n#include <bsp/handler.h>\r\n#include <render/handler.h>\r\n#include <input/handler.h>\r\n\r\n// 3. Game Camera\r\n#include <bsp/camera.h>\r\n\r\n// 4. Example Level\r\n#include <test/level.h>\r\n\r\n// 5. RayLib-Related Code\r\n#include <raylib.h>\r\n#include <resource_dir.h>\r\n\r\n```\r\n1. Standard IO Stream - Debugging\r\n2. Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\r\n3. Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\r\n4. Example Level - Provided by the engine for testing\r\n5. RayLib-Related Code - For basic configurations (such as window and `resources` folder finding)\r\n\r\nFrom now on all of the code will be placed in the main function:\r\n```c++\r\nint main () {\r\n  ... Your code ...\r\n}\r\n```\r\n\r\n#### RayLib Initializations\r\n```c++\r\n  // Optional: Tell the window to use vsync and work on high DPI displays\r\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\r\n\r\n  // Must: Create the window and OpenGL context\r\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\r\n\r\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\r\n  SetTargetFPS(60);\r\n\r\n  // Must: Disable cursor for camera lookaround with 3D Camera\r\n  DisableCursor();\r\n```\r\n\r\n#### Engine Initializations\r\n```c++\r\n\r\n#### Resources Loading\r\n\r\n#### Delta-Time Clamp Prevention\r\n\r\n#### Main Game Loop & Window Management','',5),
(35,10,'Creating a Simple Game','<h4 id=\"bkmrk-introduction\">Introduction</h4>\n<p id=\"bkmrk-we%27re-going-to-creat\">We\'re going to create a simple game only in our <code>main.cpp</code> file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.</p>\n<p id=\"bkmrk-all-of-the-used-reso\">All of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.</p>\n<p id=\"bkmrk-we%27ll-walk-through-e\">We\'ll walk through each step of creating the engine.</p>\n<h4 id=\"bkmrk-include-headers\">Include Headers</h4>\n<pre id=\"bkmrk-%2F%2F-1.-standard-io-st\"><code class=\"language-c++\">// 1. Standard IO Stream\n#include &lt;iostream&gt;\n\n// 2. Engine Cores\n#include &lt;bsp/handler.h&gt;\n#include &lt;render/handler.h&gt;\n#include &lt;input/handler.h&gt;\n\n// 3. Game Camera\n#include &lt;bsp/camera.h&gt;\n\n// 4. Example Level\n#include &lt;test/level.h&gt;\n\n// 5. RayLib-Related Code\n#include &lt;raylib.h&gt;\n#include &lt;resource_dir.h&gt;\n\n</code></pre>\n<ol id=\"bkmrk-standard-io-stream--\">\n<li>Standard IO Stream - Debugging</li>\n<li>Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters</li>\n<li>Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)</li>\n<li>Example Level - Provided by the engine for testing</li>\n<li>RayLib-Related Code - For basic configurations (such as window and <code>resources</code> folder finding)</li>\n</ol>\n<p id=\"bkmrk-from-now-on-all-of-t\">From now on all of the code will be placed in the main function:</p>\n<pre id=\"bkmrk-int-main-%28%29-%7B-...-yo\"><code class=\"language-c++\">int main () {\n  ... Your code ...\n}\n</code></pre>\n<h4 id=\"bkmrk-raylib-initializatio\">RayLib Initializations</h4>\n<pre id=\"bkmrk-%2F%2F-optional%3A-tell-th\"><code class=\"language-c++\">  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\n</code></pre>\n<h4 id=\"bkmrk-engine-initializatio\">Engine Initializations</h4>\n<pre id=\"bkmrk-%2F%2F-set-game-delta-ti\"><code class=\"language-c++\">  // Set Game Delta-Time for fixed camera, world, and objects movement\n  glm::float32_t deltaTime = 0.0f;\n\n  // Create the 3D Camera and locate it in (6, 7) coordinates\n  bsp::Camera camera(glm::vec3(6.0f, CAM_HEIGHT, 7.0f), glm::vec3(0.0f, CAM_HEIGHT, 0.0f), 60.0f);\n\n  // Create Engine Handlers (BSP, rendering, and user input)\n  bsp::Handler bsp_handler;\n  render::Handler render_handler;\n  input::Handler input_handler;\n\n</code></pre>\n<h4 id=\"bkmrk-resources-loading\">Resources Loading</h4>\n<pre id=\"bkmrk-%2F%2F-set-%60game%2Fresourc\"><code class=\"language-c++\">  // Set `Game/resources` as main resources directory for easy load\n  SearchAndSetResourceDir(\"Game/resources\");\n\n  // Load textures using Texture Manager\n  render_handler.load_texture(1, \"Wall1.png\");\n  render_handler.load_texture(2, \"Monster1-north.png\");\n  render_handler.load_texture(3, \"wabbit_alpha.png\");\n\n  // Load Level sectors and segments from example level\n  bsp_handler.load_level(bsp::test_level_sectors);\n\n  // Load calculated sectors and segments by the BSP Handler\n  render_handler.load_segments(bsp_handler.get_segments(), bsp_handler.get_segments(), bsp::test_level_sectors, WINDOW_RESOLUTION);\n\n  // Load sprites for example level\n  render_handler.load_sprites(bsp::test_level_sprites);\n\n</code></pre>\n<h4 id=\"bkmrk-delta-time-clamp-pre\">Delta-Time Clamp Prevention</h4>\n<h4 id=\"bkmrk-main-game-loop-%26-win\">Main Game Loop &amp; Window Management</h4>\n','Introduction\nWe\'re going to create a simple game only in our main.cpp file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\nWe\'ll walk through each step of creating the engine.\nInclude Headers\n// 1. Standard IO Stream\n#include <iostream>\n\n// 2. Engine Cores\n#include <bsp/handler.h>\n#include <render/handler.h>\n#include <input/handler.h>\n\n// 3. Game Camera\n#include <bsp/camera.h>\n\n// 4. Example Level\n#include <test/level.h>\n\n// 5. RayLib-Related Code\n#include <raylib.h>\n#include <resource_dir.h>\n\n\n\nStandard IO Stream - Debugging\nEngine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\nGame Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\nExample Level - Provided by the engine for testing\nRayLib-Related Code - For basic configurations (such as window and resources folder finding)\n\nFrom now on all of the code will be placed in the main function:\nint main () {\n  ... Your code ...\n}\n\nRayLib Initializations\n  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\n\nEngine Initializations\n  // Set Game Delta-Time for fixed camera, world, and objects movement\n  glm::float32_t deltaTime = 0.0f;\n\n  // Create the 3D Camera and locate it in (6, 7) coordinates\n  bsp::Camera camera(glm::vec3(6.0f, CAM_HEIGHT, 7.0f), glm::vec3(0.0f, CAM_HEIGHT, 0.0f), 60.0f);\n\n  // Create Engine Handlers (BSP, rendering, and user input)\n  bsp::Handler bsp_handler;\n  render::Handler render_handler;\n  input::Handler input_handler;\n\n\nResources Loading\n  // Set `Game/resources` as main resources directory for easy load\n  SearchAndSetResourceDir(\"Game/resources\");\n\n  // Load textures using Texture Manager\n  render_handler.load_texture(1, \"Wall1.png\");\n  render_handler.load_texture(2, \"Monster1-north.png\");\n  render_handler.load_texture(3, \"wabbit_alpha.png\");\n\n  // Load Level sectors and segments from example level\n  bsp_handler.load_level(bsp::test_level_sectors);\n\n  // Load calculated sectors and segments by the BSP Handler\n  render_handler.load_segments(bsp_handler.get_segments(), bsp_handler.get_segments(), bsp::test_level_sectors, WINDOW_RESOLUTION);\n\n  // Load sprites for example level\n  render_handler.load_sprites(bsp::test_level_sprites);\n\n\nDelta-Time Clamp Prevention\nMain Game Loop & Window Management\n',1,'2026-05-05 06:43:39','2026-05-05 06:43:39','creating-a-simple-game','getting-started','version','#### Introduction\r\nWe\'re going to create a simple game only in our `main.cpp` file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\r\n\r\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\r\n\r\nWe\'ll walk through each step of creating the engine.\r\n\r\n#### Include Headers\r\n```c++\r\n// 1. Standard IO Stream\r\n#include <iostream>\r\n\r\n// 2. Engine Cores\r\n#include <bsp/handler.h>\r\n#include <render/handler.h>\r\n#include <input/handler.h>\r\n\r\n// 3. Game Camera\r\n#include <bsp/camera.h>\r\n\r\n// 4. Example Level\r\n#include <test/level.h>\r\n\r\n// 5. RayLib-Related Code\r\n#include <raylib.h>\r\n#include <resource_dir.h>\r\n\r\n```\r\n1. Standard IO Stream - Debugging\r\n2. Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\r\n3. Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\r\n4. Example Level - Provided by the engine for testing\r\n5. RayLib-Related Code - For basic configurations (such as window and `resources` folder finding)\r\n\r\nFrom now on all of the code will be placed in the main function:\r\n```c++\r\nint main () {\r\n  ... Your code ...\r\n}\r\n```\r\n\r\n#### RayLib Initializations\r\n```c++\r\n  // Optional: Tell the window to use vsync and work on high DPI displays\r\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\r\n\r\n  // Must: Create the window and OpenGL context\r\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\r\n\r\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\r\n  SetTargetFPS(60);\r\n\r\n  // Must: Disable cursor for camera lookaround with 3D Camera\r\n  DisableCursor();\r\n```\r\n\r\n#### Engine Initializations\r\n```c++\r\n  // Set Game Delta-Time for fixed camera, world, and objects movement\r\n  glm::float32_t deltaTime = 0.0f;\r\n\r\n  // Create the 3D Camera and locate it in (6, 7) coordinates\r\n  bsp::Camera camera(glm::vec3(6.0f, CAM_HEIGHT, 7.0f), glm::vec3(0.0f, CAM_HEIGHT, 0.0f), 60.0f);\r\n\r\n  // Create Engine Handlers (BSP, rendering, and user input)\r\n  bsp::Handler bsp_handler;\r\n  render::Handler render_handler;\r\n  input::Handler input_handler;\r\n\r\n```\r\n\r\n#### Resources Loading\r\n```c++\r\n  // Set `Game/resources` as main resources directory for easy load\r\n  SearchAndSetResourceDir(\"Game/resources\");\r\n\r\n  // Load textures using Texture Manager\r\n  render_handler.load_texture(1, \"Wall1.png\");\r\n  render_handler.load_texture(2, \"Monster1-north.png\");\r\n  render_handler.load_texture(3, \"wabbit_alpha.png\");\r\n\r\n  // Load Level sectors and segments from example level\r\n  bsp_handler.load_level(bsp::test_level_sectors);\r\n\r\n  // Load calculated sectors and segments by the BSP Handler\r\n  render_handler.load_segments(bsp_handler.get_segments(), bsp_handler.get_segments(), bsp::test_level_sectors, WINDOW_RESOLUTION);\r\n\r\n  // Load sprites for example level\r\n  render_handler.load_sprites(bsp::test_level_sprites);\r\n\r\n```\r\n\r\n#### Delta-Time Clamp Prevention\r\n\r\n#### Main Game Loop & Window Management','',6),
(37,10,'Creating a Simple Game','<h4 id=\"bkmrk-introduction\">Introduction</h4>\n<p id=\"bkmrk-we%27re-going-to-creat\">We\'re going to create a simple game only in our <code>main.cpp</code> file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.</p>\n<p id=\"bkmrk-all-of-the-used-reso\">All of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.</p>\n<p id=\"bkmrk-we%27ll-walk-through-e\">We\'ll walk through each step of creating the engine.</p>\n<h4 id=\"bkmrk-include-headers\">Include Headers</h4>\n<pre id=\"bkmrk-%2F%2F-1.-standard-io-st\"><code class=\"language-c++\">// 1. Standard IO Stream\n#include &lt;iostream&gt;\n\n// 2. Engine Cores\n#include &lt;bsp/handler.h&gt;\n#include &lt;render/handler.h&gt;\n#include &lt;input/handler.h&gt;\n\n// 3. Game Camera\n#include &lt;bsp/camera.h&gt;\n\n// 4. Example Level\n#include &lt;test/level.h&gt;\n\n// 5. RayLib-Related Code\n#include &lt;raylib.h&gt;\n#include &lt;resource_dir.h&gt;\n\n</code></pre>\n<ol id=\"bkmrk-standard-io-stream--\">\n<li>Standard IO Stream - Debugging</li>\n<li>Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters</li>\n<li>Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)</li>\n<li>Example Level - Provided by the engine for testing</li>\n<li>RayLib-Related Code - For basic configurations (such as window and <code>resources</code> folder finding)</li>\n</ol>\n<p id=\"bkmrk-from-now-on-all-of-t\">From now on all of the code will be placed in the main function:</p>\n<pre id=\"bkmrk-int-main-%28%29-%7B-...-yo\"><code class=\"language-c++\">int main () {\n  ... Your code ...\n}\n</code></pre>\n<h4 id=\"bkmrk-raylib-initializatio\">RayLib Initializations</h4>\n<pre id=\"bkmrk-%2F%2F-optional%3A-tell-th\"><code class=\"language-c++\">  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\n</code></pre>\n<h4 id=\"bkmrk-engine-initializatio\">Engine Initializations</h4>\n<pre id=\"bkmrk-%2F%2F-set-game-delta-ti\"><code class=\"language-c++\">  // Set Game Delta-Time for fixed camera, world, and objects movement\n  glm::float32_t deltaTime = 0.0f;\n\n  // Create the 3D Camera and locate it in (6, 7) coordinates\n  bsp::Camera camera(glm::vec3(6.0f, CAM_HEIGHT, 7.0f), glm::vec3(0.0f, CAM_HEIGHT, 0.0f), 60.0f);\n\n  // Create Engine Handlers (BSP, rendering, and user input)\n  bsp::Handler bsp_handler;\n  render::Handler render_handler;\n  input::Handler input_handler;\n\n</code></pre>\n<h4 id=\"bkmrk-resources-loading\">Resources Loading</h4>\n<pre id=\"bkmrk-%2F%2F-set-%60game%2Fresourc\"><code class=\"language-c++\">  // Set `Game/resources` as main resources directory for easy load\n  SearchAndSetResourceDir(\"Game/resources\");\n\n  // Load textures using Texture Manager\n  render_handler.load_texture(1, \"Wall1.png\");\n  render_handler.load_texture(2, \"Monster1-north.png\");\n  render_handler.load_texture(3, \"wabbit_alpha.png\");\n\n  // Load Level sectors and segments from example level\n  bsp_handler.load_level(bsp::test_level_sectors);\n\n  // Load calculated sectors and segments by the BSP Handler\n  render_handler.load_segments(bsp_handler.get_segments(), bsp_handler.get_segments(), bsp::test_level_sectors, WINDOW_RESOLUTION);\n\n  // Load sprites for example level\n  render_handler.load_sprites(bsp::test_level_sprites);\n\n</code></pre>\n<h4 id=\"bkmrk-delta-time-clamp-pre\">Delta-Time Clamp Prevention (recommended)</h4>\n<p id=\"bkmrk-first-we%27ll-add-the-\">First we\'ll add the function declaration at the top of the file below the includes:</p>\n<pre id=\"bkmrk-void-prevent_dt_clam\"><code class=\"language-c++\">void prevent_dt_clamp(glm::float32_t&amp; deltaTime);\n</code></pre>\n<p id=\"bkmrk-now-below-the-main-f\">Now below the main function we\'ll add this:</p>\n<pre id=\"bkmrk-void-prevent_dt_clam-1\"><code class=\"language-c++\">void prevent_dt_clamp(glm::float32_t&amp; deltaTime) {\n  if (deltaTime &gt; 0.05f) {\n    deltaTime = 0.0166f; \n  }\n}\n\n</code></pre>\n<p id=\"bkmrk-we%27ll-use-it-soon.\">We\'ll use it soon.</p>\n<h4 id=\"bkmrk-main-game-loop-%26-win\">Main Game Loop &amp; Window Management</h4>\n<pre id=\"bkmrk-%2F%2F-game-loop-%28run-un\"><code class=\"language-c++\">  // Game Loop (run until the window is closed)\n  while (!WindowShouldClose())\n  {\n    // Update and calculate Delta-Time:\n    deltaTime = GetFrameTime();\n    prevent_dt_clamp(deltaTime);\n    camera.pre_update(deltaTime);\n    input_handler.update(camera, render_handler.get_map_renderer());\n    \n    // Ask the BSP tree what is nearby\n    std::vector&lt;bsp::Sector&gt; nearby_sectors = bsp_handler.get_nearby_sectors(\n        camera.get_pos_2d(), \n        camera.get_player_radius()\n    );\n\n    // Update Camera, BSP Tree, and BSP Traverser \n    camera.update(deltaTime, nearby_sectors);\n    bsp_handler.update(camera.get_pos_2d());\n\n    // Render Everything\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\n  }\n</code></pre>\n<p id=\"bkmrk-at-the-end-of-the-ma\">At the end of the main function add this:</p>\n<pre id=\"bkmrk-%2F%2F-destroy-the-windo\"><code class=\"language-c++\">  // Destroy the window and cleanup the OpenGL context\n  CloseWindow();\n  return 0;\n</code></pre>\n','Introduction\nWe\'re going to create a simple game only in our main.cpp file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\nWe\'ll walk through each step of creating the engine.\nInclude Headers\n// 1. Standard IO Stream\n#include <iostream>\n\n// 2. Engine Cores\n#include <bsp/handler.h>\n#include <render/handler.h>\n#include <input/handler.h>\n\n// 3. Game Camera\n#include <bsp/camera.h>\n\n// 4. Example Level\n#include <test/level.h>\n\n// 5. RayLib-Related Code\n#include <raylib.h>\n#include <resource_dir.h>\n\n\n\nStandard IO Stream - Debugging\nEngine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\nGame Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\nExample Level - Provided by the engine for testing\nRayLib-Related Code - For basic configurations (such as window and resources folder finding)\n\nFrom now on all of the code will be placed in the main function:\nint main () {\n  ... Your code ...\n}\n\nRayLib Initializations\n  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\n\nEngine Initializations\n  // Set Game Delta-Time for fixed camera, world, and objects movement\n  glm::float32_t deltaTime = 0.0f;\n\n  // Create the 3D Camera and locate it in (6, 7) coordinates\n  bsp::Camera camera(glm::vec3(6.0f, CAM_HEIGHT, 7.0f), glm::vec3(0.0f, CAM_HEIGHT, 0.0f), 60.0f);\n\n  // Create Engine Handlers (BSP, rendering, and user input)\n  bsp::Handler bsp_handler;\n  render::Handler render_handler;\n  input::Handler input_handler;\n\n\nResources Loading\n  // Set `Game/resources` as main resources directory for easy load\n  SearchAndSetResourceDir(\"Game/resources\");\n\n  // Load textures using Texture Manager\n  render_handler.load_texture(1, \"Wall1.png\");\n  render_handler.load_texture(2, \"Monster1-north.png\");\n  render_handler.load_texture(3, \"wabbit_alpha.png\");\n\n  // Load Level sectors and segments from example level\n  bsp_handler.load_level(bsp::test_level_sectors);\n\n  // Load calculated sectors and segments by the BSP Handler\n  render_handler.load_segments(bsp_handler.get_segments(), bsp_handler.get_segments(), bsp::test_level_sectors, WINDOW_RESOLUTION);\n\n  // Load sprites for example level\n  render_handler.load_sprites(bsp::test_level_sprites);\n\n\nDelta-Time Clamp Prevention (recommended)\nFirst we\'ll add the function declaration at the top of the file below the includes:\nvoid prevent_dt_clamp(glm::float32_t& deltaTime);\n\nNow below the main function we\'ll add this:\nvoid prevent_dt_clamp(glm::float32_t& deltaTime) {\n  if (deltaTime > 0.05f) {\n    deltaTime = 0.0166f; \n  }\n}\n\n\nWe\'ll use it soon.\nMain Game Loop & Window Management\n  // Game Loop (run until the window is closed)\n  while (!WindowShouldClose())\n  {\n    // Update and calculate Delta-Time:\n    deltaTime = GetFrameTime();\n    prevent_dt_clamp(deltaTime);\n    camera.pre_update(deltaTime);\n    input_handler.update(camera, render_handler.get_map_renderer());\n    \n    // Ask the BSP tree what is nearby\n    std::vector<bsp::Sector> nearby_sectors = bsp_handler.get_nearby_sectors(\n        camera.get_pos_2d(), \n        camera.get_player_radius()\n    );\n\n    // Update Camera, BSP Tree, and BSP Traverser \n    camera.update(deltaTime, nearby_sectors);\n    bsp_handler.update(camera.get_pos_2d());\n\n    // Render Everything\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\n  }\n\nAt the end of the main function add this:\n  // Destroy the window and cleanup the OpenGL context\n  CloseWindow();\n  return 0;\n\n',1,'2026-05-07 13:32:10','2026-05-07 13:32:10','creating-a-simple-game','getting-started','version','#### Introduction\r\nWe\'re going to create a simple game only in our `main.cpp` file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\r\n\r\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\r\n\r\nWe\'ll walk through each step of creating the engine.\r\n\r\n#### Include Headers\r\n```c++\r\n// 1. Standard IO Stream\r\n#include <iostream>\r\n\r\n// 2. Engine Cores\r\n#include <bsp/handler.h>\r\n#include <render/handler.h>\r\n#include <input/handler.h>\r\n\r\n// 3. Game Camera\r\n#include <bsp/camera.h>\r\n\r\n// 4. Example Level\r\n#include <test/level.h>\r\n\r\n// 5. RayLib-Related Code\r\n#include <raylib.h>\r\n#include <resource_dir.h>\r\n\r\n```\r\n1. Standard IO Stream - Debugging\r\n2. Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\r\n3. Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\r\n4. Example Level - Provided by the engine for testing\r\n5. RayLib-Related Code - For basic configurations (such as window and `resources` folder finding)\r\n\r\nFrom now on all of the code will be placed in the main function:\r\n```c++\r\nint main () {\r\n  ... Your code ...\r\n}\r\n```\r\n\r\n#### RayLib Initializations\r\n```c++\r\n  // Optional: Tell the window to use vsync and work on high DPI displays\r\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\r\n\r\n  // Must: Create the window and OpenGL context\r\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\r\n\r\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\r\n  SetTargetFPS(60);\r\n\r\n  // Must: Disable cursor for camera lookaround with 3D Camera\r\n  DisableCursor();\r\n```\r\n\r\n#### Engine Initializations\r\n```c++\r\n  // Set Game Delta-Time for fixed camera, world, and objects movement\r\n  glm::float32_t deltaTime = 0.0f;\r\n\r\n  // Create the 3D Camera and locate it in (6, 7) coordinates\r\n  bsp::Camera camera(glm::vec3(6.0f, CAM_HEIGHT, 7.0f), glm::vec3(0.0f, CAM_HEIGHT, 0.0f), 60.0f);\r\n\r\n  // Create Engine Handlers (BSP, rendering, and user input)\r\n  bsp::Handler bsp_handler;\r\n  render::Handler render_handler;\r\n  input::Handler input_handler;\r\n\r\n```\r\n\r\n#### Resources Loading\r\n```c++\r\n  // Set `Game/resources` as main resources directory for easy load\r\n  SearchAndSetResourceDir(\"Game/resources\");\r\n\r\n  // Load textures using Texture Manager\r\n  render_handler.load_texture(1, \"Wall1.png\");\r\n  render_handler.load_texture(2, \"Monster1-north.png\");\r\n  render_handler.load_texture(3, \"wabbit_alpha.png\");\r\n\r\n  // Load Level sectors and segments from example level\r\n  bsp_handler.load_level(bsp::test_level_sectors);\r\n\r\n  // Load calculated sectors and segments by the BSP Handler\r\n  render_handler.load_segments(bsp_handler.get_segments(), bsp_handler.get_segments(), bsp::test_level_sectors, WINDOW_RESOLUTION);\r\n\r\n  // Load sprites for example level\r\n  render_handler.load_sprites(bsp::test_level_sprites);\r\n\r\n```\r\n\r\n#### Delta-Time Clamp Prevention (recommended)\r\nFirst we\'ll add the function declaration at the top of the file below the includes:\r\n```c++\r\nvoid prevent_dt_clamp(glm::float32_t& deltaTime);\r\n```\r\n\r\nNow below the main function we\'ll add this:\r\n```c++\r\nvoid prevent_dt_clamp(glm::float32_t& deltaTime) {\r\n  if (deltaTime > 0.05f) {\r\n    deltaTime = 0.0166f; \r\n  }\r\n}\r\n\r\n```\r\n\r\nWe\'ll use it soon.\r\n\r\n#### Main Game Loop & Window Management\r\n```c++\r\n  // Game Loop (run until the window is closed)\r\n  while (!WindowShouldClose())\r\n  {\r\n    // Update and calculate Delta-Time:\r\n    deltaTime = GetFrameTime();\r\n    prevent_dt_clamp(deltaTime);\r\n    camera.pre_update(deltaTime);\r\n    input_handler.update(camera, render_handler.get_map_renderer());\r\n    \r\n    // Ask the BSP tree what is nearby\r\n    std::vector<bsp::Sector> nearby_sectors = bsp_handler.get_nearby_sectors(\r\n        camera.get_pos_2d(), \r\n        camera.get_player_radius()\r\n    );\r\n\r\n    // Update Camera, BSP Tree, and BSP Traverser \r\n    camera.update(deltaTime, nearby_sectors);\r\n    bsp_handler.update(camera.get_pos_2d());\r\n\r\n    // Render Everything\r\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\r\n  }\r\n```\r\n\r\nAt the end of the main function add this:\r\n```c++\r\n  // Destroy the window and cleanup the OpenGL context\r\n  CloseWindow();\r\n  return 0;\r\n```','',7),
(39,10,'Creating a Simple Game','<h4 id=\"bkmrk-introduction\">Introduction</h4>\n<p id=\"bkmrk-we%27re-going-to-creat\">We\'re going to create a simple game only in our <code>main.cpp</code> file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.</p>\n<p id=\"bkmrk-all-of-the-used-reso\">All of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.</p>\n<p id=\"bkmrk-we%27ll-walk-through-e\">We\'ll walk through each step of creating the engine.</p>\n<h4 id=\"bkmrk-include-headers\">Include Headers</h4>\n<pre id=\"bkmrk-%2F%2F-1.-standard-io-st\"><code class=\"language-c++\">// 1. Standard IO Stream\n#include &lt;iostream&gt;\n\n// 2. Engine Cores\n#include &lt;bsp/handler.h&gt;\n#include &lt;render/handler.h&gt;\n#include &lt;input/handler.h&gt;\n\n// 3. Game Camera\n#include &lt;bsp/camera.h&gt;\n\n// 4. Example Level\n#include &lt;test/level.h&gt;\n\n// 5. RayLib-Related Code\n#include &lt;raylib.h&gt;\n#include &lt;resource_dir.h&gt;\n\n</code></pre>\n<ol id=\"bkmrk-standard-io-stream--\">\n<li>Standard IO Stream - Debugging</li>\n<li>Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters</li>\n<li>Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)</li>\n<li>Example Level - Provided by the engine for testing</li>\n<li>RayLib-Related Code - For basic configurations (such as window and <code>resources</code> folder finding)</li>\n</ol>\n<p id=\"bkmrk-from-now-on-all-of-t\">From now on all of the code will be placed in the main function:</p>\n<pre id=\"bkmrk-int-main-%28%29-%7B-...-yo\"><code class=\"language-c++\">int main () {\n  ... Your code ...\n}\n</code></pre>\n<h4 id=\"bkmrk-raylib-initializatio\">RayLib Initializations</h4>\n<pre id=\"bkmrk-%2F%2F-optional%3A-tell-th\"><code class=\"language-c++\">  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\n</code></pre>\n<h4 id=\"bkmrk-engine-initializatio\">Engine Initializations</h4>\n<pre id=\"bkmrk-%2F%2F-set-game-delta-ti\"><code class=\"language-c++\">  // Set Game Delta-Time for fixed camera, world, and objects movement\n  glm::float32_t deltaTime = 0.0f;\n\n  // Create the 3D Camera and locate it in (6, 7) coordinates\n  bsp::Camera camera(glm::vec3(6.0f, CAM_HEIGHT, 7.0f), glm::vec3(0.0f, CAM_HEIGHT, 0.0f), 60.0f);\n\n  // Create Engine Handlers (BSP, rendering, and user input)\n  bsp::Handler bsp_handler;\n  render::Handler render_handler;\n  input::Handler input_handler;\n\n</code></pre>\n<h4 id=\"bkmrk-resources-loading\">Resources Loading</h4>\n<pre id=\"bkmrk-%2F%2F-set-%60game%2Fresourc\"><code class=\"language-c++\">  // Set `Game/resources` as main resources directory for easy load\n  SearchAndSetResourceDir(\"Game/resources\");\n\n  // Load textures using Texture Manager\n  render_handler.load_texture(1, \"Wall1.png\");\n  render_handler.load_texture(2, \"Monster1-north.png\");\n  render_handler.load_texture(3, \"wabbit_alpha.png\");\n\n  // Load Level sectors and segments from example level\n  bsp_handler.load_level(bsp::test_level_sectors);\n\n  // Load calculated sectors and segments by the BSP Handler\n  render_handler.load_segments(bsp_handler.get_segments(), bsp_handler.get_segments(), bsp::test_level_sectors, WINDOW_RESOLUTION);\n\n  // Load sprites for example level\n  render_handler.load_sprites(bsp::test_level_sprites);\n\n</code></pre>\n<h4 id=\"bkmrk-delta-time-clamp-pre\">Delta-Time Clamp Prevention (recommended)</h4>\n<p id=\"bkmrk-first-we%27ll-add-the-\">First we\'ll add the function declaration at the top of the file below the includes:</p>\n<pre id=\"bkmrk-void-prevent_dt_clam\"><code class=\"language-c++\">void prevent_dt_clamp(glm::float32_t&amp; deltaTime);\n</code></pre>\n<p id=\"bkmrk-now-below-the-main-f\">Now below the main function we\'ll add this:</p>\n<pre id=\"bkmrk-void-prevent_dt_clam-1\"><code class=\"language-c++\">void prevent_dt_clamp(glm::float32_t&amp; deltaTime) {\n  if (deltaTime &gt; 0.05f) {\n    deltaTime = 0.0166f; \n  }\n}\n\n</code></pre>\n<p id=\"bkmrk-we%27ll-use-it-soon.\">We\'ll use it soon.</p>\n<h4 id=\"bkmrk-main-game-loop-%26-win\">Main Game Loop &amp; Window Management</h4>\n<pre id=\"bkmrk-%2F%2F-game-loop-%28run-un\"><code class=\"language-c++\">  // Game Loop (run until the window is closed)\n  while (!WindowShouldClose())\n  {\n    // Update and calculate Delta-Time:\n    deltaTime = GetFrameTime();\n    prevent_dt_clamp(deltaTime);\n    camera.pre_update(deltaTime);\n    input_handler.update(camera, render_handler.get_map_renderer());\n    \n    // Ask the BSP tree what is nearby\n    std::vector&lt;bsp::Sector&gt; nearby_sectors = bsp_handler.get_nearby_sectors(\n        camera.get_pos_2d(), \n        camera.get_player_radius()\n    );\n\n    // Update Camera, BSP Tree, and BSP Traverser \n    camera.update(deltaTime, nearby_sectors);\n    bsp_handler.update(camera.get_pos_2d());\n\n    // Render Everything\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\n  }\n</code></pre>\n<p id=\"bkmrk-at-the-end-of-the-ma\">At the end of the main function add this:</p>\n<pre id=\"bkmrk-%2F%2F-destroy-the-windo\"><code class=\"language-c++\">  // Destroy the window and cleanup the OpenGL context\n  CloseWindow();\n  return 0;\n</code></pre>\n<p id=\"bkmrk-you-should-see-this-\">You should see this resulting game if done right:</p>\n<pre id=\"bkmrk-%5B%21%5B%5D%28http%3A%2F%2Flocalhos\"><code class=\"language-c++\">[![](http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/image-1778160938534.png)](http://localhost:6875/uploads/images/gallery/2026-05/image-1778160938534.png)\n</code></pre>\n','Introduction\nWe\'re going to create a simple game only in our main.cpp file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\nWe\'ll walk through each step of creating the engine.\nInclude Headers\n// 1. Standard IO Stream\n#include <iostream>\n\n// 2. Engine Cores\n#include <bsp/handler.h>\n#include <render/handler.h>\n#include <input/handler.h>\n\n// 3. Game Camera\n#include <bsp/camera.h>\n\n// 4. Example Level\n#include <test/level.h>\n\n// 5. RayLib-Related Code\n#include <raylib.h>\n#include <resource_dir.h>\n\n\n\nStandard IO Stream - Debugging\nEngine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\nGame Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\nExample Level - Provided by the engine for testing\nRayLib-Related Code - For basic configurations (such as window and resources folder finding)\n\nFrom now on all of the code will be placed in the main function:\nint main () {\n  ... Your code ...\n}\n\nRayLib Initializations\n  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\n\nEngine Initializations\n  // Set Game Delta-Time for fixed camera, world, and objects movement\n  glm::float32_t deltaTime = 0.0f;\n\n  // Create the 3D Camera and locate it in (6, 7) coordinates\n  bsp::Camera camera(glm::vec3(6.0f, CAM_HEIGHT, 7.0f), glm::vec3(0.0f, CAM_HEIGHT, 0.0f), 60.0f);\n\n  // Create Engine Handlers (BSP, rendering, and user input)\n  bsp::Handler bsp_handler;\n  render::Handler render_handler;\n  input::Handler input_handler;\n\n\nResources Loading\n  // Set `Game/resources` as main resources directory for easy load\n  SearchAndSetResourceDir(\"Game/resources\");\n\n  // Load textures using Texture Manager\n  render_handler.load_texture(1, \"Wall1.png\");\n  render_handler.load_texture(2, \"Monster1-north.png\");\n  render_handler.load_texture(3, \"wabbit_alpha.png\");\n\n  // Load Level sectors and segments from example level\n  bsp_handler.load_level(bsp::test_level_sectors);\n\n  // Load calculated sectors and segments by the BSP Handler\n  render_handler.load_segments(bsp_handler.get_segments(), bsp_handler.get_segments(), bsp::test_level_sectors, WINDOW_RESOLUTION);\n\n  // Load sprites for example level\n  render_handler.load_sprites(bsp::test_level_sprites);\n\n\nDelta-Time Clamp Prevention (recommended)\nFirst we\'ll add the function declaration at the top of the file below the includes:\nvoid prevent_dt_clamp(glm::float32_t& deltaTime);\n\nNow below the main function we\'ll add this:\nvoid prevent_dt_clamp(glm::float32_t& deltaTime) {\n  if (deltaTime > 0.05f) {\n    deltaTime = 0.0166f; \n  }\n}\n\n\nWe\'ll use it soon.\nMain Game Loop & Window Management\n  // Game Loop (run until the window is closed)\n  while (!WindowShouldClose())\n  {\n    // Update and calculate Delta-Time:\n    deltaTime = GetFrameTime();\n    prevent_dt_clamp(deltaTime);\n    camera.pre_update(deltaTime);\n    input_handler.update(camera, render_handler.get_map_renderer());\n    \n    // Ask the BSP tree what is nearby\n    std::vector<bsp::Sector> nearby_sectors = bsp_handler.get_nearby_sectors(\n        camera.get_pos_2d(), \n        camera.get_player_radius()\n    );\n\n    // Update Camera, BSP Tree, and BSP Traverser \n    camera.update(deltaTime, nearby_sectors);\n    bsp_handler.update(camera.get_pos_2d());\n\n    // Render Everything\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\n  }\n\nAt the end of the main function add this:\n  // Destroy the window and cleanup the OpenGL context\n  CloseWindow();\n  return 0;\n\nYou should see this resulting game if done right:\n[![](http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/image-1778160938534.png)](http://localhost:6875/uploads/images/gallery/2026-05/image-1778160938534.png)\n\n',1,'2026-05-07 13:35:51','2026-05-07 13:35:51','creating-a-simple-game','getting-started','version','#### Introduction\r\nWe\'re going to create a simple game only in our `main.cpp` file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\r\n\r\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\r\n\r\nWe\'ll walk through each step of creating the engine.\r\n\r\n#### Include Headers\r\n```c++\r\n// 1. Standard IO Stream\r\n#include <iostream>\r\n\r\n// 2. Engine Cores\r\n#include <bsp/handler.h>\r\n#include <render/handler.h>\r\n#include <input/handler.h>\r\n\r\n// 3. Game Camera\r\n#include <bsp/camera.h>\r\n\r\n// 4. Example Level\r\n#include <test/level.h>\r\n\r\n// 5. RayLib-Related Code\r\n#include <raylib.h>\r\n#include <resource_dir.h>\r\n\r\n```\r\n1. Standard IO Stream - Debugging\r\n2. Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\r\n3. Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\r\n4. Example Level - Provided by the engine for testing\r\n5. RayLib-Related Code - For basic configurations (such as window and `resources` folder finding)\r\n\r\nFrom now on all of the code will be placed in the main function:\r\n```c++\r\nint main () {\r\n  ... Your code ...\r\n}\r\n```\r\n\r\n#### RayLib Initializations\r\n```c++\r\n  // Optional: Tell the window to use vsync and work on high DPI displays\r\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\r\n\r\n  // Must: Create the window and OpenGL context\r\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\r\n\r\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\r\n  SetTargetFPS(60);\r\n\r\n  // Must: Disable cursor for camera lookaround with 3D Camera\r\n  DisableCursor();\r\n```\r\n\r\n#### Engine Initializations\r\n```c++\r\n  // Set Game Delta-Time for fixed camera, world, and objects movement\r\n  glm::float32_t deltaTime = 0.0f;\r\n\r\n  // Create the 3D Camera and locate it in (6, 7) coordinates\r\n  bsp::Camera camera(glm::vec3(6.0f, CAM_HEIGHT, 7.0f), glm::vec3(0.0f, CAM_HEIGHT, 0.0f), 60.0f);\r\n\r\n  // Create Engine Handlers (BSP, rendering, and user input)\r\n  bsp::Handler bsp_handler;\r\n  render::Handler render_handler;\r\n  input::Handler input_handler;\r\n\r\n```\r\n\r\n#### Resources Loading\r\n```c++\r\n  // Set `Game/resources` as main resources directory for easy load\r\n  SearchAndSetResourceDir(\"Game/resources\");\r\n\r\n  // Load textures using Texture Manager\r\n  render_handler.load_texture(1, \"Wall1.png\");\r\n  render_handler.load_texture(2, \"Monster1-north.png\");\r\n  render_handler.load_texture(3, \"wabbit_alpha.png\");\r\n\r\n  // Load Level sectors and segments from example level\r\n  bsp_handler.load_level(bsp::test_level_sectors);\r\n\r\n  // Load calculated sectors and segments by the BSP Handler\r\n  render_handler.load_segments(bsp_handler.get_segments(), bsp_handler.get_segments(), bsp::test_level_sectors, WINDOW_RESOLUTION);\r\n\r\n  // Load sprites for example level\r\n  render_handler.load_sprites(bsp::test_level_sprites);\r\n\r\n```\r\n\r\n#### Delta-Time Clamp Prevention (recommended)\r\nFirst we\'ll add the function declaration at the top of the file below the includes:\r\n```c++\r\nvoid prevent_dt_clamp(glm::float32_t& deltaTime);\r\n```\r\n\r\nNow below the main function we\'ll add this:\r\n```c++\r\nvoid prevent_dt_clamp(glm::float32_t& deltaTime) {\r\n  if (deltaTime > 0.05f) {\r\n    deltaTime = 0.0166f; \r\n  }\r\n}\r\n\r\n```\r\n\r\nWe\'ll use it soon.\r\n\r\n#### Main Game Loop & Window Management\r\n```c++\r\n  // Game Loop (run until the window is closed)\r\n  while (!WindowShouldClose())\r\n  {\r\n    // Update and calculate Delta-Time:\r\n    deltaTime = GetFrameTime();\r\n    prevent_dt_clamp(deltaTime);\r\n    camera.pre_update(deltaTime);\r\n    input_handler.update(camera, render_handler.get_map_renderer());\r\n    \r\n    // Ask the BSP tree what is nearby\r\n    std::vector<bsp::Sector> nearby_sectors = bsp_handler.get_nearby_sectors(\r\n        camera.get_pos_2d(), \r\n        camera.get_player_radius()\r\n    );\r\n\r\n    // Update Camera, BSP Tree, and BSP Traverser \r\n    camera.update(deltaTime, nearby_sectors);\r\n    bsp_handler.update(camera.get_pos_2d());\r\n\r\n    // Render Everything\r\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\r\n  }\r\n```\r\n\r\nAt the end of the main function add this:\r\n```c++\r\n  // Destroy the window and cleanup the OpenGL context\r\n  CloseWindow();\r\n  return 0;\r\n```\r\n\r\nYou should see this resulting game if done right:\r\n```c++\r\n[![](http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/image-1778160938534.png)](http://localhost:6875/uploads/images/gallery/2026-05/image-1778160938534.png)\r\n```','',8),
(41,10,'Creating a Simple Game','<h4 id=\"bkmrk-introduction\">Introduction</h4>\n<p id=\"bkmrk-we%27re-going-to-creat\">We\'re going to create a simple game only in our <code>main.cpp</code> file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.</p>\n<p id=\"bkmrk-all-of-the-used-reso\">All of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.</p>\n<p id=\"bkmrk-we%27ll-walk-through-e\">We\'ll walk through each step of creating the engine.</p>\n<h4 id=\"bkmrk-include-headers\">Include Headers</h4>\n<pre id=\"bkmrk-%2F%2F-1.-standard-io-st\"><code class=\"language-c++\">// 1. Standard IO Stream\n#include &lt;iostream&gt;\n\n// 2. Engine Cores\n#include &lt;bsp/handler.h&gt;\n#include &lt;render/handler.h&gt;\n#include &lt;input/handler.h&gt;\n\n// 3. Game Camera\n#include &lt;bsp/camera.h&gt;\n\n// 4. Example Level\n#include &lt;test/level.h&gt;\n\n// 5. RayLib-Related Code\n#include &lt;raylib.h&gt;\n#include &lt;resource_dir.h&gt;\n\n</code></pre>\n<ol id=\"bkmrk-standard-io-stream--\">\n<li>Standard IO Stream - Debugging</li>\n<li>Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters</li>\n<li>Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)</li>\n<li>Example Level - Provided by the engine for testing</li>\n<li>RayLib-Related Code - For basic configurations (such as window and <code>resources</code> folder finding)</li>\n</ol>\n<p id=\"bkmrk-from-now-on-all-of-t\">From now on all of the code will be placed in the main function:</p>\n<pre id=\"bkmrk-int-main-%28%29-%7B-...-yo\"><code class=\"language-c++\">int main () {\n  ... Your code ...\n}\n</code></pre>\n<h4 id=\"bkmrk-raylib-initializatio\">RayLib Initializations</h4>\n<pre id=\"bkmrk-%2F%2F-optional%3A-tell-th\"><code class=\"language-c++\">  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\n</code></pre>\n<h4 id=\"bkmrk-engine-initializatio\">Engine Initializations</h4>\n<pre id=\"bkmrk-%2F%2F-set-game-delta-ti\"><code class=\"language-c++\">  // Set Game Delta-Time for fixed camera, world, and objects movement\n  glm::float32_t deltaTime = 0.0f;\n\n  // Create the 3D Camera and locate it in (6, 7) coordinates\n  bsp::Camera camera(glm::vec3(6.0f, CAM_HEIGHT, 7.0f), glm::vec3(0.0f, CAM_HEIGHT, 0.0f), 60.0f);\n\n  // Create Engine Handlers (BSP, rendering, and user input)\n  bsp::Handler bsp_handler;\n  render::Handler render_handler;\n  input::Handler input_handler;\n\n</code></pre>\n<h4 id=\"bkmrk-resources-loading\">Resources Loading</h4>\n<pre id=\"bkmrk-%2F%2F-set-%60game%2Fresourc\"><code class=\"language-c++\">  // Set `Game/resources` as main resources directory for easy load\n  SearchAndSetResourceDir(\"Game/resources\");\n\n  // Load textures using Texture Manager\n  render_handler.load_texture(1, \"Wall1.png\");\n  render_handler.load_texture(2, \"Monster1-north.png\");\n  render_handler.load_texture(3, \"wabbit_alpha.png\");\n\n  // Load Level sectors and segments from example level\n  bsp_handler.load_level(bsp::test_level_sectors);\n\n  // Load calculated sectors and segments by the BSP Handler\n  render_handler.load_segments(bsp_handler.get_segments(), bsp_handler.get_segments(), bsp::test_level_sectors, WINDOW_RESOLUTION);\n\n  // Load sprites for example level\n  render_handler.load_sprites(bsp::test_level_sprites);\n\n</code></pre>\n<h4 id=\"bkmrk-delta-time-clamp-pre\">Delta-Time Clamp Prevention (recommended)</h4>\n<p id=\"bkmrk-first-we%27ll-add-the-\">First we\'ll add the function declaration at the top of the file below the includes:</p>\n<pre id=\"bkmrk-void-prevent_dt_clam\"><code class=\"language-c++\">void prevent_dt_clamp(glm::float32_t&amp; deltaTime);\n</code></pre>\n<p id=\"bkmrk-now-below-the-main-f\">Now below the main function we\'ll add this:</p>\n<pre id=\"bkmrk-void-prevent_dt_clam-1\"><code class=\"language-c++\">void prevent_dt_clamp(glm::float32_t&amp; deltaTime) {\n  if (deltaTime &gt; 0.05f) {\n    deltaTime = 0.0166f; \n  }\n}\n\n</code></pre>\n<p id=\"bkmrk-we%27ll-use-it-soon.\">We\'ll use it soon.</p>\n<h4 id=\"bkmrk-main-game-loop-%26-win\">Main Game Loop &amp; Window Management</h4>\n<pre id=\"bkmrk-%2F%2F-game-loop-%28run-un\"><code class=\"language-c++\">  // Game Loop (run until the window is closed)\n  while (!WindowShouldClose())\n  {\n    // Update and calculate Delta-Time:\n    deltaTime = GetFrameTime();\n    prevent_dt_clamp(deltaTime);\n    camera.pre_update(deltaTime);\n    input_handler.update(camera, render_handler.get_map_renderer());\n    \n    // Ask the BSP tree what is nearby\n    std::vector&lt;bsp::Sector&gt; nearby_sectors = bsp_handler.get_nearby_sectors(\n        camera.get_pos_2d(), \n        camera.get_player_radius()\n    );\n\n    // Update Camera, BSP Tree, and BSP Traverser \n    camera.update(deltaTime, nearby_sectors);\n    bsp_handler.update(camera.get_pos_2d());\n\n    // Render Everything\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\n  }\n</code></pre>\n<p id=\"bkmrk-at-the-end-of-the-ma\">At the end of the main function add this:</p>\n<pre id=\"bkmrk-%2F%2F-destroy-the-windo\"><code class=\"language-c++\">  // Destroy the window and cleanup the OpenGL context\n  CloseWindow();\n  return 0;\n</code></pre>\n<p id=\"bkmrk-you-should-see-this-\">You should see this resulting game if done right:</p>\n<p id=\"bkmrk-\"><a href=\"http://localhost:6875/uploads/images/gallery/2026-05/image-1778161088033.png\"><img src=\"http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/image-1778161088033.png\" alt=\"\"></a></p>\n','Introduction\nWe\'re going to create a simple game only in our main.cpp file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\nWe\'ll walk through each step of creating the engine.\nInclude Headers\n// 1. Standard IO Stream\n#include <iostream>\n\n// 2. Engine Cores\n#include <bsp/handler.h>\n#include <render/handler.h>\n#include <input/handler.h>\n\n// 3. Game Camera\n#include <bsp/camera.h>\n\n// 4. Example Level\n#include <test/level.h>\n\n// 5. RayLib-Related Code\n#include <raylib.h>\n#include <resource_dir.h>\n\n\n\nStandard IO Stream - Debugging\nEngine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\nGame Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\nExample Level - Provided by the engine for testing\nRayLib-Related Code - For basic configurations (such as window and resources folder finding)\n\nFrom now on all of the code will be placed in the main function:\nint main () {\n  ... Your code ...\n}\n\nRayLib Initializations\n  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\n\nEngine Initializations\n  // Set Game Delta-Time for fixed camera, world, and objects movement\n  glm::float32_t deltaTime = 0.0f;\n\n  // Create the 3D Camera and locate it in (6, 7) coordinates\n  bsp::Camera camera(glm::vec3(6.0f, CAM_HEIGHT, 7.0f), glm::vec3(0.0f, CAM_HEIGHT, 0.0f), 60.0f);\n\n  // Create Engine Handlers (BSP, rendering, and user input)\n  bsp::Handler bsp_handler;\n  render::Handler render_handler;\n  input::Handler input_handler;\n\n\nResources Loading\n  // Set `Game/resources` as main resources directory for easy load\n  SearchAndSetResourceDir(\"Game/resources\");\n\n  // Load textures using Texture Manager\n  render_handler.load_texture(1, \"Wall1.png\");\n  render_handler.load_texture(2, \"Monster1-north.png\");\n  render_handler.load_texture(3, \"wabbit_alpha.png\");\n\n  // Load Level sectors and segments from example level\n  bsp_handler.load_level(bsp::test_level_sectors);\n\n  // Load calculated sectors and segments by the BSP Handler\n  render_handler.load_segments(bsp_handler.get_segments(), bsp_handler.get_segments(), bsp::test_level_sectors, WINDOW_RESOLUTION);\n\n  // Load sprites for example level\n  render_handler.load_sprites(bsp::test_level_sprites);\n\n\nDelta-Time Clamp Prevention (recommended)\nFirst we\'ll add the function declaration at the top of the file below the includes:\nvoid prevent_dt_clamp(glm::float32_t& deltaTime);\n\nNow below the main function we\'ll add this:\nvoid prevent_dt_clamp(glm::float32_t& deltaTime) {\n  if (deltaTime > 0.05f) {\n    deltaTime = 0.0166f; \n  }\n}\n\n\nWe\'ll use it soon.\nMain Game Loop & Window Management\n  // Game Loop (run until the window is closed)\n  while (!WindowShouldClose())\n  {\n    // Update and calculate Delta-Time:\n    deltaTime = GetFrameTime();\n    prevent_dt_clamp(deltaTime);\n    camera.pre_update(deltaTime);\n    input_handler.update(camera, render_handler.get_map_renderer());\n    \n    // Ask the BSP tree what is nearby\n    std::vector<bsp::Sector> nearby_sectors = bsp_handler.get_nearby_sectors(\n        camera.get_pos_2d(), \n        camera.get_player_radius()\n    );\n\n    // Update Camera, BSP Tree, and BSP Traverser \n    camera.update(deltaTime, nearby_sectors);\n    bsp_handler.update(camera.get_pos_2d());\n\n    // Render Everything\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\n  }\n\nAt the end of the main function add this:\n  // Destroy the window and cleanup the OpenGL context\n  CloseWindow();\n  return 0;\n\nYou should see this resulting game if done right:\n\n',1,'2026-05-07 13:38:21','2026-05-07 13:38:21','creating-a-simple-game','getting-started','version','#### Introduction\r\nWe\'re going to create a simple game only in our `main.cpp` file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\r\n\r\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\r\n\r\nWe\'ll walk through each step of creating the engine.\r\n\r\n#### Include Headers\r\n```c++\r\n// 1. Standard IO Stream\r\n#include <iostream>\r\n\r\n// 2. Engine Cores\r\n#include <bsp/handler.h>\r\n#include <render/handler.h>\r\n#include <input/handler.h>\r\n\r\n// 3. Game Camera\r\n#include <bsp/camera.h>\r\n\r\n// 4. Example Level\r\n#include <test/level.h>\r\n\r\n// 5. RayLib-Related Code\r\n#include <raylib.h>\r\n#include <resource_dir.h>\r\n\r\n```\r\n1. Standard IO Stream - Debugging\r\n2. Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\r\n3. Game Camera - A basic 3D Player Camera. Can be moved in multiple ways (lookaround and all axis movement)\r\n4. Example Level - Provided by the engine for testing\r\n5. RayLib-Related Code - For basic configurations (such as window and `resources` folder finding)\r\n\r\nFrom now on all of the code will be placed in the main function:\r\n```c++\r\nint main () {\r\n  ... Your code ...\r\n}\r\n```\r\n\r\n#### RayLib Initializations\r\n```c++\r\n  // Optional: Tell the window to use vsync and work on high DPI displays\r\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\r\n\r\n  // Must: Create the window and OpenGL context\r\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\r\n\r\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\r\n  SetTargetFPS(60);\r\n\r\n  // Must: Disable cursor for camera lookaround with 3D Camera\r\n  DisableCursor();\r\n```\r\n\r\n#### Engine Initializations\r\n```c++\r\n  // Set Game Delta-Time for fixed camera, world, and objects movement\r\n  glm::float32_t deltaTime = 0.0f;\r\n\r\n  // Create the 3D Camera and locate it in (6, 7) coordinates\r\n  bsp::Camera camera(glm::vec3(6.0f, CAM_HEIGHT, 7.0f), glm::vec3(0.0f, CAM_HEIGHT, 0.0f), 60.0f);\r\n\r\n  // Create Engine Handlers (BSP, rendering, and user input)\r\n  bsp::Handler bsp_handler;\r\n  render::Handler render_handler;\r\n  input::Handler input_handler;\r\n\r\n```\r\n\r\n#### Resources Loading\r\n```c++\r\n  // Set `Game/resources` as main resources directory for easy load\r\n  SearchAndSetResourceDir(\"Game/resources\");\r\n\r\n  // Load textures using Texture Manager\r\n  render_handler.load_texture(1, \"Wall1.png\");\r\n  render_handler.load_texture(2, \"Monster1-north.png\");\r\n  render_handler.load_texture(3, \"wabbit_alpha.png\");\r\n\r\n  // Load Level sectors and segments from example level\r\n  bsp_handler.load_level(bsp::test_level_sectors);\r\n\r\n  // Load calculated sectors and segments by the BSP Handler\r\n  render_handler.load_segments(bsp_handler.get_segments(), bsp_handler.get_segments(), bsp::test_level_sectors, WINDOW_RESOLUTION);\r\n\r\n  // Load sprites for example level\r\n  render_handler.load_sprites(bsp::test_level_sprites);\r\n\r\n```\r\n\r\n#### Delta-Time Clamp Prevention (recommended)\r\nFirst we\'ll add the function declaration at the top of the file below the includes:\r\n```c++\r\nvoid prevent_dt_clamp(glm::float32_t& deltaTime);\r\n```\r\n\r\nNow below the main function we\'ll add this:\r\n```c++\r\nvoid prevent_dt_clamp(glm::float32_t& deltaTime) {\r\n  if (deltaTime > 0.05f) {\r\n    deltaTime = 0.0166f; \r\n  }\r\n}\r\n\r\n```\r\n\r\nWe\'ll use it soon.\r\n\r\n#### Main Game Loop & Window Management\r\n```c++\r\n  // Game Loop (run until the window is closed)\r\n  while (!WindowShouldClose())\r\n  {\r\n    // Update and calculate Delta-Time:\r\n    deltaTime = GetFrameTime();\r\n    prevent_dt_clamp(deltaTime);\r\n    camera.pre_update(deltaTime);\r\n    input_handler.update(camera, render_handler.get_map_renderer());\r\n    \r\n    // Ask the BSP tree what is nearby\r\n    std::vector<bsp::Sector> nearby_sectors = bsp_handler.get_nearby_sectors(\r\n        camera.get_pos_2d(), \r\n        camera.get_player_radius()\r\n    );\r\n\r\n    // Update Camera, BSP Tree, and BSP Traverser \r\n    camera.update(deltaTime, nearby_sectors);\r\n    bsp_handler.update(camera.get_pos_2d());\r\n\r\n    // Render Everything\r\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\r\n  }\r\n```\r\n\r\nAt the end of the main function add this:\r\n```c++\r\n  // Destroy the window and cleanup the OpenGL context\r\n  CloseWindow();\r\n  return 0;\r\n```\r\n\r\nYou should see this resulting game if done right:\r\n\r\n[![](http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/image-1778161088033.png)](http://localhost:6875/uploads/images/gallery/2026-05/image-1778161088033.png)','',9),
(43,10,'Creating a Simple Game','<h4 id=\"bkmrk-introduction\">Introduction</h4>\n<p id=\"bkmrk-we%27re-going-to-creat\">We\'re going to create a simple game only in our <code>main.cpp</code> file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.</p>\n<p id=\"bkmrk-all-of-the-used-reso\">All of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.</p>\n<p id=\"bkmrk-we%27ll-walk-through-e\">We\'ll walk through each step of creating the engine.</p>\n<h4 id=\"bkmrk-include-headers\">Include Headers</h4>\n<pre id=\"bkmrk-%2F%2F-1.-entity-compone\"><code class=\"language-c++\">// 1. Entity Component System (ECS)\n#include &lt;ecs/entity.h&gt;\n\n// 2. RayLib-Related Code\n#include &lt;raylib.h&gt;\n#include &lt;resource_dir.h&gt;\n\n// 3. Engine Cores\n#include &lt;bsp/bsp_manager.h&gt;\n#include &lt;render/renderer_3d.h&gt;\n#include &lt;input/input_handler.h&gt;\n\n// 4. Physics and BSP related components and systems\n#include &lt;physics/components.h&gt;\n#include &lt;physics/systems.h&gt;\n#include &lt;bsp/components.h&gt;\n\n// 5. Example Level data\n#include &lt;test/level.h&gt;\n\n</code></pre>\n<ol id=\"bkmrk-entity-component-sys\">\n<li>Entity Component System (ECS) - Entity class for handling components for each entity.</li>\n<li>RayLib-Related Code - For basic configurations (such as window and <code>resources</code> folder finding).</li>\n<li>Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters</li>\n<li>Physics and BSP related components and systems</li>\n<li>Example Level - Provided by the engine for testing</li>\n</ol>\n<p id=\"bkmrk-from-now-on-all-of-t\">From now on all of the code will be placed in the main function:</p>\n<pre id=\"bkmrk-int-main-%28%29-%7B-...-yo\"><code class=\"language-c++\">int main () {\n  ... Your code ...\n}\n</code></pre>\n<h4 id=\"bkmrk-raylib-initializatio\">RayLib Initializations</h4>\n<pre id=\"bkmrk-%2F%2F-optional%3A-tell-th\"><code class=\"language-c++\">  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\n</code></pre>\n<h4 id=\"bkmrk-engine-initializatio\">Engine Initializations</h4>\n<pre id=\"bkmrk-%2F%2F-set-game-delta-ti\"><code class=\"language-c++\">  // Set Game Delta-Time for fixed camera, world, and objects movement\n  glm::float32_t deltaTime = 0.0f;\n\n  // Core systems initialization\n  Scene scene(test_level_sectors, test_level_sprites, test_level_textures);\n  BspManager bsp_manager;\n  Renderer3D renderer;\n  InputHandler input_handler;\n\n</code></pre>\n<h4 id=\"bkmrk-resources-loading\">Resources Loading</h4>\n<pre id=\"bkmrk-%2F%2F-set-resources-dir\"><code class=\"language-c++\">  // Set resources directory:\n  SearchAndSetResourceDir(\"Game/resources\");\n\n  // Load textures from scene to the renderer:\n  for (const auto &amp;[id, path] : scene.get_textures())\n  {\n      renderer.load_texture(id, path);\n  }\n\n</code></pre>\n<h4 id=\"bkmrk-delta-time-clamp-pre\">Delta-Time Clamp Prevention (recommended)</h4>\n<p id=\"bkmrk-first-we%27ll-add-the-\">First we\'ll add the function declaration at the top of the file below the includes:</p>\n<pre id=\"bkmrk-void-prevent_dt_clam\"><code class=\"language-c++\">void prevent_dt_clamp(glm::float32_t&amp; deltaTime);\n</code></pre>\n<p id=\"bkmrk-now-below-the-main-f\">Now below the main function we\'ll add this:</p>\n<pre id=\"bkmrk-void-prevent_dt_clam-1\"><code class=\"language-c++\">void prevent_dt_clamp(glm::float32_t&amp; deltaTime) {\n  if (deltaTime &gt; 0.05f) {\n    deltaTime = 0.0166f; \n  }\n}\n\n</code></pre>\n<p id=\"bkmrk-we%27ll-use-it-soon.\">We\'ll use it soon.</p>\n<h4 id=\"bkmrk-main-game-loop-%26-win\">Main Game Loop &amp; Window Management</h4>\n<pre id=\"bkmrk-%2F%2F-game-loop-%28run-un\"><code class=\"language-c++\">  // Game Loop (run until the window is closed)\n  while (!WindowShouldClose())\n  {\n    // Update and calculate Delta-Time:\n    deltaTime = GetFrameTime();\n    prevent_dt_clamp(deltaTime);\n    camera.pre_update(deltaTime);\n    input_handler.update(camera, render_handler.get_map_renderer());\n    \n    // Ask the BSP tree what is nearby\n    std::vector&lt;bsp::Sector&gt; nearby_sectors = bsp_handler.get_nearby_sectors(\n        camera.get_pos_2d(), \n        camera.get_player_radius()\n    );\n\n    // Update Camera, BSP Tree, and BSP Traverser \n    camera.update(deltaTime, nearby_sectors);\n    bsp_handler.update(camera.get_pos_2d());\n\n    // Render Everything\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\n  }\n</code></pre>\n<p id=\"bkmrk-at-the-end-of-the-ma\">At the end of the main function add this:</p>\n<pre id=\"bkmrk-%2F%2F-destroy-the-windo\"><code class=\"language-c++\">  // Destroy the window and cleanup the OpenGL context\n  CloseWindow();\n  return 0;\n</code></pre>\n<p id=\"bkmrk-you-should-see-this-\">You should see this resulting game if done right:</p>\n<p id=\"bkmrk-\"><a href=\"http://localhost:6875/uploads/images/gallery/2026-05/image-1778161088033.png\"><img src=\"http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/image-1778161088033.png\" alt=\"\"></a></p>\n','Introduction\nWe\'re going to create a simple game only in our \nmain.cpp file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\nWe\'ll walk through each step of creating the engine.\nInclude Headers\n// 1. Entity Component System (ECS)\n#include <ecs/entity.h>\n// 2. RayLib-Related Code\n#include <raylib.h>\n#include <resource_dir.h>\n// 3. Engine Cores\n#include <bsp/bsp_manager.h>\n#include <render/renderer_3d.h>\n#include <input/input_handler.h>\n// 4. Physics and BSP related components and systems\n#include <physics/components.h>\n#include <physics/systems.h>\n#include <bsp/components.h>\n// 5. Example Level data\n#include <test/level.h>\nEntity Component System (ECS) - Entity class for handling components for each entity.\nRayLib-Related Code - For basic configurations (such as window and \nresources folder finding).\nEngine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\nPhysics and BSP related components and systems\nExample Level - Provided by the engine for testing\nFrom now on all of the code will be placed in the main function:\nint main () {\n  ... Your code ...\n}\nRayLib Initializations\n  // Optional: Tell the window to use vsync and work on high DPI displays\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n  // Must: Create the window and OpenGL context\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\n  SetTargetFPS(60);\n  // Must: Disable cursor for camera lookaround with 3D Camera\n  DisableCursor();\nEngine Initializations\n  // Set Game Delta-Time for fixed camera, world, and objects movement\n  glm::float32_t deltaTime = 0.0f;\n  // Core systems initialization\n  Scene scene(test_level_sectors, test_level_sprites, test_level_textures);\n  BspManager bsp_manager;\n  Renderer3D renderer;\n  InputHandler input_handler;\nResources Loading\n  // Set resources directory:\n  SearchAndSetResourceDir(\"Game/resources\");\n  // Load textures from scene to the renderer:\n  for (const auto &[id, path] : scene.get_textures())\n  {\n      renderer.load_texture(id, path);\n  }\nDelta-Time Clamp Prevention (recommended)\nFirst we\'ll add the function declaration at the top of the file below the includes:\nvoid prevent_dt_clamp(glm::float32_t& deltaTime);\nNow below the main function we\'ll add this:\nvoid prevent_dt_clamp(glm::float32_t& deltaTime) {\n  if (deltaTime > 0.05f) {\n    deltaTime = 0.0166f; \n  }\n}\nWe\'ll use it soon.\nMain Game Loop & Window Management\n  // Game Loop (run until the window is closed)\n  while (!WindowShouldClose())\n  {\n    // Update and calculate Delta-Time:\n    deltaTime = GetFrameTime();\n    prevent_dt_clamp(deltaTime);\n    camera.pre_update(deltaTime);\n    input_handler.update(camera, render_handler.get_map_renderer());\n    \n    // Ask the BSP tree what is nearby\n    std::vector<bsp::Sector> nearby_sectors = bsp_handler.get_nearby_sectors(\n        camera.get_pos_2d(), \n        camera.get_player_radius()\n    );\n    // Update Camera, BSP Tree, and BSP Traverser \n    camera.update(deltaTime, nearby_sectors);\n    bsp_handler.update(camera.get_pos_2d());\n    // Render Everything\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\n  }\nAt the end of the main function add this:\n  // Destroy the window and cleanup the OpenGL context\n  CloseWindow();\n  return 0;\nYou should see this resulting game if done right:',1,'2026-11-22 17:12:28','2026-11-22 17:12:28','creating-a-simple-game','getting-started','version','#### Introduction\r\nWe\'re going to create a simple game only in our `main.cpp` file! Also, we\'ll dive into more details in the next chapters, for now it\'s a rather simple game.\r\n\r\nAll of the used resources (except for the wabbit sprite) that\'ll be used in this tutorial are made by the engine creator.\r\n\r\nWe\'ll walk through each step of creating the engine.\r\n\r\n#### Include Headers\r\n```c++\r\n// 1. Entity Component System (ECS)\r\n#include <ecs/entity.h>\r\n\r\n// 2. RayLib-Related Code\r\n#include <raylib.h>\r\n#include <resource_dir.h>\r\n\r\n// 3. Engine Cores\r\n#include <bsp/bsp_manager.h>\r\n#include <render/renderer_3d.h>\r\n#include <input/input_handler.h>\r\n\r\n// 4. Physics and BSP related components and systems\r\n#include <physics/components.h>\r\n#include <physics/systems.h>\r\n#include <bsp/components.h>\r\n\r\n// 5. Example Level data\r\n#include <test/level.h>\r\n\r\n```\r\n1. Entity Component System (ECS) - Entity class for handling components for each entity.\r\n2. RayLib-Related Code - For basic configurations (such as window and `resources` folder finding).\r\n3. Engine Cores - All core systems needed for running the engine (BSP calculations, rendering, and user input). Will be detailed in next chapters\r\n4. Physics and BSP related components and systems\r\n5. Example Level - Provided by the engine for testing\r\n\r\nFrom now on all of the code will be placed in the main function:\r\n```c++\r\nint main () {\r\n  ... Your code ...\r\n}\r\n```\r\n\r\n#### RayLib Initializations\r\n```c++\r\n  // Optional: Tell the window to use vsync and work on high DPI displays\r\n  SetConfigFlags(FLAG_WINDOW_HIGHDPI);\r\n\r\n  // Must: Create the window and OpenGL context\r\n  InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\r\n\r\n  // Optional: Set the target FPS to 60 so that our game loop runs at a consistent speed\r\n  SetTargetFPS(60);\r\n\r\n  // Must: Disable cursor for camera lookaround with 3D Camera\r\n  DisableCursor();\r\n```\r\n\r\n#### Engine Initializations\r\n```c++\r\n  // Set Game Delta-Time for fixed camera, world, and objects movement\r\n  glm::float32_t deltaTime = 0.0f;\r\n\r\n  // Core systems initialization\r\n  Scene scene(test_level_sectors, test_level_sprites, test_level_textures);\r\n  BspManager bsp_manager;\r\n  Renderer3D renderer;\r\n  InputHandler input_handler;\r\n\r\n```\r\n\r\n#### Resources Loading\r\n```c++\r\n  // Set resources directory:\r\n  SearchAndSetResourceDir(\"Game/resources\");\r\n\r\n  // Load textures from scene to the renderer:\r\n  for (const auto &[id, path] : scene.get_textures())\r\n  {\r\n      renderer.load_texture(id, path);\r\n  }\r\n\r\n```\r\n\r\n#### Delta-Time Clamp Prevention (recommended)\r\nFirst we\'ll add the function declaration at the top of the file below the includes:\r\n```c++\r\nvoid prevent_dt_clamp(glm::float32_t& deltaTime);\r\n```\r\n\r\nNow below the main function we\'ll add this:\r\n```c++\r\nvoid prevent_dt_clamp(glm::float32_t& deltaTime) {\r\n  if (deltaTime > 0.05f) {\r\n    deltaTime = 0.0166f; \r\n  }\r\n}\r\n\r\n```\r\n\r\nWe\'ll use it soon.\r\n\r\n#### Main Game Loop & Window Management\r\n```c++\r\n  // Game Loop (run until the window is closed)\r\n  while (!WindowShouldClose())\r\n  {\r\n    // Update and calculate Delta-Time:\r\n    deltaTime = GetFrameTime();\r\n    prevent_dt_clamp(deltaTime);\r\n    camera.pre_update(deltaTime);\r\n    input_handler.update(camera, render_handler.get_map_renderer());\r\n    \r\n    // Ask the BSP tree what is nearby\r\n    std::vector<bsp::Sector> nearby_sectors = bsp_handler.get_nearby_sectors(\r\n        camera.get_pos_2d(), \r\n        camera.get_player_radius()\r\n    );\r\n\r\n    // Update Camera, BSP Tree, and BSP Traverser \r\n    camera.update(deltaTime, nearby_sectors);\r\n    bsp_handler.update(camera.get_pos_2d());\r\n\r\n    // Render Everything\r\n    render_handler.render(camera.get_raylib_camera(), camera.get_pos_2d(), bsp_handler.get_segment_ids_to_render());\r\n  }\r\n```\r\n\r\nAt the end of the main function add this:\r\n```c++\r\n  // Destroy the window and cleanup the OpenGL context\r\n  CloseWindow();\r\n  return 0;\r\n```\r\n\r\nYou should see this resulting game if done right:\r\n\r\n[![](http://localhost:6875/uploads/images/gallery/2026-05/scaled-1680-/image-1778161088033.png)](http://localhost:6875/uploads/images/gallery/2026-05/image-1778161088033.png)','',10),
(44,14,'Overview','<h3 id=\"bkmrk-what-is-bsp-game-eng\">What is BSP Game Engine?</h3>\n<p id=\"bkmrk-bsp-game-engine-is-a\"><strong>BSP Game Engine</strong> is a low-level, cross-platform C++17 game engine built around <strong>2D Binary Space Partitioning (BSP)</strong> and compiled as a standalone static library (<code>BSPEngine</code>). Rather than forcing you into a heavyweight editor or monolithic framework, it gives you direct, transparent control over your game loop, spatial data, entities, and rendering pipeline.</p>\n<p id=\"bkmrk-the-engine-blends-cl\">The engine blends classic architectural techniques with modern C++ game-engine design:</p>\n<ul id=\"bkmrk-classic-2d-bsp-%26-sec\">\n<li><strong>Classic 2D BSP &amp; Sector Architecture:</strong> Levels are defined as 2D polygonal <strong>sectors</strong> with independent floor and ceiling heights—allowing rooms-over-rooms, sunken trenches, balconies, and floating platforms—partitioned into an optimized BSP tree for spatial queries and traversal ordering.</li>\n<li><strong>Modern Entity Component System (ECS):</strong> Game objects (the player, cameras, billboard sprites, and any custom gameplay entities) are composed from lightweight data components managed by <strong>EnTT</strong>.</li>\n<li><strong>Hardware-Accelerated 3D Rendering:</strong> Instead of software raycasting, the engine extrudes BSP walls into texture-batched GPU meshes, triangulates arbitrary concave floors and ceilings with <strong>EarCut</strong>, and renders everything through <strong>Raylib</strong> (OpenGL).</li>\n</ul>\n<hr id=\"bkmrk-\">\n<h3 id=\"bkmrk-core-technologies\">Core Technologies</h3>\n<table id=\"bkmrk-technology-role-in-t\">\n<thead>\n<tr>\n<th align=\"left\">Technology</th>\n<th align=\"left\">Role in the Engine</th>\n<th align=\"left\">Location</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td align=\"left\"><strong>C++17 / C17</strong></td>\n<td align=\"left\">Core language for <code>BSPEngine</code> and <code>Game</code> (<code>raylib</code> compiles as C17)</td>\n<td align=\"left\"><code>Engine/</code>, <code>Game/</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong>Raylib</strong></td>\n<td align=\"left\">Window management, OpenGL rendering backend, 3D models/billboards, textures, and raw input</td>\n<td align=\"left\"><code>external/raylib-master</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong>GLM</strong></td>\n<td align=\"left\">OpenGL Mathematics library for 2D/3D vectors, dot/cross products, and transforms</td>\n<td align=\"left\"><code>external/glm</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong>EnTT</strong></td>\n<td align=\"left\">Header-only, sparse-set Entity Component System powering <code>Scene</code> and <code>Entity</code></td>\n<td align=\"left\"><code>external/entt</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong>Mapbox EarCut</strong></td>\n<td align=\"left\">Single-header ear-clipping triangulator for turning sector wall loops into 3D floor &amp; ceiling meshes</td>\n<td align=\"left\"><code>external/earcut</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong>Premake5</strong></td>\n<td align=\"left\">Cross-platform build generator (Makefiles, Visual Studio, MinGW) and automatic dependency downloader</td>\n<td align=\"left\"><code>build/</code>, <code>premake5.lua</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong>ECC</strong></td>\n<td align=\"left\">Premake module that exports <code>compile_commands.json</code> for <code>clangd</code> and IDE IntelliSense</td>\n<td align=\"left\"><code>build/ecc</code></td>\n</tr>\n</tbody>\n</table>\n<hr id=\"bkmrk--1\">\n<h3 id=\"bkmrk-high-level-architect\">High-Level Architecture</h3>\n<p id=\"bkmrk-the-workspace-compil\">The workspace compiles into three targets: two static libraries (<strong><code>BSPEngine</code></strong> and <strong><code>raylib</code></strong>) linked into your game executable (<strong><code>Game</code></strong>).</p>\n<pre id=\"bkmrk-%2B-------------------\"><code class=\"language-text\">+-------------------------------------------------------------------+\n|                        Game Executable                            |\n|               (Game/src/main.cpp + Custom Gameplay)               |\n+---------------------------------+---------------------------------+\n                                  | links\n                 +----------------+----------------+\n                 v                                 v\n+----------------------------------+   +----------------------------+\n|     BSPEngine (StaticLib)        |   |     raylib (StaticLib)     |\n|  - ecs/      (Scene, Entity)     |   |  - Window &amp; OpenGL Context |\n|  - bsp/      (BspManager, Tree)  |   |  - Mesh/Model &amp; Textures   |\n|  - render/   (Renderer3D, Map)   |   |  - Keyboard &amp; Mouse Input  |\n|  - physics/  (Collider, Systems) |   +----------------------------+\n|  - input/    (InputHandler)      |\n+----------------------------------+\n</code></pre>\n<p id=\"bkmrk-at-runtime%2C-a-typica\">At runtime, a typical frame flows cleanly through four stages:</p>\n<pre id=\"bkmrk-1.-input-%28inputhandl\"><code class=\"language-text\">1. Input (InputHandler)\n     │  Reads mouse/keyboard → updates Velocity, Camera angles &amp; toggles\n     ▼\n2. Physics (BspManager broad-phase + character_controller_update)\n     │  Queries nearby sectors → resolves 2D wall push-out &amp; vertical bounds\n     ▼\n3. Camera &amp; BSP Sync (CameraComponent + BspManager::update)\n     │  Syncs Raylib Camera3D to Transform → traverses BSP tree from camera\n     ▼\n4. Render (Renderer3D)\n        Draws batched 3D walls/floors/ceilings + sorted ECS billboards + 2D BSP map &amp; HUD\n</code></pre>\n<p id=\"bkmrk-every-engine-type-li\">Every engine type lives under <strong><code>namespace engine</code></strong>, keeping the global namespace clean when integrating third-party or game-specific code.</p>\n','What is BSP Game Engine?\nBSP Game Engine is a low-level, cross-platform C++17 game engine built around 2D Binary Space Partitioning (BSP) and compiled as a standalone static library (\nBSPEngine). Rather than forcing you into a heavyweight editor or monolithic framework, it gives you direct, transparent control over your game loop, spatial data, entities, and rendering pipeline.\nThe engine blends classic architectural techniques with modern C++ game-engine design:\nClassic 2D BSP & Sector Architecture: Levels are defined as 2D polygonal sectors with independent floor and ceiling heights—allowing rooms-over-rooms, sunken trenches, balconies, and floating platforms—partitioned into an optimized BSP tree for spatial queries and traversal ordering.\nModern Entity Component System (ECS): Game objects (the player, cameras, billboard sprites, and any custom gameplay entities) are composed from lightweight data components managed by EnTT.\nHardware-Accelerated 3D Rendering: Instead of software raycasting, the engine extrudes BSP walls into texture-batched GPU meshes, triangulates arbitrary concave floors and ceilings with EarCut, and renders everything through Raylib (OpenGL).\nCore Technologies\nTechnology\nRole in the Engine\nLocation\nC++17 / C17\nCore language for \nBSPEngine and \nGame (\nraylib compiles as C17)\nEngine/, \nGame/\nRaylib\nWindow management, OpenGL rendering backend, 3D models/billboards, textures, and raw input\nexternal/raylib-master\nGLM\nOpenGL Mathematics library for 2D/3D vectors, dot/cross products, and transforms\nexternal/glm\nEnTT\nHeader-only, sparse-set Entity Component System powering \nScene and \nEntity\nexternal/entt\nMapbox EarCut\nSingle-header ear-clipping triangulator for turning sector wall loops into 3D floor & ceiling meshes\nexternal/earcut\nPremake5\nCross-platform build generator (Makefiles, Visual Studio, MinGW) and automatic dependency downloader\nbuild/, \npremake5.lua\nECC\nPremake module that exports \ncompile_commands.json for \nclangd and IDE IntelliSense\nbuild/ecc\nHigh-Level Architecture\nThe workspace compiles into three targets: two static libraries (\nBSPEngine and \nraylib) linked into your game executable (\nGame).\n+-------------------------------------------------------------------+\n|                        Game Executable                            |\n|               (Game/src/main.cpp + Custom Gameplay)               |\n+---------------------------------+---------------------------------+\n                                  | links\n                 +----------------+----------------+\n                 v                                 v\n+----------------------------------+   +----------------------------+\n|     BSPEngine (StaticLib)        |   |     raylib (StaticLib)     |\n|  - ecs/      (Scene, Entity)     |   |  - Window & OpenGL Context |\n|  - bsp/      (BspManager, Tree)  |   |  - Mesh/Model & Textures   |\n|  - render/   (Renderer3D, Map)   |   |  - Keyboard & Mouse Input  |\n|  - physics/  (Collider, Systems) |   +----------------------------+\n|  - input/    (InputHandler)      |\n+----------------------------------+\nAt runtime, a typical frame flows cleanly through four stages:\n1. Input (InputHandler)\n     │  Reads mouse/keyboard → updates Velocity, Camera angles & toggles\n     ▼\n2. Physics (BspManager broad-phase + character_controller_update)\n     │  Queries nearby sectors → resolves 2D wall push-out & vertical bounds\n     ▼\n3. Camera & BSP Sync (CameraComponent + BspManager::update)\n     │  Syncs Raylib Camera3D to Transform → traverses BSP tree from camera\n     ▼\n4. Render (Renderer3D)\n        Draws batched 3D walls/floors/ceilings + sorted ECS billboards + 2D BSP map & HUD\nEvery engine type lives under \nnamespace engine, keeping the global namespace clean when integrating third-party or game-specific code.',1,'2026-11-22 21:08:38','2026-11-22 21:08:38','overview','getting-started','version','### What is BSP Game Engine?\r\n\r\n**BSP Game Engine** is a low-level, cross-platform C++17 game engine built around **2D Binary Space Partitioning (BSP)** and compiled as a standalone static library (`BSPEngine`). Rather than forcing you into a heavyweight editor or monolithic framework, it gives you direct, transparent control over your game loop, spatial data, entities, and rendering pipeline.\r\n\r\nThe engine blends classic architectural techniques with modern C++ game-engine design:\r\n\r\n* **Classic 2D BSP & Sector Architecture:** Levels are defined as 2D polygonal **sectors** with independent floor and ceiling heights—allowing rooms-over-rooms, sunken trenches, balconies, and floating platforms—partitioned into an optimized BSP tree for spatial queries and traversal ordering.\r\n* **Modern Entity Component System (ECS):** Game objects (the player, cameras, billboard sprites, and any custom gameplay entities) are composed from lightweight data components managed by **EnTT**.\r\n* **Hardware-Accelerated 3D Rendering:** Instead of software raycasting, the engine extrudes BSP walls into texture-batched GPU meshes, triangulates arbitrary concave floors and ceilings with **EarCut**, and renders everything through **Raylib** (OpenGL).\r\n\r\n---\r\n\r\n### Core Technologies\r\n\r\n| Technology | Role in the Engine | Location |\r\n| :--- | :--- | :--- |\r\n| **C++17 / C17** | Core language for `BSPEngine` and `Game` (`raylib` compiles as C17) | `Engine/`, `Game/` |\r\n| **Raylib** | Window management, OpenGL rendering backend, 3D models/billboards, textures, and raw input | `external/raylib-master` |\r\n| **GLM** | OpenGL Mathematics library for 2D/3D vectors, dot/cross products, and transforms | `external/glm` |\r\n| **EnTT** | Header-only, sparse-set Entity Component System powering `Scene` and `Entity` | `external/entt` |\r\n| **Mapbox EarCut** | Single-header ear-clipping triangulator for turning sector wall loops into 3D floor & ceiling meshes | `external/earcut` |\r\n| **Premake5** | Cross-platform build generator (Makefiles, Visual Studio, MinGW) and automatic dependency downloader | `build/`, `premake5.lua` |\r\n| **ECC** | Premake module that exports `compile_commands.json` for `clangd` and IDE IntelliSense | `build/ecc` |\r\n\r\n---\r\n\r\n### High-Level Architecture\r\n\r\nThe workspace compiles into three targets: two static libraries (**`BSPEngine`** and **`raylib`**) linked into your game executable (**`Game`**).\r\n\r\n```text\r\n+-------------------------------------------------------------------+\r\n|                        Game Executable                            |\r\n|               (Game/src/main.cpp + Custom Gameplay)               |\r\n+---------------------------------+---------------------------------+\r\n                                  | links\r\n                 +----------------+----------------+\r\n                 v                                 v\r\n+----------------------------------+   +----------------------------+\r\n|     BSPEngine (StaticLib)        |   |     raylib (StaticLib)     |\r\n|  - ecs/      (Scene, Entity)     |   |  - Window & OpenGL Context |\r\n|  - bsp/      (BspManager, Tree)  |   |  - Mesh/Model & Textures   |\r\n|  - render/   (Renderer3D, Map)   |   |  - Keyboard & Mouse Input  |\r\n|  - physics/  (Collider, Systems) |   +----------------------------+\r\n|  - input/    (InputHandler)      |\r\n+----------------------------------+\r\n```\r\n\r\nAt runtime, a typical frame flows cleanly through four stages:\r\n\r\n```text\r\n1. Input (InputHandler)\r\n     │  Reads mouse/keyboard → updates Velocity, Camera angles & toggles\r\n     ▼\r\n2. Physics (BspManager broad-phase + character_controller_update)\r\n     │  Queries nearby sectors → resolves 2D wall push-out & vertical bounds\r\n     ▼\r\n3. Camera & BSP Sync (CameraComponent + BspManager::update)\r\n     │  Syncs Raylib Camera3D to Transform → traverses BSP tree from camera\r\n     ▼\r\n4. Render (Renderer3D)\r\n        Draws batched 3D walls/floors/ceilings + sorted ECS billboards + 2D BSP map & HUD\r\n```\r\n\r\nEvery engine type lives under **`namespace engine`**, keeping the global namespace clean when integrating third-party or game-specific code.','Initial publish',1),
(45,15,'Directory Structure','<p id=\"bkmrk-you-can-browse-the-f\">You can browse the full repository on <a href=\"https://github.com/Ovidy/BSP-Game-Engine\">GitHub</a>. Understanding where each file lives makes it easy to navigate engine internals, build your own game target, and maintain documentation.</p>\n<h3 id=\"bkmrk-root-directory-layou\">Root Directory Layout</h3>\n<pre id=\"bkmrk-bsp-game-engine%2F-%E2%94%9C%E2%94%80%E2%94%80\"><code class=\"language-text\">BSP-Game-Engine/\n├── Engine/                 # Core engine library (compiles to libBSPEngine.a / BSPEngine.lib)\n│   ├── include/            # Public C++ headers exposed to Game projects\n│   └── src/                # Engine implementation (.cpp) and Windows app resources\n├── Game/                   # Example game executable linking against BSPEngine\n│   ├── src/                # Game entry point (main.cpp) and game-specific sources\n│   └── resources/          # Runtime assets (wall textures, sprite PNGs)\n├── Docs/                   # Self-hosted BookStack documentation (Docker/Podman + backups)\n├── build/                  # Bundled Premake5 executables (Linux, macOS, Windows) &amp; ECC module\n├── external/               # Third-party libraries (auto-downloaded by Premake5)\n│   ├── earcut/\n│   ├── entt/\n│   ├── glm/\n│   └── raylib-master/\n├── bin/                    # Compiled binaries and static libraries (bin/Debug/, bin/Release/)\n├── obj/                    # Intermediate compiler object files\n├── premake5.lua            # Master workspace and build configuration\n└── build-*.bat             # Windows helper scripts (Visual Studio 2022/2026 &amp; MinGW-W64)\n</code></pre>\n<hr id=\"bkmrk-\">\n<h3 id=\"bkmrk-inside-engine%2F\">Inside <code>Engine/</code></h3>\n<p id=\"bkmrk-both-engine%2Finclude%2F\">Both <code>Engine/include/</code> and <code>Engine/src/</code> mirror the same modular subsystem layout:</p>\n<table id=\"bkmrk-directory-responsibi\">\n<thead>\n<tr>\n<th align=\"left\">Directory</th>\n<th align=\"left\">Responsibility</th>\n<th align=\"left\">Key Files</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td align=\"left\"><strong><code>bsp/</code></strong></td>\n<td align=\"left\">BSP data types, multithreaded tree builder, traversal, spatial collision queries, and 3D camera component</td>\n<td align=\"left\"><code>bsp_manager.h</code>, <code>tree_builder.h</code>, <code>tree_traverser.h</code>, <code>data_types.h</code>, <code>camera.h</code>, <code>components.h</code>, <code>utils.h</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>ecs/</code></strong></td>\n<td align=\"left\">EnTT registry ownership, level data storage, and ergonomic entity wrapper</td>\n<td align=\"left\"><code>scene.h</code>, <code>entity.h</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>render/</code></strong></td>\n<td align=\"left\">3D/2D rendering facade, batched mesh generation, EarCut triangulation, texture caching, and 2D BSP debug map</td>\n<td align=\"left\"><code>renderer_3d.h</code>, <code>view_renderer.h</code>, <code>texture_manager.h</code>, <code>map_renderer.h</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>physics/</code></strong></td>\n<td align=\"left\">Transform/velocity components, circle-vs-segment wall collision, multi-height sector bounds, and character controller system</td>\n<td align=\"left\"><code>components.h</code>, <code>collider.h</code>, <code>systems.h</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>input/</code></strong></td>\n<td align=\"left\">Mouse-look, keyboard movement, jump/noclip, and debug keybinds</td>\n<td align=\"left\"><code>input_handler.h</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>test/</code></strong></td>\n<td align=\"left\">Built-in test level with multi-height sectors, sprites, and texture mappings</td>\n<td align=\"left\"><code>level.h</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>resource_dir.h</code></strong></td>\n<td align=\"left\">Raylib-extras helper that locates <code>Game/resources</code> relative to the executable or working directory</td>\n<td align=\"left\"><code>Engine/include/resource_dir.h</code></td>\n</tr>\n</tbody>\n</table>\n<blockquote id=\"bkmrk-tip%3A-engine%2Finclude%2F\">\n<p><strong>Tip:</strong> <code>Engine/include/</code> is added to the <code>Game</code> project\'s include paths in <code>premake5.lua</code>, so your game code includes engine headers with angle brackets—for example <code>#include &lt;bsp/bsp_manager.h&gt;</code> or <code>#include &lt;ecs/entity.h&gt;</code>.</p>\n</blockquote>\n<hr id=\"bkmrk--1\">\n<h3 id=\"bkmrk-inside-game%2F\">Inside <code>Game/</code></h3>\n<p id=\"bkmrk-the-game%2F-directory-\">The <code>Game/</code> directory follows the same convention and is ready to grow as your project expands:</p>\n<ul id=\"bkmrk-game%2Fsrc%2F-%E2%80%94-starts-w\">\n<li><strong><code>Game/src/</code></strong> — Starts with <code>main.cpp</code> and holds your game loop and gameplay systems.</li>\n<li><strong><code>Game/include/</code></strong> <em>(optional)</em> — Automatically picked up by <code>premake5.lua</code> whenever you add custom game headers and components.</li>\n<li><strong><code>Game/resources/</code></strong> — Holds PNG textures and sprites loaded at runtime via <code>SearchAndSetResourceDir(\"Game/resources\")</code>.</li>\n</ul>\n','You can browse the full repository on GitHub. Understanding where each file lives makes it easy to navigate engine internals, build your own game target, and maintain documentation.\nRoot Directory Layout\nBSP-Game-Engine/\n├── Engine/                 # Core engine library (compiles to libBSPEngine.a / BSPEngine.lib)\n│   ├── include/            # Public C++ headers exposed to Game projects\n│   └── src/                # Engine implementation (.cpp) and Windows app resources\n├── Game/                   # Example game executable linking against BSPEngine\n│   ├── src/                # Game entry point (main.cpp) and game-specific sources\n│   └── resources/          # Runtime assets (wall textures, sprite PNGs)\n├── Docs/                   # Self-hosted BookStack documentation (Docker/Podman + backups)\n├── build/                  # Bundled Premake5 executables (Linux, macOS, Windows) & ECC module\n├── external/               # Third-party libraries (auto-downloaded by Premake5)\n│   ├── earcut/\n│   ├── entt/\n│   ├── glm/\n│   └── raylib-master/\n├── bin/                    # Compiled binaries and static libraries (bin/Debug/, bin/Release/)\n├── obj/                    # Intermediate compiler object files\n├── premake5.lua            # Master workspace and build configuration\n└── build-*.bat             # Windows helper scripts (Visual Studio 2022/2026 & MinGW-W64)\nInside \nEngine/\nBoth \nEngine/include/ and \nEngine/src/ mirror the same modular subsystem layout:\nDirectory\nResponsibility\nKey Files\nbsp/\nBSP data types, multithreaded tree builder, traversal, spatial collision queries, and 3D camera component\nbsp_manager.h, \ntree_builder.h, \ntree_traverser.h, \ndata_types.h, \ncamera.h, \ncomponents.h, \nutils.h\necs/\nEnTT registry ownership, level data storage, and ergonomic entity wrapper\nscene.h, \nentity.h\nrender/\n3D/2D rendering facade, batched mesh generation, EarCut triangulation, texture caching, and 2D BSP debug map\nrenderer_3d.h, \nview_renderer.h, \ntexture_manager.h, \nmap_renderer.h\nphysics/\nTransform/velocity components, circle-vs-segment wall collision, multi-height sector bounds, and character controller system\ncomponents.h, \ncollider.h, \nsystems.h\ninput/\nMouse-look, keyboard movement, jump/noclip, and debug keybinds\ninput_handler.h\ntest/\nBuilt-in test level with multi-height sectors, sprites, and texture mappings\nlevel.h\nresource_dir.h\nRaylib-extras helper that locates \nGame/resources relative to the executable or working directory\nEngine/include/resource_dir.h\nTip: \nEngine/include/ is added to the \nGame project\'s include paths in \npremake5.lua, so your game code includes engine headers with angle brackets—for example \n#include <bsp/bsp_manager.h> or \n#include <ecs/entity.h>.\nInside \nGame/\nThe \nGame/ directory follows the same convention and is ready to grow as your project expands:\nGame/src/ — Starts with \nmain.cpp and holds your game loop and gameplay systems.\nGame/include/ (optional) — Automatically picked up by \npremake5.lua whenever you add custom game headers and components.\nGame/resources/ — Holds PNG textures and sprites loaded at runtime via \nSearchAndSetResourceDir(\"Game/resources\").',1,'2026-11-22 21:09:16','2026-11-22 21:09:16','directory-structure','getting-started','version','You can browse the full repository on [GitHub](https://github.com/Ovidy/BSP-Game-Engine). Understanding where each file lives makes it easy to navigate engine internals, build your own game target, and maintain documentation.\r\n\r\n### Root Directory Layout\r\n\r\n```text\r\nBSP-Game-Engine/\r\n├── Engine/                 # Core engine library (compiles to libBSPEngine.a / BSPEngine.lib)\r\n│   ├── include/            # Public C++ headers exposed to Game projects\r\n│   └── src/                # Engine implementation (.cpp) and Windows app resources\r\n├── Game/                   # Example game executable linking against BSPEngine\r\n│   ├── src/                # Game entry point (main.cpp) and game-specific sources\r\n│   └── resources/          # Runtime assets (wall textures, sprite PNGs)\r\n├── Docs/                   # Self-hosted BookStack documentation (Docker/Podman + backups)\r\n├── build/                  # Bundled Premake5 executables (Linux, macOS, Windows) & ECC module\r\n├── external/               # Third-party libraries (auto-downloaded by Premake5)\r\n│   ├── earcut/\r\n│   ├── entt/\r\n│   ├── glm/\r\n│   └── raylib-master/\r\n├── bin/                    # Compiled binaries and static libraries (bin/Debug/, bin/Release/)\r\n├── obj/                    # Intermediate compiler object files\r\n├── premake5.lua            # Master workspace and build configuration\r\n└── build-*.bat             # Windows helper scripts (Visual Studio 2022/2026 & MinGW-W64)\r\n```\r\n\r\n---\r\n\r\n### Inside `Engine/`\r\n\r\nBoth `Engine/include/` and `Engine/src/` mirror the same modular subsystem layout:\r\n\r\n| Directory | Responsibility | Key Files |\r\n| :--- | :--- | :--- |\r\n| **`bsp/`** | BSP data types, multithreaded tree builder, traversal, spatial collision queries, and 3D camera component | `bsp_manager.h`, `tree_builder.h`, `tree_traverser.h`, `data_types.h`, `camera.h`, `components.h`, `utils.h` |\r\n| **`ecs/`** | EnTT registry ownership, level data storage, and ergonomic entity wrapper | `scene.h`, `entity.h` |\r\n| **`render/`** | 3D/2D rendering facade, batched mesh generation, EarCut triangulation, texture caching, and 2D BSP debug map | `renderer_3d.h`, `view_renderer.h`, `texture_manager.h`, `map_renderer.h` |\r\n| **`physics/`** | Transform/velocity components, circle-vs-segment wall collision, multi-height sector bounds, and character controller system | `components.h`, `collider.h`, `systems.h` |\r\n| **`input/`** | Mouse-look, keyboard movement, jump/noclip, and debug keybinds | `input_handler.h` |\r\n| **`test/`** | Built-in test level with multi-height sectors, sprites, and texture mappings | `level.h` |\r\n| **`resource_dir.h`** | Raylib-extras helper that locates `Game/resources` relative to the executable or working directory | `Engine/include/resource_dir.h` |\r\n\r\n> **Tip:** `Engine/include/` is added to the `Game` project\'s include paths in `premake5.lua`, so your game code includes engine headers with angle brackets—for example `#include <bsp/bsp_manager.h>` or `#include <ecs/entity.h>`.\r\n\r\n---\r\n\r\n### Inside `Game/`\r\n\r\nThe `Game/` directory follows the same convention and is ready to grow as your project expands:\r\n\r\n* **`Game/src/`** — Starts with `main.cpp` and holds your game loop and gameplay systems.\r\n* **`Game/include/`** *(optional)* — Automatically picked up by `premake5.lua` whenever you add custom game headers and components.\r\n* **`Game/resources/`** — Holds PNG textures and sprites loaded at runtime via `SearchAndSetResourceDir(\"Game/resources\")`.','Initial publish',1),
(46,16,'Coordinate Systems & Conventions','<p id=\"bkmrk-because-bsp-game-eng\">Because BSP Game Engine pairs a <strong>2D top-down BSP space</strong> with a <strong>3D Raylib world</strong>, understanding how coordinates map between them is essential before authoring levels or writing physics code.</p>\n<h3 id=\"bkmrk-1.-3d-world-space-vs\">1. 3D World Space vs. 2D BSP Space</h3>\n<p id=\"bkmrk-the-engine-uses-rayl\">The engine uses <strong>Raylib / OpenGL\'s Y-up 3D coordinate system</strong>:</p>\n<ul id=\"bkmrk-%2Bx-%E2%80%94-right-%28horizont\">\n<li><strong><code>+X</code></strong> — Right (horizontal)</li>\n<li><strong><code>+Y</code></strong> — Up (vertical height: floors, ceilings, jumping, gravity)</li>\n<li><strong><code>+Z</code></strong> — Depth (horizontal)</li>\n</ul>\n<p id=\"bkmrk-meanwhile%2C-bsp-segme\">Meanwhile, BSP segments (<code>Segment</code>), sectors (<code>Sector</code>), and 2D collision checks operate strictly on the horizontal floor plane using <code>glm::vec2</code>:</p>\n<pre id=\"bkmrk-3d-world-%28glm%3A%3Avec3%29\"><code class=\"language-text\">   3D World (glm::vec3)              2D BSP Plane (glm::vec2)\n  ──────────────────────            ──────────────────────────\n   position.x  ───────────────────►  bsp_pos.x\n   position.y  (vertical height)     (stored on Sector: floor_height / ceiling_height)\n   position.z  ───────────────────►  bsp_pos.y\n</code></pre>\n<p id=\"bkmrk-whenever-you-convert\">Whenever you convert a 3D entity position into a 2D BSP position, use the helper on <code>TransformComponent</code> (<code>Engine/include/physics/components.h</code>):</p>\n<pre id=\"bkmrk-constexpr-glm%3A%3Avec2-\"><code class=\"language-cpp\">constexpr glm::vec2 get_bsp_position() { return {position.x, position.z}; }\n</code></pre>\n<blockquote id=\"bkmrk-watch-out%3A-inside-bs\">\n<p><strong>Watch out:</strong> Inside <code>bsp/</code> and <code>render/map_renderer.cpp</code>, a 2D point\'s <code>.y</code> field corresponds to world <strong>Z</strong>, <em>not</em> world vertical height <strong>Y</strong>.</p>\n</blockquote>\n<hr id=\"bkmrk-\">\n<h3 id=\"bkmrk-2.-glm-%E2%86%94-raylib-type\">2. GLM ↔ Raylib Type Conversion</h3>\n<p id=\"bkmrk-engine-internals-use\">Engine internals use <strong>GLM</strong> (<code>glm::vec2</code>, <code>glm::vec3</code>, <code>glm::int32_t</code>, <code>glm::float32_t</code>) for math consistency, while <strong>Raylib</strong> expects its own <code>Vector2</code> and <code>Vector3</code> structs. Conversion helpers live in <code>Engine/include/bsp/utils.h</code>:</p>\n<table id=\"bkmrk-function-conversion-\">\n<thead>\n<tr>\n<th align=\"left\">Function</th>\n<th align=\"left\">Conversion</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td align=\"left\"><code>engine::v3_rtg(const glm::vec3&amp;)</code></td>\n<td align=\"left\"><code>glm::vec3</code> → Raylib <code>Vector3</code></td>\n</tr>\n<tr>\n<td align=\"left\"><code>engine::v2_rtg(const glm::vec2&amp;)</code></td>\n<td align=\"left\"><code>glm::vec2</code> → Raylib <code>Vector2</code></td>\n</tr>\n<tr>\n<td align=\"left\"><code>engine::rtg_v2(const Vector2&amp;)</code></td>\n<td align=\"left\">Raylib <code>Vector2</code> → <code>glm::vec2</code></td>\n</tr>\n</tbody>\n</table>\n<hr id=\"bkmrk--1\">\n<h3 id=\"bkmrk-3.-wall-direction%2C-h\">3. Wall Direction, Half-Spaces, and Normals</h3>\n<p id=\"bkmrk-every-wall-is-a-dire\">Every wall is a directed 2D <code>Segment</code> from <code>start</code> ($p_0$) to <code>end</code> ($p_1$) with direction vector $\\vec{d} = p_1 - p_0$:</p>\n<ul id=\"bkmrk-2d-cross-product-%28en\">\n<li><strong>2D Cross Product (<code>engine::cross(a, b)</code>):</strong> Computes $a_x b_y - b_x a_y$.</li>\n<li><strong>Front vs. Back Classification (<code>is_on_front</code> / <code>is_on_back</code>):</strong> Given a camera or test point $C$, the engine evaluates <code>is_on_front(C - start, direction)</code> (true when <code>(C - start).x * dir.y &lt; dir.x * (C - start).y</code>).</li>\n<li><strong>3D Wall Normal:</strong> In <code>ViewRenderer::load_models</code>, the vertical quad\'s outward normal is computed from the segment delta $(dx, 0, dz)$ as <code>normalize(-dz, 0, dx)</code>.</li>\n<li><strong>Visualizing Normals:</strong> Press <strong><code>M</code></strong> in-game to open the 2D debug map—blue arrows point along each wall\'s normal so you can immediately verify segment winding order.</li>\n</ul>\n<hr id=\"bkmrk--2\">\n<h3 id=\"bkmrk-4.-key-engine-consta\">4. Key Engine Constants (<code>Engine/include/bsp/utils.h</code>)</h3>\n<table id=\"bkmrk-constant-default-val\">\n<thead>\n<tr>\n<th align=\"left\">Constant</th>\n<th align=\"left\">Default Value</th>\n<th align=\"left\">Purpose</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td align=\"left\"><code>WINDOW_WIDTH</code> / <code>WINDOW_HEIGHT</code></td>\n<td align=\"left\"><code>1024</code> / <code>600</code></td>\n<td align=\"left\">Default window resolution (<code>WINDOW_RESOLUTION</code>)</td>\n</tr>\n<tr>\n<td align=\"left\"><code>EPSILON</code></td>\n<td align=\"left\"><code>0.00001f</code></td>\n<td align=\"left\">Floating-point tolerance for collinear/parallel BSP checks</td>\n</tr>\n<tr>\n<td align=\"left\"><code>CAM_HEIGHT</code></td>\n<td align=\"left\"><code>1.0f</code></td>\n<td align=\"left\">Default player eye height above the floor</td>\n</tr>\n</tbody>\n</table>\n','Because BSP Game Engine pairs a 2D top-down BSP space with a 3D Raylib world, understanding how coordinates map between them is essential before authoring levels or writing physics code.\n1. 3D World Space vs. 2D BSP Space\nThe engine uses Raylib / OpenGL\'s Y-up 3D coordinate system:\n+X — Right (horizontal)\n+Y — Up (vertical height: floors, ceilings, jumping, gravity)\n+Z — Depth (horizontal)\nMeanwhile, BSP segments (\nSegment), sectors (\nSector), and 2D collision checks operate strictly on the horizontal floor plane using \nglm::vec2:\n   3D World (glm::vec3)              2D BSP Plane (glm::vec2)\n  ──────────────────────            ──────────────────────────\n   position.x  ───────────────────►  bsp_pos.x\n   position.y  (vertical height)     (stored on Sector: floor_height / ceiling_height)\n   position.z  ───────────────────►  bsp_pos.y\nWhenever you convert a 3D entity position into a 2D BSP position, use the helper on \nTransformComponent (\nEngine/include/physics/components.h):\nconstexpr glm::vec2 get_bsp_position() { return {position.x, position.z}; }\nWatch out: Inside \nbsp/ and \nrender/map_renderer.cpp, a 2D point\'s \n.y field corresponds to world Z, not world vertical height Y.\n2. GLM ↔ Raylib Type Conversion\nEngine internals use GLM (\nglm::vec2, \nglm::vec3, \nglm::int32_t, \nglm::float32_t) for math consistency, while Raylib expects its own \nVector2 and \nVector3 structs. Conversion helpers live in \nEngine/include/bsp/utils.h:\nFunction\nConversion\nengine::v3_rtg(const glm::vec3&)\nglm::vec3 → Raylib \nVector3\nengine::v2_rtg(const glm::vec2&)\nglm::vec2 → Raylib \nVector2\nengine::rtg_v2(const Vector2&)\nRaylib \nVector2 → \nglm::vec2\n3. Wall Direction, Half-Spaces, and Normals\nEvery wall is a directed 2D \nSegment from \nstart ($p_0$) to \nend ($p_1$) with direction vector $\\vec{d} = p_1 - p_0$:\n2D Cross Product (\nengine::cross(a, b)): Computes $a_x b_y - b_x a_y$.\nFront vs. Back Classification (\nis_on_front / \nis_on_back): Given a camera or test point $C$, the engine evaluates \nis_on_front(C - start, direction) (true when \n(C - start).x * dir.y < dir.x * (C - start).y).\n3D Wall Normal: In \nViewRenderer::load_models, the vertical quad\'s outward normal is computed from the segment delta $(dx, 0, dz)$ as \nnormalize(-dz, 0, dx).\nVisualizing Normals: Press \nM in-game to open the 2D debug map—blue arrows point along each wall\'s normal so you can immediately verify segment winding order.\n4. Key Engine Constants (\nEngine/include/bsp/utils.h)\nConstant\nDefault Value\nPurpose\nWINDOW_WIDTH / \nWINDOW_HEIGHT\n1024 / \n600\nDefault window resolution (\nWINDOW_RESOLUTION)\nEPSILON\n0.00001f\nFloating-point tolerance for collinear/parallel BSP checks\nCAM_HEIGHT\n1.0f\nDefault player eye height above the floor',1,'2026-11-22 21:10:15','2026-11-22 21:10:15','coordinate-systems-conventions','getting-started','version','Because BSP Game Engine pairs a **2D top-down BSP space** with a **3D Raylib world**, understanding how coordinates map between them is essential before authoring levels or writing physics code.\r\n\r\n### 1. 3D World Space vs. 2D BSP Space\r\n\r\nThe engine uses **Raylib / OpenGL\'s Y-up 3D coordinate system**:\r\n\r\n* **`+X`** — Right (horizontal)\r\n* **`+Y`** — Up (vertical height: floors, ceilings, jumping, gravity)\r\n* **`+Z`** — Depth (horizontal)\r\n\r\nMeanwhile, BSP segments (`Segment`), sectors (`Sector`), and 2D collision checks operate strictly on the horizontal floor plane using `glm::vec2`:\r\n\r\n```text\r\n   3D World (glm::vec3)              2D BSP Plane (glm::vec2)\r\n  ──────────────────────            ──────────────────────────\r\n   position.x  ───────────────────►  bsp_pos.x\r\n   position.y  (vertical height)     (stored on Sector: floor_height / ceiling_height)\r\n   position.z  ───────────────────►  bsp_pos.y\r\n```\r\n\r\nWhenever you convert a 3D entity position into a 2D BSP position, use the helper on `TransformComponent` (`Engine/include/physics/components.h`):\r\n\r\n```cpp\r\nconstexpr glm::vec2 get_bsp_position() { return {position.x, position.z}; }\r\n```\r\n\r\n> **Watch out:** Inside `bsp/` and `render/map_renderer.cpp`, a 2D point\'s `.y` field corresponds to world **Z**, *not* world vertical height **Y**.\r\n\r\n---\r\n\r\n### 2. GLM ↔ Raylib Type Conversion\r\n\r\nEngine internals use **GLM** (`glm::vec2`, `glm::vec3`, `glm::int32_t`, `glm::float32_t`) for math consistency, while **Raylib** expects its own `Vector2` and `Vector3` structs. Conversion helpers live in `Engine/include/bsp/utils.h`:\r\n\r\n| Function | Conversion |\r\n| :--- | :--- |\r\n| `engine::v3_rtg(const glm::vec3&)` | `glm::vec3` → Raylib `Vector3` |\r\n| `engine::v2_rtg(const glm::vec2&)` | `glm::vec2` → Raylib `Vector2` |\r\n| `engine::rtg_v2(const Vector2&)` | Raylib `Vector2` → `glm::vec2` |\r\n\r\n---\r\n\r\n### 3. Wall Direction, Half-Spaces, and Normals\r\n\r\nEvery wall is a directed 2D `Segment` from `start` ($p_0$) to `end` ($p_1$) with direction vector $\\vec{d} = p_1 - p_0$:\r\n\r\n* **2D Cross Product (`engine::cross(a, b)`):** Computes $a_x b_y - b_x a_y$.\r\n* **Front vs. Back Classification (`is_on_front` / `is_on_back`):** Given a camera or test point $C$, the engine evaluates `is_on_front(C - start, direction)` (true when `(C - start).x * dir.y < dir.x * (C - start).y`).\r\n* **3D Wall Normal:** In `ViewRenderer::load_models`, the vertical quad\'s outward normal is computed from the segment delta $(dx, 0, dz)$ as `normalize(-dz, 0, dx)`.\r\n* **Visualizing Normals:** Press **`M`** in-game to open the 2D debug map—blue arrows point along each wall\'s normal so you can immediately verify segment winding order.\r\n\r\n---\r\n\r\n### 4. Key Engine Constants (`Engine/include/bsp/utils.h`)\r\n\r\n| Constant | Default Value | Purpose |\r\n| :--- | :--- | :--- |\r\n| `WINDOW_WIDTH` / `WINDOW_HEIGHT` | `1024` / `600` | Default window resolution (`WINDOW_RESOLUTION`) |\r\n| `EPSILON` | `0.00001f` | Floating-point tolerance for collinear/parallel BSP checks |\r\n| `CAM_HEIGHT` | `1.0f` | Default player eye height above the floor |','Initial publish',1),
(47,17,'Summary','<p id=\"bkmrk-in-this-chapter%2C-you\">In this chapter, you learned:</p>\n<ul id=\"bkmrk-what-bsp-game-engine\">\n<li><strong>What BSP Game Engine is:</strong> A C++17 static-library engine combining 2D BSP spatial partitioning, an EnTT Entity Component System, and hardware-accelerated Raylib 3D rendering.</li>\n<li><strong>How the repository is organized:</strong> Separate <code>Engine/</code> and <code>Game/</code> folders managed by <code>premake5.lua</code>, with modular subsystems (<code>bsp</code>, <code>ecs</code>, <code>render</code>, <code>physics</code>, <code>input</code>, <code>test</code>).</li>\n<li><strong>How coordinates work:</strong> Y-up 3D world space <code>(X, Y, Z)</code> maps onto the 2D BSP plane <code>(X, Z)</code> via <code>TransformComponent::get_bsp_position()</code>.</li>\n</ul>\n<p id=\"bkmrk-in-chapter-2%3A-hello-\">In <strong>Chapter 2: Hello World!</strong>, you\'ll configure your build environment, compile the engine, and walk through creating your first playable 3D scene in <code>main.cpp</code>.</p>\n','In this chapter, you learned:\nWhat BSP Game Engine is: A C++17 static-library engine combining 2D BSP spatial partitioning, an EnTT Entity Component System, and hardware-accelerated Raylib 3D rendering.\nHow the repository is organized: Separate \nEngine/ and \nGame/ folders managed by \npremake5.lua, with modular subsystems (\nbsp, \necs, \nrender, \nphysics, \ninput, \ntest).\nHow coordinates work: Y-up 3D world space \n(X, Y, Z) maps onto the 2D BSP plane \n(X, Z) via \nTransformComponent::get_bsp_position().\nIn Chapter 2: Hello World!, you\'ll configure your build environment, compile the engine, and walk through creating your first playable 3D scene in \nmain.cpp.',1,'2026-11-22 21:10:36','2026-11-22 21:10:36','summary','getting-started','version','In this chapter, you learned:\r\n\r\n* **What BSP Game Engine is:** A C++17 static-library engine combining 2D BSP spatial partitioning, an EnTT Entity Component System, and hardware-accelerated Raylib 3D rendering.\r\n* **How the repository is organized:** Separate `Engine/` and `Game/` folders managed by `premake5.lua`, with modular subsystems (`bsp`, `ecs`, `render`, `physics`, `input`, `test`).\r\n* **How coordinates work:** Y-up 3D world space `(X, Y, Z)` maps onto the 2D BSP plane `(X, Z)` via `TransformComponent::get_bsp_position()`.\r\n\r\nIn **Chapter 2: Hello World!**, you\'ll configure your build environment, compile the engine, and walk through creating your first playable 3D scene in `main.cpp`.','Initial publish',1),
(48,20,'Project Setup','<p id=\"bkmrk-the-build-pipeline-i\">The build pipeline is powered by <strong>Premake5</strong> (inspired by <a href=\"https://github.com/raylib-extras/raylib-quickstart\">raylib-quickstart</a>). Premake5 generates native project files for your OS and <strong>automatically downloads</strong> <code>raylib</code>, <code>glm</code>, <code>earcut</code>, and <code>entt</code> into <code>external/</code> the first time you run it.</p>\n<h3 id=\"bkmrk-prerequisites\">Prerequisites</h3>\n<ul id=\"bkmrk-git-%28to-clone-the-re\">\n<li><strong>Git</strong> (to clone the repository)</li>\n<li><strong>A C++17 toolchain:</strong>\n<ul>\n<li><strong>Windows:</strong> Visual Studio 2022 / 2026 (Desktop Development with C++) <strong>or</strong> MinGW-W64 (<code>g++</code> + <code>mingw32-make</code>)</li>\n<li><strong>macOS:</strong> Xcode Command Line Tools (<code>xcode-select --install</code>)</li>\n<li><strong>Linux:</strong> <code>g++</code> or <code>clang++</code>, <code>make</code>, and X11/OpenGL dev libraries (or Wayland dev libraries + <code>wayland-scanner</code> if building with <code>--wayland=on</code>)</li>\n</ul>\n</li>\n<li><strong>Premake5:</strong> Already bundled in <code>build/</code> (<code>premake5.exe</code>, <code>premake5.osx</code>, and Linux <code>premake5</code>)—no separate install required.</li>\n</ul>\n<hr id=\"bkmrk-\">\n<h3 id=\"bkmrk-step-1%3A-clone-the-re\">Step 1: Clone the Repository</h3>\n<pre id=\"bkmrk-git-clone-https%3A%2F%2Fgi\"><code class=\"language-bash\">git clone https://github.com/Ovidy/BSP-Game-Engine.git\ncd BSP-Game-Engine\n</code></pre>\n<hr id=\"bkmrk--1\">\n<h3 id=\"bkmrk-step-2%3A-generate-bui\">Step 2: Generate Build Files &amp; Compile</h3>\n<p id=\"bkmrk-choose-the-instructi\">Choose the instructions for your platform:</p>\n<h4 id=\"bkmrk-macos-%28apple-silicon\">macOS (Apple Silicon or Intel)</h4>\n<pre id=\"bkmrk-.%2Fbuild%2Fpremake5.osx\"><code class=\"language-bash\">./build/premake5.osx gmake\n</code></pre>\n<p id=\"bkmrk-then-compile-%28use-de\">Then compile (use <code>debug_arm64</code> / <code>release_arm64</code> on Apple Silicon, or <code>debug_x64</code> / <code>release_x64</code> on Intel):</p>\n<pre id=\"bkmrk-%23-apple-silicon-%28m1%2F\"><code class=\"language-bash\"># Apple Silicon (M1/M2/M3/M4)\nmake config=debug_arm64\n\n# Intel Mac\nmake config=debug_x64\n</code></pre>\n<p id=\"bkmrk-run-the-executable%3A\">Run the executable:</p>\n<pre id=\"bkmrk-.%2Fbin%2Fdebug%2Fgame\"><code class=\"language-bash\">./bin/Debug/Game\n</code></pre>\n<h4 id=\"bkmrk-linux\">Linux</h4>\n<pre id=\"bkmrk-.%2Fbuild%2Fpremake5-gma\"><code class=\"language-bash\">./build/premake5 gmake\nmake config=debug_x64\n./bin/Debug/Game\n</code></pre>\n<blockquote id=\"bkmrk-wayland-users%3A-pass-\">\n<p><strong>Wayland users:</strong> Pass <code>--wayland=on</code> to Premake (<code>./build/premake5 gmake --wayland=on</code>). Premake will invoke <code>wayland-scanner</code> automatically before building <code>raylib</code>.</p>\n</blockquote>\n<h4 id=\"bkmrk-windows-%E2%80%94-visual-stu\">Windows — Visual Studio 2022 / 2026</h4>\n<p id=\"bkmrk-run-the-included-bat\">Run the included batch script from the repository root:</p>\n<pre id=\"bkmrk-build-visualstudio20\"><code class=\"language-bat\">build-VisualStudio2022.bat\n:: or\nbuild-VisualStudio2026.bat\n</code></pre>\n<p id=\"bkmrk-open-the-generated-g\">Open the generated <code>Game.sln</code> in Visual Studio, set <code>Game</code> as the Startup Project (already configured by <code>startproject</code>), and press <strong>F5</strong>.</p>\n<h4 id=\"bkmrk-windows-%E2%80%94-mingw-w64\">Windows — MinGW-W64</h4>\n<pre id=\"bkmrk-build-mingw-w64.bat-\"><code class=\"language-bat\">build-MinGW-W64.bat\nmingw32-make config=debug_x64\nbin\\Debug\\Game.exe\n</code></pre>\n<hr id=\"bkmrk--2\">\n<h3 id=\"bkmrk-optional%3A-customizin\">Optional: Customizing <code>premake5.lua</code> for Your Own Game Target</h3>\n<p id=\"bkmrk-if-you-want-to-renam\">If you want to rename <code>Game</code> or add a second executable target in <code>premake5.lua</code>, ensure your project includes <strong>all</strong> required headers (including EnTT!) and links both static libraries:</p>\n<pre id=\"bkmrk-project-%22mygame%22-kin\"><code class=\"language-lua\">project \"MyGame\"\n    kind \"ConsoleApp\"\n    language \"C++\"\n    targetdir \"bin/%{cfg.buildcfg}\"\n    objdir \"obj/%{cfg.buildcfg}/MyGame\"\n\n    files {\n        \"MyGame/src/**.c\",\n        \"MyGame/src/**.cpp\",\n        \"MyGame/include/**.h\",\n        \"MyGame/include/**.hpp\"\n    }\n\n    includedirs {\n        \"Engine/include\",\n        \"MyGame/include\",\n        \"external/glm\",\n        \"external/entt/single_include\",\n        raylib_dir .. \"/src\"\n    }\n\n    links { \"BSPEngine\", \"raylib\" }\n\n    cdialect \"C17\"\n    cppdialect \"C++17\"\n    platform_defines()\n</code></pre>\n<blockquote id=\"bkmrk-note%3A-remember-to-ke\">\n<p><strong>Note:</strong> Remember to keep the OS-specific <code>filter \"system:windows\"</code>, <code>filter \"system:linux\"</code>, and <code>filter \"system:macosx\"</code> link blocks from the existing <code>Game</code> project in <code>premake5.lua</code> so OpenGL and platform frameworks link properly.</p>\n</blockquote>\n<hr id=\"bkmrk--3\">\n<h3 id=\"bkmrk-optional%3A-generating\">Optional: Generating <code>compile_commands.json</code> for <code>clangd</code> / VS Code</h3>\n<p id=\"bkmrk-premake5.lua-loads-t\"><code>premake5.lua</code> loads the bundled <code>ecc</code> module (<code>require \"ecc/ecc\"</code>). Run:</p>\n<pre id=\"bkmrk-.%2Fbuild%2Fpremake5.osx-1\"><code class=\"language-bash\">./build/premake5.osx ecc   # macOS (or ./build/premake5 ecc on Linux)\n</code></pre>\n<p id=\"bkmrk-this-generates-compi\">This generates <code>compile_commands.json</code> so editors using <code>clangd</code> get accurate autocomplete, jump-to-definition, and diagnostics across <code>Engine/</code>, <code>Game/</code>, and <code>external/</code>.</p>\n','The build pipeline is powered by Premake5 (inspired by raylib-quickstart). Premake5 generates native project files for your OS and automatically downloads \nraylib, \nglm, \nearcut, and \nentt into \nexternal/ the first time you run it.\nPrerequisites\nGit (to clone the repository)\nA C++17 toolchain:\nWindows: Visual Studio 2022 / 2026 (Desktop Development with C++) or MinGW-W64 (\ng++ + \nmingw32-make)\nmacOS: Xcode Command Line Tools (\nxcode-select --install)\nLinux: \ng++ or \nclang++, \nmake, and X11/OpenGL dev libraries (or Wayland dev libraries + \nwayland-scanner if building with \n--wayland=on)\nPremake5: Already bundled in \nbuild/ (\npremake5.exe, \npremake5.osx, and Linux \npremake5)—no separate install required.\nStep 1: Clone the Repository\ngit clone https://github.com/Ovidy/BSP-Game-Engine.git\ncd BSP-Game-Engine\nStep 2: Generate Build Files & Compile\nChoose the instructions for your platform:\nmacOS (Apple Silicon or Intel)\n./build/premake5.osx gmake\nThen compile (use \ndebug_arm64 / \nrelease_arm64 on Apple Silicon, or \ndebug_x64 / \nrelease_x64 on Intel):\n# Apple Silicon (M1/M2/M3/M4)\nmake config=debug_arm64\n# Intel Mac\nmake config=debug_x64\nRun the executable:\n./bin/Debug/Game\nLinux\n./build/premake5 gmake\nmake config=debug_x64\n./bin/Debug/Game\nWayland users: Pass \n--wayland=on to Premake (\n./build/premake5 gmake --wayland=on). Premake will invoke \nwayland-scanner automatically before building \nraylib.\nWindows — Visual Studio 2022 / 2026\nRun the included batch script from the repository root:\nbuild-VisualStudio2022.bat\n:: or\nbuild-VisualStudio2026.bat\nOpen the generated \nGame.sln in Visual Studio, set \nGame as the Startup Project (already configured by \nstartproject), and press F5.\nWindows — MinGW-W64\nbuild-MinGW-W64.bat\nmingw32-make config=debug_x64\nbin\\Debug\\Game.exe\nOptional: Customizing \npremake5.lua for Your Own Game Target\nIf you want to rename \nGame or add a second executable target in \npremake5.lua, ensure your project includes all required headers (including EnTT!) and links both static libraries:\nproject \"MyGame\"\n    kind \"ConsoleApp\"\n    language \"C++\"\n    targetdir \"bin/%{cfg.buildcfg}\"\n    objdir \"obj/%{cfg.buildcfg}/MyGame\"\n    files {\n        \"MyGame/src/**.c\",\n        \"MyGame/src/**.cpp\",\n        \"MyGame/include/**.h\",\n        \"MyGame/include/**.hpp\"\n    }\n    includedirs {\n        \"Engine/include\",\n        \"MyGame/include\",\n        \"external/glm\",\n        \"external/entt/single_include\",\n        raylib_dir .. \"/src\"\n    }\n    links { \"BSPEngine\", \"raylib\" }\n    cdialect \"C17\"\n    cppdialect \"C++17\"\n    platform_defines()\nNote: Remember to keep the OS-specific \nfilter \"system:windows\", \nfilter \"system:linux\", and \nfilter \"system:macosx\" link blocks from the existing \nGame project in \npremake5.lua so OpenGL and platform frameworks link properly.\nOptional: Generating \ncompile_commands.json for \nclangd / VS Code\npremake5.lua loads the bundled \necc module (\nrequire \"ecc/ecc\"). Run:\n./build/premake5.osx ecc   # macOS (or ./build/premake5 ecc on Linux)\nThis generates \ncompile_commands.json so editors using \nclangd get accurate autocomplete, jump-to-definition, and diagnostics across \nEngine/, \nGame/, and \nexternal/.',1,'2026-11-22 21:12:15','2026-11-22 21:12:15','project-setup','getting-started','version','The build pipeline is powered by **Premake5** (inspired by [raylib-quickstart](https://github.com/raylib-extras/raylib-quickstart)). Premake5 generates native project files for your OS and **automatically downloads** `raylib`, `glm`, `earcut`, and `entt` into `external/` the first time you run it.\r\n\r\n### Prerequisites\r\n\r\n* **Git** (to clone the repository)\r\n* **A C++17 toolchain:**\r\n  * **Windows:** Visual Studio 2022 / 2026 (Desktop Development with C++) **or** MinGW-W64 (`g++` + `mingw32-make`)\r\n  * **macOS:** Xcode Command Line Tools (`xcode-select --install`)\r\n  * **Linux:** `g++` or `clang++`, `make`, and X11/OpenGL dev libraries (or Wayland dev libraries + `wayland-scanner` if building with `--wayland=on`)\r\n* **Premake5:** Already bundled in `build/` (`premake5.exe`, `premake5.osx`, and Linux `premake5`)—no separate install required.\r\n\r\n---\r\n\r\n### Step 1: Clone the Repository\r\n\r\n```bash\r\ngit clone https://github.com/Ovidy/BSP-Game-Engine.git\r\ncd BSP-Game-Engine\r\n```\r\n\r\n---\r\n\r\n### Step 2: Generate Build Files & Compile\r\n\r\nChoose the instructions for your platform:\r\n\r\n#### macOS (Apple Silicon or Intel)\r\n\r\n```bash\r\n./build/premake5.osx gmake\r\n```\r\n\r\nThen compile (use `debug_arm64` / `release_arm64` on Apple Silicon, or `debug_x64` / `release_x64` on Intel):\r\n\r\n```bash\r\n# Apple Silicon (M1/M2/M3/M4)\r\nmake config=debug_arm64\r\n\r\n# Intel Mac\r\nmake config=debug_x64\r\n```\r\n\r\nRun the executable:\r\n\r\n```bash\r\n./bin/Debug/Game\r\n```\r\n\r\n#### Linux\r\n\r\n```bash\r\n./build/premake5 gmake\r\nmake config=debug_x64\r\n./bin/Debug/Game\r\n```\r\n\r\n> **Wayland users:** Pass `--wayland=on` to Premake (`./build/premake5 gmake --wayland=on`). Premake will invoke `wayland-scanner` automatically before building `raylib`.\r\n\r\n#### Windows — Visual Studio 2022 / 2026\r\n\r\nRun the included batch script from the repository root:\r\n\r\n```bat\r\nbuild-VisualStudio2022.bat\r\n:: or\r\nbuild-VisualStudio2026.bat\r\n```\r\n\r\nOpen the generated `Game.sln` in Visual Studio, set `Game` as the Startup Project (already configured by `startproject`), and press **F5**.\r\n\r\n#### Windows — MinGW-W64\r\n\r\n```bat\r\nbuild-MinGW-W64.bat\r\nmingw32-make config=debug_x64\r\nbin\\Debug\\Game.exe\r\n```\r\n\r\n---\r\n\r\n### Optional: Customizing `premake5.lua` for Your Own Game Target\r\n\r\nIf you want to rename `Game` or add a second executable target in `premake5.lua`, ensure your project includes **all** required headers (including EnTT!) and links both static libraries:\r\n\r\n```lua\r\nproject \"MyGame\"\r\n    kind \"ConsoleApp\"\r\n    language \"C++\"\r\n    targetdir \"bin/%{cfg.buildcfg}\"\r\n    objdir \"obj/%{cfg.buildcfg}/MyGame\"\r\n\r\n    files {\r\n        \"MyGame/src/**.c\",\r\n        \"MyGame/src/**.cpp\",\r\n        \"MyGame/include/**.h\",\r\n        \"MyGame/include/**.hpp\"\r\n    }\r\n\r\n    includedirs {\r\n        \"Engine/include\",\r\n        \"MyGame/include\",\r\n        \"external/glm\",\r\n        \"external/entt/single_include\",\r\n        raylib_dir .. \"/src\"\r\n    }\r\n\r\n    links { \"BSPEngine\", \"raylib\" }\r\n\r\n    cdialect \"C17\"\r\n    cppdialect \"C++17\"\r\n    platform_defines()\r\n```\r\n\r\n> **Note:** Remember to keep the OS-specific `filter \"system:windows\"`, `filter \"system:linux\"`, and `filter \"system:macosx\"` link blocks from the existing `Game` project in `premake5.lua` so OpenGL and platform frameworks link properly.\r\n\r\n---\r\n\r\n### Optional: Generating `compile_commands.json` for `clangd` / VS Code\r\n\r\n`premake5.lua` loads the bundled `ecc` module (`require \"ecc/ecc\"`). Run:\r\n\r\n```bash\r\n./build/premake5.osx ecc   # macOS (or ./build/premake5 ecc on Linux)\r\n```\r\n\r\nThis generates `compile_commands.json` so editors using `clangd` get accurate autocomplete, jump-to-definition, and diagnostics across `Engine/`, `Game/`, and `external/`.','Initial publish',1),
(49,21,'Creating a Simple Game','<p id=\"bkmrk-in-this-walkthrough%2C\">In this walkthrough, we will build a complete playable 3D scene in <code>Game/src/main.cpp</code> using the built-in test level (<code>Engine/include/test/level.h</code>) and assets in <code>Game/resources/</code>. You will see how every major engine subsystem plugs together in roughly 100 lines of C++.</p>\n<hr id=\"bkmrk-\">\n<h3 id=\"bkmrk-1.-include-engine-%26-\">1. Include Engine &amp; Raylib Headers</h3>\n<p id=\"bkmrk-start-game%2Fsrc%2Fmain.\">Start <code>Game/src/main.cpp</code> by pulling in the ECS, Raylib, core engine managers, components/systems, and the example level:</p>\n<pre id=\"bkmrk-%23include-%3Cecs%2Fentity\"><code class=\"language-cpp\">#include &lt;ecs/entity.h&gt;\n\n#include &lt;raylib.h&gt;\n#include &lt;resource_dir.h&gt;\n\n#include &lt;bsp/bsp_manager.h&gt;\n#include &lt;render/renderer_3d.h&gt;\n#include &lt;input/input_handler.h&gt;\n\n#include &lt;physics/components.h&gt;\n#include &lt;physics/systems.h&gt;\n#include &lt;bsp/components.h&gt;\n\n#include &lt;test/level.h&gt;\n\nusing namespace engine;\n</code></pre>\n<ul id=\"bkmrk-ecs%2Fentity.h-%E2%80%94-bring\">\n<li><strong><code>ecs/entity.h</code></strong> — Brings in <code>Scene</code> and the <code>Entity</code> wrapper.</li>\n<li><strong><code>raylib.h</code> &amp; <code>resource_dir.h</code></strong> — Window lifecycle, frame timing, and asset directory resolution.</li>\n<li><strong><code>bsp_manager.h</code>, <code>renderer_3d.h</code>, <code>input_handler.h</code></strong> — The three high-level engine subsystems.</li>\n<li><strong><code>physics/components.h</code>, <code>physics/systems.h</code>, <code>bsp/components.h</code></strong> — Transform, velocity, character controller, sprite components, and the physics update system.</li>\n<li><strong><code>test/level.h</code></strong> — Provides <code>test_level_sectors</code>, <code>test_level_sprites</code>, and <code>test_level_textures</code>.</li>\n</ul>\n<hr id=\"bkmrk--1\">\n<h3 id=\"bkmrk-2.-initialize-the-wi\">2. Initialize the Window &amp; OpenGL Context</h3>\n<p id=\"bkmrk-inside-int-main%28%29%2C-c\">Inside <code>int main()</code>, configure and create the Raylib window <strong>before</strong> instantiating GPU resources or loading textures:</p>\n<pre id=\"bkmrk-int-main%28%29-%7B-%2F%2F-wind\"><code class=\"language-cpp\">int main()\n{\n    // Window and context initialization\n    SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n    InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n    SetTargetFPS(60);\n    DisableCursor();\n\n    glm::float32_t delta_time = 0.0f;\n</code></pre>\n<ul id=\"bkmrk-flag_window_highdpi-\">\n<li><code>FLAG_WINDOW_HIGHDPI</code> ensures crisp rendering on Retina / HiDPI displays.</li>\n<li><code>WINDOW_RESOLUTION</code> defaults to <code>1024 x 600</code> (defined in <code>bsp/utils.h</code>).</li>\n<li><code>DisableCursor()</code> locks and hides the mouse cursor for first-person lookaround (toggleable in-game with <strong><code>TAB</code></strong>).</li>\n</ul>\n<hr id=\"bkmrk--2\">\n<h3 id=\"bkmrk-3.-instantiate-core-\">3. Instantiate Core Systems &amp; Create the Player Entity</h3>\n<p id=\"bkmrk-next%2C-create-the-sce\">Next, create the <code>Scene</code> and engine subsystems, then assemble the player by attaching ECS components:</p>\n<pre id=\"bkmrk-%2F%2F-core-systems-init\"><code class=\"language-cpp\">    // Core systems initialization\n    Scene scene(test_level_sectors, test_level_sprites, test_level_textures);\n    BspManager bsp_manager;\n    Renderer3D renderer;\n    InputHandler input_handler;\n\n    // Setup player entity and camera\n    Entity player = scene.create_main_camera(\n        glm::vec3(6.0f, CAM_HEIGHT + 2.0f, 5.0f),\n        0.0f,   // pitch\n        0.0f,   // yaw\n        60.0f   // vertical FOV (degrees)\n    );\n\n    // Setup player physics components\n    player.add_component&lt;TransformComponent&gt;(glm::vec3(6.0f, CAM_HEIGHT + 2.0f, 5.0f));\n    player.add_component&lt;VelocityComponent&gt;();\n\n    // Setup player character controller component\n    auto &amp;controller = player.add_component&lt;CharacterControllerComponent&gt;();\n    controller.radius = 0.5f;\n    controller.height = CAM_HEIGHT;\n    controller.speed = 5.0f;\n    controller.sensitivity = 9.0f;\n</code></pre>\n<p id=\"bkmrk-notice-the-ecs-desig\">Notice the ECS design in action:</p>\n<ul id=\"bkmrk-scene.create_main_ca\">\n<li><code>scene.create_main_camera(...)</code> creates an entity with a <code>CameraComponent</code> and registers it as the scene\'s active camera.</li>\n<li>Position is <strong>not</strong> stored inside <code>CameraComponent</code>—it lives in <code>TransformComponent</code>, shared cleanly by physics, BSP queries, and camera synchronization.</li>\n<li>Adding <code>VelocityComponent</code> and <code>CharacterControllerComponent</code> opts the player into <code>InputHandler</code> and <code>character_controller_update</code>.</li>\n</ul>\n<hr id=\"bkmrk--3\">\n<h3 id=\"bkmrk-4.-load-textures%2C-sp\">4. Load Textures, Spawn Sprites &amp; Build the BSP Level</h3>\n<p id=\"bkmrk-now-locate-game%2Freso\">Now locate <code>Game/resources</code>, upload textures to VRAM, spawn sprite entities into the ECS, build the BSP tree, and bake the 3D batched geometry:</p>\n<pre id=\"bkmrk-%2F%2F-resource-loading-\"><code class=\"language-cpp\">    // Resource loading\n    SearchAndSetResourceDir(\"Game/resources\");\n\n    for (const auto &amp;[id, path] : scene.get_textures())\n    {\n        renderer.load_texture(id, path);\n    }\n\n    // Spawn level sprites as ECS entities\n    for (const auto &amp;sprite : scene.get_sprites())\n    {\n        Entity sprite_entity = scene.create_entity();\n        sprite_entity.add_component&lt;TransformComponent&gt;(\n            sprite.position,\n            glm::vec3(0.0f),\n            glm::vec3(1.0f)\n        );\n        sprite_entity.add_component&lt;SpriteComponent&gt;(sprite.texture_id, sprite.tint);\n    }\n\n    // Initialize BSP level data and bake 3D GPU meshes\n    bsp_manager.load_level(scene.get_sectors());\n    renderer.load_segments(\n        bsp_manager.get_segments(),\n        bsp_manager.get_segments(),\n        scene.get_sectors(),\n        WINDOW_RESOLUTION\n    );\n</code></pre>\n<blockquote id=\"bkmrk-order-matters%3A-alway\">\n<p><strong>Order matters:</strong> Always call <code>renderer.load_texture(...)</code> <strong>before</strong> <code>renderer.load_segments(...)</code>. When <code>ViewRenderer</code> batches walls, floors, and ceilings into Raylib <code>Model</code>s, it binds each mesh\'s diffuse texture immediately from <code>TextureManager</code> (generating a cached procedural checkerboard for any missing or <code>-1</code> texture ID).</p>\n</blockquote>\n<hr id=\"bkmrk--4\">\n<h3 id=\"bkmrk-5.-write-the-main-ga\">5. Write the Main Game Loop</h3>\n<p id=\"bkmrk-each-frame-runs-four\">Each frame runs four clearly separated phases—<strong>Input → Physics → Camera &amp; BSP Sync → Render</strong>:</p>\n<pre id=\"bkmrk-%2F%2F-main-game-loop-wh\"><code class=\"language-cpp\">    // Main game loop\n    while (!WindowShouldClose())\n    {\n        delta_time = GetFrameTime();\n\n        // --- 1. Input ---\n        input_handler.update(player, delta_time);\n\n        if (IsKeyPressed(KEY_M))\n        {\n            renderer.get_map_renderer().toggle();\n        }\n\n        // --- 2. Physics ---\n        CameraComponent &amp;camera = player.get_component&lt;CameraComponent&gt;();\n        auto &amp;transform = player.get_component&lt;TransformComponent&gt;();\n\n        std::vector&lt;Sector&gt; nearby_sectors = bsp_manager.get_nearby_sectors(\n            glm::vec2(transform.position.x, transform.position.z),\n            player.get_component&lt;CharacterControllerComponent&gt;().radius\n        );\n\n        character_controller_update(&amp;scene, delta_time, nearby_sectors);\n\n        // --- 3. Camera Sync &amp; BSP Traversal ---\n        camera.refresh_raylib(transform.position);\n        bsp_manager.update(transform.get_bsp_position());\n\n        // --- 4. Render ---\n        renderer.render(\n            camera.get_raylib_camera(),\n            transform.get_bsp_position(),\n            bsp_manager.get_segment_ids_to_render(),\n            &amp;scene\n        );\n    }\n\n    CloseWindow();\n    return 0;\n}\n</code></pre>\n<h4 id=\"bkmrk-why-this-order%3F\">Why This Order?</h4>\n<ol id=\"bkmrk-input-first-sets-des\">\n<li><strong>Input first</strong> sets desired horizontal velocity, jump impulse, and updated camera yaw/pitch.</li>\n<li><strong>Physics second</strong> queries <code>bsp_manager.get_nearby_sectors(...)</code> (broad-phase) and runs <code>character_controller_update(...)</code> (gravity, wall push-out, floor/ceiling snapping) to produce the final valid <code>transform.position</code>.</li>\n<li><strong>Camera &amp; BSP sync third</strong> aligns Raylib\'s <code>Camera3D</code> to the post-collision position (eliminating jitter when sliding against walls) and traverses the BSP tree from the new 2D coordinates.</li>\n<li><strong>Render last</strong> draws the 3D world, distance-sorted ECS billboard sprites, and 2D overlays (FPS counter, controls HUD, and optional BSP debug map).</li>\n</ol>\n<blockquote id=\"bkmrk-tip-%28delta-time-safe\">\n<p><strong>Tip (Delta-Time Safety):</strong> During debugging (e.g., hitting a breakpoint or dragging the window), <code>GetFrameTime()</code> can spike and cause large physics steps. In production games, consider clamping <code>delta_time = std::min(GetFrameTime(), 0.05f);</code>.</p>\n</blockquote>\n','In this walkthrough, we will build a complete playable 3D scene in \nGame/src/main.cpp using the built-in test level (\nEngine/include/test/level.h) and assets in \nGame/resources/. You will see how every major engine subsystem plugs together in roughly 100 lines of C++.\n1. Include Engine & Raylib Headers\nStart \nGame/src/main.cpp by pulling in the ECS, Raylib, core engine managers, components/systems, and the example level:\n#include <ecs/entity.h>\n#include <raylib.h>\n#include <resource_dir.h>\n#include <bsp/bsp_manager.h>\n#include <render/renderer_3d.h>\n#include <input/input_handler.h>\n#include <physics/components.h>\n#include <physics/systems.h>\n#include <bsp/components.h>\n#include <test/level.h>\nusing namespace engine;\necs/entity.h — Brings in \nScene and the \nEntity wrapper.\nraylib.h & \nresource_dir.h — Window lifecycle, frame timing, and asset directory resolution.\nbsp_manager.h, \nrenderer_3d.h, \ninput_handler.h — The three high-level engine subsystems.\nphysics/components.h, \nphysics/systems.h, \nbsp/components.h — Transform, velocity, character controller, sprite components, and the physics update system.\ntest/level.h — Provides \ntest_level_sectors, \ntest_level_sprites, and \ntest_level_textures.\n2. Initialize the Window & OpenGL Context\nInside \nint main(), configure and create the Raylib window before instantiating GPU resources or loading textures:\nint main()\n{\n    // Window and context initialization\n    SetConfigFlags(FLAG_WINDOW_HIGHDPI);\n    InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\n    SetTargetFPS(60);\n    DisableCursor();\n    glm::float32_t delta_time = 0.0f;\nFLAG_WINDOW_HIGHDPI ensures crisp rendering on Retina / HiDPI displays.\nWINDOW_RESOLUTION defaults to \n1024 x 600 (defined in \nbsp/utils.h).\nDisableCursor() locks and hides the mouse cursor for first-person lookaround (toggleable in-game with \nTAB).\n3. Instantiate Core Systems & Create the Player Entity\nNext, create the \nScene and engine subsystems, then assemble the player by attaching ECS components:\n    // Core systems initialization\n    Scene scene(test_level_sectors, test_level_sprites, test_level_textures);\n    BspManager bsp_manager;\n    Renderer3D renderer;\n    InputHandler input_handler;\n    // Setup player entity and camera\n    Entity player = scene.create_main_camera(\n        glm::vec3(6.0f, CAM_HEIGHT + 2.0f, 5.0f),\n        0.0f,   // pitch\n        0.0f,   // yaw\n        60.0f   // vertical FOV (degrees)\n    );\n    // Setup player physics components\n    player.add_component<TransformComponent>(glm::vec3(6.0f, CAM_HEIGHT + 2.0f, 5.0f));\n    player.add_component<VelocityComponent>();\n    // Setup player character controller component\n    auto &controller = player.add_component<CharacterControllerComponent>();\n    controller.radius = 0.5f;\n    controller.height = CAM_HEIGHT;\n    controller.speed = 5.0f;\n    controller.sensitivity = 9.0f;\nNotice the ECS design in action:\nscene.create_main_camera(...) creates an entity with a \nCameraComponent and registers it as the scene\'s active camera.\nPosition is not stored inside \nCameraComponent—it lives in \nTransformComponent, shared cleanly by physics, BSP queries, and camera synchronization.\nAdding \nVelocityComponent and \nCharacterControllerComponent opts the player into \nInputHandler and \ncharacter_controller_update.\n4. Load Textures, Spawn Sprites & Build the BSP Level\nNow locate \nGame/resources, upload textures to VRAM, spawn sprite entities into the ECS, build the BSP tree, and bake the 3D batched geometry:\n    // Resource loading\n    SearchAndSetResourceDir(\"Game/resources\");\n    for (const auto &[id, path] : scene.get_textures())\n    {\n        renderer.load_texture(id, path);\n    }\n    // Spawn level sprites as ECS entities\n    for (const auto &sprite : scene.get_sprites())\n    {\n        Entity sprite_entity = scene.create_entity();\n        sprite_entity.add_component<TransformComponent>(\n            sprite.position,\n            glm::vec3(0.0f),\n            glm::vec3(1.0f)\n        );\n        sprite_entity.add_component<SpriteComponent>(sprite.texture_id, sprite.tint);\n    }\n    // Initialize BSP level data and bake 3D GPU meshes\n    bsp_manager.load_level(scene.get_sectors());\n    renderer.load_segments(\n        bsp_manager.get_segments(),\n        bsp_manager.get_segments(),\n        scene.get_sectors(),\n        WINDOW_RESOLUTION\n    );\nOrder matters: Always call \nrenderer.load_texture(...) before \nrenderer.load_segments(...). When \nViewRenderer batches walls, floors, and ceilings into Raylib \nModels, it binds each mesh\'s diffuse texture immediately from \nTextureManager (generating a cached procedural checkerboard for any missing or \n-1 texture ID).\n5. Write the Main Game Loop\nEach frame runs four clearly separated phases—Input → Physics → Camera & BSP Sync → Render:\n    // Main game loop\n    while (!WindowShouldClose())\n    {\n        delta_time = GetFrameTime();\n        // --- 1. Input ---\n        input_handler.update(player, delta_time);\n        if (IsKeyPressed(KEY_M))\n        {\n            renderer.get_map_renderer().toggle();\n        }\n        // --- 2. Physics ---\n        CameraComponent &camera = player.get_component<CameraComponent>();\n        auto &transform = player.get_component<TransformComponent>();\n        std::vector<Sector> nearby_sectors = bsp_manager.get_nearby_sectors(\n            glm::vec2(transform.position.x, transform.position.z),\n            player.get_component<CharacterControllerComponent>().radius\n        );\n        character_controller_update(&scene, delta_time, nearby_sectors);\n        // --- 3. Camera Sync & BSP Traversal ---\n        camera.refresh_raylib(transform.position);\n        bsp_manager.update(transform.get_bsp_position());\n        // --- 4. Render ---\n        renderer.render(\n            camera.get_raylib_camera(),\n            transform.get_bsp_position(),\n            bsp_manager.get_segment_ids_to_render(),\n            &scene\n        );\n    }\n    CloseWindow();\n    return 0;\n}\nWhy This Order?\nInput first sets desired horizontal velocity, jump impulse, and updated camera yaw/pitch.\nPhysics second queries \nbsp_manager.get_nearby_sectors(...) (broad-phase) and runs \ncharacter_controller_update(...) (gravity, wall push-out, floor/ceiling snapping) to produce the final valid \ntransform.position.\nCamera & BSP sync third aligns Raylib\'s \nCamera3D to the post-collision position (eliminating jitter when sliding against walls) and traverses the BSP tree from the new 2D coordinates.\nRender last draws the 3D world, distance-sorted ECS billboard sprites, and 2D overlays (FPS counter, controls HUD, and optional BSP debug map).\nTip (Delta-Time Safety): During debugging (e.g., hitting a breakpoint or dragging the window), \nGetFrameTime() can spike and cause large physics steps. In production games, consider clamping \ndelta_time = std::min(GetFrameTime(), 0.05f);.',1,'2026-11-22 21:13:12','2026-11-22 21:13:12','creating-a-simple-game','getting-started','version','In this walkthrough, we will build a complete playable 3D scene in `Game/src/main.cpp` using the built-in test level (`Engine/include/test/level.h`) and assets in `Game/resources/`. You will see how every major engine subsystem plugs together in roughly 100 lines of C++.\r\n\r\n---\r\n\r\n### 1. Include Engine & Raylib Headers\r\n\r\nStart `Game/src/main.cpp` by pulling in the ECS, Raylib, core engine managers, components/systems, and the example level:\r\n\r\n```cpp\r\n#include <ecs/entity.h>\r\n\r\n#include <raylib.h>\r\n#include <resource_dir.h>\r\n\r\n#include <bsp/bsp_manager.h>\r\n#include <render/renderer_3d.h>\r\n#include <input/input_handler.h>\r\n\r\n#include <physics/components.h>\r\n#include <physics/systems.h>\r\n#include <bsp/components.h>\r\n\r\n#include <test/level.h>\r\n\r\nusing namespace engine;\r\n```\r\n\r\n* **`ecs/entity.h`** — Brings in `Scene` and the `Entity` wrapper.\r\n* **`raylib.h` & `resource_dir.h`** — Window lifecycle, frame timing, and asset directory resolution.\r\n* **`bsp_manager.h`, `renderer_3d.h`, `input_handler.h`** — The three high-level engine subsystems.\r\n* **`physics/components.h`, `physics/systems.h`, `bsp/components.h`** — Transform, velocity, character controller, sprite components, and the physics update system.\r\n* **`test/level.h`** — Provides `test_level_sectors`, `test_level_sprites`, and `test_level_textures`.\r\n\r\n---\r\n\r\n### 2. Initialize the Window & OpenGL Context\r\n\r\nInside `int main()`, configure and create the Raylib window **before** instantiating GPU resources or loading textures:\r\n\r\n```cpp\r\nint main()\r\n{\r\n    // Window and context initialization\r\n    SetConfigFlags(FLAG_WINDOW_HIGHDPI);\r\n    InitWindow(WINDOW_RESOLUTION.x, WINDOW_RESOLUTION.y, \"BSP Game Engine\");\r\n    SetTargetFPS(60);\r\n    DisableCursor();\r\n\r\n    glm::float32_t delta_time = 0.0f;\r\n```\r\n\r\n* `FLAG_WINDOW_HIGHDPI` ensures crisp rendering on Retina / HiDPI displays.\r\n* `WINDOW_RESOLUTION` defaults to `1024 x 600` (defined in `bsp/utils.h`).\r\n* `DisableCursor()` locks and hides the mouse cursor for first-person lookaround (toggleable in-game with **`TAB`**).\r\n\r\n---\r\n\r\n### 3. Instantiate Core Systems & Create the Player Entity\r\n\r\nNext, create the `Scene` and engine subsystems, then assemble the player by attaching ECS components:\r\n\r\n```cpp\r\n    // Core systems initialization\r\n    Scene scene(test_level_sectors, test_level_sprites, test_level_textures);\r\n    BspManager bsp_manager;\r\n    Renderer3D renderer;\r\n    InputHandler input_handler;\r\n\r\n    // Setup player entity and camera\r\n    Entity player = scene.create_main_camera(\r\n        glm::vec3(6.0f, CAM_HEIGHT + 2.0f, 5.0f),\r\n        0.0f,   // pitch\r\n        0.0f,   // yaw\r\n        60.0f   // vertical FOV (degrees)\r\n    );\r\n\r\n    // Setup player physics components\r\n    player.add_component<TransformComponent>(glm::vec3(6.0f, CAM_HEIGHT + 2.0f, 5.0f));\r\n    player.add_component<VelocityComponent>();\r\n\r\n    // Setup player character controller component\r\n    auto &controller = player.add_component<CharacterControllerComponent>();\r\n    controller.radius = 0.5f;\r\n    controller.height = CAM_HEIGHT;\r\n    controller.speed = 5.0f;\r\n    controller.sensitivity = 9.0f;\r\n```\r\n\r\nNotice the ECS design in action:\r\n\r\n* `scene.create_main_camera(...)` creates an entity with a `CameraComponent` and registers it as the scene\'s active camera.\r\n* Position is **not** stored inside `CameraComponent`—it lives in `TransformComponent`, shared cleanly by physics, BSP queries, and camera synchronization.\r\n* Adding `VelocityComponent` and `CharacterControllerComponent` opts the player into `InputHandler` and `character_controller_update`.\r\n\r\n---\r\n\r\n### 4. Load Textures, Spawn Sprites & Build the BSP Level\r\n\r\nNow locate `Game/resources`, upload textures to VRAM, spawn sprite entities into the ECS, build the BSP tree, and bake the 3D batched geometry:\r\n\r\n```cpp\r\n    // Resource loading\r\n    SearchAndSetResourceDir(\"Game/resources\");\r\n\r\n    for (const auto &[id, path] : scene.get_textures())\r\n    {\r\n        renderer.load_texture(id, path);\r\n    }\r\n\r\n    // Spawn level sprites as ECS entities\r\n    for (const auto &sprite : scene.get_sprites())\r\n    {\r\n        Entity sprite_entity = scene.create_entity();\r\n        sprite_entity.add_component<TransformComponent>(\r\n            sprite.position,\r\n            glm::vec3(0.0f),\r\n            glm::vec3(1.0f)\r\n        );\r\n        sprite_entity.add_component<SpriteComponent>(sprite.texture_id, sprite.tint);\r\n    }\r\n\r\n    // Initialize BSP level data and bake 3D GPU meshes\r\n    bsp_manager.load_level(scene.get_sectors());\r\n    renderer.load_segments(\r\n        bsp_manager.get_segments(),\r\n        bsp_manager.get_segments(),\r\n        scene.get_sectors(),\r\n        WINDOW_RESOLUTION\r\n    );\r\n```\r\n\r\n> **Order matters:** Always call `renderer.load_texture(...)` **before** `renderer.load_segments(...)`. When `ViewRenderer` batches walls, floors, and ceilings into Raylib `Model`s, it binds each mesh\'s diffuse texture immediately from `TextureManager` (generating a cached procedural checkerboard for any missing or `-1` texture ID).\r\n\r\n---\r\n\r\n### 5. Write the Main Game Loop\r\n\r\nEach frame runs four clearly separated phases—**Input → Physics → Camera & BSP Sync → Render**:\r\n\r\n```cpp\r\n    // Main game loop\r\n    while (!WindowShouldClose())\r\n    {\r\n        delta_time = GetFrameTime();\r\n\r\n        // --- 1. Input ---\r\n        input_handler.update(player, delta_time);\r\n\r\n        if (IsKeyPressed(KEY_M))\r\n        {\r\n            renderer.get_map_renderer().toggle();\r\n        }\r\n\r\n        // --- 2. Physics ---\r\n        CameraComponent &camera = player.get_component<CameraComponent>();\r\n        auto &transform = player.get_component<TransformComponent>();\r\n\r\n        std::vector<Sector> nearby_sectors = bsp_manager.get_nearby_sectors(\r\n            glm::vec2(transform.position.x, transform.position.z),\r\n            player.get_component<CharacterControllerComponent>().radius\r\n        );\r\n\r\n        character_controller_update(&scene, delta_time, nearby_sectors);\r\n\r\n        // --- 3. Camera Sync & BSP Traversal ---\r\n        camera.refresh_raylib(transform.position);\r\n        bsp_manager.update(transform.get_bsp_position());\r\n\r\n        // --- 4. Render ---\r\n        renderer.render(\r\n            camera.get_raylib_camera(),\r\n            transform.get_bsp_position(),\r\n            bsp_manager.get_segment_ids_to_render(),\r\n            &scene\r\n        );\r\n    }\r\n\r\n    CloseWindow();\r\n    return 0;\r\n}\r\n```\r\n\r\n#### Why This Order?\r\n\r\n1. **Input first** sets desired horizontal velocity, jump impulse, and updated camera yaw/pitch.\r\n2. **Physics second** queries `bsp_manager.get_nearby_sectors(...)` (broad-phase) and runs `character_controller_update(...)` (gravity, wall push-out, floor/ceiling snapping) to produce the final valid `transform.position`.\r\n3. **Camera & BSP sync third** aligns Raylib\'s `Camera3D` to the post-collision position (eliminating jitter when sliding against walls) and traverses the BSP tree from the new 2D coordinates.\r\n4. **Render last** draws the 3D world, distance-sorted ECS billboard sprites, and 2D overlays (FPS counter, controls HUD, and optional BSP debug map).\r\n\r\n> **Tip (Delta-Time Safety):** During debugging (e.g., hitting a breakpoint or dragging the window), `GetFrameTime()` can spike and cause large physics steps. In production games, consider clamping `delta_time = std::min(GetFrameTime(), 0.05f);`.','Initial publish',1),
(50,22,'Running & Controls Reference','<p id=\"bkmrk-once-you-build-and-l\">Once you build and launch <code>bin/Debug/Game</code>, you spawn inside the built-in test level (<code>Engine/include/test/level.h</code>), which showcases:</p>\n<ul id=\"bkmrk-sector-0%3A-large-main\">\n<li><strong>Sector 0:</strong> Large main hall (<code>floor = 0.0</code>, <code>ceiling = 6.0</code>)</li>\n<li><strong>Sector 1:</strong> Textured claustrophobic diamond room (<code>floor = 0.0</code>, <code>ceiling = 2.0</code>)</li>\n<li><strong>Sector 2:</strong> Mid-air balcony (<code>floor = 2.0</code>, <code>ceiling = 4.0</code>)</li>\n<li><strong>Sector 3:</strong> Sunken trench (<code>floor = -3.0</code>, <code>ceiling = 0.0</code>)</li>\n<li><strong>Sector 4:</strong> High floating triangle platform (<code>floor = 4.0</code>, <code>ceiling = 6.0</code>) with a billboard sprite on top</li>\n<li><strong>Sector 5:</strong> Distant detached triangle sector (<code>floor = 0.0</code>, <code>ceiling = 6.0</code>)</li>\n</ul>\n<h3 id=\"bkmrk-built-in-controls\">Built-In Controls</h3>\n<table id=\"bkmrk-key-%2F-input-action-n\">\n<thead>\n<tr>\n<th align=\"left\">Key / Input</th>\n<th align=\"left\">Action</th>\n<th align=\"left\">Notes</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td align=\"left\"><strong><code>W</code> / <code>A</code> / <code>S</code> / <code>D</code></strong></td>\n<td align=\"left\">Move forward, left, backward, right</td>\n<td align=\"left\">Relative to camera\'s flattened XZ forward vector</td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>Mouse</code></strong></td>\n<td align=\"left\">Look around (yaw &amp; pitch)</td>\n<td align=\"left\">Pitch is clamped to <code>[-89.9°, 89.9°]</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>Arrow Keys</code></strong></td>\n<td align=\"left\">Fallback look around</td>\n<td align=\"left\">Rotates yaw/pitch at <code>100°/s</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>Space</code></strong></td>\n<td align=\"left\">Jump <em>(Normal mode)</em> / Fly Up <em>(Noclip)</em></td>\n<td align=\"left\">Requires <code>is_grounded == true</code> in normal mode</td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>Left Shift</code></strong></td>\n<td align=\"left\">Fly Down <em>(Noclip mode only)</em></td>\n<td align=\"left\">Moves straight down along <code>-Y</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>C</code></strong></td>\n<td align=\"left\">Toggle <strong>Creative / Noclip</strong> mode</td>\n<td align=\"left\">Disables gravity and wall/sector collisions</td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>M</code></strong></td>\n<td align=\"left\">Toggle <strong>2D BSP Debug Map</strong></td>\n<td align=\"left\">Dims 3D scene and animates BSP traversal in real time</td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>F</code></strong></td>\n<td align=\"left\">Toggle <strong>Free View</strong> flag</td>\n<td align=\"left\">Toggles <code>CameraComponent::free_view</code> state</td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>TAB</code></strong></td>\n<td align=\"left\">Toggle Mouse Cursor Lock</td>\n<td align=\"left\">Switches between <code>DisableCursor()</code> and <code>EnableCursor()</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>F11</code></strong></td>\n<td align=\"left\">Toggle Fullscreen</td>\n<td align=\"left\">Calls Raylib <code>ToggleFullscreen()</code></td>\n</tr>\n<tr>\n<td align=\"left\"><strong><code>ESC</code></strong></td>\n<td align=\"left\">Close Application</td>\n<td align=\"left\">Default Raylib exit key (<code>WindowShouldClose()</code>)</td>\n</tr>\n</tbody>\n</table>\n<h3 id=\"bkmrk-inspecting-the-bsp-t\">Inspecting the BSP Tree Live</h3>\n<p id=\"bkmrk-press-m-while-standi\">Press <strong><code>M</code></strong> while standing still, then take a step:</p>\n<ul id=\"bkmrk-dark-brown-lines-%26-g\">\n<li><strong>Dark brown lines &amp; gray dots:</strong> Original level wall segments and endpoints.</li>\n<li><strong>Blue arrows:</strong> Outward wall normals (useful for verifying segment orientation).</li>\n<li><strong>Green circle &amp; dark-green arrow:</strong> Your 2D position and facing vector.</li>\n<li><strong>Red lines (animated):</strong> Segments returned by <code>TreeTraverser::traverse</code> in front-to-back visibility order, drawn one every <code>0.1s</code> whenever you move so you can watch the BSP traversal order unfold live.</li>\n</ul>\n<hr id=\"bkmrk-\">\n<p id=\"bkmrk-next-book%3A-continue-\"><strong>Next Book:</strong> Continue to <strong><code>Engine Fundamentals → Engine Core Systems</code></strong> to dive into the internals of the EnTT ECS, BSP tree builder &amp; traverser, 3D rendering pipeline, and physics engine.</p>\n','Once you build and launch \nbin/Debug/Game, you spawn inside the built-in test level (\nEngine/include/test/level.h), which showcases:\nSector 0: Large main hall (\nfloor = 0.0, \nceiling = 6.0)\nSector 1: Textured claustrophobic diamond room (\nfloor = 0.0, \nceiling = 2.0)\nSector 2: Mid-air balcony (\nfloor = 2.0, \nceiling = 4.0)\nSector 3: Sunken trench (\nfloor = -3.0, \nceiling = 0.0)\nSector 4: High floating triangle platform (\nfloor = 4.0, \nceiling = 6.0) with a billboard sprite on top\nSector 5: Distant detached triangle sector (\nfloor = 0.0, \nceiling = 6.0)\nBuilt-In Controls\nKey / Input\nAction\nNotes\nW / \nA / \nS / \nD\nMove forward, left, backward, right\nRelative to camera\'s flattened XZ forward vector\nMouse\nLook around (yaw & pitch)\nPitch is clamped to \n[-89.9°, 89.9°]\nArrow Keys\nFallback look around\nRotates yaw/pitch at \n100°/s\nSpace\nJump (Normal mode) / Fly Up (Noclip)\nRequires \nis_grounded == true in normal mode\nLeft Shift\nFly Down (Noclip mode only)\nMoves straight down along \n-Y\nC\nToggle Creative / Noclip mode\nDisables gravity and wall/sector collisions\nM\nToggle 2D BSP Debug Map\nDims 3D scene and animates BSP traversal in real time\nF\nToggle Free View flag\nToggles \nCameraComponent::free_view state\nTAB\nToggle Mouse Cursor Lock\nSwitches between \nDisableCursor() and \nEnableCursor()\nF11\nToggle Fullscreen\nCalls Raylib \nToggleFullscreen()\nESC\nClose Application\nDefault Raylib exit key (\nWindowShouldClose())\nInspecting the BSP Tree Live\nPress \nM while standing still, then take a step:\nDark brown lines & gray dots: Original level wall segments and endpoints.\nBlue arrows: Outward wall normals (useful for verifying segment orientation).\nGreen circle & dark-green arrow: Your 2D position and facing vector.\nRed lines (animated): Segments returned by \nTreeTraverser::traverse in front-to-back visibility order, drawn one every \n0.1s whenever you move so you can watch the BSP traversal order unfold live.\nNext Book: Continue to \nEngine Fundamentals → Engine Core Systems to dive into the internals of the EnTT ECS, BSP tree builder & traverser, 3D rendering pipeline, and physics engine.',1,'2026-11-22 21:14:05','2026-11-22 21:14:05','running-controls-reference','getting-started','version','Once you build and launch `bin/Debug/Game`, you spawn inside the built-in test level (`Engine/include/test/level.h`), which showcases:\r\n\r\n* **Sector 0:** Large main hall (`floor = 0.0`, `ceiling = 6.0`)\r\n* **Sector 1:** Textured claustrophobic diamond room (`floor = 0.0`, `ceiling = 2.0`)\r\n* **Sector 2:** Mid-air balcony (`floor = 2.0`, `ceiling = 4.0`)\r\n* **Sector 3:** Sunken trench (`floor = -3.0`, `ceiling = 0.0`)\r\n* **Sector 4:** High floating triangle platform (`floor = 4.0`, `ceiling = 6.0`) with a billboard sprite on top\r\n* **Sector 5:** Distant detached triangle sector (`floor = 0.0`, `ceiling = 6.0`)\r\n\r\n### Built-In Controls\r\n\r\n| Key / Input | Action | Notes |\r\n| :--- | :--- | :--- |\r\n| **`W` / `A` / `S` / `D`** | Move forward, left, backward, right | Relative to camera\'s flattened XZ forward vector |\r\n| **`Mouse`** | Look around (yaw & pitch) | Pitch is clamped to `[-89.9°, 89.9°]` |\r\n| **`Arrow Keys`** | Fallback look around | Rotates yaw/pitch at `100°/s` |\r\n| **`Space`** | Jump *(Normal mode)* / Fly Up *(Noclip)* | Requires `is_grounded == true` in normal mode |\r\n| **`Left Shift`** | Fly Down *(Noclip mode only)* | Moves straight down along `-Y` |\r\n| **`C`** | Toggle **Creative / Noclip** mode | Disables gravity and wall/sector collisions |\r\n| **`M`** | Toggle **2D BSP Debug Map** | Dims 3D scene and animates BSP traversal in real time |\r\n| **`F`** | Toggle **Free View** flag | Toggles `CameraComponent::free_view` state |\r\n| **`TAB`** | Toggle Mouse Cursor Lock | Switches between `DisableCursor()` and `EnableCursor()` |\r\n| **`F11`** | Toggle Fullscreen | Calls Raylib `ToggleFullscreen()` |\r\n| **`ESC`** | Close Application | Default Raylib exit key (`WindowShouldClose()`) |\r\n\r\n### Inspecting the BSP Tree Live\r\n\r\nPress **`M`** while standing still, then take a step:\r\n\r\n* **Dark brown lines & gray dots:** Original level wall segments and endpoints.\r\n* **Blue arrows:** Outward wall normals (useful for verifying segment orientation).\r\n* **Green circle & dark-green arrow:** Your 2D position and facing vector.\r\n* **Red lines (animated):** Segments returned by `TreeTraverser::traverse` in front-to-back visibility order, drawn one every `0.1s` whenever you move so you can watch the BSP traversal order unfold live.\r\n\r\n---\r\n\r\n**Next Book:** Continue to **`Engine Fundamentals → Engine Core Systems`** to dive into the internals of the EnTT ECS, BSP tree builder & traverser, 3D rendering pipeline, and physics engine.','Initial publish',1);
/*!40000 ALTER TABLE `page_revisions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_resets` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NOT NULL,
  KEY `password_resets_email_index` (`email`),
  KEY `password_resets_token_index` (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `permission_role`
--

DROP TABLE IF EXISTS `permission_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `permission_role` (
  `permission_id` int(10) unsigned NOT NULL,
  `role_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `permission_role_role_id_foreign` (`role_id`),
  CONSTRAINT `permission_role_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `role_permissions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `permission_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission_role`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `permission_role` WRITE;
/*!40000 ALTER TABLE `permission_role` DISABLE KEYS */;
INSERT INTO `permission_role` VALUES
(19,1),
(20,1),
(21,1),
(22,1),
(23,1),
(24,1),
(25,1),
(26,1),
(27,1),
(28,1),
(29,1),
(30,1),
(31,1),
(32,1),
(33,1),
(34,1),
(35,1),
(36,1),
(37,1),
(38,1),
(39,1),
(40,1),
(41,1),
(42,1),
(43,1),
(44,1),
(45,1),
(46,1),
(47,1),
(48,1),
(49,1),
(50,1),
(51,1),
(52,1),
(53,1),
(54,1),
(55,1),
(56,1),
(57,1),
(58,1),
(59,1),
(60,1),
(61,1),
(62,1),
(63,1),
(64,1),
(65,1),
(66,1),
(67,1),
(68,1),
(69,1),
(70,1),
(71,1),
(72,1),
(73,1),
(74,1),
(75,1),
(76,1),
(77,1),
(78,1),
(79,1),
(80,1),
(24,2),
(25,2),
(26,2),
(27,2),
(28,2),
(29,2),
(30,2),
(31,2),
(32,2),
(33,2),
(34,2),
(35,2),
(36,2),
(37,2),
(38,2),
(39,2),
(40,2),
(41,2),
(42,2),
(43,2),
(44,2),
(45,2),
(46,2),
(47,2),
(48,2),
(49,2),
(50,2),
(51,2),
(52,2),
(53,2),
(66,2),
(67,2),
(68,2),
(69,2),
(70,2),
(71,2),
(72,2),
(73,2),
(76,2),
(80,2),
(48,3),
(49,3),
(50,3),
(51,3),
(52,3),
(53,3),
(66,3),
(67,3),
(76,3),
(80,3),
(48,4),
(49,4),
(50,4),
(51,4),
(52,4),
(53,4),
(66,4),
(67,4),
(76,4),
(80,4);
/*!40000 ALTER TABLE `permission_role` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `references`
--

DROP TABLE IF EXISTS `references`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `references` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `from_id` bigint(20) unsigned NOT NULL,
  `from_type` varchar(25) NOT NULL,
  `to_id` bigint(20) unsigned NOT NULL,
  `to_type` varchar(25) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `references_from_id_index` (`from_id`),
  KEY `references_from_type_index` (`from_type`),
  KEY `references_to_id_index` (`to_id`),
  KEY `references_to_type_index` (`to_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `references`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `references` WRITE;
/*!40000 ALTER TABLE `references` DISABLE KEYS */;
/*!40000 ALTER TABLE `references` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `role_permissions`
--

DROP TABLE IF EXISTS `role_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_permissions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_permissions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `role_permissions` WRITE;
/*!40000 ALTER TABLE `role_permissions` DISABLE KEYS */;
INSERT INTO `role_permissions` VALUES
(19,'settings-manage','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(20,'users-manage','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(21,'user-roles-manage','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(22,'restrictions-manage-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(23,'restrictions-manage-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(24,'book-create-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(25,'book-create-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(26,'book-update-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(27,'book-update-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(28,'book-delete-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(29,'book-delete-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(30,'page-create-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(31,'page-create-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(32,'page-update-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(33,'page-update-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(34,'page-delete-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(35,'page-delete-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(36,'chapter-create-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(37,'chapter-create-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(38,'chapter-update-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(39,'chapter-update-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(40,'chapter-delete-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(41,'chapter-delete-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(42,'image-create-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(43,'image-create-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(44,'image-update-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(45,'image-update-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(46,'image-delete-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(47,'image-delete-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(48,'book-view-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(49,'book-view-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(50,'page-view-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(51,'page-view-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(52,'chapter-view-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(53,'chapter-view-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(54,'attachment-create-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(55,'attachment-create-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(56,'attachment-update-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(57,'attachment-update-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(58,'attachment-delete-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(59,'attachment-delete-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(60,'comment-create-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(61,'comment-create-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(62,'comment-update-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(63,'comment-update-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(64,'comment-delete-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(65,'comment-delete-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(66,'bookshelf-view-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(67,'bookshelf-view-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(68,'bookshelf-create-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(69,'bookshelf-create-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(70,'bookshelf-update-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(71,'bookshelf-update-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(72,'bookshelf-delete-all','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(73,'bookshelf-delete-own','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(74,'templates-manage','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(75,'access-api','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(76,'content-export','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(77,'editor-change','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(78,'receive-notifications','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(79,'content-import','2026-05-04 12:52:56','2026-05-04 12:52:56'),
(80,'revision-view-all','2026-11-08 17:32:52','2026-11-08 17:32:52');
/*!40000 ALTER TABLE `role_permissions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `role_user`
--

DROP TABLE IF EXISTS `role_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_user` (
  `user_id` int(10) unsigned NOT NULL,
  `role_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `role_user_role_id_foreign` (`role_id`),
  CONSTRAINT `role_user_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `role_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_user`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `role_user` WRITE;
/*!40000 ALTER TABLE `role_user` DISABLE KEYS */;
INSERT INTO `role_user` VALUES
(1,1),
(2,4);
/*!40000 ALTER TABLE `role_user` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `display_name` varchar(191) DEFAULT NULL,
  `description` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `system_name` varchar(191) NOT NULL,
  `external_auth_id` varchar(180) NOT NULL DEFAULT '',
  `mfa_enforced` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `roles_system_name_index` (`system_name`),
  KEY `roles_external_auth_id_index` (`external_auth_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES
(1,'Admin','Administrator of the whole application','2026-05-04 12:52:56','2026-05-04 12:52:56','admin','',0),
(2,'Editor','User can edit Books, Chapters & Pages','2026-05-04 12:52:56','2026-05-04 12:52:56','','',0),
(3,'Viewer','User can view books & their content behind authentication','2026-05-04 12:52:56','2026-05-04 12:52:56','','',0),
(4,'Public','The role given to public visitors if allowed','2026-05-04 12:52:56','2026-05-04 12:52:56','public','',0);
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `search_terms`
--

DROP TABLE IF EXISTS `search_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `search_terms` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `term` varchar(180) NOT NULL,
  `entity_type` varchar(100) NOT NULL,
  `entity_id` bigint(20) unsigned NOT NULL,
  `score` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `search_terms_term_index` (`term`),
  KEY `search_terms_entity_type_index` (`entity_type`),
  KEY `search_terms_entity_type_entity_id_index` (`entity_type`,`entity_id`),
  KEY `search_terms_score_index` (`score`)
) ENGINE=InnoDB AUTO_INCREMENT=6429 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `search_terms`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `search_terms` WRITE;
/*!40000 ALTER TABLE `search_terms` DISABLE KEYS */;
INSERT INTO `search_terms` VALUES
(101,'Getting','book',2,48),
(102,'Started','book',2,48),
(103,'This','book',2,1),
(104,'book','book',2,1),
(105,'describes','book',2,1),
(106,'how','book',2,1),
(107,'to','book',2,1),
(108,'set','book',2,1),
(109,'up','book',2,1),
(110,'a','book',2,1),
(111,'environment','book',2,1),
(112,'setup','book',2,6),
(113,'for','book',2,1),
(114,'the','book',2,1),
(115,'engine','book',2,1),
(116,'\r','book',2,1),
(117,'engine.\r','book',2,1),
(118,'chapter','book',2,3),
(119,'category','book',2,3),
(120,'1','book',2,5),
(210,'Chapter','chapter',4,48),
(211,'1','chapter',4,48),
(212,'Engine','chapter',4,48),
(213,'Structure','chapter',4,48),
(214,'This','chapter',4,1),
(215,'chapter','chapter',4,1),
(216,'explains','chapter',4,1),
(217,'the','chapter',4,2),
(218,'main','chapter',4,2),
(219,'project','chapter',4,6),
(220,'structure','chapter',4,6),
(221,'of','chapter',4,1),
(222,'engine','chapter',4,1),
(223,'technologies','chapter',4,6),
(224,'and','chapter',4,1),
(225,'how','chapter',4,1),
(226,'they','chapter',4,1),
(227,'are','chapter',4,1),
(228,'related','chapter',4,1),
(229,'to','chapter',4,1),
(230,'one','chapter',4,1),
(231,'another','chapter',4,1),
(232,'\r','chapter',4,1),
(233,'another.\r','chapter',4,1),
(234,'category','chapter',4,6),
(235,'project-structure','chapter',4,5),
(236,'Overview','page',5,40),
(237,'The','page',5,2),
(238,'project','page',5,3),
(239,'is','page',5,2),
(240,'a','page',5,2),
(241,'Low','page',5,1),
(242,'Level','page',5,1),
(243,'Binary','page',5,1),
(244,'Space','page',5,1),
(245,'Partitioning','page',5,1),
(246,'BSP','page',5,2),
(247,'based','page',5,1),
(248,'game','page',5,1),
(249,'engine','page',5,2),
(250,'There','page',5,1),
(251,'are','page',5,1),
(252,'multiple','page',5,1),
(253,'technologies','page',5,1),
(254,'included','page',5,1),
(255,'to','page',5,1),
(256,'implement','page',5,1),
(257,'this','page',5,1),
(258,'technology','page',5,1),
(259,'development','page',5,1),
(260,'and','page',5,1),
(261,'build','page',5,1),
(262,'wise','page',5,1),
(263,'C++','page',5,2),
(264,'Main','page',5,1),
(265,'programming','page',5,1),
(266,'language','page',5,1),
(267,'for','page',5,4),
(268,'the','page',5,2),
(269,'engine\r','page',5,1),
(270,'RayLib','page',5,1),
(271,'An','page',5,2),
(272,'open','page',5,1),
(273,'source','page',5,1),
(274,'open-source','page',5,1),
(275,'cross','page',5,2),
(276,'platform','page',5,2),
(277,'cross-platform','page',5,2),
(278,'graphics','page',5,1),
(279,'library','page',5,4),
(280,'creating','page',5,2),
(281,'games/game','page',5,1),
(282,'engines\r','page',5,1),
(283,'GLM','page',5,1),
(284,'OpenGL','page',5,1),
(285,'Mathematics','page',5,1),
(286,'\r','page',5,2),
(287,'EarCut','page',5,1),
(288,'A','page',5,2),
(289,'single','page',5,1),
(290,'header','page',5,1),
(291,'single-header','page',5,1),
(292,'that','page',5,2),
(293,'implements','page',5,1),
(294,'Ear','page',5,1),
(295,'Clipping','page',5,1),
(296,'floor','page',5,1),
(297,'&','page',5,1),
(298,'ceiling','page',5,1),
(299,'calculations','page',5,1),
(300,'PreMake','page',5,1),
(301,'management','page',5,1),
(302,'tool','page',5,1),
(303,'used','page',5,2),
(304,'structure','page',5,1),
(305,'on','page',5,1),
(306,'every','page',5,1),
(307,'environment','page',5,1),
(308,'mainly','page',5,1),
(309,'compiled','page',5,1),
(310,'into','page',5,1),
(311,'file','page',5,1),
(312,'can','page',5,1),
(313,'be','page',5,1),
(314,'everywhere','page',5,1),
(389,'Directory','page',6,43),
(390,'Structure','page',6,40),
(391,'You','page',6,1),
(392,'can','page',6,2),
(393,'find','page',6,1),
(394,'the','page',6,5),
(395,'source','page',6,3),
(396,'code','page',6,1),
(397,'on','page',6,2),
(398,'GitHub','page',6,1),
(399,'feel','page',6,1),
(400,'free','page',6,1),
(401,'to','page',6,2),
(402,'look','page',6,1),
(403,'it','page',6,3),
(404,'up','page',6,1),
(405,'and','page',6,5),
(406,'play','page',6,1),
(407,'with','page',6,1),
(408,'Main','page',6,3),
(409,'There','page',6,1),
(410,'are','page',6,2),
(411,'multiple','page',6,1),
(412,'directories','page',6,2),
(413,'that','page',6,1),
(414,'manages','page',6,1),
(415,'whole','page',6,1),
(416,'project','page',6,3),
(417,'Docs','page',6,1),
(418,'Documentation','page',6,1),
(419,'website','page',6,1),
(420,'one','page',6,1),
(421,'you','page',6,1),
(422,'re','page',6,1),
(423,'reading','page',6,1),
(424,'in','page',6,2),
(425,'right','page',6,1),
(426,'now','page',6,1),
(427,'\r','page',6,3),
(428,'Engine','page',6,5),
(429,'Game','page',6,7),
(430,'s','page',6,1),
(431,'code\r','page',6,1),
(432,'example\r','page',6,1),
(433,'build','page',6,2),
(434,'tools','page',6,1),
(435,'for','page',6,1),
(436,'creating','page',6,1),
(437,'using','page',6,1),
(438,'premake5','page',6,2),
(439,'executables','page',6,1),
(440,'lua','page',6,1),
(441,'premake5.lua','page',6,1),
(442,'PreMake','page',6,1),
(443,'configuration','page',6,1),
(444,'&','page',6,3),
(445,'Example','page',6,3),
(446,'Directories','page',6,3),
(447,'The','page',6,1),
(448,'engine','page',6,1),
(449,'game','page',6,2),
(450,'example','page',6,1),
(451,'managed','page',6,1),
(452,'a','page',6,1),
(453,'similar','page',6,1),
(454,'way','page',6,1),
(455,'include','page',6,1),
(456,'C++','page',6,2),
(457,'header','page',6,1),
(458,'files','page',6,1),
(459,'be','page',6,2),
(460,'also','page',6,1),
(461,'added','page',6,1),
(462,'will','page',6,1),
(463,'explained','page',6,1),
(464,'later','page',6,1),
(465,'src','page',6,1),
(466,'files\r','page',6,1),
(467,'resources','page',6,2),
(468,'such','page',6,1),
(469,'as','page',6,1),
(470,'images','page',6,1),
(471,'fonts','page',6,1),
(472,'sounds','page',6,1),
(1161,'Chapter','chapter',8,48),
(1162,'2','chapter',8,48),
(1163,'Hello','chapter',8,48),
(1164,'World','chapter',8,48),
(1165,'Create','chapter',8,1),
(1166,'a','chapter',8,2),
(1167,'basic','chapter',8,1),
(1168,'project','chapter',8,1),
(1169,'with','chapter',8,1),
(1170,'prepared','chapter',8,1),
(1171,'world','chapter',8,1),
(1172,'map','chapter',8,1),
(1173,'and','chapter',8,1),
(1174,'objects','chapter',8,1),
(1175,'\r','chapter',8,1),
(1176,'objects.\r','chapter',8,1),
(1399,'Summary','page',9,40),
(1400,'In','page',9,2),
(1401,'this','page',9,1),
(1402,'chapter','page',9,2),
(1403,'we','page',9,2),
(1404,'learned','page',9,1),
(1405,'the','page',9,4),
(1406,'main','page',9,2),
(1407,'project','page',9,2),
(1408,'directory','page',9,1),
(1409,'structure','page',9,1),
(1410,'and','page',9,3),
(1411,'technologies','page',9,1),
(1412,'used','page',9,1),
(1413,'for','page',9,1),
(1414,'building','page',9,1),
(1415,'developing','page',9,1),
(1416,'engine','page',9,1),
(1417,'next','page',9,1),
(1418,'ll','page',9,1),
(1419,'learn','page',9,1),
(1420,'how','page',9,1),
(1421,'to','page',9,1),
(1422,'setup','page',9,1),
(1423,'create','page',9,1),
(1424,'are','page',9,1),
(1425,'first','page',9,1),
(1666,'Project','page',7,47),
(1667,'Setup','page',7,40),
(1668,'Now','page',7,1),
(1669,'we','page',7,5),
(1670,'ll','page',7,2),
(1671,'go','page',7,1),
(1672,'through','page',7,1),
(1673,'the','page',7,26),
(1674,'setup','page',7,2),
(1675,'process','page',7,1),
(1676,'Most','page',7,1),
(1677,'of','page',7,2),
(1678,'is','page',7,1),
(1679,'based','page',7,1),
(1680,'on','page',7,3),
(1681,'RayLib','page',7,2),
(1682,'s','page',7,4),
(1683,'Quickstart','page',7,2),
(1684,'Requirements','page',7,3),
(1685,'Build','page',7,7),
(1686,'Tools','page',7,1),
(1687,'Such','page',7,1),
(1688,'as','page',7,2),
(1689,'Make','page',7,3),
(1690,'MinGW','page',7,1),
(1691,'VS','page',7,1),
(1692,'Builder','page',7,1),
(1693,'etc','page',7,1),
(1694,'Premake5','page',7,1),
(1695,'Included','page',7,1),
(1696,'in','page',7,5),
(1697,'build','page',7,8),
(1698,'directory','page',7,8),
(1699,'Add','page',7,3),
(1700,'Before','page',7,1),
(1701,'building','page',7,1),
(1702,'environment','page',7,6),
(1703,'should','page',7,3),
(1704,'create','page',7,2),
(1705,'a','page',7,2),
(1706,'new','page',7,1),
(1707,'project','page',7,8),
(1708,'Clone','page',7,1),
(1709,'repository','page',7,2),
(1710,'to','page',7,8),
(1711,'your','page',7,5),
(1712,'local','page',7,1),
(1713,'machine','page',7,2),
(1714,'Go','page',7,1),
(1715,'premake5','page',7,4),
(1716,'lua','page',7,2),
(1717,'premake5.lua','page',7,2),
(1718,'file','page',7,4),
(1719,'and','page',7,5),
(1720,'add','page',7,2),
(1721,'following','page',7,2),
(1722,'lines','page',7,1),
(1723,'========================================================','page',7,2),
(1724,'PROJECT','page',7,1),
(1725,'3','page',7,1),
(1726,'THE','page',7,1),
(1727,'GAME','page',7,1),
(1728,'Executable','page',7,1),
(1729,'workspaceName','page',7,1),
(1730,'kind','page',7,3),
(1731,'ConsoleApp','page',7,1),
(1732,'language','page',7,1),
(1733,'C++','page',7,1),
(1734,'targetdir','page',7,1),
(1735,'bin/%','page',7,2),
(1736,'cfg','page',7,3),
(1737,'buildcfg','page',7,3),
(1738,'cfg.buildcfg','page',7,3),
(1739,'objdir','page',7,1),
(1740,'obj/%','page',7,1),
(1741,'/Game','page',7,1),
(1742,'filter','page',7,13),
(1743,'system','page',7,8),
(1744,'windows','page',7,5),
(1745,'configurations','page',7,2),
(1746,'Release','page',7,2),
(1747,'action','page',7,5),
(1748,'gmake*','page',7,1),
(1749,'WindowedApp','page',7,2),
(1750,'buildoptions','page',7,3),
(1751,'Wl','page',7,1),
(1752,'-Wl','page',7,1),
(1753,'subsystem','page',7,1),
(1754,'-subsystem','page',7,1),
(1755,'vs*','page',7,4),
(1756,'entrypoint','page',7,1),
(1757,'mainCRTStartup','page',7,1),
(1758,'debugdir','page',7,1),
(1759,'$','page',7,1),
(1760,'SolutionDir','page',7,1),
(1761,'vpaths','page',7,1),
(1762,'Header','page',7,1),
(1763,'Files/*','page',7,3),
(1764,'=','page',7,3),
(1765,'Game/include/**','page',7,4),
(1766,'h','page',7,2),
(1767,'Game/include/**.h','page',7,2),
(1768,'hpp','page',7,2),
(1769,'Game/include/**.hpp','page',7,2),
(1770,'Source','page',7,1),
(1771,'Game/src/**','page',7,4),
(1772,'c','page',7,2),
(1773,'Game/src/**.c','page',7,2),
(1774,'cpp','page',7,2),
(1775,'Game/src/**.cpp','page',7,2),
(1776,'Game','page',7,5),
(1777,'Resource','page',7,1),
(1778,'Game/resources/**','page',7,2),
(1779,'Grab','page',7,1),
(1780,'source','page',7,1),
(1781,'code','page',7,3),
(1782,'ONLY','page',7,1),
(1783,'from','page',7,4),
(1784,'folder','page',7,1),
(1785,'files','page',7,2),
(1786,'The','page',7,2),
(1787,'needs','page',7,1),
(1788,'see','page',7,1),
(1789,'Engine','page',7,2),
(1790,'headers','page',7,1),
(1791,'includedirs','page',7,1),
(1792,'Engine/include','page',7,1),
(1793,'Game/include','page',7,1),
(1794,'external/glm','page',7,1),
(1795,'raylib_dir','page',7,1),
(1796,'/src','page',7,1),
(1797,'LINKING','page',7,1),
(1798,'links','page',7,7),
(1799,'AND','page',7,1),
(1800,'Raylib','page',7,1),
(1801,'BSPEngine','page',7,1),
(1802,'raylib','page',7,1),
(1803,'cdialect','page',7,1),
(1804,'C17','page',7,1),
(1805,'cppdialect','page',7,1),
(1806,'C++17','page',7,1),
(1807,'platform_defines','page',7,1),
(1808,'defines','page',7,2),
(1809,'_WINSOCK_DEPRECATED_NO_WARNINGS','page',7,1),
(1810,'_CRT_SECURE_NO_WARNINGS','page',7,1),
(1811,'characterset','page',7,1),
(1812,'Unicode','page',7,1),
(1813,'/Zc','page',7,1),
(1814,'__cplusplus','page',7,1),
(1815,'OS','page',7,1),
(1816,'SPECIFIC','page',7,1),
(1817,'SYSTEM','page',7,1),
(1818,'LINKS','page',7,1),
(1819,'_WIN32','page',7,1),
(1820,'winmm','page',7,1),
(1821,'gdi32','page',7,1),
(1822,'opengl32','page',7,1),
(1823,'libdirs','page',7,1),
(1824,'linux','page',7,3),
(1825,'stdc++','page',7,1),
(1826,'pthread','page',7,1),
(1827,'m','page',7,1),
(1828,'dl','page',7,1),
(1829,'rt','page',7,1),
(1830,'options','page',7,2),
(1831,'wayland=off','page',7,1),
(1832,'X11','page',7,1),
(1833,'wayland=on','page',7,1),
(1834,'wayland','page',7,3),
(1835,'client','page',7,1),
(1836,'wayland-client','page',7,1),
(1837,'cursor','page',7,1),
(1838,'wayland-cursor','page',7,1),
(1839,'egl','page',7,1),
(1840,'wayland-egl','page',7,1),
(1841,'xkbcommon','page',7,1),
(1842,'macosx','page',7,1),
(1843,'stdlib=libc++','page',7,1),
(1844,'-stdlib=libc++','page',7,1),
(1845,'c++','page',7,1),
(1846,'OpenGL','page',7,1),
(1847,'framework','page',7,7),
(1848,'OpenGL.framework','page',7,1),
(1849,'Cocoa','page',7,1),
(1850,'Cocoa.framework','page',7,1),
(1851,'IOKit','page',7,1),
(1852,'IOKit.framework','page',7,1),
(1853,'CoreFoundation','page',7,1),
(1854,'CoreFoundation.framework','page',7,1),
(1855,'CoreAudio','page',7,1),
(1856,'CoreAudio.framework','page',7,1),
(1857,'CoreVideo','page',7,1),
(1858,'CoreVideo.framework','page',7,1),
(1859,'AudioToolbox','page',7,1),
(1860,'AudioToolbox.framework','page',7,1),
(1861,'sure','page',7,3),
(1862,'that','page',7,2),
(1863,'you','page',7,7),
(1864,'replace','page',7,1),
(1865,'with','page',7,1),
(1866,'name','page',7,1),
(1867,'Also','page',7,1),
(1868,'make','page',7,3),
(1869,'has','page',7,1),
(1870,'at','page',7,1),
(1871,'list','page',7,1),
(1872,'src','page',7,1),
(1873,'include','page',7,1),
(1874,'resources','page',7,1),
(1875,'are','page',7,1),
(1876,'recommended','page',7,1),
(1877,'too','page',7,1),
(1878,'Environment','page',7,3),
(1879,'To','page',7,3),
(1880,'use','page',7,3),
(1881,'PreMake','page',7,2),
(1882,'run','page',7,4),
(1883,'for','page',7,1),
(1884,'check','page',7,1),
(1885,'out','page',7,1),
(1886,'section','page',7,1),
(1887,'Page','page',7,1),
(1888,'Example','page',7,1),
(1889,'gmake','page',7,2),
(1890,'Note','page',7,3),
(1891,'If','page',7,1),
(1892,'executable','page',7,2),
(1893,'main','page',7,3),
(1894,'by','page',7,1),
(1895,'moving','page',7,1),
(1896,'this','page',7,2),
(1897,'refencing','page',7,1),
(1898,'premake','page',7,1),
(1899,'such','page',7,2),
(1900,'/build/premake5','page',7,1),
(1901,'./build/premake5','page',7,1),
(1902,'This','page',7,1),
(1903,'will','page',7,1),
(1904,'using','page',7,1),
(1905,'configuration','page',7,1),
(1906,'Important','page',7,1),
(1907,'everytime','page',7,1),
(1908,'want','page',7,1),
(1909,'In','page',7,1),
(1910,'article','page',7,1),
(1911,'assume','page',7,1),
(1912,'have','page',7,1),
(1913,'Meaning','page',7,1),
(1914,'it','page',7,2),
(1915,'haven','page',7,2),
(1916,'t','page',7,3),
(1917,'been','page',7,1),
(1918,'tested','page',7,1),
(1919,'Visual','page',7,1),
(1920,'Studio','page',7,1),
(1921,'just','page',7,1),
(1922,'command','page',7,1),
(1923,'For','page',7,1),
(1924,'now','page',7,1),
(1925,'won','page',7,1),
(1926,'do','page',7,1),
(1927,'much','page',7,1),
(1928,'because','page',7,1),
(1929,'created','page',7,1),
(1930,'any','page',7,1),
(1931,'next','page',7,1),
(1932,'page','page',7,1),
(1933,'learn','page',7,1),
(1934,'how','page',7,1),
(1935,'an','page',7,1),
(1936,'example','page',7,1),
(1937,'game','page',7,1),
(3668,'Creating','page',10,40),
(3669,'a','page',10,43),
(3670,'Simple','page',10,40),
(3671,'Game','page',10,46),
(3672,'Introduction','page',10,3),
(3673,'We','page',10,3),
(3674,'re','page',10,1),
(3675,'going','page',10,1),
(3676,'to','page',10,4),
(3677,'create','page',10,1),
(3678,'simple','page',10,2),
(3679,'game','page',10,4),
(3680,'only','page',10,1),
(3681,'in','page',10,5),
(3682,'our','page',10,2),
(3683,'main','page',10,5),
(3684,'cpp','page',10,1),
(3685,'main.cpp','page',10,1),
(3686,'file','page',10,2),
(3687,'Also','page',10,1),
(3688,'we','page',10,3),
(3689,'ll','page',10,6),
(3690,'dive','page',10,1),
(3691,'into','page',10,1),
(3692,'more','page',10,1),
(3693,'details','page',10,1),
(3694,'the','page',10,24),
(3695,'next','page',10,2),
(3696,'chapters','page',10,2),
(3697,'for','page',10,9),
(3698,'now','page',10,2),
(3699,'it','page',10,2),
(3700,'s','page',10,1),
(3701,'rather','page',10,1),
(3702,'All','page',10,2),
(3703,'of','page',10,5),
(3704,'used','page',10,2),
(3705,'resources','page',10,3),
(3706,'except','page',10,1),
(3707,'wabbit','page',10,1),
(3708,'sprite','page',10,1),
(3709,'that','page',10,2),
(3710,'be','page',10,3),
(3711,'this','page',10,4),
(3712,'tutorial','page',10,1),
(3713,'are','page',10,1),
(3714,'made','page',10,1),
(3715,'by','page',10,2),
(3716,'engine','page',10,4),
(3717,'creator','page',10,1),
(3718,'walk','page',10,1),
(3719,'through','page',10,1),
(3720,'each','page',10,2),
(3721,'step','page',10,1),
(3722,'creating','page',10,1),
(3723,'Include','page',10,3),
(3724,'Headers','page',10,3),
(3725,'//','page',10,19),
(3726,'1','page',10,1),
(3727,'Entity','page',10,3),
(3728,'Component','page',10,2),
(3729,'System','page',10,2),
(3730,'ECS','page',10,2),
(3731,'#include','page',10,10),
(3732,'ecs/entity','page',10,1),
(3733,'h','page',10,10),
(3734,'ecs/entity.h','page',10,1),
(3735,'2','page',10,1),
(3736,'RayLib','page',10,5),
(3737,'Related','page',10,2),
(3738,'RayLib-Related','page',10,2),
(3739,'Code','page',10,2),
(3740,'raylib','page',10,1),
(3741,'raylib.h','page',10,1),
(3742,'resource_dir','page',10,1),
(3743,'resource_dir.h','page',10,1),
(3744,'3','page',10,1),
(3745,'Engine','page',10,6),
(3746,'Cores','page',10,2),
(3747,'bsp/bsp_manager','page',10,1),
(3748,'bsp/bsp_manager.h','page',10,1),
(3749,'render/renderer_3d','page',10,1),
(3750,'render/renderer_3d.h','page',10,1),
(3751,'input/input_handler','page',10,1),
(3752,'input/input_handler.h','page',10,1),
(3753,'4','page',10,1),
(3754,'Physics','page',10,2),
(3755,'and','page',10,12),
(3756,'BSP','page',10,7),
(3757,'related','page',10,2),
(3758,'components','page',10,3),
(3759,'systems','page',10,4),
(3760,'physics/components','page',10,1),
(3761,'physics/components.h','page',10,1),
(3762,'physics/systems','page',10,1),
(3763,'physics/systems.h','page',10,1),
(3764,'bsp/components','page',10,1),
(3765,'bsp/components.h','page',10,1),
(3766,'5','page',10,1),
(3767,'Example','page',10,2),
(3768,'Level','page',10,2),
(3769,'data','page',10,1),
(3770,'test/level','page',10,1),
(3771,'test/level.h','page',10,1),
(3772,'class','page',10,1),
(3773,'handling','page',10,1),
(3774,'entity','page',10,1),
(3775,'For','page',10,1),
(3776,'basic','page',10,1),
(3777,'configurations','page',10,1),
(3778,'such','page',10,1),
(3779,'as','page',10,1),
(3780,'window','page',10,5),
(3781,'folder','page',10,1),
(3782,'finding','page',10,1),
(3783,'core','page',10,1),
(3784,'needed','page',10,1),
(3785,'running','page',10,1),
(3786,'calculations','page',10,1),
(3787,'rendering','page',10,1),
(3788,'user','page',10,1),
(3789,'input','page',10,1),
(3790,'Will','page',10,1),
(3791,'detailed','page',10,1),
(3792,'Provided','page',10,1),
(3793,'testing','page',10,1),
(3794,'From','page',10,1),
(3795,'on','page',10,2),
(3796,'all','page',10,1),
(3797,'code','page',10,2),
(3798,'will','page',10,1),
(3799,'placed','page',10,1),
(3800,'function','page',10,4),
(3801,'int','page',10,1),
(3802,'Your','page',10,1),
(3803,'Initializations','page',10,6),
(3804,'Optional','page',10,2),
(3805,'Tell','page',10,1),
(3806,'use','page',10,2),
(3807,'vsync','page',10,1),
(3808,'work','page',10,1),
(3809,'high','page',10,1),
(3810,'DPI','page',10,1),
(3811,'displays','page',10,1),
(3812,'SetConfigFlags','page',10,1),
(3813,'FLAG_WINDOW_HIGHDPI','page',10,1),
(3814,'Must','page',10,2),
(3815,'Create','page',10,1),
(3816,'OpenGL','page',10,2),
(3817,'context','page',10,2),
(3818,'InitWindow','page',10,1),
(3819,'WINDOW_RESOLUTION','page',10,2),
(3820,'x','page',10,1),
(3821,'WINDOW_RESOLUTION.x','page',10,1),
(3822,'y','page',10,1),
(3823,'WINDOW_RESOLUTION.y','page',10,1),
(3824,'Set','page',10,3),
(3825,'target','page',10,1),
(3826,'FPS','page',10,1),
(3827,'60','page',10,2),
(3828,'so','page',10,1),
(3829,'loop','page',10,1),
(3830,'runs','page',10,1),
(3831,'at','page',10,2),
(3832,'consistent','page',10,1),
(3833,'speed','page',10,1),
(3834,'SetTargetFPS','page',10,1),
(3835,'Disable','page',10,1),
(3836,'cursor','page',10,1),
(3837,'camera','page',10,10),
(3838,'lookaround','page',10,1),
(3839,'with','page',10,1),
(3840,'3D','page',10,1),
(3841,'Camera','page',10,2),
(3842,'DisableCursor','page',10,1),
(3843,'Delta','page',10,5),
(3844,'Time','page',10,5),
(3845,'Delta-Time','page',10,5),
(3846,'fixed','page',10,1),
(3847,'world','page',10,1),
(3848,'objects','page',10,1),
(3849,'movement','page',10,1),
(3850,'glm','page',10,3),
(3851,'float32_t','page',10,1),
(3852,'deltaTime','page',10,9),
(3853,'=','page',10,4),
(3854,'0f','page',10,1),
(3855,'0.0f','page',10,1),
(3856,'Core','page',10,1),
(3857,'initialization','page',10,1),
(3858,'Scene','page',10,1),
(3859,'scene','page',10,3),
(3860,'test_level_sectors','page',10,1),
(3861,'test_level_sprites','page',10,1),
(3862,'test_level_textures','page',10,1),
(3863,'BspManager','page',10,1),
(3864,'bsp_manager','page',10,1),
(3865,'Renderer3D','page',10,1),
(3866,'renderer','page',10,3),
(3867,'InputHandler','page',10,1),
(3868,'input_handler','page',10,2),
(3869,'Resources','page',10,3),
(3870,'Loading','page',10,3),
(3871,'directory','page',10,1),
(3872,'SearchAndSetResourceDir','page',10,1),
(3873,'Game/resources','page',10,1),
(3874,'Load','page',10,1),
(3875,'textures','page',10,1),
(3876,'from','page',10,1),
(3877,'const','page',10,1),
(3878,'auto','page',10,1),
(3879,'&','page',10,4),
(3880,'id','page',10,2),
(3881,'path','page',10,2),
(3882,'get_textures','page',10,1),
(3883,'scene.get_textures','page',10,1),
(3884,'load_texture','page',10,1),
(3885,'renderer.load_texture','page',10,1),
(3886,'Clamp','page',10,3),
(3887,'Prevention','page',10,3),
(3888,'recommended','page',10,3),
(3889,'First','page',10,1),
(3890,'add','page',10,3),
(3891,'declaration','page',10,1),
(3892,'top','page',10,1),
(3893,'below','page',10,2),
(3894,'includes','page',10,1),
(3895,'void','page',10,2),
(3896,'prevent_dt_clamp','page',10,3),
(3897,'float32_t&','page',10,2),
(3898,'Now','page',10,1),
(3899,'if','page',10,2),
(3900,'05f','page',10,1),
(3901,'0.05f','page',10,1),
(3902,'0166f','page',10,1),
(3903,'0.0166f','page',10,1),
(3904,'soon','page',10,1),
(3905,'Main','page',10,3),
(3906,'Loop','page',10,4),
(3907,'Window','page',10,3),
(3908,'Management','page',10,3),
(3909,'run','page',10,1),
(3910,'until','page',10,1),
(3911,'is','page',10,2),
(3912,'closed','page',10,1),
(3913,'while','page',10,1),
(3914,'WindowShouldClose','page',10,1),
(3915,'Update','page',10,2),
(3916,'calculate','page',10,1),
(3917,'GetFrameTime','page',10,1),
(3918,'pre_update','page',10,1),
(3919,'camera.pre_update','page',10,1),
(3920,'update','page',10,3),
(3921,'input_handler.update','page',10,1),
(3922,'render_handler','page',10,2),
(3923,'get_map_renderer','page',10,1),
(3924,'render_handler.get_map_renderer','page',10,1),
(3925,'Ask','page',10,1),
(3926,'tree','page',10,1),
(3927,'what','page',10,1),
(3928,'nearby','page',10,1),
(3929,'std','page',10,1),
(3930,'vector','page',10,1),
(3931,'bsp','page',10,1),
(3932,'Sector','page',10,1),
(3933,'nearby_sectors','page',10,2),
(3934,'bsp_handler','page',10,3),
(3935,'get_nearby_sectors','page',10,1),
(3936,'bsp_handler.get_nearby_sectors','page',10,1),
(3937,'get_pos_2d','page',10,3),
(3938,'camera.get_pos_2d','page',10,3),
(3939,'get_player_radius','page',10,1),
(3940,'camera.get_player_radius','page',10,1),
(3941,'Tree','page',10,1),
(3942,'Traverser','page',10,1),
(3943,'camera.update','page',10,1),
(3944,'bsp_handler.update','page',10,1),
(3945,'Render','page',10,1),
(3946,'Everything','page',10,1),
(3947,'render','page',10,1),
(3948,'render_handler.render','page',10,1),
(3949,'get_raylib_camera','page',10,1),
(3950,'camera.get_raylib_camera','page',10,1),
(3951,'get_segment_ids_to_render','page',10,1),
(3952,'bsp_handler.get_segment_ids_to_render','page',10,1),
(3953,'At','page',10,1),
(3954,'end','page',10,1),
(3955,'Destroy','page',10,1),
(3956,'cleanup','page',10,1),
(3957,'CloseWindow','page',10,1),
(3958,'return','page',10,1),
(3959,'You','page',10,1),
(3960,'should','page',10,1),
(3961,'see','page',10,1),
(3962,'resulting','page',10,1),
(3963,'done','page',10,1),
(3964,'right','page',10,1),
(4296,'Directory','page',15,45),
(4297,'Structure','page',15,40),
(4298,'You','page',15,1),
(4299,'can','page',15,1),
(4300,'browse','page',15,1),
(4301,'the','page',15,5),
(4302,'full','page',15,1),
(4303,'repository','page',15,1),
(4304,'on','page',15,1),
(4305,'GitHub','page',15,1),
(4306,'Understanding','page',15,1),
(4307,'where','page',15,1),
(4308,'each','page',15,1),
(4309,'file','page',15,1),
(4310,'lives','page',15,1),
(4311,'makes','page',15,1),
(4312,'it','page',15,1),
(4313,'easy','page',15,1),
(4314,'to','page',15,6),
(4315,'navigate','page',15,1),
(4316,'engine','page',15,3),
(4317,'internals','page',15,1),
(4318,'build','page',15,3),
(4319,'your','page',15,4),
(4320,'own','page',15,1),
(4321,'game','page',15,6),
(4322,'target','page',15,1),
(4323,'and','page',15,17),
(4324,'maintain','page',15,1),
(4325,'documentation','page',15,2),
(4326,'Root','page',15,4),
(4327,'Layout','page',15,4),
(4328,'BSP','page',15,3),
(4329,'Game','page',15,4),
(4330,'Engine/','page',15,6),
(4331,'BSP-Game-Engine/','page',15,1),
(4332,'├──','page',15,13),
(4333,'#','page',15,13),
(4334,'Core','page',15,1),
(4335,'library','page',15,1),
(4336,'compiles','page',15,1),
(4337,'libBSPEngine','page',15,1),
(4338,'a','page',15,1),
(4339,'libBSPEngine.a','page',15,1),
(4340,'/','page',15,1),
(4341,'BSPEngine','page',15,2),
(4342,'lib','page',15,1),
(4343,'BSPEngine.lib','page',15,1),
(4344,'│','page',15,8),
(4345,'include/','page',15,1),
(4346,'Public','page',15,1),
(4347,'C++','page',15,1),
(4348,'headers','page',15,3),
(4349,'exposed','page',15,1),
(4350,'projects','page',15,1),
(4351,'└──','page',15,4),
(4352,'src/','page',15,2),
(4353,'Engine','page',15,1),
(4354,'implementation','page',15,1),
(4355,'cpp','page',15,3),
(4356,'.cpp','page',15,1),
(4357,'Windows','page',15,3),
(4358,'app','page',15,1),
(4359,'resources','page',15,1),
(4360,'Game/','page',15,6),
(4361,'Example','page',15,1),
(4362,'executable','page',15,2),
(4363,'linking','page',15,1),
(4364,'against','page',15,1),
(4365,'entry','page',15,1),
(4366,'point','page',15,1),
(4367,'main','page',15,2),
(4368,'main.cpp','page',15,2),
(4369,'specific','page',15,1),
(4370,'game-specific','page',15,1),
(4371,'sources','page',15,1),
(4372,'resources/','page',15,1),
(4373,'Runtime','page',15,1),
(4374,'assets','page',15,1),
(4375,'wall','page',15,2),
(4376,'textures','page',15,2),
(4377,'sprite','page',15,1),
(4378,'PNGs','page',15,1),
(4379,'Docs/','page',15,1),
(4380,'Self','page',15,1),
(4381,'hosted','page',15,1),
(4382,'Self-hosted','page',15,1),
(4383,'BookStack','page',15,1),
(4384,'Docker/Podman','page',15,1),
(4385,'+','page',15,1),
(4386,'backups','page',15,1),
(4387,'build/','page',15,1),
(4388,'Bundled','page',15,1),
(4389,'Premake5','page',15,2),
(4390,'executables','page',15,1),
(4391,'Linux','page',15,1),
(4392,'macOS','page',15,1),
(4393,'&','page',15,2),
(4394,'ECC','page',15,1),
(4395,'module','page',15,1),
(4396,'external/','page',15,1),
(4397,'Third','page',15,1),
(4398,'party','page',15,1),
(4399,'Third-party','page',15,1),
(4400,'libraries','page',15,2),
(4401,'auto','page',15,1),
(4402,'downloaded','page',15,1),
(4403,'auto-downloaded','page',15,1),
(4404,'by','page',15,2),
(4405,'earcut/','page',15,1),
(4406,'entt/','page',15,1),
(4407,'glm/','page',15,1),
(4408,'raylib','page',15,1),
(4409,'master/','page',15,1),
(4410,'raylib-master/','page',15,1),
(4411,'bin/','page',15,1),
(4412,'Compiled','page',15,1),
(4413,'binaries','page',15,1),
(4414,'static','page',15,1),
(4415,'bin/Debug/','page',15,1),
(4416,'bin/Release/','page',15,1),
(4417,'obj/','page',15,1),
(4418,'Intermediate','page',15,1),
(4419,'compiler','page',15,1),
(4420,'object','page',15,1),
(4421,'files','page',15,1),
(4422,'premake5','page',15,3),
(4423,'lua','page',15,3),
(4424,'premake5.lua','page',15,3),
(4425,'Master','page',15,1),
(4426,'workspace','page',15,1),
(4427,'configuration','page',15,1),
(4428,'*','page',15,1),
(4429,'bat','page',15,1),
(4430,'build-*.bat','page',15,1),
(4431,'helper','page',15,2),
(4432,'scripts','page',15,1),
(4433,'Visual','page',15,1),
(4434,'Studio','page',15,1),
(4435,'2022/2026','page',15,1),
(4436,'MinGW','page',15,1),
(4437,'W64','page',15,1),
(4438,'MinGW-W64','page',15,1),
(4439,'Inside','page',15,8),
(4440,'Both','page',15,1),
(4441,'Engine/include/','page',15,2),
(4442,'Engine/src/','page',15,1),
(4443,'mirror','page',15,1),
(4444,'same','page',15,2),
(4445,'modular','page',15,1),
(4446,'subsystem','page',15,1),
(4447,'layout','page',15,1),
(4448,'Responsibility','page',15,1),
(4449,'Key','page',15,1),
(4450,'Files','page',15,1),
(4451,'bsp/','page',15,1),
(4452,'data','page',15,2),
(4453,'types','page',15,1),
(4454,'multithreaded','page',15,1),
(4455,'tree','page',15,1),
(4456,'builder','page',15,1),
(4457,'traversal','page',15,1),
(4458,'spatial','page',15,1),
(4459,'collision','page',15,2),
(4460,'queries','page',15,1),
(4461,'3D','page',15,1),
(4462,'camera','page',15,2),
(4463,'component','page',15,1),
(4464,'bsp_manager','page',15,1),
(4465,'h','page',15,22),
(4466,'bsp_manager.h','page',15,1),
(4467,'tree_builder','page',15,1),
(4468,'tree_builder.h','page',15,1),
(4469,'tree_traverser','page',15,1),
(4470,'tree_traverser.h','page',15,1),
(4471,'data_types','page',15,1),
(4472,'data_types.h','page',15,1),
(4473,'camera.h','page',15,1),
(4474,'components','page',15,4),
(4475,'components.h','page',15,2),
(4476,'utils','page',15,1),
(4477,'utils.h','page',15,1),
(4478,'ecs/','page',15,1),
(4479,'EnTT','page',15,1),
(4480,'registry','page',15,1),
(4481,'ownership','page',15,1),
(4482,'level','page',15,3),
(4483,'storage','page',15,1),
(4484,'ergonomic','page',15,1),
(4485,'entity','page',15,2),
(4486,'wrapper','page',15,1),
(4487,'scene','page',15,1),
(4488,'scene.h','page',15,1),
(4489,'entity.h','page',15,1),
(4490,'render/','page',15,1),
(4491,'3D/2D','page',15,1),
(4492,'rendering','page',15,1),
(4493,'facade','page',15,1),
(4494,'batched','page',15,1),
(4495,'mesh','page',15,1),
(4496,'generation','page',15,1),
(4497,'EarCut','page',15,1),
(4498,'triangulation','page',15,1),
(4499,'texture','page',15,2),
(4500,'caching','page',15,1),
(4501,'2D','page',15,1),
(4502,'debug','page',15,2),
(4503,'map','page',15,1),
(4504,'renderer_3d','page',15,1),
(4505,'renderer_3d.h','page',15,1),
(4506,'view_renderer','page',15,1),
(4507,'view_renderer.h','page',15,1),
(4508,'texture_manager','page',15,1),
(4509,'texture_manager.h','page',15,1),
(4510,'map_renderer','page',15,1),
(4511,'map_renderer.h','page',15,1),
(4512,'physics/','page',15,1),
(4513,'Transform/velocity','page',15,1),
(4514,'circle','page',15,1),
(4515,'vs','page',15,1),
(4516,'segment','page',15,1),
(4517,'circle-vs-segment','page',15,1),
(4518,'multi','page',15,2),
(4519,'height','page',15,2),
(4520,'multi-height','page',15,2),
(4521,'sector','page',15,1),
(4522,'bounds','page',15,1),
(4523,'character','page',15,1),
(4524,'controller','page',15,1),
(4525,'system','page',15,1),
(4526,'collider','page',15,1),
(4527,'collider.h','page',15,1),
(4528,'systems','page',15,2),
(4529,'systems.h','page',15,1),
(4530,'input/','page',15,1),
(4531,'Mouse','page',15,1),
(4532,'look','page',15,1),
(4533,'Mouse-look','page',15,1),
(4534,'keyboard','page',15,1),
(4535,'movement','page',15,1),
(4536,'jump/noclip','page',15,1),
(4537,'keybinds','page',15,1),
(4538,'input_handler','page',15,1),
(4539,'input_handler.h','page',15,1),
(4540,'test/','page',15,1),
(4541,'Built','page',15,1),
(4542,'in','page',15,2),
(4543,'Built-in','page',15,1),
(4544,'test','page',15,1),
(4545,'with','page',15,3),
(4546,'sectors','page',15,1),
(4547,'sprites','page',15,2),
(4548,'mappings','page',15,1),
(4549,'level.h','page',15,1),
(4550,'resource_dir','page',15,1),
(4551,'resource_dir.h','page',15,1),
(4552,'Raylib','page',15,1),
(4553,'extras','page',15,1),
(4554,'Raylib-extras','page',15,1),
(4555,'that','page',15,1),
(4556,'locates','page',15,1),
(4557,'Game/resources','page',15,2),
(4558,'relative','page',15,1),
(4559,'or','page',15,2),
(4560,'working','page',15,1),
(4561,'directory','page',15,2),
(4562,'Engine/include/resource_dir','page',15,1),
(4563,'Engine/include/resource_dir.h','page',15,1),
(4564,'Tip','page',15,1),
(4565,'is','page',15,2),
(4566,'added','page',15,1),
(4567,'project','page',15,2),
(4568,'s','page',15,1),
(4569,'include','page',15,1),
(4570,'paths','page',15,1),
(4571,'so','page',15,1),
(4572,'code','page',15,1),
(4573,'includes','page',15,1),
(4574,'angle','page',15,1),
(4575,'brackets—for','page',15,1),
(4576,'example','page',15,1),
(4577,'#include','page',15,2),
(4578,'bsp/bsp_manager','page',15,1),
(4579,'bsp/bsp_manager.h','page',15,1),
(4580,'ecs/entity','page',15,1),
(4581,'ecs/entity.h','page',15,1),
(4582,'The','page',15,1),
(4583,'follows','page',15,1),
(4584,'convention','page',15,1),
(4585,'ready','page',15,1),
(4586,'grow','page',15,1),
(4587,'as','page',15,1),
(4588,'expands','page',15,1),
(4589,'Game/src/','page',15,1),
(4590,'—','page',15,3),
(4591,'Starts','page',15,1),
(4592,'holds','page',15,1),
(4593,'loop','page',15,1),
(4594,'gameplay','page',15,1),
(4595,'Game/include/','page',15,1),
(4596,'optional','page',15,1),
(4597,'Automatically','page',15,1),
(4598,'picked','page',15,1),
(4599,'up','page',15,1),
(4600,'whenever','page',15,1),
(4601,'you','page',15,1),
(4602,'add','page',15,1),
(4603,'custom','page',15,1),
(4604,'Game/resources/','page',15,1),
(4605,'Holds','page',15,1),
(4606,'PNG','page',15,1),
(4607,'loaded','page',15,1),
(4608,'at','page',15,1),
(4609,'runtime','page',15,1),
(4610,'via','page',15,1),
(4611,'SearchAndSetResourceDir','page',15,1),
(4612,'Overview','page',14,40),
(4613,'What','page',14,4),
(4614,'is','page',14,5),
(4615,'BSP','page',14,12),
(4616,'Game','page',14,9),
(4617,'Engine','page',14,6),
(4618,'a','page',14,4),
(4619,'low','page',14,1),
(4620,'level','page',14,1),
(4621,'low-level','page',14,1),
(4622,'cross','page',14,1),
(4623,'platform','page',14,2),
(4624,'cross-platform','page',14,1),
(4625,'C++17','page',14,2),
(4626,'game','page',14,5),
(4627,'engine','page',14,6),
(4628,'built','page',14,1),
(4629,'around','page',14,1),
(4630,'2D','page',14,5),
(4631,'Binary','page',14,1),
(4632,'Space','page',14,1),
(4633,'Partitioning','page',14,1),
(4634,'and','page',14,15),
(4635,'compiled','page',14,1),
(4636,'as','page',14,3),
(4637,'standalone','page',14,1),
(4638,'static','page',14,2),
(4639,'library','page',14,2),
(4640,'BSPEngine','page',14,4),
(4641,'Rather','page',14,1),
(4642,'than','page',14,1),
(4643,'forcing','page',14,1),
(4644,'you','page',14,2),
(4645,'into','page',14,6),
(4646,'heavyweight','page',14,1),
(4647,'editor','page',14,1),
(4648,'or','page',14,2),
(4649,'monolithic','page',14,1),
(4650,'framework','page',14,1),
(4651,'it','page',14,1),
(4652,'gives','page',14,1),
(4653,'direct','page',14,1),
(4654,'transparent','page',14,1),
(4655,'control','page',14,1),
(4656,'over','page',14,2),
(4657,'your','page',14,2),
(4658,'loop','page',14,1),
(4659,'spatial','page',14,2),
(4660,'data','page',14,2),
(4661,'entities','page',14,2),
(4662,'rendering','page',14,2),
(4663,'pipeline','page',14,1),
(4664,'The','page',14,2),
(4665,'blends','page',14,1),
(4666,'classic','page',14,1),
(4667,'architectural','page',14,1),
(4668,'techniques','page',14,1),
(4669,'with','page',14,3),
(4670,'modern','page',14,1),
(4671,'C++','page',14,1),
(4672,'game-engine','page',14,1),
(4673,'design','page',14,1),
(4674,'Classic','page',14,1),
(4675,'&','page',14,9),
(4676,'Sector','page',14,1),
(4677,'Architecture','page',14,5),
(4678,'Levels','page',14,1),
(4679,'are','page',14,2),
(4680,'defined','page',14,1),
(4681,'polygonal','page',14,1),
(4682,'sectors','page',14,2),
(4683,'independent','page',14,1),
(4684,'floor','page',14,2),
(4685,'ceiling','page',14,2),
(4686,'heights—allowing','page',14,1),
(4687,'rooms','page',14,2),
(4688,'rooms-over-rooms','page',14,1),
(4689,'sunken','page',14,1),
(4690,'trenches','page',14,1),
(4691,'balconies','page',14,1),
(4692,'floating','page',14,1),
(4693,'platforms—partitioned','page',14,1),
(4694,'an','page',14,1),
(4695,'optimized','page',14,1),
(4696,'tree','page',14,2),
(4697,'for','page',14,5),
(4698,'queries','page',14,1),
(4699,'traversal','page',14,1),
(4700,'ordering','page',14,1),
(4701,'Modern','page',14,1),
(4702,'Entity','page',14,4),
(4703,'Component','page',14,2),
(4704,'System','page',14,2),
(4705,'ECS','page',14,2),
(4706,'objects','page',14,1),
(4707,'the','page',14,4),
(4708,'player','page',14,1),
(4709,'cameras','page',14,1),
(4710,'billboard','page',14,1),
(4711,'sprites','page',14,1),
(4712,'any','page',14,1),
(4713,'custom','page',14,1),
(4714,'gameplay','page',14,1),
(4715,'composed','page',14,1),
(4716,'from','page',14,2),
(4717,'lightweight','page',14,1),
(4718,'components','page',14,1),
(4719,'managed','page',14,1),
(4720,'by','page',14,1),
(4721,'EnTT','page',14,2),
(4722,'Hardware','page',14,1),
(4723,'Accelerated','page',14,1),
(4724,'Hardware-Accelerated','page',14,1),
(4725,'3D','page',14,4),
(4726,'Rendering','page',14,1),
(4727,'Instead','page',14,1),
(4728,'of','page',14,1),
(4729,'software','page',14,1),
(4730,'raycasting','page',14,1),
(4731,'extrudes','page',14,1),
(4732,'walls','page',14,1),
(4733,'texture','page',14,1),
(4734,'batched','page',14,2),
(4735,'texture-batched','page',14,1),
(4736,'GPU','page',14,1),
(4737,'meshes','page',14,2),
(4738,'triangulates','page',14,1),
(4739,'arbitrary','page',14,1),
(4740,'concave','page',14,1),
(4741,'floors','page',14,1),
(4742,'ceilings','page',14,1),
(4743,'EarCut','page',14,2),
(4744,'renders','page',14,1),
(4745,'everything','page',14,1),
(4746,'through','page',14,2),
(4747,'Raylib','page',14,3),
(4748,'OpenGL','page',14,4),
(4749,'Core','page',14,5),
(4750,'Technologies','page',14,4),
(4751,'Technology','page',14,1),
(4752,'Role','page',14,1),
(4753,'in','page',14,1),
(4754,'Location','page',14,1),
(4755,'/','page',14,1),
(4756,'C17','page',14,2),
(4757,'language','page',14,1),
(4758,'raylib','page',14,3),
(4759,'compiles','page',14,2),
(4760,'Engine/','page',14,1),
(4761,'Game/','page',14,1),
(4762,'Window','page',14,2),
(4763,'management','page',14,1),
(4764,'backend','page',14,1),
(4765,'models/billboards','page',14,1),
(4766,'textures','page',14,1),
(4767,'raw','page',14,1),
(4768,'input','page',14,1),
(4769,'external/raylib','page',14,1),
(4770,'master','page',14,1),
(4771,'external/raylib-master','page',14,1),
(4772,'GLM','page',14,1),
(4773,'Mathematics','page',14,1),
(4774,'2D/3D','page',14,1),
(4775,'vectors','page',14,1),
(4776,'dot/cross','page',14,1),
(4777,'products','page',14,1),
(4778,'transforms','page',14,1),
(4779,'external/glm','page',14,1),
(4780,'Header','page',14,1),
(4781,'only','page',14,1),
(4782,'Header-only','page',14,1),
(4783,'sparse','page',14,1),
(4784,'set','page',14,1),
(4785,'sparse-set','page',14,1),
(4786,'powering','page',14,1),
(4787,'Scene','page',14,2),
(4788,'external/entt','page',14,1),
(4789,'Mapbox','page',14,1),
(4790,'Single','page',14,1),
(4791,'header','page',14,1),
(4792,'Single-header','page',14,1),
(4793,'ear','page',14,1),
(4794,'clipping','page',14,1),
(4795,'ear-clipping','page',14,1),
(4796,'triangulator','page',14,1),
(4797,'turning','page',14,1),
(4798,'sector','page',14,1),
(4799,'wall','page',14,2),
(4800,'loops','page',14,1),
(4801,'external/earcut','page',14,1),
(4802,'Premake5','page',14,1),
(4803,'Cross','page',14,1),
(4804,'Cross-platform','page',14,1),
(4805,'build','page',14,1),
(4806,'generator','page',14,1),
(4807,'Makefiles','page',14,1),
(4808,'Visual','page',14,1),
(4809,'Studio','page',14,1),
(4810,'MinGW','page',14,1),
(4811,'automatic','page',14,1),
(4812,'dependency','page',14,1),
(4813,'downloader','page',14,1),
(4814,'build/','page',14,1),
(4815,'premake5','page',14,1),
(4816,'lua','page',14,1),
(4817,'premake5.lua','page',14,1),
(4818,'ECC','page',14,1),
(4819,'Premake','page',14,1),
(4820,'module','page',14,1),
(4821,'that','page',14,1),
(4822,'exports','page',14,1),
(4823,'compile_commands','page',14,1),
(4824,'json','page',14,1),
(4825,'compile_commands.json','page',14,1),
(4826,'clangd','page',14,1),
(4827,'IDE','page',14,1),
(4828,'IntelliSense','page',14,1),
(4829,'build/ecc','page',14,1),
(4830,'High','page',14,4),
(4831,'Level','page',14,4),
(4832,'High-Level','page',14,4),
(4833,'workspace','page',14,1),
(4834,'three','page',14,1),
(4835,'targets','page',14,1),
(4836,'two','page',14,1),
(4837,'libraries','page',14,1),
(4838,'linked','page',14,1),
(4839,'executable','page',14,1),
(4840,'+','page',14,21),
(4841,'-+','page',14,9),
(4842,'|','page',14,25),
(4843,'Executable','page',14,1),
(4844,'Game/src/main','page',14,1),
(4845,'cpp','page',14,1),
(4846,'Game/src/main.cpp','page',14,1),
(4847,'Custom','page',14,1),
(4848,'Gameplay','page',14,1),
(4849,'links','page',14,1),
(4850,'v','page',14,2),
(4851,'StaticLib','page',14,2),
(4852,'ecs/','page',14,1),
(4853,'Context','page',14,1),
(4854,'bsp/','page',14,1),
(4855,'BspManager','page',14,3),
(4856,'Tree','page',14,1),
(4857,'Mesh/Model','page',14,1),
(4858,'Textures','page',14,1),
(4859,'render/','page',14,1),
(4860,'Renderer3D','page',14,2),
(4861,'Map','page',14,1),
(4862,'Keyboard','page',14,1),
(4863,'Mouse','page',14,1),
(4864,'Input','page',14,2),
(4865,'physics/','page',14,1),
(4866,'Collider','page',14,1),
(4867,'Systems','page',14,1),
(4868,'input/','page',14,1),
(4869,'InputHandler','page',14,2),
(4870,'At','page',14,1),
(4871,'runtime','page',14,1),
(4872,'typical','page',14,1),
(4873,'frame','page',14,1),
(4874,'flows','page',14,1),
(4875,'cleanly','page',14,1),
(4876,'four','page',14,1),
(4877,'stages','page',14,1),
(4878,'1','page',14,1),
(4879,'│','page',14,3),
(4880,'Reads','page',14,1),
(4881,'mouse/keyboard','page',14,1),
(4882,'→','page',14,3),
(4883,'updates','page',14,1),
(4884,'Velocity','page',14,1),
(4885,'Camera','page',14,2),
(4886,'angles','page',14,1),
(4887,'toggles','page',14,1),
(4888,'▼','page',14,3),
(4889,'2','page',14,1),
(4890,'Physics','page',14,1),
(4891,'broad','page',14,1),
(4892,'phase','page',14,1),
(4893,'broad-phase','page',14,1),
(4894,'character_controller_update','page',14,1),
(4895,'Queries','page',14,1),
(4896,'nearby','page',14,1),
(4897,'resolves','page',14,1),
(4898,'push','page',14,1),
(4899,'out','page',14,1),
(4900,'push-out','page',14,1),
(4901,'vertical','page',14,1),
(4902,'bounds','page',14,1),
(4903,'3','page',14,1),
(4904,'Sync','page',14,1),
(4905,'CameraComponent','page',14,1),
(4906,'update','page',14,1),
(4907,'Syncs','page',14,1),
(4908,'Camera3D','page',14,1),
(4909,'to','page',14,1),
(4910,'Transform','page',14,1),
(4911,'traverses','page',14,1),
(4912,'camera','page',14,1),
(4913,'4','page',14,1),
(4914,'Render','page',14,1),
(4915,'Draws','page',14,1),
(4916,'walls/floors/ceilings','page',14,1),
(4917,'sorted','page',14,1),
(4918,'billboards','page',14,1),
(4919,'map','page',14,1),
(4920,'HUD','page',14,1),
(4921,'Every','page',14,1),
(4922,'type','page',14,1),
(4923,'lives','page',14,1),
(4924,'under','page',14,1),
(4925,'namespace','page',14,2),
(4926,'keeping','page',14,1),
(4927,'global','page',14,1),
(4928,'clean','page',14,1),
(4929,'when','page',14,1),
(4930,'integrating','page',14,1),
(4931,'third','page',14,1),
(4932,'party','page',14,1),
(4933,'third-party','page',14,1),
(4934,'specific','page',14,1),
(4935,'game-specific','page',14,1),
(4936,'code','page',14,1),
(4937,'Coordinate','page',16,40),
(4938,'Systems','page',16,40),
(4939,'&','page',16,40),
(4940,'Conventions','page',16,40),
(4941,'Because','page',16,1),
(4942,'BSP','page',16,10),
(4943,'Game','page',16,1),
(4944,'Engine','page',16,6),
(4945,'pairs','page',16,1),
(4946,'a','page',16,8),
(4947,'2D','page',16,12),
(4948,'top','page',16,1),
(4949,'down','page',16,1),
(4950,'top-down','page',16,1),
(4951,'space','page',16,1),
(4952,'with','page',16,2),
(4953,'3D','page',16,9),
(4954,'Raylib','page',16,10),
(4955,'world','page',16,3),
(4956,'understanding','page',16,1),
(4957,'how','page',16,1),
(4958,'coordinates','page',16,1),
(4959,'map','page',16,1),
(4960,'between','page',16,1),
(4961,'them','page',16,1),
(4962,'is','page',16,3),
(4963,'essential','page',16,1),
(4964,'before','page',16,1),
(4965,'authoring','page',16,1),
(4966,'levels','page',16,1),
(4967,'or','page',16,2),
(4968,'writing','page',16,1),
(4969,'physics','page',16,1),
(4970,'code','page',16,1),
(4971,'1','page',16,5),
(4972,'World','page',16,5),
(4973,'Space','page',16,8),
(4974,'vs','page',16,5),
(4975,'The','page',16,1),
(4976,'engine','page',16,6),
(4977,'uses','page',16,1),
(4978,'/','page',16,5),
(4979,'OpenGL','page',16,1),
(4980,'s','page',16,4),
(4981,'Y','page',16,2),
(4982,'up','page',16,1),
(4983,'Y-up','page',16,1),
(4984,'coordinate','page',16,1),
(4985,'system','page',16,1),
(4986,'+X','page',16,1),
(4987,'—','page',16,3),
(4988,'Right','page',16,1),
(4989,'horizontal','page',16,3),
(4990,'+Y','page',16,1),
(4991,'Up','page',16,1),
(4992,'vertical','page',16,4),
(4993,'height','page',16,4),
(4994,'floors','page',16,1),
(4995,'ceilings','page',16,1),
(4996,'jumping','page',16,1),
(4997,'gravity','page',16,1),
(4998,'+Z','page',16,1),
(4999,'Depth','page',16,1),
(5000,'Meanwhile','page',16,1),
(5001,'segments','page',16,1),
(5002,'Segment','page',16,2),
(5003,'sectors','page',16,1),
(5004,'Sector','page',16,2),
(5005,'and','page',16,7),
(5006,'collision','page',16,1),
(5007,'checks','page',16,2),
(5008,'operate','page',16,1),
(5009,'strictly','page',16,1),
(5010,'on','page',16,3),
(5011,'the','page',16,7),
(5012,'floor','page',16,2),
(5013,'plane','page',16,1),
(5014,'using','page',16,1),
(5015,'glm','page',16,13),
(5016,'vec2','page',16,6),
(5017,'vec3','page',16,3),
(5018,'Plane','page',16,1),
(5019,'──────────────────────','page',16,1),
(5020,'──────────────────────────','page',16,1),
(5021,'position','page',16,7),
(5022,'x','page',16,5),
(5023,'position.x','page',16,2),
(5024,'───────────────────►','page',16,2),
(5025,'bsp_pos','page',16,2),
(5026,'bsp_pos.x','page',16,1),
(5027,'y','page',16,5),
(5028,'position.y','page',16,1),
(5029,'stored','page',16,1),
(5030,'floor_height','page',16,1),
(5031,'ceiling_height','page',16,1),
(5032,'z','page',16,2),
(5033,'position.z','page',16,2),
(5034,'bsp_pos.y','page',16,1),
(5035,'Whenever','page',16,1),
(5036,'you','page',16,2),
(5037,'convert','page',16,1),
(5038,'entity','page',16,1),
(5039,'into','page',16,1),
(5040,'use','page',16,2),
(5041,'helper','page',16,1),
(5042,'TransformComponent','page',16,1),
(5043,'Engine/include/physics/components','page',16,1),
(5044,'h','page',16,6),
(5045,'Engine/include/physics/components.h','page',16,1),
(5046,'constexpr','page',16,1),
(5047,'get_bsp_position','page',16,1),
(5048,'return','page',16,1),
(5049,'Watch','page',16,1),
(5050,'out','page',16,1),
(5051,'Inside','page',16,1),
(5052,'bsp/','page',16,1),
(5053,'render/map_renderer','page',16,1),
(5054,'cpp','page',16,1),
(5055,'render/map_renderer.cpp','page',16,1),
(5056,'point','page',16,4),
(5057,'.y','page',16,2),
(5058,'field','page',16,1),
(5059,'corresponds','page',16,1),
(5060,'to','page',16,3),
(5061,'Z','page',16,1),
(5062,'not','page',16,1),
(5063,'2','page',16,4),
(5064,'GLM','page',16,5),
(5065,'↔','page',16,4),
(5066,'Type','page',16,4),
(5067,'Conversion','page',16,6),
(5068,'internals','page',16,1),
(5069,'int32_t','page',16,1),
(5070,'float32_t','page',16,1),
(5071,'for','page',16,2),
(5072,'math','page',16,1),
(5073,'consistency','page',16,1),
(5074,'while','page',16,1),
(5075,'expects','page',16,1),
(5076,'its','page',16,1),
(5077,'own','page',16,1),
(5078,'Vector2','page',16,3),
(5079,'Vector3','page',16,2),
(5080,'structs','page',16,1),
(5081,'helpers','page',16,1),
(5082,'live','page',16,1),
(5083,'in','page',16,2),
(5084,'Engine/include/bsp/utils','page',16,5),
(5085,'Engine/include/bsp/utils.h','page',16,5),
(5086,'Function','page',16,1),
(5087,'v3_rtg','page',16,1),
(5088,'const','page',16,3),
(5089,'vec3&','page',16,1),
(5090,'→','page',16,3),
(5091,'v2_rtg','page',16,1),
(5092,'vec2&','page',16,1),
(5093,'rtg_v2','page',16,1),
(5094,'Vector2&','page',16,1),
(5095,'3','page',16,4),
(5096,'Wall','page',16,5),
(5097,'Direction','page',16,4),
(5098,'Half','page',16,4),
(5099,'Spaces','page',16,4),
(5100,'Half-Spaces','page',16,4),
(5101,'Normals','page',16,5),
(5102,'Every','page',16,1),
(5103,'wall','page',16,2),
(5104,'directed','page',16,1),
(5105,'from','page',16,2),
(5106,'start','page',16,4),
(5107,'$p_0$','page',16,1),
(5108,'end','page',16,1),
(5109,'$p_1$','page',16,1),
(5110,'direction','page',16,2),
(5111,'vector','page',16,1),
(5112,'$\\vec','page',16,1),
(5113,'d','page',16,1),
(5114,'=','page',16,1),
(5115,'p_1','page',16,1),
(5116,'p_0$','page',16,1),
(5117,'Cross','page',16,1),
(5118,'Product','page',16,1),
(5119,'cross','page',16,1),
(5120,'b','page',16,1),
(5121,'Computes','page',16,1),
(5122,'$a_x','page',16,1),
(5123,'b_y','page',16,1),
(5124,'b_x','page',16,1),
(5125,'a_y$','page',16,1),
(5126,'Front','page',16,1),
(5127,'Back','page',16,1),
(5128,'Classification','page',16,1),
(5129,'is_on_front','page',16,2),
(5130,'is_on_back','page',16,1),
(5131,'Given','page',16,1),
(5132,'camera','page',16,1),
(5133,'test','page',16,1),
(5134,'$C$','page',16,1),
(5135,'evaluates','page',16,1),
(5136,'C','page',16,3),
(5137,'true','page',16,1),
(5138,'when','page',16,1),
(5139,'.x','page',16,1),
(5140,'*','page',16,2),
(5141,'dir','page',16,2),
(5142,'dir.y','page',16,1),
(5143,'dir.x','page',16,1),
(5144,'Normal','page',16,1),
(5145,'In','page',16,1),
(5146,'ViewRenderer','page',16,1),
(5147,'load_models','page',16,1),
(5148,'quad','page',16,1),
(5149,'outward','page',16,1),
(5150,'normal','page',16,2),
(5151,'computed','page',16,1),
(5152,'segment','page',16,2),
(5153,'delta','page',16,1),
(5154,'$','page',16,2),
(5155,'dx','page',16,2),
(5156,'dz','page',16,2),
(5157,'as','page',16,1),
(5158,'normalize','page',16,1),
(5159,'-dz','page',16,1),
(5160,'Visualizing','page',16,1),
(5161,'Press','page',16,1),
(5162,'M','page',16,1),
(5163,'game','page',16,1),
(5164,'in-game','page',16,1),
(5165,'open','page',16,1),
(5166,'debug','page',16,1),
(5167,'map—blue','page',16,1),
(5168,'arrows','page',16,1),
(5169,'along','page',16,1),
(5170,'each','page',16,1),
(5171,'so','page',16,1),
(5172,'can','page',16,1),
(5173,'immediately','page',16,1),
(5174,'verify','page',16,1),
(5175,'winding','page',16,1),
(5176,'order','page',16,1),
(5177,'4','page',16,4),
(5178,'Key','page',16,4),
(5179,'Constants','page',16,4),
(5180,'Constant','page',16,1),
(5181,'Default','page',16,3),
(5182,'Value','page',16,1),
(5183,'Purpose','page',16,1),
(5184,'WINDOW_WIDTH','page',16,1),
(5185,'WINDOW_HEIGHT','page',16,1),
(5186,'1024','page',16,1),
(5187,'600','page',16,1),
(5188,'window','page',16,1),
(5189,'resolution','page',16,1),
(5190,'WINDOW_RESOLUTION','page',16,1),
(5191,'EPSILON','page',16,1),
(5192,'00001f','page',16,1),
(5193,'0.00001f','page',16,1),
(5194,'Floating','page',16,1),
(5195,'Floating-point','page',16,1),
(5196,'tolerance','page',16,1),
(5197,'collinear/parallel','page',16,1),
(5198,'CAM_HEIGHT','page',16,1),
(5199,'0f','page',16,1),
(5200,'1.0f','page',16,1),
(5201,'player','page',16,1),
(5202,'eye','page',16,1),
(5203,'above','page',16,1),
(5204,'Summary','page',17,40),
(5205,'In','page',17,2),
(5206,'this','page',17,1),
(5207,'chapter','page',17,1),
(5208,'you','page',17,2),
(5209,'learned','page',17,1),
(5210,'What','page',17,1),
(5211,'BSP','page',17,3),
(5212,'Game','page',17,1),
(5213,'Engine','page',17,1),
(5214,'is','page',17,2),
(5215,'A','page',17,1),
(5216,'C++17','page',17,1),
(5217,'static','page',17,1),
(5218,'library','page',17,1),
(5219,'static-library','page',17,1),
(5220,'engine','page',17,2),
(5221,'combining','page',17,1),
(5222,'2D','page',17,2),
(5223,'spatial','page',17,1),
(5224,'partitioning','page',17,1),
(5225,'an','page',17,1),
(5226,'EnTT','page',17,1),
(5227,'Entity','page',17,1),
(5228,'Component','page',17,1),
(5229,'System','page',17,1),
(5230,'and','page',17,3),
(5231,'hardware','page',17,1),
(5232,'accelerated','page',17,1),
(5233,'hardware-accelerated','page',17,1),
(5234,'Raylib','page',17,1),
(5235,'3D','page',17,3),
(5236,'rendering','page',17,1),
(5237,'How','page',17,2),
(5238,'the','page',17,3),
(5239,'repository','page',17,1),
(5240,'organized','page',17,1),
(5241,'Separate','page',17,1),
(5242,'Engine/','page',17,1),
(5243,'Game/','page',17,1),
(5244,'folders','page',17,1),
(5245,'managed','page',17,1),
(5246,'by','page',17,1),
(5247,'premake5','page',17,1),
(5248,'lua','page',17,1),
(5249,'premake5.lua','page',17,1),
(5250,'with','page',17,1),
(5251,'modular','page',17,1),
(5252,'subsystems','page',17,1),
(5253,'bsp','page',17,1),
(5254,'ecs','page',17,1),
(5255,'render','page',17,1),
(5256,'physics','page',17,1),
(5257,'input','page',17,1),
(5258,'test','page',17,1),
(5259,'coordinates','page',17,1),
(5260,'work','page',17,1),
(5261,'Y','page',17,2),
(5262,'up','page',17,1),
(5263,'Y-up','page',17,1),
(5264,'world','page',17,1),
(5265,'space','page',17,1),
(5266,'X','page',17,2),
(5267,'Z','page',17,2),
(5268,'maps','page',17,1),
(5269,'onto','page',17,1),
(5270,'plane','page',17,1),
(5271,'via','page',17,1),
(5272,'TransformComponent','page',17,1),
(5273,'get_bsp_position','page',17,1),
(5274,'Chapter','page',17,1),
(5275,'2','page',17,1),
(5276,'Hello','page',17,1),
(5277,'World','page',17,1),
(5278,'ll','page',17,1),
(5279,'configure','page',17,1),
(5280,'your','page',17,2),
(5281,'build','page',17,1),
(5282,'environment','page',17,1),
(5283,'compile','page',17,1),
(5284,'walk','page',17,1),
(5285,'through','page',17,1),
(5286,'creating','page',17,1),
(5287,'first','page',17,1),
(5288,'playable','page',17,1),
(5289,'scene','page',17,1),
(5290,'in','page',17,1),
(5291,'main','page',17,1),
(5292,'cpp','page',17,1),
(5293,'main.cpp','page',17,1),
(5298,'Project','page',20,41),
(5299,'Setup','page',20,40),
(5300,'The','page',20,1),
(5301,'build','page',20,4),
(5302,'pipeline','page',20,1),
(5303,'is','page',20,1),
(5304,'powered','page',20,1),
(5305,'by','page',20,3),
(5306,'Premake5','page',20,3),
(5307,'inspired','page',20,1),
(5308,'raylib','page',20,4),
(5309,'quickstart','page',20,1),
(5310,'raylib-quickstart','page',20,1),
(5311,'generates','page',20,2),
(5312,'native','page',20,1),
(5313,'project','page',20,4),
(5314,'files','page',20,2),
(5315,'for','page',20,10),
(5316,'your','page',20,3),
(5317,'OS','page',20,2),
(5318,'and','page',20,10),
(5319,'automatically','page',20,2),
(5320,'downloads','page',20,1),
(5321,'glm','page',20,1),
(5322,'earcut','page',20,1),
(5323,'entt','page',20,1),
(5324,'into','page',20,1),
(5325,'external/','page',20,2),
(5326,'the','page',20,15),
(5327,'first','page',20,1),
(5328,'time','page',20,1),
(5329,'you','page',20,2),
(5330,'run','page',20,1),
(5331,'it','page',20,1),
(5332,'Prerequisites','page',20,4),
(5333,'Git','page',20,1),
(5334,'to','page',20,5),
(5335,'clone','page',20,2),
(5336,'repository','page',20,2),
(5337,'A','page',20,1),
(5338,'C++17','page',20,2),
(5339,'toolchain','page',20,1),
(5340,'Windows','page',20,7),
(5341,'Visual','page',20,5),
(5342,'Studio','page',20,5),
(5343,'2022','page',20,4),
(5344,'/','page',20,10),
(5345,'2026','page',20,4),
(5346,'Desktop','page',20,1),
(5347,'Development','page',20,1),
(5348,'with','page',20,2),
(5349,'C++','page',20,2),
(5350,'or','page',20,10),
(5351,'MinGW','page',20,5),
(5352,'W64','page',20,5),
(5353,'MinGW-W64','page',20,4),
(5354,'g++','page',20,2),
(5355,'+','page',20,2),
(5356,'mingw32','page',20,2),
(5357,'make','page',20,6),
(5358,'mingw32-make','page',20,2),
(5359,'macOS','page',20,5),
(5360,'Xcode','page',20,1),
(5361,'Command','page',20,1),
(5362,'Line','page',20,1),
(5363,'Tools','page',20,1),
(5364,'xcode','page',20,1),
(5365,'select','page',20,1),
(5366,'xcode-select','page',20,1),
(5367,'install','page',20,2),
(5368,'-install','page',20,1),
(5369,'Linux','page',20,6),
(5370,'clang++','page',20,1),
(5371,'X11/OpenGL','page',20,1),
(5372,'dev','page',20,2),
(5373,'libraries','page',20,3),
(5374,'Wayland','page',20,2),
(5375,'wayland','page',20,2),
(5376,'scanner','page',20,2),
(5377,'wayland-scanner','page',20,2),
(5378,'if','page',20,1),
(5379,'building','page',20,2),
(5380,'wayland=on','page',20,3),
(5381,'-wayland=on','page',20,3),
(5382,'Already','page',20,1),
(5383,'bundled','page',20,2),
(5384,'in','page',20,4),
(5385,'build/','page',20,1),
(5386,'premake5','page',20,10),
(5387,'exe','page',20,2),
(5388,'premake5.exe','page',20,1),
(5389,'osx','page',20,3),
(5390,'premake5.osx','page',20,1),
(5391,'—no','page',20,1),
(5392,'separate','page',20,1),
(5393,'required','page',20,2),
(5394,'Step','page',20,8),
(5395,'1','page',20,4),
(5396,'Clone','page',20,4),
(5397,'Repository','page',20,4),
(5398,'git','page',20,2),
(5399,'https','page',20,1),
(5400,'//github','page',20,1),
(5401,'com/Ovidy/BSP','page',20,1),
(5402,'Game','page',20,10),
(5403,'Engine','page',20,2),
(5404,'//github.com/Ovidy/BSP-Game-Engine.git','page',20,1),
(5405,'cd','page',20,1),
(5406,'BSP','page',20,1),
(5407,'BSP-Game-Engine','page',20,1),
(5408,'2','page',20,4),
(5409,'Generate','page',20,4),
(5410,'Build','page',20,4),
(5411,'Files','page',20,4),
(5412,'&','page',20,4),
(5413,'Compile','page',20,4),
(5414,'Choose','page',20,1),
(5415,'instructions','page',20,1),
(5416,'platform','page',20,2),
(5417,'Apple','page',20,5),
(5418,'Silicon','page',20,5),
(5419,'Intel','page',20,5),
(5420,'/build/premake5','page',20,5),
(5421,'./build/premake5.osx','page',20,2),
(5422,'gmake','page',20,3),
(5423,'Then','page',20,1),
(5424,'compile','page',20,1),
(5425,'use','page',20,1),
(5426,'debug_arm64','page',20,1),
(5427,'release_arm64','page',20,1),
(5428,'on','page',20,3),
(5429,'debug_x64','page',20,1),
(5430,'release_x64','page',20,1),
(5431,'#','page',20,3),
(5432,'M1/M2/M3/M4','page',20,1),
(5433,'config=debug_arm64','page',20,1),
(5434,'Mac','page',20,1),
(5435,'config=debug_x64','page',20,3),
(5436,'Run','page',20,3),
(5437,'executable','page',20,2),
(5438,'/bin/Debug/Game','page',20,2),
(5439,'./bin/Debug/Game','page',20,2),
(5440,'./build/premake5','page',20,3),
(5441,'users','page',20,1),
(5442,'Pass','page',20,1),
(5443,'Premake','page',20,2),
(5444,'will','page',20,1),
(5445,'invoke','page',20,1),
(5446,'before','page',20,1),
(5447,'—','page',20,6),
(5448,'included','page',20,1),
(5449,'batch','page',20,1),
(5450,'script','page',20,1),
(5451,'from','page',20,2),
(5452,'root','page',20,1),
(5453,'VisualStudio2022','page',20,1),
(5454,'bat','page',20,3),
(5455,'build-VisualStudio2022.bat','page',20,1),
(5456,'VisualStudio2026','page',20,1),
(5457,'build-VisualStudio2026.bat','page',20,1),
(5458,'Open','page',20,1),
(5459,'generated','page',20,1),
(5460,'sln','page',20,1),
(5461,'Game.sln','page',20,1),
(5462,'set','page',20,1),
(5463,'as','page',20,1),
(5464,'Startup','page',20,1),
(5465,'already','page',20,1),
(5466,'configured','page',20,1),
(5467,'startproject','page',20,1),
(5468,'press','page',20,1),
(5469,'F5','page',20,1),
(5470,'build-MinGW-W64.bat','page',20,1),
(5471,'bin\\Debug\\Game','page',20,1),
(5472,'bin\\Debug\\Game.exe','page',20,1),
(5473,'Optional','page',20,8),
(5474,'Customizing','page',20,4),
(5475,'lua','page',20,7),
(5476,'premake5.lua','page',20,7),
(5477,'Your','page',20,4),
(5478,'Own','page',20,4),
(5479,'Target','page',20,4),
(5480,'If','page',20,1),
(5481,'want','page',20,1),
(5482,'rename','page',20,1),
(5483,'add','page',20,1),
(5484,'a','page',20,1),
(5485,'second','page',20,1),
(5486,'target','page',20,1),
(5487,'ensure','page',20,1),
(5488,'includes','page',20,1),
(5489,'all','page',20,1),
(5490,'headers','page',20,1),
(5491,'including','page',20,1),
(5492,'EnTT','page',20,1),
(5493,'links','page',20,2),
(5494,'both','page',20,1),
(5495,'static','page',20,1),
(5496,'MyGame','page',20,1),
(5497,'kind','page',20,1),
(5498,'ConsoleApp','page',20,1),
(5499,'language','page',20,1),
(5500,'targetdir','page',20,1),
(5501,'bin/%','page',20,1),
(5502,'cfg','page',20,2),
(5503,'buildcfg','page',20,2),
(5504,'cfg.buildcfg','page',20,2),
(5505,'objdir','page',20,1),
(5506,'obj/%','page',20,1),
(5507,'/MyGame','page',20,1),
(5508,'MyGame/src/**','page',20,2),
(5509,'c','page',20,1),
(5510,'MyGame/src/**.c','page',20,1),
(5511,'cpp','page',20,1),
(5512,'MyGame/src/**.cpp','page',20,1),
(5513,'MyGame/include/**','page',20,2),
(5514,'h','page',20,1),
(5515,'MyGame/include/**.h','page',20,1),
(5516,'hpp','page',20,1),
(5517,'MyGame/include/**.hpp','page',20,1),
(5518,'includedirs','page',20,1),
(5519,'Engine/include','page',20,1),
(5520,'MyGame/include','page',20,1),
(5521,'external/glm','page',20,1),
(5522,'external/entt/single_include','page',20,1),
(5523,'raylib_dir','page',20,1),
(5524,'/src','page',20,1),
(5525,'BSPEngine','page',20,1),
(5526,'cdialect','page',20,1),
(5527,'C17','page',20,1),
(5528,'cppdialect','page',20,1),
(5529,'platform_defines','page',20,1),
(5530,'Note','page',20,1),
(5531,'Remember','page',20,1),
(5532,'keep','page',20,1),
(5533,'specific','page',20,1),
(5534,'OS-specific','page',20,1),
(5535,'filter','page',20,3),
(5536,'system','page',20,3),
(5537,'windows','page',20,1),
(5538,'linux','page',20,1),
(5539,'macosx','page',20,1),
(5540,'link','page',20,2),
(5541,'blocks','page',20,1),
(5542,'existing','page',20,1),
(5543,'so','page',20,2),
(5544,'OpenGL','page',20,1),
(5545,'frameworks','page',20,1),
(5546,'properly','page',20,1),
(5547,'Generating','page',20,4),
(5548,'compile_commands','page',20,5),
(5549,'json','page',20,5),
(5550,'compile_commands.json','page',20,5),
(5551,'clangd','page',20,5),
(5552,'VS','page',20,4),
(5553,'Code','page',20,4),
(5554,'loads','page',20,1),
(5555,'ecc','page',20,3),
(5556,'module','page',20,1),
(5557,'require','page',20,1),
(5558,'ecc/ecc','page',20,1),
(5559,'This','page',20,1),
(5560,'editors','page',20,1),
(5561,'using','page',20,1),
(5562,'get','page',20,1),
(5563,'accurate','page',20,1),
(5564,'autocomplete','page',20,1),
(5565,'jump','page',20,1),
(5566,'definition','page',20,1),
(5567,'jump-to-definition','page',20,1),
(5568,'diagnostics','page',20,1),
(5569,'across','page',20,1),
(5570,'Engine/','page',20,1),
(5571,'Game/','page',20,1),
(5572,'Creating','page',21,40),
(5573,'a','page',21,44),
(5574,'Simple','page',21,40),
(5575,'Game','page',21,45),
(5576,'In','page',21,2),
(5577,'this','page',21,1),
(5578,'walkthrough','page',21,1),
(5579,'we','page',21,1),
(5580,'will','page',21,2),
(5581,'build','page',21,2),
(5582,'complete','page',21,1),
(5583,'playable','page',21,1),
(5584,'3D','page',21,4),
(5585,'scene','page',21,10),
(5586,'in','page',21,10),
(5587,'Game/src/main','page',21,2),
(5588,'cpp','page',21,2),
(5589,'Game/src/main.cpp','page',21,2),
(5590,'using','page',21,2),
(5591,'the','page',21,37),
(5592,'built','page',21,1),
(5593,'built-in','page',21,1),
(5594,'test','page',21,1),
(5595,'level','page',21,5),
(5596,'Engine/include/test/level','page',21,1),
(5597,'h','page',21,22),
(5598,'Engine/include/test/level.h','page',21,1),
(5599,'and','page',21,24),
(5600,'assets','page',21,1),
(5601,'Game/resources/','page',21,1),
(5602,'You','page',21,1),
(5603,'see','page',21,1),
(5604,'how','page',21,1),
(5605,'every','page',21,1),
(5606,'major','page',21,1),
(5607,'engine','page',21,5),
(5608,'subsystem','page',21,1),
(5609,'plugs','page',21,1),
(5610,'together','page',21,1),
(5611,'roughly','page',21,1),
(5612,'100','page',21,1),
(5613,'lines','page',21,1),
(5614,'of','page',21,1),
(5615,'C++','page',21,1),
(5616,'1','page',21,7),
(5617,'Include','page',21,4),
(5618,'Engine','page',21,5),
(5619,'&','page',21,21),
(5620,'Raylib','page',21,8),
(5621,'Headers','page',21,4),
(5622,'Start','page',21,1),
(5623,'by','page',21,3),
(5624,'pulling','page',21,1),
(5625,'ECS','page',21,6),
(5626,'core','page',21,1),
(5627,'managers','page',21,1),
(5628,'components/systems','page',21,1),
(5629,'example','page',21,1),
(5630,'#include','page',21,10),
(5631,'ecs/entity','page',21,2),
(5632,'ecs/entity.h','page',21,2),
(5633,'raylib','page',21,2),
(5634,'raylib.h','page',21,2),
(5635,'resource_dir','page',21,2),
(5636,'resource_dir.h','page',21,2),
(5637,'bsp/bsp_manager','page',21,1),
(5638,'bsp/bsp_manager.h','page',21,1),
(5639,'render/renderer_3d','page',21,1),
(5640,'render/renderer_3d.h','page',21,1),
(5641,'input/input_handler','page',21,1),
(5642,'input/input_handler.h','page',21,1),
(5643,'physics/components','page',21,2),
(5644,'physics/components.h','page',21,2),
(5645,'physics/systems','page',21,2),
(5646,'physics/systems.h','page',21,2),
(5647,'bsp/components','page',21,2),
(5648,'bsp/components.h','page',21,2),
(5649,'test/level','page',21,2),
(5650,'test/level.h','page',21,2),
(5651,'namespace','page',21,1),
(5652,'—','page',21,5),
(5653,'Brings','page',21,1),
(5654,'Scene','page',21,3),
(5655,'Entity','page',21,7),
(5656,'wrapper','page',21,1),
(5657,'Window','page',21,6),
(5658,'lifecycle','page',21,1),
(5659,'frame','page',21,2),
(5660,'timing','page',21,1),
(5661,'asset','page',21,1),
(5662,'directory','page',21,1),
(5663,'resolution','page',21,1),
(5664,'bsp_manager','page',21,9),
(5665,'bsp_manager.h','page',21,1),
(5666,'renderer_3d','page',21,1),
(5667,'renderer_3d.h','page',21,1),
(5668,'input_handler','page',21,3),
(5669,'input_handler.h','page',21,1),
(5670,'The','page',21,1),
(5671,'three','page',21,1),
(5672,'high','page',21,1),
(5673,'high-level','page',21,1),
(5674,'subsystems','page',21,2),
(5675,'Transform','page',21,1),
(5676,'velocity','page',21,2),
(5677,'character','page',21,2),
(5678,'controller','page',21,6),
(5679,'sprite','page',21,5),
(5680,'components','page',21,3),
(5681,'physics','page',21,4),
(5682,'update','page',21,3),
(5683,'system','page',21,1),
(5684,'Provides','page',21,1),
(5685,'test_level_sectors','page',21,2),
(5686,'test_level_sprites','page',21,2),
(5687,'test_level_textures','page',21,2),
(5688,'2','page',21,7),
(5689,'Initialize','page',21,5),
(5690,'OpenGL','page',21,4),
(5691,'Context','page',21,4),
(5692,'Inside','page',21,1),
(5693,'int','page',21,2),
(5694,'main','page',21,2),
(5695,'configure','page',21,1),
(5696,'create','page',21,2),
(5697,'window','page',21,2),
(5698,'before','page',21,2),
(5699,'instantiating','page',21,1),
(5700,'GPU','page',21,2),
(5701,'resources','page',21,1),
(5702,'or','page',21,3),
(5703,'loading','page',21,2),
(5704,'textures','page',21,2),
(5705,'//','page',21,16),
(5706,'context','page',21,1),
(5707,'initialization','page',21,2),
(5708,'SetConfigFlags','page',21,1),
(5709,'FLAG_WINDOW_HIGHDPI','page',21,2),
(5710,'InitWindow','page',21,1),
(5711,'WINDOW_RESOLUTION','page',21,4),
(5712,'x','page',21,3),
(5713,'WINDOW_RESOLUTION.x','page',21,1),
(5714,'y','page',21,1),
(5715,'WINDOW_RESOLUTION.y','page',21,1),
(5716,'BSP','page',21,13),
(5717,'SetTargetFPS','page',21,1),
(5718,'60','page',21,2),
(5719,'DisableCursor','page',21,2),
(5720,'glm','page',21,6),
(5721,'float32_t','page',21,1),
(5722,'delta_time','page',21,5),
(5723,'=','page',21,13),
(5724,'0f','page',21,14),
(5725,'0.0f','page',21,4),
(5726,'ensures','page',21,1),
(5727,'crisp','page',21,1),
(5728,'rendering','page',21,1),
(5729,'on','page',21,1),
(5730,'Retina','page',21,1),
(5731,'/','page',21,1),
(5732,'HiDPI','page',21,1),
(5733,'displays','page',21,1),
(5734,'defaults','page',21,1),
(5735,'to','page',21,4),
(5736,'1024','page',21,1),
(5737,'600','page',21,1),
(5738,'defined','page',21,1),
(5739,'bsp/utils','page',21,1),
(5740,'bsp/utils.h','page',21,1),
(5741,'locks','page',21,1),
(5742,'hides','page',21,1),
(5743,'mouse','page',21,1),
(5744,'cursor','page',21,1),
(5745,'for','page',21,4),
(5746,'first','page',21,2),
(5747,'person','page',21,1),
(5748,'first-person','page',21,1),
(5749,'lookaround','page',21,1),
(5750,'toggleable','page',21,1),
(5751,'game','page',21,2),
(5752,'in-game','page',21,1),
(5753,'with','page',21,2),
(5754,'TAB','page',21,1),
(5755,'3','page',21,5),
(5756,'Instantiate','page',21,4),
(5757,'Core','page',21,5),
(5758,'Systems','page',21,4),
(5759,'Create','page',21,4),
(5760,'Player','page',21,4),
(5761,'Next','page',21,1),
(5762,'then','page',21,1),
(5763,'assemble','page',21,1),
(5764,'player','page',21,13),
(5765,'attaching','page',21,1),
(5766,'systems','page',21,1),
(5767,'BspManager','page',21,1),
(5768,'Renderer3D','page',21,1),
(5769,'renderer','page',21,7),
(5770,'InputHandler','page',21,2),
(5771,'Setup','page',21,3),
(5772,'entity','page',21,2),
(5773,'camera','page',21,6),
(5774,'create_main_camera','page',21,2),
(5775,'scene.create_main_camera','page',21,2),
(5776,'vec3','page',21,4),
(5777,'6','page',21,2),
(5778,'6.0f','page',21,2),
(5779,'CAM_HEIGHT','page',21,3),
(5780,'+','page',21,2),
(5781,'2.0f','page',21,2),
(5782,'5','page',21,7),
(5783,'5.0f','page',21,3),
(5784,'pitch','page',21,1),
(5785,'yaw','page',21,1),
(5786,'60.0f','page',21,1),
(5787,'vertical','page',21,1),
(5788,'FOV','page',21,1),
(5789,'degrees','page',21,1),
(5790,'add_component','page',21,5),
(5791,'player.add_component','page',21,3),
(5792,'TransformComponent','page',21,4),
(5793,'VelocityComponent','page',21,2),
(5794,'component','page',21,1),
(5795,'auto','page',21,4),
(5796,'&controller','page',21,1),
(5797,'CharacterControllerComponent','page',21,3),
(5798,'radius','page',21,2),
(5799,'controller.radius','page',21,1),
(5800,'5f','page',21,1),
(5801,'0.5f','page',21,1),
(5802,'height','page',21,1),
(5803,'controller.height','page',21,1),
(5804,'speed','page',21,1),
(5805,'controller.speed','page',21,1),
(5806,'sensitivity','page',21,1),
(5807,'controller.sensitivity','page',21,1),
(5808,'9','page',21,1),
(5809,'9.0f','page',21,1),
(5810,'Notice','page',21,1),
(5811,'design','page',21,1),
(5812,'action','page',21,1),
(5813,'creates','page',21,1),
(5814,'an','page',21,1),
(5815,'CameraComponent','page',21,3),
(5816,'registers','page',21,1),
(5817,'it','page',21,2),
(5818,'as','page',21,2),
(5819,'s','page',21,3),
(5820,'active','page',21,1),
(5821,'Position','page',21,1),
(5822,'is','page',21,1),
(5823,'not','page',21,1),
(5824,'stored','page',21,1),
(5825,'inside','page',21,1),
(5826,'CameraComponent—it','page',21,1),
(5827,'lives','page',21,1),
(5828,'shared','page',21,1),
(5829,'cleanly','page',21,1),
(5830,'queries','page',21,2),
(5831,'synchronization','page',21,1),
(5832,'Adding','page',21,1),
(5833,'opts','page',21,1),
(5834,'into','page',21,3),
(5835,'character_controller_update','page',21,3),
(5836,'4','page',21,5),
(5837,'Load','page',21,4),
(5838,'Textures','page',21,4),
(5839,'Spawn','page',21,5),
(5840,'Sprites','page',21,4),
(5841,'Build','page',21,4),
(5842,'Level','page',21,4),
(5843,'Now','page',21,1),
(5844,'locate','page',21,1),
(5845,'Game/resources','page',21,2),
(5846,'upload','page',21,1),
(5847,'VRAM','page',21,1),
(5848,'spawn','page',21,1),
(5849,'entities','page',21,2),
(5850,'tree','page',21,2),
(5851,'bake','page',21,2),
(5852,'batched','page',21,1),
(5853,'geometry','page',21,1),
(5854,'Resource','page',21,1),
(5855,'SearchAndSetResourceDir','page',21,1),
(5856,'const','page',21,2),
(5857,'id','page',21,2),
(5858,'path','page',21,2),
(5859,'get_textures','page',21,1),
(5860,'scene.get_textures','page',21,1),
(5861,'load_texture','page',21,2),
(5862,'renderer.load_texture','page',21,2),
(5863,'sprites','page',21,2),
(5864,'&sprite','page',21,1),
(5865,'get_sprites','page',21,1),
(5866,'scene.get_sprites','page',21,1),
(5867,'sprite_entity','page',21,3),
(5868,'create_entity','page',21,1),
(5869,'scene.create_entity','page',21,1),
(5870,'sprite_entity.add_component','page',21,2),
(5871,'position','page',21,6),
(5872,'sprite.position','page',21,1),
(5873,'1.0f','page',21,1),
(5874,'SpriteComponent','page',21,1),
(5875,'texture_id','page',21,1),
(5876,'sprite.texture_id','page',21,1),
(5877,'tint','page',21,1),
(5878,'sprite.tint','page',21,1),
(5879,'data','page',21,1),
(5880,'meshes','page',21,1),
(5881,'load_level','page',21,1),
(5882,'bsp_manager.load_level','page',21,1),
(5883,'get_sectors','page',21,2),
(5884,'scene.get_sectors','page',21,2),
(5885,'load_segments','page',21,2),
(5886,'renderer.load_segments','page',21,2),
(5887,'get_segments','page',21,2),
(5888,'bsp_manager.get_segments','page',21,2),
(5889,'Order','page',21,4),
(5890,'matters','page',21,1),
(5891,'Always','page',21,1),
(5892,'call','page',21,1),
(5893,'When','page',21,1),
(5894,'ViewRenderer','page',21,1),
(5895,'batches','page',21,1),
(5896,'walls','page',21,2),
(5897,'floors','page',21,1),
(5898,'ceilings','page',21,1),
(5899,'Models','page',21,1),
(5900,'binds','page',21,1),
(5901,'each','page',21,1),
(5902,'mesh','page',21,1),
(5903,'diffuse','page',21,1),
(5904,'texture','page',21,2),
(5905,'immediately','page',21,1),
(5906,'from','page',21,2),
(5907,'TextureManager','page',21,1),
(5908,'generating','page',21,1),
(5909,'cached','page',21,1),
(5910,'procedural','page',21,1),
(5911,'checkerboard','page',21,1),
(5912,'any','page',21,1),
(5913,'missing','page',21,1),
(5914,'-1','page',21,1),
(5915,'ID','page',21,1),
(5916,'Write','page',21,4),
(5917,'Main','page',21,5),
(5918,'Loop','page',21,4),
(5919,'Each','page',21,1),
(5920,'runs','page',21,2),
(5921,'four','page',21,1),
(5922,'clearly','page',21,1),
(5923,'separated','page',21,1),
(5924,'phases—Input','page',21,1),
(5925,'→','page',21,3),
(5926,'Physics','page',21,3),
(5927,'Camera','page',21,3),
(5928,'Sync','page',21,2),
(5929,'Render','page',21,3),
(5930,'loop','page',21,1),
(5931,'while','page',21,1),
(5932,'WindowShouldClose','page',21,1),
(5933,'GetFrameTime','page',21,3),
(5934,'Input','page',21,2),
(5935,'input_handler.update','page',21,1),
(5936,'if','page',21,1),
(5937,'IsKeyPressed','page',21,1),
(5938,'KEY_M','page',21,1),
(5939,'get_map_renderer','page',21,1),
(5940,'renderer.get_map_renderer','page',21,1),
(5941,'toggle','page',21,1),
(5942,'.toggle','page',21,1),
(5943,'&camera','page',21,1),
(5944,'get_component','page',21,3),
(5945,'player.get_component','page',21,3),
(5946,'&transform','page',21,1),
(5947,'std','page',21,2),
(5948,'vector','page',21,1),
(5949,'Sector','page',21,1),
(5950,'nearby_sectors','page',21,2),
(5951,'get_nearby_sectors','page',21,2),
(5952,'bsp_manager.get_nearby_sectors','page',21,2),
(5953,'vec2','page',21,1),
(5954,'transform','page',21,6),
(5955,'transform.position.x','page',21,1),
(5956,'z','page',21,1),
(5957,'transform.position.z','page',21,1),
(5958,'.radius','page',21,1),
(5959,'&scene','page',21,2),
(5960,'Traversal','page',21,1),
(5961,'refresh_raylib','page',21,1),
(5962,'camera.refresh_raylib','page',21,1),
(5963,'transform.position','page',21,2),
(5964,'bsp_manager.update','page',21,1),
(5965,'get_bsp_position','page',21,2),
(5966,'transform.get_bsp_position','page',21,2),
(5967,'render','page',21,1),
(5968,'renderer.render','page',21,1),
(5969,'get_raylib_camera','page',21,1),
(5970,'camera.get_raylib_camera','page',21,1),
(5971,'get_segment_ids_to_render','page',21,1),
(5972,'bsp_manager.get_segment_ids_to_render','page',21,1),
(5973,'CloseWindow','page',21,1),
(5974,'return','page',21,1),
(5975,'Why','page',21,3),
(5976,'This','page',21,3),
(5977,'sets','page',21,1),
(5978,'desired','page',21,1),
(5979,'horizontal','page',21,1),
(5980,'jump','page',21,1),
(5981,'impulse','page',21,1),
(5982,'updated','page',21,1),
(5983,'yaw/pitch','page',21,1),
(5984,'second','page',21,1),
(5985,'broad','page',21,1),
(5986,'phase','page',21,1),
(5987,'broad-phase','page',21,1),
(5988,'gravity','page',21,1),
(5989,'wall','page',21,1),
(5990,'push','page',21,1),
(5991,'out','page',21,1),
(5992,'push-out','page',21,1),
(5993,'floor/ceiling','page',21,1),
(5994,'snapping','page',21,1),
(5995,'produce','page',21,1),
(5996,'final','page',21,1),
(5997,'valid','page',21,1),
(5998,'sync','page',21,1),
(5999,'third','page',21,1),
(6000,'aligns','page',21,1),
(6001,'Camera3D','page',21,1),
(6002,'post','page',21,1),
(6003,'collision','page',21,1),
(6004,'post-collision','page',21,1),
(6005,'eliminating','page',21,1),
(6006,'jitter','page',21,1),
(6007,'when','page',21,1),
(6008,'sliding','page',21,1),
(6009,'against','page',21,1),
(6010,'traverses','page',21,1),
(6011,'new','page',21,1),
(6012,'2D','page',21,2),
(6013,'coordinates','page',21,1),
(6014,'last','page',21,1),
(6015,'draws','page',21,1),
(6016,'world','page',21,1),
(6017,'distance','page',21,1),
(6018,'sorted','page',21,1),
(6019,'distance-sorted','page',21,1),
(6020,'billboard','page',21,1),
(6021,'overlays','page',21,1),
(6022,'FPS','page',21,1),
(6023,'counter','page',21,1),
(6024,'controls','page',21,1),
(6025,'HUD','page',21,1),
(6026,'optional','page',21,1),
(6027,'debug','page',21,1),
(6028,'map','page',21,1),
(6029,'Tip','page',21,1),
(6030,'Delta','page',21,1),
(6031,'Time','page',21,1),
(6032,'Delta-Time','page',21,1),
(6033,'Safety','page',21,1),
(6034,'During','page',21,1),
(6035,'debugging','page',21,1),
(6036,'e','page',21,1),
(6037,'g','page',21,1),
(6038,'e.g','page',21,1),
(6039,'hitting','page',21,1),
(6040,'breakpoint','page',21,1),
(6041,'dragging','page',21,1),
(6042,'can','page',21,1),
(6043,'spike','page',21,1),
(6044,'cause','page',21,1),
(6045,'large','page',21,1),
(6046,'steps','page',21,1),
(6047,'production','page',21,1),
(6048,'games','page',21,1),
(6049,'consider','page',21,1),
(6050,'clamping','page',21,1),
(6051,'min','page',21,1),
(6052,'05f','page',21,1),
(6053,'0.05f','page',21,1),
(6054,'Running','page',22,40),
(6055,'&','page',22,44),
(6056,'Controls','page',22,44),
(6057,'Reference','page',22,40),
(6058,'Once','page',22,1),
(6059,'you','page',22,4),
(6060,'build','page',22,1),
(6061,'and','page',22,7),
(6062,'launch','page',22,1),
(6063,'bin/Debug/Game','page',22,1),
(6064,'spawn','page',22,1),
(6065,'inside','page',22,1),
(6066,'the','page',22,8),
(6067,'built','page',22,1),
(6068,'in','page',22,4),
(6069,'built-in','page',22,1),
(6070,'test','page',22,1),
(6071,'level','page',22,2),
(6072,'Engine/include/test/level','page',22,1),
(6073,'h','page',22,1),
(6074,'Engine/include/test/level.h','page',22,1),
(6075,'which','page',22,1),
(6076,'showcases','page',22,1),
(6077,'Sector','page',22,6),
(6078,'Large','page',22,1),
(6079,'main','page',22,1),
(6080,'hall','page',22,1),
(6081,'floor','page',22,6),
(6082,'=','page',22,12),
(6083,'0.0','page',22,4),
(6084,'ceiling','page',22,6),
(6085,'6','page',22,3),
(6086,'6.0','page',22,3),
(6087,'1','page',22,1),
(6088,'Textured','page',22,1),
(6089,'claustrophobic','page',22,1),
(6090,'diamond','page',22,1),
(6091,'room','page',22,1),
(6092,'2','page',22,3),
(6093,'2.0','page',22,2),
(6094,'Mid','page',22,1),
(6095,'air','page',22,1),
(6096,'Mid-air','page',22,1),
(6097,'balcony','page',22,1),
(6098,'4','page',22,3),
(6099,'4.0','page',22,2),
(6100,'3','page',22,2),
(6101,'Sunken','page',22,1),
(6102,'trench','page',22,1),
(6103,'-3.0','page',22,1),
(6104,'High','page',22,1),
(6105,'floating','page',22,1),
(6106,'triangle','page',22,2),
(6107,'platform','page',22,1),
(6108,'with','page',22,1),
(6109,'a','page',22,2),
(6110,'billboard','page',22,1),
(6111,'sprite','page',22,1),
(6112,'on','page',22,1),
(6113,'top','page',22,1),
(6114,'5','page',22,1),
(6115,'Distant','page',22,1),
(6116,'detached','page',22,1),
(6117,'sector','page',22,1),
(6118,'Built','page',22,4),
(6119,'In','page',22,4),
(6120,'Built-In','page',22,4),
(6121,'Key','page',22,1),
(6122,'/','page',22,6),
(6123,'Input','page',22,1),
(6124,'Action','page',22,1),
(6125,'Notes','page',22,1),
(6126,'W','page',22,1),
(6127,'A','page',22,1),
(6128,'S','page',22,1),
(6129,'D','page',22,1),
(6130,'Move','page',22,1),
(6131,'forward','page',22,2),
(6132,'left','page',22,1),
(6133,'backward','page',22,1),
(6134,'right','page',22,1),
(6135,'Relative','page',22,1),
(6136,'to','page',22,5),
(6137,'camera','page',22,1),
(6138,'s','page',22,1),
(6139,'flattened','page',22,1),
(6140,'XZ','page',22,1),
(6141,'vector','page',22,2),
(6142,'Mouse','page',22,2),
(6143,'Look','page',22,1),
(6144,'around','page',22,2),
(6145,'yaw','page',22,1),
(6146,'pitch','page',22,1),
(6147,'Pitch','page',22,1),
(6148,'is','page',22,1),
(6149,'clamped','page',22,1),
(6150,'89','page',22,2),
(6151,'9','page',22,2),
(6152,'-89.9','page',22,1),
(6153,'?','page',22,2),
(6154,'89.9','page',22,1),
(6155,'Arrow','page',22,1),
(6156,'Keys','page',22,1),
(6157,'Fallback','page',22,1),
(6158,'look','page',22,1),
(6159,'Rotates','page',22,1),
(6160,'yaw/pitch','page',22,1),
(6161,'at','page',22,1),
(6162,'100','page',22,1),
(6163,'?/s','page',22,1),
(6164,'Space','page',22,1),
(6165,'Jump','page',22,1),
(6166,'Normal','page',22,1),
(6167,'mode','page',22,4),
(6168,'Fly','page',22,2),
(6169,'Up','page',22,1),
(6170,'Noclip','page',22,3),
(6171,'Requires','page',22,1),
(6172,'is_grounded','page',22,1),
(6173,'==','page',22,1),
(6174,'true','page',22,1),
(6175,'normal','page',22,1),
(6176,'Left','page',22,1),
(6177,'Shift','page',22,1),
(6178,'Down','page',22,1),
(6179,'only','page',22,1),
(6180,'Moves','page',22,1),
(6181,'straight','page',22,1),
(6182,'down','page',22,1),
(6183,'along','page',22,1),
(6184,'Y','page',22,1),
(6185,'-Y','page',22,1),
(6186,'C','page',22,1),
(6187,'Toggle','page',22,5),
(6188,'Creative','page',22,1),
(6189,'Disables','page',22,1),
(6190,'gravity','page',22,1),
(6191,'wall/sector','page',22,1),
(6192,'collisions','page',22,1),
(6193,'M','page',22,2),
(6194,'2D','page',22,2),
(6195,'BSP','page',22,8),
(6196,'Debug','page',22,1),
(6197,'Map','page',22,1),
(6198,'Dims','page',22,1),
(6199,'3D','page',22,2),
(6200,'scene','page',22,1),
(6201,'animates','page',22,1),
(6202,'traversal','page',22,2),
(6203,'real','page',22,1),
(6204,'time','page',22,1),
(6205,'F','page',22,1),
(6206,'Free','page',22,1),
(6207,'View','page',22,1),
(6208,'flag','page',22,1),
(6209,'Toggles','page',22,1),
(6210,'CameraComponent','page',22,1),
(6211,'free_view','page',22,1),
(6212,'state','page',22,1),
(6213,'TAB','page',22,1),
(6214,'Cursor','page',22,1),
(6215,'Lock','page',22,1),
(6216,'Switches','page',22,1),
(6217,'between','page',22,1),
(6218,'DisableCursor','page',22,1),
(6219,'EnableCursor','page',22,1),
(6220,'F11','page',22,1),
(6221,'Fullscreen','page',22,1),
(6222,'Calls','page',22,1),
(6223,'Raylib','page',22,2),
(6224,'ToggleFullscreen','page',22,1),
(6225,'ESC','page',22,1),
(6226,'Close','page',22,1),
(6227,'Application','page',22,1),
(6228,'Default','page',22,1),
(6229,'exit','page',22,1),
(6230,'key','page',22,1),
(6231,'WindowShouldClose','page',22,1),
(6232,'Inspecting','page',22,4),
(6233,'Tree','page',22,4),
(6234,'Live','page',22,4),
(6235,'Press','page',22,1),
(6236,'while','page',22,1),
(6237,'standing','page',22,1),
(6238,'still','page',22,1),
(6239,'then','page',22,1),
(6240,'take','page',22,1),
(6241,'step','page',22,1),
(6242,'Dark','page',22,1),
(6243,'brown','page',22,1),
(6244,'lines','page',22,2),
(6245,'gray','page',22,1),
(6246,'dots','page',22,1),
(6247,'Original','page',22,1),
(6248,'wall','page',22,2),
(6249,'segments','page',22,1),
(6250,'endpoints','page',22,1),
(6251,'Blue','page',22,1),
(6252,'arrows','page',22,1),
(6253,'Outward','page',22,1),
(6254,'normals','page',22,1),
(6255,'useful','page',22,1),
(6256,'for','page',22,1),
(6257,'verifying','page',22,1),
(6258,'segment','page',22,1),
(6259,'orientation','page',22,1),
(6260,'Green','page',22,1),
(6261,'circle','page',22,1),
(6262,'dark','page',22,1),
(6263,'green','page',22,1),
(6264,'dark-green','page',22,1),
(6265,'arrow','page',22,1),
(6266,'Your','page',22,1),
(6267,'position','page',22,1),
(6268,'facing','page',22,1),
(6269,'Red','page',22,1),
(6270,'animated','page',22,1),
(6271,'Segments','page',22,1),
(6272,'returned','page',22,1),
(6273,'by','page',22,1),
(6274,'TreeTraverser','page',22,1),
(6275,'traverse','page',22,1),
(6276,'front','page',22,1),
(6277,'back','page',22,1),
(6278,'front-to-back','page',22,1),
(6279,'visibility','page',22,1),
(6280,'order','page',22,2),
(6281,'drawn','page',22,1),
(6282,'one','page',22,1),
(6283,'every','page',22,1),
(6284,'1s','page',22,1),
(6285,'0.1s','page',22,1),
(6286,'whenever','page',22,1),
(6287,'move','page',22,1),
(6288,'so','page',22,1),
(6289,'can','page',22,1),
(6290,'watch','page',22,1),
(6291,'unfold','page',22,1),
(6292,'live','page',22,1),
(6293,'Next','page',22,1),
(6294,'Book','page',22,1),
(6295,'Continue','page',22,1),
(6296,'Engine','page',22,2),
(6297,'Fundamentals','page',22,1),
(6298,'→','page',22,1),
(6299,'Core','page',22,1),
(6300,'Systems','page',22,1),
(6301,'dive','page',22,1),
(6302,'into','page',22,1),
(6303,'internals','page',22,1),
(6304,'of','page',22,1),
(6305,'EnTT','page',22,1),
(6306,'ECS','page',22,1),
(6307,'tree','page',22,1),
(6308,'builder','page',22,1),
(6309,'traverser','page',22,1),
(6310,'rendering','page',22,1),
(6311,'pipeline','page',22,1),
(6312,'physics','page',22,1),
(6313,'engine','page',22,1),
(6314,'Engine','bookshelf',3,48),
(6315,'Fundamentals','bookshelf',3,48),
(6316,'Core','bookshelf',3,1),
(6317,'concepts','bookshelf',3,1),
(6318,'architecture','bookshelf',3,1),
(6319,'setup','bookshelf',3,1),
(6320,'guides','bookshelf',3,1),
(6321,'and','bookshelf',3,3),
(6322,'deep','bookshelf',3,1),
(6323,'dives','bookshelf',3,1),
(6324,'into','bookshelf',3,1),
(6325,'every','bookshelf',3,1),
(6326,'subsystem','bookshelf',3,1),
(6327,'of','bookshelf',3,1),
(6328,'BSP','bookshelf',3,1),
(6329,'Game','bookshelf',3,1),
(6330,'Engine—from','bookshelf',3,1),
(6331,'project','bookshelf',3,1),
(6332,'structure','bookshelf',3,1),
(6333,'your','bookshelf',3,1),
(6334,'first','bookshelf',3,1),
(6335,'playable','bookshelf',3,1),
(6336,'scene','bookshelf',3,1),
(6337,'to','bookshelf',3,1),
(6338,'ECS','bookshelf',3,1),
(6339,'Binary','bookshelf',3,1),
(6340,'Space','bookshelf',3,1),
(6341,'Partitioning','bookshelf',3,1),
(6342,'3D','bookshelf',3,1),
(6343,'rendering','bookshelf',3,1),
(6344,'physics','bookshelf',3,1),
(6345,'input','bookshelf',3,1),
(6346,'Getting','book',11,48),
(6347,'Started','book',11,48),
(6348,'Everything','book',11,1),
(6349,'you','book',11,1),
(6350,'need','book',11,1),
(6351,'to','book',11,1),
(6352,'understand','book',11,1),
(6353,'the','book',11,2),
(6354,'engine','book',11,1),
(6355,'s','book',11,1),
(6356,'layout','book',11,1),
(6357,'compile','book',11,1),
(6358,'workspace','book',11,1),
(6359,'on','book',11,1),
(6360,'Windows','book',11,1),
(6361,'macOS','book',11,1),
(6362,'or','book',11,1),
(6363,'Linux','book',11,1),
(6364,'and','book',11,1),
(6365,'build','book',11,1),
(6366,'your','book',11,1),
(6367,'first','book',11,1),
(6368,'playable','book',11,1),
(6369,'3D','book',11,1),
(6370,'BSP','book',11,1),
(6371,'scene','book',11,1),
(6372,'in','book',11,1),
(6373,'main','book',11,1),
(6374,'cpp','book',11,1),
(6375,'main.cpp','book',11,1),
(6376,'Chapter','chapter',13,48),
(6377,'1','chapter',13,48),
(6378,'Engine','chapter',13,49),
(6379,'Structure','chapter',13,48),
(6380,'High','chapter',13,1),
(6381,'level','chapter',13,1),
(6382,'High-level','chapter',13,1),
(6383,'overview','chapter',13,1),
(6384,'of','chapter',13,1),
(6385,'BSP','chapter',13,1),
(6386,'Game','chapter',13,1),
(6387,'s','chapter',13,1),
(6388,'goals','chapter',13,1),
(6389,'technology','chapter',13,1),
(6390,'stack','chapter',13,1),
(6391,'repository','chapter',13,1),
(6392,'layout','chapter',13,1),
(6393,'and','chapter',13,1),
(6394,'2D/3D','chapter',13,1),
(6395,'coordinate','chapter',13,1),
(6396,'conventions','chapter',13,1),
(6397,'Chapter','chapter',19,48),
(6398,'2','chapter',19,48),
(6399,'Hello','chapter',19,48),
(6400,'World','chapter',19,48),
(6401,'Step','chapter',19,1),
(6402,'by','chapter',19,1),
(6403,'step','chapter',19,1),
(6404,'Step-by-step','chapter',19,1),
(6405,'instructions','chapter',19,1),
(6406,'to','chapter',19,1),
(6407,'generate','chapter',19,1),
(6408,'build','chapter',19,2),
(6409,'files','chapter',19,1),
(6410,'with','chapter',19,1),
(6411,'Premake5','chapter',19,1),
(6412,'compile','chapter',19,1),
(6413,'the','chapter',19,2),
(6414,'engine','chapter',19,1),
(6415,'a','chapter',19,1),
(6416,'playable','chapter',19,1),
(6417,'scene','chapter',19,1),
(6418,'from','chapter',19,1),
(6419,'scratch','chapter',19,1),
(6420,'in','chapter',19,2),
(6421,'main','chapter',19,1),
(6422,'cpp','chapter',19,1),
(6423,'main.cpp','chapter',19,1),
(6424,'and','chapter',19,1),
(6425,'explore','chapter',19,1),
(6426,'built','chapter',19,1),
(6427,'built-in','chapter',19,1),
(6428,'controls','chapter',19,1);
/*!40000 ALTER TABLE `search_terms` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(191) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` text NOT NULL,
  `last_activity` int(11) NOT NULL,
  UNIQUE KEY `sessions_id_unique` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `setting_key` varchar(191) NOT NULL,
  `value` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `type` varchar(50) NOT NULL DEFAULT 'string',
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES
('app-color','#206ea7','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('app-color-dark','#195785','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('app-color-light','rgba(32,110,167,0.15)','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('app-color-light-dark','rgba(32,110,167,0.15)','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('app-custom-head','','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('app-editor','markdown','2026-05-04 14:18:09','2026-05-04 14:58:16','string'),
('app-footer-links','[]','2026-05-04 14:18:09','2026-05-04 14:18:09','array'),
('app-homepage','','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('app-homepage-type','default','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('app-name','BSP Engine Docs','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('app-name-header','true','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('book-color','#077b70','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('book-color-dark','#389f60','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('bookshelf-color','#a94747','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('bookshelf-color-dark','#ff5454','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('chapter-color','#af4d0d','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('chapter-color-dark','#ee7a2d','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('instance-id','55dac44e-a5c0-4564-bf21-dc9002f02364','2026-05-04 12:52:56','2026-05-04 12:52:56','string'),
('link-color','#206ea7','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('link-color-dark','#429fe3','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('page-color','#206ea7','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('page-color-dark','#429fe3','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('page-draft-color','#7e50b1','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('page-draft-color-dark','#a66ce8','2026-05-04 14:18:09','2026-05-04 14:18:09','string'),
('registration-confirmation','false','2026-05-04 15:16:15','2026-05-04 15:16:15','string'),
('registration-enabled','true','2026-05-04 15:16:15','2026-05-04 15:16:15','string'),
('registration-restrict','','2026-05-04 15:16:15','2026-05-04 15:16:15','string'),
('registration-role','3','2026-05-04 15:16:15','2026-05-04 15:16:15','string');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `slug_history`
--

DROP TABLE IF EXISTS `slug_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `slug_history` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `sluggable_type` varchar(10) NOT NULL,
  `sluggable_id` bigint(20) unsigned NOT NULL,
  `slug` varchar(191) NOT NULL,
  `parent_slug` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `slug_history_sluggable_type_index` (`sluggable_type`),
  KEY `slug_history_sluggable_id_index` (`sluggable_id`),
  KEY `slug_history_slug_index` (`slug`),
  KEY `slug_history_parent_slug_index` (`parent_slug`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `slug_history`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `slug_history` WRITE;
/*!40000 ALTER TABLE `slug_history` DISABLE KEYS */;
INSERT INTO `slug_history` VALUES
(1,'book',2,'chapter-1-project-setup',NULL,'2026-05-04 13:11:26','2026-05-04 13:11:26'),
(2,'book',2,'project-setup',NULL,'2026-05-04 13:12:15','2026-05-04 13:12:15'),
(3,'page',5,'technologies','getting-started','2026-05-04 14:06:21','2026-05-04 14:06:21'),
(4,'chapter',4,'chapter-1-project-structure','getting-started','2026-05-04 14:06:57','2026-05-04 14:06:57'),
(5,'page',7,'setup','getting-started','2026-05-04 15:47:12','2026-05-04 15:47:12');
/*!40000 ALTER TABLE `slug_history` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `social_accounts`
--

DROP TABLE IF EXISTS `social_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_accounts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `driver` varchar(191) NOT NULL,
  `driver_id` varchar(191) NOT NULL,
  `avatar` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `social_accounts_user_id_index` (`user_id`),
  KEY `social_accounts_driver_index` (`driver`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_accounts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `social_accounts` WRITE;
/*!40000 ALTER TABLE `social_accounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_accounts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sort_rules`
--

DROP TABLE IF EXISTS `sort_rules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sort_rules` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `sequence` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sort_rules`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sort_rules` WRITE;
/*!40000 ALTER TABLE `sort_rules` DISABLE KEYS */;
/*!40000 ALTER TABLE `sort_rules` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `entity_id` bigint(20) unsigned NOT NULL,
  `entity_type` varchar(100) NOT NULL,
  `name` varchar(191) NOT NULL,
  `value` varchar(191) NOT NULL,
  `order` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tags_name_index` (`name`),
  KEY `tags_value_index` (`value`),
  KEY `tags_order_index` (`order`),
  KEY `tags_entity_id_entity_type_index` (`entity_id`,`entity_type`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `tags` WRITE;
/*!40000 ALTER TABLE `tags` DISABLE KEYS */;
INSERT INTO `tags` VALUES
(7,2,'book','chapter','1',0,'2026-05-04 13:13:13','2026-05-04 13:13:13'),
(8,2,'book','category','setup',0,'2026-05-04 13:13:13','2026-05-04 13:13:13'),
(11,4,'chapter','category','project-structure',0,'2026-05-04 14:06:57','2026-05-04 14:06:57'),
(12,4,'chapter','category','technologies',0,'2026-05-04 14:06:57','2026-05-04 14:06:57');
/*!40000 ALTER TABLE `tags` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `user_invites`
--

DROP TABLE IF EXISTS `user_invites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_invites` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_invites_user_id_index` (`user_id`),
  KEY `user_invites_token_index` (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_invites`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `user_invites` WRITE;
/*!40000 ALTER TABLE `user_invites` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_invites` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `password` varchar(60) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `email_confirmed` tinyint(1) NOT NULL DEFAULT 1,
  `image_id` int(11) NOT NULL DEFAULT 0,
  `external_auth_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `system_name` varchar(191) DEFAULT NULL,
  `slug` varchar(180) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_slug_unique` (`slug`),
  KEY `users_external_auth_id_index` (`external_auth_id`),
  KEY `users_system_name_index` (`system_name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,'Admin','admin@admin.com','$2y$12$mOj3ZKGgnFPGYdT7dB6Vp.ZwY2Z0x9cv.MtX/GDwgcu8SejIvItSW','yr0yqIubDJ1WEH3J9kMRhhOvdhgPf9SLoXUjXplbJip7PjYgvR5LxZg8CRGN','2026-05-04 12:52:56','2026-05-04 12:52:56',1,0,'',NULL,'admin'),
(2,'Guest','guest@example.com','',NULL,'2026-05-04 12:52:56','2026-05-04 12:52:56',1,0,'','public','guest');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `views`
--

DROP TABLE IF EXISTS `views`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `views` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `viewable_id` bigint(20) unsigned NOT NULL,
  `viewable_type` varchar(191) NOT NULL,
  `views` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `views_user_id_index` (`user_id`),
  KEY `views_viewable_id_index` (`viewable_id`),
  KEY `views_updated_at_index` (`updated_at`),
  KEY `views_viewable_type_index` (`viewable_type`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `views`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `views` WRITE;
/*!40000 ALTER TABLE `views` DISABLE KEYS */;
INSERT INTO `views` VALUES
(2,1,2,'book',39,'2026-05-04 13:06:58','2026-11-22 21:06:02'),
(3,1,3,'bookshelf',25,'2026-05-04 13:10:56','2026-11-22 21:33:01'),
(4,1,4,'chapter',19,'2026-05-04 13:58:02','2026-11-08 18:17:05'),
(5,1,5,'page',14,'2026-05-04 13:58:31','2026-11-22 20:36:51'),
(6,1,6,'page',13,'2026-05-04 14:11:48','2026-11-08 18:20:03'),
(7,1,7,'page',25,'2026-05-04 14:51:38','2026-11-08 18:20:12'),
(8,1,8,'chapter',15,'2026-05-04 15:46:34','2026-11-08 18:20:11'),
(9,1,9,'page',7,'2026-05-04 15:48:51','2026-11-08 18:20:10'),
(10,1,10,'page',15,'2026-05-05 05:58:21','2026-11-22 17:12:28'),
(11,1,11,'book',15,'2026-11-22 21:06:29','2026-11-22 21:34:05'),
(12,1,13,'chapter',12,'2026-11-22 21:07:14','2026-11-22 21:34:00'),
(13,1,14,'page',5,'2026-11-22 21:08:38','2026-11-22 21:16:08'),
(14,1,15,'page',2,'2026-11-22 21:09:16','2026-11-22 21:19:53'),
(15,1,16,'page',2,'2026-11-22 21:10:15','2026-11-22 21:20:27'),
(16,1,17,'page',3,'2026-11-22 21:10:36','2026-11-22 21:21:03'),
(17,1,19,'chapter',9,'2026-11-22 21:11:37','2026-11-22 21:34:20'),
(18,1,20,'page',2,'2026-11-22 21:12:15','2026-11-22 21:21:18'),
(19,1,21,'page',3,'2026-11-22 21:13:12','2026-11-22 21:22:58'),
(20,1,22,'page',2,'2026-11-22 21:14:05','2026-11-22 21:22:53');
/*!40000 ALTER TABLE `views` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `watches`
--

DROP TABLE IF EXISTS `watches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `watches` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `watchable_id` bigint(20) unsigned NOT NULL,
  `watchable_type` varchar(100) NOT NULL,
  `level` tinyint(3) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `watchable_index` (`watchable_id`,`watchable_type`),
  KEY `watches_user_id_index` (`user_id`),
  KEY `watches_level_index` (`level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `watches`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `watches` WRITE;
/*!40000 ALTER TABLE `watches` DISABLE KEYS */;
/*!40000 ALTER TABLE `watches` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `webhook_tracked_events`
--

DROP TABLE IF EXISTS `webhook_tracked_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `webhook_tracked_events` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `webhook_id` int(11) NOT NULL,
  `event` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `webhook_tracked_events_event_index` (`event`),
  KEY `webhook_tracked_events_webhook_id_index` (`webhook_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `webhook_tracked_events`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `webhook_tracked_events` WRITE;
/*!40000 ALTER TABLE `webhook_tracked_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `webhook_tracked_events` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `webhooks`
--

DROP TABLE IF EXISTS `webhooks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `webhooks` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `endpoint` varchar(500) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `timeout` int(10) unsigned NOT NULL DEFAULT 3,
  `last_error` text NOT NULL DEFAULT '',
  `last_called_at` timestamp NULL DEFAULT NULL,
  `last_errored_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `webhooks_name_index` (`name`),
  KEY `webhooks_active_index` (`active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `webhooks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `webhooks` WRITE;
/*!40000 ALTER TABLE `webhooks` DISABLE KEYS */;
/*!40000 ALTER TABLE `webhooks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-11-22 21:34:43
