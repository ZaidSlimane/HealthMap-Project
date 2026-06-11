-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: healthmap
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Current Database: `healthmap`
--

/*!40000 DROP DATABASE IF EXISTS `healthmap`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `healthmap` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `healthmap`;

--
-- Table structure for table `admissions`
--

DROP TABLE IF EXISTS `admissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` bigint unsigned NOT NULL,
  `service_id` bigint unsigned NOT NULL,
  `bed_id` bigint unsigned DEFAULT NULL,
  `companion_id` bigint unsigned DEFAULT NULL,
  `date_admission` datetime NOT NULL,
  `date_sortie` datetime DEFAULT NULL,
  `motif_admission` text COLLATE utf8mb4_unicode_ci,
  `mode` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normale',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `admissions_patient_id_foreign` (`patient_id`),
  KEY `admissions_service_id_foreign` (`service_id`),
  KEY `admissions_establishment_id_index` (`establishment_id`),
  KEY `admissions_bed_id_foreign` (`bed_id`),
  KEY `admissions_companion_id_foreign` (`companion_id`),
  KEY `admissions_mode_index` (`mode`),
  CONSTRAINT `admissions_bed_id_foreign` FOREIGN KEY (`bed_id`) REFERENCES `beds` (`id`) ON DELETE SET NULL,
  CONSTRAINT `admissions_companion_id_foreign` FOREIGN KEY (`companion_id`) REFERENCES `companions` (`id`) ON DELETE SET NULL,
  CONSTRAINT `admissions_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `admissions_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `admissions_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admissions`
--

LOCK TABLES `admissions` WRITE;
/*!40000 ALTER TABLE `admissions` DISABLE KEYS */;
INSERT INTO `admissions` VALUES (9,4,3,10,NULL,'2026-06-03 09:15:00','2026-06-10 14:21:13',NULL,'normale','discharged','2026-06-04 07:36:17','2026-06-10 14:21:13',1),(10,5,3,8,NULL,'2026-06-04 14:00:00','2026-06-10 14:21:14',NULL,'normale','discharged','2026-06-04 07:36:17','2026-06-10 14:21:14',1),(11,6,3,1,NULL,'2026-06-04 16:45:00',NULL,NULL,'normale','active','2026-06-04 07:36:17','2026-06-10 11:55:21',1),(22,2,3,9,NULL,'2026-06-03 10:20:00','2026-06-10 14:21:14',NULL,'normale','discharged','2026-06-04 07:41:17','2026-06-10 14:21:14',1),(23,3,3,3,NULL,'2026-06-03 15:30:00','2026-06-10 14:21:14',NULL,'normale','discharged','2026-06-04 07:41:17','2026-06-10 14:21:14',1),(24,3,3,2,NULL,'2026-06-10 12:17:18','2026-06-10 12:30:56','Toux — Depuis quelques jours de type Grasse Nocturne intense','normale','discharged','2026-06-10 12:17:18','2026-06-10 12:30:56',1),(25,2,3,8,NULL,'2026-06-10 08:00:00',NULL,NULL,'normale','active','2026-06-10 14:21:58','2026-06-10 16:05:43',1),(26,3,3,4,NULL,'2026-06-10 09:30:00',NULL,NULL,'normale','active','2026-06-10 14:21:58','2026-06-10 14:21:58',1),(27,4,3,9,NULL,'2026-06-10 10:00:00',NULL,NULL,'normale','active','2026-06-10 14:21:58','2026-06-10 16:05:43',1);
/*!40000 ALTER TABLE `admissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `beds`
--

DROP TABLE IF EXISTS `beds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `beds` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `room_id` bigint unsigned DEFAULT NULL,
  `bed_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'free',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `beds_establishment_id_index` (`establishment_id`),
  KEY `beds_room_id_index` (`room_id`),
  CONSTRAINT `beds_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `beds_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `beds`
--

LOCK TABLES `beds` WRITE;
/*!40000 ALTER TABLE `beds` DISABLE KEYS */;
INSERT INTO `beds` VALUES (1,1,'Lit 1','occupied','2026-05-17 23:11:36','2026-05-19 10:25:59',1),(2,1,'Lit 2','free','2026-05-17 23:11:36','2026-06-10 16:05:43',1),(3,1,'Lit 3','free','2026-05-17 23:11:36','2026-06-10 14:21:14',1),(4,1,'Lit 4','occupied','2026-05-17 23:11:36','2026-06-10 14:21:58',1),(5,1,'Lit 5','free','2026-05-17 23:11:36','2026-06-10 16:05:43',1),(6,1,'Lit 6','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1),(7,1,'Lit 7','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1),(8,2,'Lit 1','occupied','2026-05-17 23:11:36','2026-06-10 16:05:43',1),(9,2,'Lit 2','occupied','2026-05-17 23:11:36','2026-06-10 16:05:43',1),(10,2,'Lit 3','free','2026-05-17 23:11:36','2026-06-10 14:21:13',1),(11,2,'Lit 4','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1),(12,2,'Lit 5','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1),(13,2,'Lit 6','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1),(14,2,'Lit 7','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1),(15,2,'Lit 8','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1),(16,2,'Lit 9','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1),(17,2,'Lit 10','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1),(18,3,'Lit 1','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1),(19,3,'Lit 2','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1),(20,3,'Lit 3','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1),(21,3,'Lit 4','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1),(22,3,'Lit 5','free','2026-05-17 23:11:36','2026-05-17 23:11:36',1);
/*!40000 ALTER TABLE `beds` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bornes`
--

DROP TABLE IF EXISTS `bornes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bornes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label_fr` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'consultation',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `service_id` bigint unsigned DEFAULT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bornes_establishment_id_index` (`establishment_id`),
  KEY `bornes_service_id_foreign` (`service_id`),
  CONSTRAINT `bornes_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `bornes_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bornes`
--

LOCK TABLES `bornes` WRITE;
/*!40000 ALTER TABLE `bornes` DISABLE KEYS */;
INSERT INTO `bornes` VALUES (1,'Box 1 Med Interne','Box Consultation 1','consultation',1,3,'Aile A - RDC','active','2026-05-15 18:07:44','2026-05-15 18:07:44',1),(2,'Box 2 Med Interne','Box Consultation 2','consultation',1,3,'Aile A - RDC','active','2026-05-15 18:07:45','2026-05-15 18:07:45',1);
/*!40000 ALTER TABLE `bornes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `boxes`
--

DROP TABLE IF EXISTS `boxes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `boxes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label_fr` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'consultation',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `service_id` bigint unsigned NOT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `boxes_establishment_id_foreign` (`establishment_id`),
  KEY `boxes_service_id_index` (`service_id`),
  CONSTRAINT `boxes_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE SET NULL,
  CONSTRAINT `boxes_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `boxes`
--

LOCK TABLES `boxes` WRITE;
/*!40000 ALTER TABLE `boxes` DISABLE KEYS */;
INSERT INTO `boxes` VALUES (1,'Box 1 Med Interne','Box Consultation 1','consultation',1,3,1,'2026-05-15 18:30:49','2026-05-15 18:30:49'),(2,'Box 2 Med Interne','Box Consultation 2','consultation',1,3,1,'2026-05-15 18:30:49','2026-05-15 18:30:49');
/*!40000 ALTER TABLE `boxes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `commandes`
--

DROP TABLE IF EXISTS `commandes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `commandes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reference` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fournisseur_id` bigint unsigned NOT NULL,
  `date_commande` date NOT NULL,
  `statut` enum('en_attente','confirmee','recue') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en_attente',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `commandes_reference_unique` (`reference`),
  KEY `commandes_fournisseur_id_foreign` (`fournisseur_id`),
  KEY `commandes_created_by_foreign` (`created_by`),
  CONSTRAINT `commandes_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `commandes_fournisseur_id_foreign` FOREIGN KEY (`fournisseur_id`) REFERENCES `fournisseurs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commandes`
--

LOCK TABLES `commandes` WRITE;
/*!40000 ALTER TABLE `commandes` DISABLE KEYS */;
/*!40000 ALTER TABLE `commandes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `companions`
--

DROP TABLE IF EXISTS `companions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `companions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `identity_document_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `companions_identity_document_id_foreign` (`identity_document_id`),
  KEY `companions_establishment_id_index` (`establishment_id`),
  CONSTRAINT `companions_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `companions_identity_document_id_foreign` FOREIGN KEY (`identity_document_id`) REFERENCES `identity_documents` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `companions`
--

LOCK TABLES `companions` WRITE;
/*!40000 ALTER TABLE `companions` DISABLE KEYS */;
/*!40000 ALTER TABLE `companions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `consultation_categories`
--

DROP TABLE IF EXISTS `consultation_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consultation_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `consultation_categories_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consultation_categories`
--

LOCK TABLES `consultation_categories` WRITE;
/*!40000 ALTER TABLE `consultation_categories` DISABLE KEYS */;
INSERT INTO `consultation_categories` VALUES (1,'Cardiologie','cardio','favorite',1,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(2,'Endocrinologie','endo','water_drop',2,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(3,'Pneumologie','pneumo','air',3,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(4,'Gastro-entérologie','gastro','restaurant',4,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(5,'Neurologie','neuro','psychology',5,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(6,'Urologie','uro','water',6,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(7,'Gynécologie','gyneco','female',7,'2026-05-17 06:06:48','2026-05-17 06:06:48');
/*!40000 ALTER TABLE `consultation_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `consultation_elements`
--

DROP TABLE IF EXISTS `consultation_elements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consultation_elements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sub_category_id` bigint unsigned NOT NULL,
  `category_id` bigint unsigned DEFAULT NULL,
  `label_positive` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label_negative` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `label_neutral` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'symptom',
  `sort_order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `consultation_elements_sub_category_id_foreign` (`sub_category_id`),
  KEY `consultation_elements_type_index` (`type`),
  KEY `consultation_elements_category_id_sub_category_id_index` (`category_id`,`sub_category_id`),
  CONSTRAINT `consultation_elements_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `consultation_categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `consultation_elements_sub_category_id_foreign` FOREIGN KEY (`sub_category_id`) REFERENCES `consultation_sub_categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consultation_elements`
--

LOCK TABLES `consultation_elements` WRITE;
/*!40000 ALTER TABLE `consultation_elements` DISABLE KEYS */;
INSERT INTO `consultation_elements` VALUES (1,5,3,'Toux','Pas de toux',NULL,'symptom',1,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(2,5,3,'Expectorations','Pas d\'expectorations',NULL,'symptom',2,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(3,5,3,'Hémoptysie','Pas d\'hémoptysie',NULL,'symptom',3,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(4,5,3,'Douleur Thoracique','Pas de douleur thoracique',NULL,'symptom',4,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(5,5,3,'Dyspnée','Pas de dyspnée',NULL,'symptom',5,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(6,6,3,'Cyanose','Pas de cyanose',NULL,'symptom',1,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(7,6,3,'Hypocratisme digital','Pas de hypocratisme digital',NULL,'symptom',2,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(8,6,3,'Déformation thoracique','Pas de déformation thoracique',NULL,'symptom',3,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(9,6,3,'Vibrations vocales diminuées','Pas de vibrations vocales diminuées',NULL,'symptom',4,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(10,6,3,'Vibrations vocales augmentées','Pas de vibrations vocales augmentées',NULL,'symptom',5,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(11,6,3,'Matité','Pas de matité',NULL,'symptom',6,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(12,6,3,'Tympanisme','Pas de tympanisme',NULL,'symptom',7,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(13,6,3,'Râles crépitants','Pas de râles crépitants',NULL,'symptom',8,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(14,6,3,'Râles sous-crépitants','Pas de râles sous-crépitants',NULL,'symptom',9,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(15,6,3,'Râles sibilants','Pas de râles sibilants',NULL,'symptom',10,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(16,6,3,'Râles ronflants','Pas de râles ronflants',NULL,'symptom',11,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(17,6,3,'Murmure vésiculaire diminué','Pas de murmure vésiculaire diminué',NULL,'symptom',12,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(18,6,3,'Murmure vésiculaire aboli','Pas de murmure vésiculaire aboli',NULL,'symptom',13,'2026-05-17 06:06:48','2026-05-17 06:06:48');
/*!40000 ALTER TABLE `consultation_elements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `consultation_findings`
--

DROP TABLE IF EXISTS `consultation_findings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consultation_findings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `consultation_id` bigint unsigned NOT NULL,
  `element_id` bigint unsigned NOT NULL,
  `value` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'positive',
  `note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `consultation_findings_consultation_id_element_id_unique` (`consultation_id`,`element_id`),
  KEY `consultation_findings_element_id_foreign` (`element_id`),
  CONSTRAINT `consultation_findings_consultation_id_foreign` FOREIGN KEY (`consultation_id`) REFERENCES `consultations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `consultation_findings_element_id_foreign` FOREIGN KEY (`element_id`) REFERENCES `consultation_elements` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consultation_findings`
--

LOCK TABLES `consultation_findings` WRITE;
/*!40000 ALTER TABLE `consultation_findings` DISABLE KEYS */;
/*!40000 ALTER TABLE `consultation_findings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `consultation_sub_categories`
--

DROP TABLE IF EXISTS `consultation_sub_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consultation_sub_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category_id` bigint unsigned DEFAULT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `consultation_sub_categories_category_id_foreign` (`category_id`),
  CONSTRAINT `consultation_sub_categories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `consultation_categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consultation_sub_categories`
--

LOCK TABLES `consultation_sub_categories` WRITE;
/*!40000 ALTER TABLE `consultation_sub_categories` DISABLE KEYS */;
INSERT INTO `consultation_sub_categories` VALUES (1,NULL,'Signes généraux',1,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(2,NULL,'Mesures',2,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(3,NULL,'Facteurs de risque',3,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(4,NULL,'Antécédents pathologiques',4,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(5,NULL,'Signes fonctionnels',5,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(6,NULL,'Signes physiques',6,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(7,NULL,'Syndromes',7,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(8,NULL,'Examens',8,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(9,NULL,'Images',9,'2026-05-17 06:06:48','2026-05-17 06:06:48'),(10,NULL,'Examens complémentaires',10,'2026-05-17 06:06:48','2026-05-17 06:06:48');
/*!40000 ALTER TABLE `consultation_sub_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `consultation_symptoms`
--

DROP TABLE IF EXISTS `consultation_symptoms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consultation_symptoms` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `consultation_id` bigint unsigned NOT NULL,
  `symptom_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `severity` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `consultation_symptoms_consultation_id_foreign` (`consultation_id`),
  KEY `consultation_symptoms_establishment_id_index` (`establishment_id`),
  CONSTRAINT `consultation_symptoms_consultation_id_foreign` FOREIGN KEY (`consultation_id`) REFERENCES `consultations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `consultation_symptoms_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consultation_symptoms`
--

LOCK TABLES `consultation_symptoms` WRITE;
/*!40000 ALTER TABLE `consultation_symptoms` DISABLE KEYS */;
/*!40000 ALTER TABLE `consultation_symptoms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `consultations`
--

DROP TABLE IF EXISTS `consultations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consultations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `box_id` bigint unsigned DEFAULT NULL,
  `admission_id` bigint unsigned DEFAULT NULL,
  `consultation_date` datetime NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `motif` text COLLATE utf8mb4_unicode_ci,
  `anamnese` text COLLATE utf8mb4_unicode_ci,
  `examen_clinique` text COLLATE utf8mb4_unicode_ci,
  `compte_rendu` text COLLATE utf8mb4_unicode_ci,
  `diagnostic` text COLLATE utf8mb4_unicode_ci,
  `cim10_code` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'in_progress',
  `waiting_list_id` bigint unsigned DEFAULT NULL,
  `started_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `consultations_patient_id_foreign` (`patient_id`),
  KEY `consultations_user_id_foreign` (`user_id`),
  KEY `consultations_admission_id_foreign` (`admission_id`),
  KEY `consultations_establishment_id_index` (`establishment_id`),
  KEY `consultations_waiting_list_id_foreign` (`waiting_list_id`),
  KEY `consultations_box_id_index` (`box_id`),
  CONSTRAINT `consultations_admission_id_foreign` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`),
  CONSTRAINT `consultations_box_id_foreign` FOREIGN KEY (`box_id`) REFERENCES `boxes` (`id`) ON DELETE SET NULL,
  CONSTRAINT `consultations_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `consultations_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`),
  CONSTRAINT `consultations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `consultations_waiting_list_id_foreign` FOREIGN KEY (`waiting_list_id`) REFERENCES `waiting_lists` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consultations`
--

LOCK TABLES `consultations` WRITE;
/*!40000 ALTER TABLE `consultations` DISABLE KEYS */;
INSERT INTO `consultations` VALUES (4,2,4,1,22,'2026-05-19 10:58:50',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'admitted',1,'2026-05-19 10:58:50','2026-05-19 10:59:07','2026-05-19 10:58:50','2026-05-19 10:59:07',1),(8,3,4,1,24,'2026-05-31 23:53:23',NULL,NULL,NULL,'Douleur Thoracique',NULL,NULL,NULL,'admitted',3,'2026-05-31 23:53:23','2026-06-10 12:17:18','2026-05-31 23:53:23','2026-06-10 12:17:18',1);
/*!40000 ALTER TABLE `consultations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `countries`
--

DROP TABLE IF EXISTS `countries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `countries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` int NOT NULL,
  `alpha2` varchar(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alpha3` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_ar` varchar(135) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_fr` varchar(135) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `countries_alpha2_unique` (`alpha2`),
  UNIQUE KEY `countries_alpha3_unique` (`alpha3`),
  UNIQUE KEY `countries_code_unique` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `countries`
--

LOCK TABLES `countries` WRITE;
/*!40000 ALTER TABLE `countries` DISABLE KEYS */;
/*!40000 ALTER TABLE `countries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dci`
--

DROP TABLE IF EXISTS `dci`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dci` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('local','orse','strategique') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'local',
  `denomination` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `classification` enum('nationale','orse','strategique') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'nationale',
  `classe_therapeutique` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seuil_min` int unsigned NOT NULL DEFAULT '0',
  `seuil_securite` int unsigned NOT NULL DEFAULT '0',
  `point_commande` int unsigned NOT NULL DEFAULT '0',
  `prix_defaut` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `dci_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=7041 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dci`
--

LOCK TABLES `dci` WRITE;
/*!40000 ALTER TABLE `dci` DISABLE KEYS */;
INSERT INTO `dci` VALUES (1,'DCI000001','local','PROMETHAZINE','nationale','ANTIHISTAMINIQUES',0,0,29865,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(2,'DCI000002','local','HALOTHANE','nationale','ANESTHESIQUES GENERAUX & GAZ',0,0,1001,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(3,'DCI000003','local','KETAMINE','nationale','ANESTHESIQUES GENERAUX & GAZ',0,0,7740,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(4,'DCI000004','local','KETAMINE','nationale','ANESTHESIQUES GENERAUX & GAZ',0,0,1800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(5,'DCI000005','local','PROPOFOL','nationale','ANESTHESIQUES GENERAUX & GAZ',0,0,39900,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(6,'DCI000006','local','THIOPENTHAL SODIQUE','orse','ANESTHESIQUES GENERAUX & GAZ',0,0,15180,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(7,'DCI000007','local','THIOPENTHAL SODIQUE','orse','ANESTHESIQUES GENERAUX & GAZ',0,0,17640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(8,'DCI000008','local','BUPIVACAINE','orse','ANESTHESIQUES LOCAUX ET REGIONAUX',0,0,6480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(9,'DCI000009','local','LIDOCAINE','orse','ANESTHESIQUES LOCAUX ET REGIONAUX',0,0,24648,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(10,'DCI000010','local','LIDOCAINE','orse','ANESTHESIQUES LOCAUX ET REGIONAUX',0,0,23364,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(11,'DCI000011','local','LIDOCAINE','orse','ANESTHESIQUES LOCAUX ET REGIONAUX',0,0,3252,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(12,'DCI000012','local','LIDOCAINE/ADRENALINE','nationale','ANESTHESIQUES LOCAUX ET REGIONAUX',0,0,3480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(13,'DCI000013','local','LIDOCAINE/ADRENALINE','nationale','ANESTHESIQUES LOCAUX ET REGIONAUX',0,0,2880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(14,'DCI000014','local','LIDOCAINE/GLUCOSE','orse','ANESTHESIQUES LOCAUX ET REGIONAUX',0,0,1200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(15,'DCI000015','local','LIDOCAINE/NAPHAZOLINE','orse','ANESTHESIQUES LOCAUX ET REGIONAUX',0,0,1332,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(16,'DCI000016','local','LIDOCAINE VISQUEUSE','orse','ANESTHESIQUES LOCAUX ET REGIONAUX',0,0,3036,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(17,'DCI000017','local','PANCURONIUM','nationale','CURARISANTS',0,0,19500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(18,'DCI000018','local','VECURONIUM BROMURE','nationale','CURARISANTS',0,0,22800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(19,'DCI000019','local','ACIDE ACETYLSALICYLIQUE','nationale','SALICYLES',0,0,44000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(20,'DCI000020','local','ACETYLSALICYLATE DE LYSINE','nationale','SALICYLES',0,0,22110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(21,'DCI000021','local','PROPARACETAMOL','nationale','PARACETAMOL ET DERIVES',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(22,'DCI000022','local','BUPRENORPHINE','nationale','AUTRES ANALGESIQUES',0,0,11110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(23,'DCI000023','local','TETRACOSACTIDE','nationale','ANTI-INFLAMMATOIRES STEROIDIENS',0,0,6655,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(24,'DCI000024','local','TETRACOSACTIDE','nationale','ANTI-INFLAMMATOIRES STEROIDIENS',0,0,1540,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(25,'DCI000025','local','TETRACOSACTIDE','nationale','ANTI-INFLAMMATOIRES STEROIDIENS',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(26,'DCI000026','local','DICLOFENAC','orse','ANTI-INFLAMMATOIRES NON STEROIDIENS',0,0,32494,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(27,'DCI000027','local','KETOPROFENE','orse','ANTI-INFLAMMATOIRES NON STEROIDIENS',0,0,4532,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(28,'DCI000028','local','CHYMOTRYPSINE','nationale','ENZYMES A VISEE ANTI-INFLAMMAT.& ANTI-OEDEMATEUSE',0,0,1650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(29,'DCI000029','local','ACTINOMYCINE D','nationale','CYTOSTATIQUES',0,0,1520,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(30,'DCI000030','local','ASPARAGINASE','nationale','CYTOSTATIQUES',0,0,2730,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(31,'DCI000031','local','BLEOMYCINE','nationale','CYTOSTATIQUES',0,0,3120,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(32,'DCI000032','local','BUSULFAN','nationale','CYTOSTATIQUES',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(33,'DCI000033','local','CHLORMETHINE','nationale','CYTOSTATIQUES',0,0,416,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(34,'DCI000034','local','CIS PLATINUM','nationale','CYTOSTATIQUES',0,0,15340,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(35,'DCI000035','local','CYCLOPHOSPHAMIDE','nationale','CYTOSTATIQUES',0,0,2600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(36,'DCI000036','local','CYCLOPHOSPHAMIDE','nationale','CYTOSTATIQUES',0,0,15990,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(37,'DCI000037','local','CYCLOPHOSPHAMIDE','nationale','CYTOSTATIQUES',0,0,43450,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(38,'DCI000038','local','CYTARABINE','nationale','CYTOSTATIQUES',0,0,9100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(39,'DCI000039','local','DACARBAZINE','nationale','CYTOSTATIQUES',0,0,7800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(40,'DCI000040','local','DAUNORUBICINE','nationale','CYTOSTATIQUES',0,0,3250,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(41,'DCI000041','local','DOXORUBICINE','nationale','CYTOSTATIQUES',0,0,10920,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(42,'DCI000042','local','DOXORUBICINE','nationale','CYTOSTATIQUES',0,0,16302,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(43,'DCI000043','local','EPIRUBICINE','nationale','CYTOSTATIQUES',0,0,5200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(44,'DCI000044','local','EPIRUBICINE','nationale','CYTOSTATIQUES',0,0,7150,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(45,'DCI000045','local','ETOPOSIDE','nationale','CYTOSTATIQUES',0,0,8320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(46,'DCI000046','local','FLUORO-URACILE','nationale','CYTOSTATIQUES',0,0,32500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(47,'DCI000047','local','HYDROXYCARBAMIDE','nationale','CYTOSTATIQUES',0,0,85800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(48,'DCI000048','local','IFOSFAMIDE','nationale','CYTOSTATIQUES',0,0,2160,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(49,'DCI000049','local','MELPHALAN','nationale','CYTOSTATIQUES',0,0,13200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(50,'DCI000050','local','MERCAPTOPURINE','nationale','CYTOSTATIQUES',0,0,55000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(51,'DCI000051','local','METHOTREXATE','nationale','CYTOSTATIQUES',0,0,960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(52,'DCI000052','local','METHOTREXATE','nationale','CYTOSTATIQUES',0,0,9880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(53,'DCI000053','local','METHOTREXATE','nationale','CYTOSTATIQUES',0,0,8580,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(54,'DCI000054','local','METHOTREXATE','nationale','CYTOSTATIQUES',0,0,10660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(55,'DCI000055','local','METHOTREXATE','nationale','CYTOSTATIQUES',0,0,5980,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(56,'DCI000056','local','METHOTREXATE','nationale','CYTOSTATIQUES',0,0,390,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(57,'DCI000057','local','METHOTREXATE','nationale','CYTOSTATIQUES',0,0,57200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(58,'DCI000058','local','MITOMYCINE','nationale','CYTOSTATIQUES',0,0,1040,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(59,'DCI000059','local','MITOMYCINE','nationale','CYTOSTATIQUES',0,0,1300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(60,'DCI000060','local','PROCARBAZINE','nationale','CYTOSTATIQUES',0,0,19500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(61,'DCI000061','local','TENIPOSIDE','nationale','CYTOSTATIQUES',0,0,910,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(62,'DCI000062','local','VINBLASTINE','nationale','CYTOSTATIQUES',0,0,3900,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(63,'DCI000063','local','VINCRISTINE','nationale','CYTOSTATIQUES',0,0,7800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(64,'DCI000064','local','AZATHIOPRINE','nationale','IMMUNOSUPPRESSEURS',0,0,184800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(65,'DCI000065','local','CHLORAMBUCIL','nationale','IMMUNOSUPPRESSEURS',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(66,'DCI000066','local','CICLOSPORINE','nationale','IMMUNOSUPPRESSEURS',0,0,1040,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(67,'DCI000067','local','MESNA','orse','DIVERS',0,0,9120,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(68,'DCI000068','local','ADRENALINE','nationale','ANALEPTIQUES CIRCULATOIRES & ANTI-HYPOTENSEURS',0,0,90720,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(69,'DCI000069','local','ADRENALINE','nationale','ANALEPTIQUES CIRCULATOIRES & ANTI-HYPOTENSEURS',0,0,117840,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(70,'DCI000070','local','DOBUTAMINE','nationale','ANALEPTIQUES CIRCULATOIRES & ANTI-HYPOTENSEURS',0,0,27168,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(71,'DCI000071','local','DOPAMINE','nationale','ANALEPTIQUES CIRCULATOIRES & ANTI-HYPOTENSEURS',0,0,31320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(72,'DCI000072','local','DOPAMINE','nationale','ANALEPTIQUES CIRCULATOIRES & ANTI-HYPOTENSEURS',0,0,39840,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(73,'DCI000073','local','NIFEDIPINE','nationale','ANTAGONISTES CALCIQUES',0,0,1650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(74,'DCI000074','local','NIFEDIPINE LP','nationale','ANTAGONISTES CALCIQUES',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(75,'DCI000075','local','VERAPAMIL','nationale','ANTAGONISTES CALCIQUES',0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(76,'DCI000076','local','ISOSORBIDE DINITRATE','orse','ANTI-ANGOREUX',0,0,59400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(77,'DCI000077','local','ISOSORBIDE DINITRATE LP','orse','ANTI-ANGOREUX',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(78,'DCI000078','local','TRINITRINE','orse','ANTI-ANGOREUX',0,0,2040,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(79,'DCI000079','local','AMIODARONE','orse','ANTI-ARYTHMIQUES',0,0,23040,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(80,'DCI000080','local','AMIODARONE','orse','ANTI-ARYTHMIQUES',0,0,14740,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(81,'DCI000081','local','CAPTOPRIL','nationale','ANTI-HYPERTENSEURS',0,0,26400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(82,'DCI000082','local','CAPTOPRIL','nationale','ANTI-HYPERTENSEURS',0,0,53350,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(83,'DCI000083','local','CLONIDINE','orse','ANTI-HYPERTENSEURS',0,0,21780,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(84,'DCI000084','local','CLONIDINE','orse','ANTI-HYPERTENSEURS',0,0,4620,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(85,'DCI000085','local','DIHYDRALAZINE','orse','ANTI-HYPERTENSEURS',0,0,9240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(86,'DCI000086','local','DIHYDRALAZINE','orse','ANTI-HYPERTENSEURS',0,0,2860,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(87,'DCI000087','local','ACEBUTOLOL','nationale','BETA-BLOQUANTS',0,0,23760,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(88,'DCI000088','local','ACEBUTOLOL','nationale','BETA-BLOQUANTS',0,0,8580,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(89,'DCI000089','local','PROPRANOLOL','nationale','BETA-BLOQUANTS',0,0,11550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(90,'DCI000090','local','DESLANOSIDE','nationale','CARDIOTONIQUES & CARDIO-ACCELERATEURS',0,0,10208,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(91,'DCI000091','local','DIGOXINE','nationale','CARDIOTONIQUES & CARDIO-ACCELERATEURS',0,0,14190,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(92,'DCI000092','local','DIGOXINE','nationale','CARDIOTONIQUES & CARDIO-ACCELERATEURS',0,0,407,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(93,'DCI000093','local','DIGOXINE','nationale','CARDIOTONIQUES & CARDIO-ACCELERATEURS',0,0,11033,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(94,'DCI000094','local','ISOPRENALINE (CHLORHYDRATE OU SULFATE)','nationale','CARDIOTONIQUES & CARDIO-ACCELERATEURS',0,0,34200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(95,'DCI000095','local','ACETAZOLAMIDE','orse','DIURETIQUES',0,0,1224,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(96,'DCI000096','local','FUROSEMIDE','orse','DIURETIQUES',0,0,152020,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(97,'DCI000097','local','FUROSEMIDE','orse','DIURETIQUES',0,0,11184,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(98,'DCI000098','local','FUROSEMIDE','orse','DIURETIQUES',0,0,58960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(99,'DCI000099','local','FUROSEMIDE','orse','DIURETIQUES',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(100,'DCI000100','local','HYDROCHLOROTHIAZIDE/AMILORIDE','nationale','DIURETIQUES',0,0,12980,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(101,'DCI000101','local','PENTOXIFYLLINE','nationale','VASODILATATEURS & ANTI-ISCHEMIQUES',0,0,1800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(102,'DCI000102','local','TULLE OU GAZE (BAUME.PEROU) GM','nationale','ADJUVANTS DE LA CICATRISATION',0,0,16533,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(103,'DCI000103','local','BETAMETHASONE','nationale','DERMOCORTICOIDES',0,0,1705,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(104,'DCI000104','local','TULLE OU GAZE AVEC CORTICOIDES','nationale','DERMOCORTICOIDES',0,0,2222,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(105,'DCI000105','local','TULLE OU GAZE AVEC CORTICOIDES','nationale','DERMOCORTICOIDES',0,0,1243,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(106,'DCI000106','local','OXYQUINOLEINE/ACIDE SALICYLIQUE/LAURYLSULFATE NA','nationale','ANTISEPTIQUES',0,0,1870,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(107,'DCI000107','local','PERMANGANATE DE POTASSIUM','nationale','ANTISEPTIQUES',0,0,1650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(108,'DCI000108','local','POLYVIDONE IODEE','nationale','ANTISEPTIQUES',0,0,4213,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(109,'DCI000109','local','POLYVIDONE IODEE','nationale','ANTISEPTIQUES',0,0,13398,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(110,'DCI000110','local','SULFADIAZINE ARGENTIQUE','nationale','ANTISEPTIQUES',0,0,4719,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(111,'DCI000111','local','BENZOATE DE BENZYLE','nationale','DIVERS',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(112,'DCI000112','local','HEXACHLOROCYCLOHEXANE','nationale','DIVERS',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(113,'DCI000113','local','BARYUM SULFATE','nationale','OPACIFIANTS BARYTES',0,0,2860,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(114,'DCI000114','local','BARYUM SULFATE','nationale','OPACIFIANTS BARYTES',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(115,'DCI000115','local','BARYUM SULFATE','nationale','OPACIFIANTS BARYTES',0,0,528,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(116,'DCI000116','local','AMIDOTRIZOATE DE SODIUM ET DE MEGLUMINE','orse','OPACIFIANTS IODES',0,0,1012,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(117,'DCI000117','local','AMIDOTRIZOATE DE SODIUM ET DE MEGLUMINE','orse','OPACIFIANTS IODES',0,0,5170,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(118,'DCI000118','local','AMIDOTRIZOATE DE SODIUM ET DE MEGLUMINE','orse','OPACIFIANTS IODES',0,0,1980,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(119,'DCI000119','local','AMIDOTRIZOATE DE SODIUM ET DE MEGLUMINE','orse','OPACIFIANTS IODES',0,0,960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(120,'DCI000120','local','IOPAMIDOL','orse','OPACIFIANTS IODES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(121,'DCI000121','local','IOPAMIDOL','orse','OPACIFIANTS IODES',0,0,990,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(122,'DCI000122','local','IOXAGLATE DE SODIUM ET DE MEGLUMINE','orse','OPACIFIANTS IODES',0,0,3600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(123,'DCI000123','local','IOXYTALAMATE DE SODIUM ET MEGLUMINE','orse','OPACIFIANTS IODES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(124,'DCI000124','local','IOXYTALAMATE DE SODIUM ET MEGLUMINE','orse','OPACIFIANTS IODES',0,0,3410,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(125,'DCI000125','local','TUBERCULINE PURIFIEE PPD LYOPHILISEE RT 23','nationale','DIVERS',0,0,836,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(126,'DCI000126','local','CYPROTERONE ACETATE','nationale','ANDROGENES & ANTI-ANDROGENES',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(127,'DCI000127','local','DEXAMETHASONE','nationale','GLUCOCORTICOIDES',0,0,92400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(128,'DCI000128','local','HYDROCORTISONE HEMISUCCINATE','nationale','GLUCOCORTICOIDES',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(129,'DCI000129','local','HYDROCORTISONE HEMISUCCINATE','nationale','GLUCOCORTICOIDES',0,0,51040,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(130,'DCI000130','local','METHYLPREDNISOLONE','nationale','GLUCOCORTICOIDES',0,0,119130,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(131,'DCI000131','local','METHYLPREDNISOLONE','nationale','GLUCOCORTICOIDES',0,0,140855,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(132,'DCI000132','local','METHYLPREDNISOLONE','nationale','GLUCOCORTICOIDES',0,0,39710,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(133,'DCI000133','local','METHYLPREDNISOLONE','nationale','GLUCOCORTICOIDES',0,0,21120,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(134,'DCI000134','local','METHYLPREDNISOLONE','nationale','GLUCOCORTICOIDES',0,0,1980,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(135,'DCI000135','local','PREDNISONE BASE','nationale','GLUCOCORTICOIDES',0,0,367730,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(136,'DCI000136','local','LYPRESSINE','orse','HORMONES HYPOTHALAMIQUES & HYPOPHYSAIRES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(137,'DCI000137','local','SOMATOTROPINE','nationale','HORMONES HYPOTHALAMIQUES & HYPOPHYSAIRES',0,0,240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(138,'DCI000138','local','TRIPTORELINE','nationale','HORMONES HYPOTHALAMIQUES & HYPOPHYSAIRES',0,0,320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(139,'DCI000139','local','RANITIDINE','orse','ANTI-ULCEREUX & ANTI-H2',0,0,105540,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(140,'DCI000140','local','RANITIDINE','orse','ANTI-ULCEREUX & ANTI-H2',0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(141,'DCI000141','local','HYDROXYDE D&#039;ALUMINIUM ET DE MAGNESIUM','nationale','ANTI-ACIDES & PROTECTEURS GASTRO-INTESTINAUX',0,0,605,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(142,'DCI000142','local','PHOSPHATE D&#039;ALUMINIUM','nationale','ANTI-ACIDES & PROTECTEURS GASTRO-INTESTINAUX',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(143,'DCI000143','local','NIFUROXAZIDE','orse','ANTISEPTIQUES & ANTI-INFECTIEUX INTESTINAUX',0,0,6776,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(144,'DCI000144','local','NIFUROXAZIDE','orse','ANTISEPTIQUES & ANTI-INFECTIEUX INTESTINAUX',0,0,44,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(145,'DCI000145','local','ATROPINE PURE','nationale','ANTISPASMODIQUE ANTISECRETOIRE ANTICHOLINERGIQUE',0,0,54560,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(146,'DCI000146','local','ATROPINE PURE','nationale','ANTISPASMODIQUE ANTISECRETOIRE ANTICHOLINERGIQUE',0,0,43505,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(147,'DCI000147','local','PRIFINIUM BROMURE','nationale','ANTISPASMODIQUE ANTISECRETOIRE ANTICHOLINERGIQUE',0,0,25014,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(148,'DCI000148','local','TIEMONIUM METHYLSULFATE/NORAMIDOPYRINE','nationale','ANTISPASMODIQUE ANTISECRETOIRE ANTICHOLINERGIQUE',0,0,6160,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(149,'DCI000149','local','PHLOROGLUCINOL','nationale','ANTISPASMODIQUES MUSCULOTROPES',0,0,54054,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(150,'DCI000150','local','METOCLOPRAMIDE','orse','MEDICAMENTS DE LA MOTRICITE DIGESTIVE',0,0,72424,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(151,'DCI000151','local','LACTULOSE','nationale','LAXATIFS',0,0,44,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(152,'DCI000152','local','HUILE DE PARAFFINE','nationale','MUCILAGES & MEDICAMENTS DE LA CONSTIPATION',0,0,2574,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(153,'DCI000153','local','METHYLERGOMETRINE','nationale','UTEROTONIQUES',0,0,11440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(154,'DCI000154','local','OXYTOCINE','orse','OCYTOCIQUES',0,0,111980,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(155,'DCI000155','local','ACENOCOUMAROL','nationale','ANTICOAGULANTS ORAUX',0,0,24640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(156,'DCI000156','local','HEPARINATE DE CALCIUM (AMP.0,2ML)','nationale','ANTICOAGULANTS INJECTABLES',0,0,47520,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(157,'DCI000157','local','HEPARINATE DE CALCIUM (AMP.0,3ML)','nationale','ANTICOAGULANTS INJECTABLES',0,0,44660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(158,'DCI000158','local','HEPARINATE DE CALCIUM (AMP.2ML)','nationale','ANTICOAGULANTS INJECTABLES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(159,'DCI000159','local','HEPARINE SODIQUE','nationale','ANTICOAGULANTS INJECTABLES',0,0,33165,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(160,'DCI000160','local','NADROPARINE CALCIQUE','nationale','ANTICOAGULANTS INJECTABLES',0,0,44110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(161,'DCI000161','local','NADROPARINE CALCIQUE','nationale','ANTICOAGULANTS INJECTABLES',0,0,9350,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(162,'DCI000162','local','NADROPARINE CALCIQUE','nationale','ANTICOAGULANTS INJECTABLES',0,0,4320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(163,'DCI000163','local','ACIDE AMINOCAPROIQUE','nationale','ANTIFIBRINOLYTIQUES',0,0,12720,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(164,'DCI000164','local','PHYTOMENADIONE','nationale','VITAMINE K',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(165,'DCI000165','local','PHYTOMENADIONE','nationale','VITAMINE K',0,0,17028,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(166,'DCI000166','local','FOLINATE DE CALCIUM','nationale','ANTI-ANEMIQUES',0,0,4000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(167,'DCI000167','local','FOLINATE DE CALCIUM','nationale','ANTI-ANEMIQUES',0,0,15840,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(168,'DCI000168','local','ETAMSYLATE','nationale','HEMOSTATIQUES GENERAUX',0,0,22528,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(169,'DCI000169','local','ALBUMINE HUMAINE','nationale','FACTEURS SANGUINS',0,0,10200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(170,'DCI000170','local','FACTEUR ANTI-HEMOPHILIQUE VIII','nationale','FACTEURS SANGUINS',0,0,6312,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(171,'DCI000171','local','FACTEUR ANTI-HEMOPHILIQUE IX','nationale','FACTEURS SANGUINS',0,0,2424,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(172,'DCI000172','local','GELATINE FLUIDE MODIFIEE','nationale','FACTEURS SANGUINS',0,0,96,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(173,'DCI000173','local','GELATINE FLUIDE MODIFIEE DESODEE GLUCOSEE','nationale','FACTEURS SANGUINS',0,0,80,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(174,'DCI000174','local','IMMUNOGLOBULINE HUMAINE SPECIFIQUE ANTI-D','nationale','FACTEURS SANGUINS',0,0,600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(175,'DCI000175','local','P.P.S.B. (FACTEURS SANGUINS ASSOCIES)','nationale','FACTEURS SANGUINS',0,0,24,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(176,'DCI000176','local','AMIKACINE','nationale','AMINOSIDES',0,0,30480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(177,'DCI000177','local','AMIKACINE','nationale','AMINOSIDES',0,0,36992,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(178,'DCI000178','local','GENTAMICINE','nationale','AMINOSIDES',0,0,3770,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(179,'DCI000179','local','GENTAMICINE','nationale','AMINOSIDES',0,0,89128,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(180,'DCI000180','local','GENTAMICINE','nationale','AMINOSIDES',0,0,75400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(181,'DCI000181','local','CEFAZOLINE','nationale','CEPHALOSPORINES',0,0,208080,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(182,'DCI000182','local','CEFAZOLINE','nationale','CEPHALOSPORINES',0,0,480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(183,'DCI000183','local','CEFOTAXIME','nationale','CEPHALOSPORINES',0,0,199225,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(184,'DCI000184','local','LINCOMYCINE','nationale','LINCOSANIDES',0,0,14960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(185,'DCI000185','local','ERYTHROMYCINE','nationale','MACROLIDES & SYNERGISTINES',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(186,'DCI000186','local','ERYTHROMYCINE','nationale','MACROLIDES & SYNERGISTINES',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(187,'DCI000187','local','SPIRAMYCINE','nationale','MACROLIDES & SYNERGISTINES',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(188,'DCI000188','local','METRONIDAZOLE','nationale','NITRO-5-IMIDAZOLES',0,0,101832,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(189,'DCI000189','local','METRONIDAZOLE','nationale','NITRO-5-IMIDAZOLES',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(190,'DCI000190','local','AMOXICILLINE','nationale','PENICILLINES',0,0,44550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(191,'DCI000191','local','AMOXICILLINE','nationale','PENICILLINES',0,0,100100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(192,'DCI000192','local','AMOXICILLINE','nationale','PENICILLINES',0,0,62348,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(193,'DCI000193','local','AMOXICILLINE','nationale','PENICILLINES',0,0,924,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(194,'DCI000194','local','AMOXICILLINE/ACIDE CLAVULANIQUE','nationale','PENICILLINES',0,0,9100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(195,'DCI000195','local','AMPICILLINE','nationale','PENICILLINES',0,0,60610,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(196,'DCI000196','local','AMPICILLINE','nationale','PENICILLINES',0,0,242110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(197,'DCI000197','local','AMPICILLINE','nationale','PENICILLINES',0,0,38500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(198,'DCI000198','local','BENZYL PENICILLINE','nationale','PENICILLINES',0,0,35420,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(199,'DCI000199','local','BENZYL PENICILLINE','nationale','PENICILLINES',0,0,216040,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(200,'DCI000200','local','OXACILLINE','nationale','PENICILLINES',0,0,60500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(201,'DCI000201','local','OXACILLINE','nationale','PENICILLINES',0,0,184470,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(202,'DCI000202','local','PIPERACILLINE','nationale','PENICILLINES',0,0,4680,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(203,'DCI000203','local','PIPERACILLINE','nationale','PENICILLINES',0,0,6630,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(204,'DCI000204','local','CHLORAMPHENICOL','nationale','PHENICOLES',0,0,3960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(205,'DCI000205','local','THIAMPHENICOL','nationale','PHENICOLES',0,0,7194,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(206,'DCI000206','local','COLISTINE','nationale','POLYMYXINES',0,0,37510,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(207,'DCI000207','local','OFLOXACINE','nationale','QUINOLONES',0,0,16800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(208,'DCI000208','local','OFLOXACINE','nationale','QUINOLONES',0,0,880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(209,'DCI000209','local','COTRIMOXAZOLE','nationale','SULFAMIDES',0,0,51818,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(210,'DCI000210','local','COTRIMOXAZOLE','nationale','SULFAMIDES',0,0,59730,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(211,'DCI000211','local','FOSFOMYCINE','nationale','AUTRES ANTIBIOTIQUES & ANTIBACTERIENS',0,0,480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(212,'DCI000212','local','FOSFOMYCINE','nationale','AUTRES ANTIBIOTIQUES & ANTIBACTERIENS',0,0,480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(213,'DCI000213','local','VANCOMYCINE','nationale','AUTRES ANTIBIOTIQUES & ANTIBACTERIENS',0,0,27440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(214,'DCI000214','local','ACICLOVIR','nationale','ANTIVIRAUX',0,0,5200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(215,'DCI000215','local','AMPHOTERICINE B','nationale','ANTIFONGIQUES SYSTEMIQUES',0,0,2519,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(216,'DCI000216','local','ETHAMBUTOL','nationale','ANTITUBERCULEUX',0,0,30400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(217,'DCI000217','local','ETHIONAMIDE','nationale','ANTITUBERCULEUX',0,0,32000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(218,'DCI000218','local','ISONIAZIDE','nationale','ANTITUBERCULEUX',0,0,240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(219,'DCI000219','local','ISONIAZIDE','nationale','ANTITUBERCULEUX',0,0,16960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(220,'DCI000220','local','ISONIAZIDE','nationale','ANTITUBERCULEUX',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(221,'DCI000221','local','KANAMYCINE','nationale','ANTITUBERCULEUX',0,0,4000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(222,'DCI000222','local','PYRAZINAMIDE','nationale','ANTITUBERCULEUX',0,0,25600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(223,'DCI000223','local','RIFAMPICINE','nationale','ANTITUBERCULEUX',0,0,32480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(224,'DCI000224','local','RIFAMPICINE','nationale','ANTITUBERCULEUX',0,0,50000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(225,'DCI000225','local','RIFAMPICINE/ISONIAZIDE','nationale','ANTITUBERCULEUX',0,0,2400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(226,'DCI000226','local','STREPTOMYCINE','nationale','ANTITUBERCULEUX',0,0,26100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(227,'DCI000227','local','VACCIN ANTI-HEPATITE B','nationale','VACCINS',0,0,22000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(228,'DCI000228','local','VACCIN ANTI-RABIQUE (PREPA.CELL.VERO)','nationale','VACCINS',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(229,'DCI000229','local','VACCIN ANTI-TETANIQUE','nationale','VACCINS',0,0,770,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(230,'DCI000230','local','VACCIN BCG','nationale','VACCINS',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(231,'DCI000231','local','VACCIN DT (ADULTE ET ENFANT)','nationale','VACCINS',0,0,1342,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(232,'DCI000232','local','ANTITOXINE DIPHTERIQUE','nationale','SERUMS & GAMMA GLOBULINES',0,0,312,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(233,'DCI000233','local','SERUM ANTITETANIQUE','nationale','SERUMS & GAMMA GLOBULINES',0,0,13585,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(234,'DCI000234','local','SERUM ANTIRABIQUE HYPERIMMUN','nationale','SERUMS & GAMMA GLOBULINES',0,0,800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(235,'DCI000235','local','SERUM ANTIVENIMEUX (ANTISCORPIONIQUE ANTIVIPERIEN)','nationale','SERUMS & GAMMA GLOBULINES',0,0,80,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(236,'DCI000236','local','GLIBENCLAMIDE','nationale','ANTIDIABETIQUES ORAUX',0,0,13200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(237,'DCI000237','local','GLIBENCLAMIDE','nationale','ANTIDIABETIQUES ORAUX',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(238,'DCI000238','local','GLICLAZIDE','nationale','ANTIDIABETIQUES ORAUX',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(239,'DCI000239','local','GLIPIZIDE','nationale','ANTIDIABETIQUES ORAUX',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(240,'DCI000240','local','METFORMINE CHLORHYDRATE','nationale','ANTIDIABETIQUES ORAUX',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(241,'DCI000241','local','METFORMINE CHLORHYDRATE','nationale','ANTIDIABETIQUES ORAUX',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(242,'DCI000242','local','INSULINE CRISTALLINE MONOCOMPOSEE PORC','nationale','INSULINES',0,0,132,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(243,'DCI000243','local','INSULINE PORCINE HAUTEMENT PURIFIEE','nationale','INSULINES',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(244,'DCI000244','local','INSULINE CRISTALLINE MONOCOMPOSEE BOEUF ET PORC','nationale','INSULINES',0,0,66,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(245,'DCI000245','local','INSULINE ISOPHANE HAUTEMENT PURIFIEE','nationale','INSULINES',0,0,154,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(246,'DCI000246','local','INS.HT.PUR.BOEUF &amp; PORC(PROTA 0,3MG/ZNCL 0,08MG/ML','nationale','INSULINES',0,0,66,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(247,'DCI000247','local','I.MONOC.PUR.PORC(30%)/I.CRIST.BOEUF(70%)/ZN(0,08MG','nationale','INSULINES',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(248,'DCI000248','local','INSULINE CRIST.MONOCOMP.BOEUF/ZNCL(0,08MG/ML','nationale','INSULINES',0,0,132,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(249,'DCI000249','local','INSULINE RAPIDE POUR STYLOS','nationale','INSULINES',0,0,50,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(250,'DCI000250','local','INSULINE SEMI-LENTE MONOPHASIQUE POUR STYLOS','nationale','INSULINES',0,0,60,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(251,'DCI000251','local','INS. SEMI-LENTE BIPHASIQUE POUR STYLOS','nationale','INSULINES',0,0,40,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(252,'DCI000252','local','INSULINES HUMAINES','nationale','INSULINES',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(253,'DCI000253','local','GLUCAGON','nationale','HYPERGLYCEMIANTS',0,0,2046,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(254,'DCI000254','local','POLYSTIRENE SULFONATE DE SODIUM','orse','ANTI-HYPERKALIEMIANTS',0,0,781,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(255,'DCI000255','local','CALCIUM BROMOGALACTOGLUCONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,12300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(256,'DCI000256','local','CALCIUM CHLORURE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,84840,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(257,'DCI000257','local','CALCIUM GLUCONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,6960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(258,'DCI000258','local','CALCIUM GLUCONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,35400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(259,'DCI000259','local','CALCIUM GLUBIONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,9020,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(260,'DCI000260','local','CALCIUM GLUBIONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,9460,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(261,'DCI000261','local','EAU DISTILLEE STERILE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,37730,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(262,'DCI000262','local','EAU DISTILLEE STERILE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,9460,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(263,'DCI000263','local','EAU DISTILLEE STERILE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(264,'DCI000264','local','EAU DISTILLEE STERILE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(265,'DCI000265','local','GLUCOSE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,3600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(266,'DCI000266','local','GLUCOSE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,1200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(267,'DCI000267','local','GLUCOSE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(268,'DCI000268','local','GLUCOSE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(269,'DCI000269','local','GLUCOSE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(270,'DCI000270','local','MAGNESIUM SULFATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,72960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(271,'DCI000271','local','POTASSIUM CHLORURE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,95280,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(272,'DCI000272','local','POTASSIUM CHLORURE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,79200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(273,'DCI000273','local','POTASSIUM GLUCONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,20520,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(274,'DCI000274','local','POTASSIUM GLUCONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,4257,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(275,'DCI000275','local','SOLUTE DE REHYDRATATION','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,1200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(276,'DCI000276','local','SELS DE REHYDRATATION CITRATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,11110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(277,'DCI000277','local','SODIUM BICARBONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,720,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(278,'DCI000278','local','SODIUM BICARBONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(279,'DCI000279','local','SODIUM BICARBONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,30840,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(280,'DCI000280','local','SODIUM BICARBONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,120,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(281,'DCI000281','local','SODIUM BICARBONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,36960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(282,'DCI000282','local','SODIUM BICARBONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,32400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(283,'DCI000283','local','SODIUM BICARBONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,120,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(284,'DCI000284','local','SODIUM CHLORURE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,1440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(285,'DCI000285','local','SODIUM CHLORURE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,1680,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(286,'DCI000286','local','SODIUM CHLORURE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(287,'DCI000287','local','SODIUM CHLORURE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,74040,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(288,'DCI000288','local','SODIUM CHLORURE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,82920,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(289,'DCI000289','local','SODIUM LACTATE (SOL.MOLAIRE)','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,1200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(290,'DCI000290','local','ACIDE ASCORBIQUE','nationale','VITAMINES',0,0,30910,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(291,'DCI000291','local','ACIDE ASCORBIQUE','nationale','VITAMINES',0,0,400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(292,'DCI000292','local','ALFACALCIDOL','nationale','VITAMINES',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(293,'DCI000293','local','ALFACALCIDOL','nationale','VITAMINES',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(294,'DCI000294','local','ALFACALCIDOL','nationale','VITAMINES',0,0,96,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(295,'DCI000295','local','CALCIFEDIOL','orse','VITAMINES',0,0,40,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(296,'DCI000296','local','COLECALCIFEROL','orse','VITAMINES',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(297,'DCI000297','local','ERGOCALCIFEROL/VITAMINE C/CALCIUM','nationale','VITAMINES',0,0,36,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(298,'DCI000298','local','ERGOCALCIFEROL/VITAMINE C/CALCIUM','nationale','VITAMINES',0,0,90,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(299,'DCI000299','local','PYRIDOXINE','nationale','VITAMINES',0,0,12210,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(300,'DCI000300','local','PYRIDOXINE','nationale','VITAMINES',0,0,1540,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(301,'DCI000301','local','THIAMINE','nationale','VITAMINES',0,0,12650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(302,'DCI000302','local','THIAMINE','nationale','VITAMINES',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(303,'DCI000303','local','SOL. HYPERPROTIDIQUE/HYPERCALORIQUE/HYPOSODEE','nationale','NUTRITION ENTERALE',0,0,7200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(304,'DCI000304','local','SOL. HYPERPROTIDIQUE/HYPERCALORIQUE/NORMOSODEE','nationale','NUTRITION ENTERALE',0,0,7640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(305,'DCI000305','local','ACIDES AMINES','nationale','ALIMENTATION PARENTERALE',0,0,480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(306,'DCI000306','local','ACIDES AMINES','nationale','ALIMENTATION PARENTERALE',0,0,480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(307,'DCI000307','local','ACIDES AMINES','nationale','ALIMENTATION PARENTERALE',0,0,480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(308,'DCI000308','local','ACIDES AMINES/GLUCOSE','nationale','ALIMENTATION PARENTERALE',0,0,1200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(309,'DCI000309','local','HUILE DE SOJA/LECITHINES D&#039;OEUF(EMULSION LIPIDIQUE','nationale','ALIMENTATION PARENTERALE',0,0,720,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(310,'DCI000310','local','HUILE DE SOJA/LECITHINES D&#039;OEUF(EMULSION LIPIDIQUE','nationale','ALIMENTATION PARENTERALE',0,0,240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(311,'DCI000311','local','LAIT SANS LACTOSE','nationale','LAITS & FARINES',0,0,77,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(312,'DCI000312','local','LAIT SANS PROTEINES DE LAIT DE VACHE','nationale','LAITS & FARINES',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(313,'DCI000313','local','ACIDE VALPROIQUE','orse','ANTI-EPILEPTIQUES & ANTI-CONVULSIVANTS',0,0,4510,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(314,'DCI000314','local','ACIDE VALPROIQUE','orse','ANTI-EPILEPTIQUES & ANTI-CONVULSIVANTS',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(315,'DCI000315','local','ACIDE VALPROIQUE','orse','ANTI-EPILEPTIQUES & ANTI-CONVULSIVANTS',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(316,'DCI000316','local','CARBAMAZEPINE','orse','ANTI-EPILEPTIQUES & ANTI-CONVULSIVANTS',0,0,7590,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(317,'DCI000317','local','CARBAMAZEPINE','orse','ANTI-EPILEPTIQUES & ANTI-CONVULSIVANTS',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(318,'DCI000318','strategique','CLONAZEPAM','strategique','ANTI-EPILEPTIQUES & ANTI-CONVULSIVANTS',0,0,1690,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(319,'DCI000319','strategique','CLONAZEPAM','strategique','ANTI-EPILEPTIQUES & ANTI-CONVULSIVANTS',0,0,1760,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(320,'DCI000320','strategique','PHENOBARBITAL','strategique','ANTI-EPILEPTIQUES & ANTI-CONVULSIVANTS',0,0,47280,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(321,'DCI000321','strategique','PHENOBARBITAL','strategique','ANTI-EPILEPTIQUES & ANTI-CONVULSIVANTS',0,0,21230,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(322,'DCI000322','strategique','PHENOBARBITAL','strategique','ANTI-EPILEPTIQUES & ANTI-CONVULSIVANTS',0,0,28930,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(323,'DCI000323','local','NEOSTIGMINE','nationale','ANTIMYASTHENIQUES',0,0,19855,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(324,'DCI000324','local','NEOSTIGMINE','nationale','ANTIMYASTHENIQUES',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(325,'DCI000325','local','PYRIDOSTIGMINE','nationale','ANTIMYASTHENIQUES',0,0,57500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(326,'DCI000326','local','LEVODOPA/BENSERAZIDE','nationale','ANTIPARKINSONIENS',0,0,2640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(327,'DCI000327','local','LEVODOPA/BENSERAZIDE','nationale','ANTIPARKINSONIENS',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(328,'DCI000328','local','LEVODOPA/CARBIDOPA','nationale','ANTIPARKINSONIENS',0,0,500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(329,'DCI000329','local','TRIHEXYPHENIDYLE LP','orse','ANTIPARKINSONIENS',0,0,3960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(330,'DCI000330','strategique','AMITRYPTILINE','strategique','ANTIDEPRESSEURS',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(331,'DCI000331','strategique','AMITRYPTILINE','strategique','ANTIDEPRESSEURS',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(332,'DCI000332','strategique','CLOMIPRAMINE','strategique','ANTIDEPRESSEURS',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(333,'DCI000333','strategique','CLOMIPRAMINE','strategique','ANTIDEPRESSEURS',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(334,'DCI000334','strategique','CLOMIPRAMINE','strategique','ANTIDEPRESSEURS',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(335,'DCI000335','strategique','MAPROTILINE','strategique','ANTIDEPRESSEURS',0,0,3080,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(336,'DCI000336','strategique','MIANSERINE','strategique','ANTIDEPRESSEURS',0,0,1650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(337,'DCI000337','strategique','CHLORDIAZEPOXIDE','strategique','ANXIOLYTIQUES',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(338,'DCI000338','strategique','CHLORDIAZEPOXIDE','strategique','ANXIOLYTIQUES',0,0,8800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(339,'DCI000339','strategique','CLORAZEPATE DIPOTASSIQUE','strategique','ANXIOLYTIQUES',0,0,160,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(340,'DCI000340','strategique','CLORAZEPATE DIPOTASSIQUE','strategique','ANXIOLYTIQUES',0,0,4950,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(341,'DCI000341','strategique','CLORAZEPATE DIPOTASSIQUE','strategique','ANXIOLYTIQUES',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(342,'DCI000342','strategique','DIAZEPAM','strategique','ANXIOLYTIQUES',0,0,57145,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(343,'DCI000343','strategique','DIAZEPAM','strategique','ANXIOLYTIQUES',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(344,'DCI000344','strategique','DIAZEPAM','strategique','ANXIOLYTIQUES',0,0,12320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(345,'DCI000345','strategique','DIAZEPAM','strategique','ANXIOLYTIQUES',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(346,'DCI000346','strategique','DROPERIDOL','strategique','ANXIOLYTIQUES',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(347,'DCI000347','strategique','FLUPHENAZINE OENANTHATE','strategique','ANXIOLYTIQUES',0,0,1650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(348,'DCI000348','strategique','FLUPHENAZINE OENANTHATE','strategique','ANXIOLYTIQUES',0,0,1650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(349,'DCI000349','strategique','FLUPHENAZINE DECANOATE RETARD','strategique','ANXIOLYTIQUES',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(350,'DCI000350','strategique','HALOPERIDOL','strategique','ANXIOLYTIQUES',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(351,'DCI000351','strategique','HALOPERIDOL','strategique','ANXIOLYTIQUES',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(352,'DCI000352','strategique','HYDROXYZINE','strategique','ANXIOLYTIQUES',0,0,360,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(353,'DCI000353','strategique','HYDROXYZINE','strategique','ANXIOLYTIQUES',0,0,9240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(354,'DCI000354','strategique','MEPROBAMATE','strategique','ANXIOLYTIQUES',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(355,'DCI000355','strategique','MEPROBAMATE','strategique','ANXIOLYTIQUES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(356,'DCI000356','strategique','CHLORPROMAZINE','strategique','NEUROLEPTIQUES',0,0,13805,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(357,'DCI000357','strategique','CHLORPROMAZINE','strategique','NEUROLEPTIQUES',0,0,1430,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(358,'DCI000358','strategique','CHLORPROMAZINE','strategique','NEUROLEPTIQUES',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(359,'DCI000359','strategique','LEVOMEPROMAZINE','strategique','NEUROLEPTIQUES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(360,'DCI000360','strategique','LEVOMEPROMAZINE','strategique','NEUROLEPTIQUES',0,0,275,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(361,'DCI000361','strategique','LEVOMEPROMAZINE','strategique','NEUROLEPTIQUES',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(362,'DCI000362','strategique','PIPOTIAZINE','strategique','NEUROLEPTIQUES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(363,'DCI000363','strategique','PIPOTIAZINE RETARD','strategique','NEUROLEPTIQUES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(364,'DCI000364','strategique','SULPIRIDE','strategique','NEUROLEPTIQUES',0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(365,'DCI000365','strategique','THIORIDAZINE','strategique','NEUROLEPTIQUES',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(366,'DCI000366','local','PILOCARPINE','nationale','ANTI-GLAUCOMATEUX',0,0,880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(367,'DCI000367','local','PILOCARPINE','nationale','ANTI-GLAUCOMATEUX',0,0,1210,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(368,'DCI000368','local','TIMOLOL','nationale','ANTI-GLAUCOMATEUX',0,0,880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(369,'DCI000369','local','CHLORAMPHENICOL','nationale','ANTI-INFECTIEUX LOCAUX',0,0,5522,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(370,'DCI000370','local','CHLORAMPHENICOL','nationale','ANTI-INFECTIEUX LOCAUX',0,0,2618,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(371,'DCI000371','local','CHLORTETRACYCLINE','orse','ANTI-INFECTIEUX LOCAUX',0,0,5080,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(372,'DCI000372','local','COLISTINE/HYDROCORTISONE','nationale','ANTI-INFECTIEUX LOCAUX',0,0,1540,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(373,'DCI000373','local','GENTAMICINE','nationale','ANTI-INFECTIEUX LOCAUX',0,0,4004,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(374,'DCI000374','local','GENTAMICINE','nationale','ANTI-INFECTIEUX LOCAUX',0,0,3960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(375,'DCI000375','local','NEOMYCINE','orse','ANTI-INFECTIEUX LOCAUX',0,0,1727,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(376,'DCI000376','local','NEOMYCINE/DEXAMETHASONE','nationale','ANTI-INFECTIEUX LOCAUX',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(377,'DCI000377','local','NEOMYCINE/DEXAMETHASONE','nationale','ANTI-INFECTIEUX LOCAUX',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(378,'DCI000378','local','NEOMYCINE/TRIAMCINOLONE','nationale','ANTI-INFECTIEUX LOCAUX',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(379,'DCI000379','local','RIFAMYCINE','nationale','ANTI-INFECTIEUX LOCAUX',0,0,2046,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(380,'DCI000380','local','RIFAMYCINE','nationale','ANTI-INFECTIEUX LOCAUX',0,0,2024,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(381,'DCI000381','local','ARGENT PROTEINATE OU NITRATE','nationale','ANTISEPTIQUES LOCAUX',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(382,'DCI000382','local','DEXAMETHASONE/NEOMYCINE/POLYMYXINE B','nationale','CORTICOIDES LOCAUX',0,0,3000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(383,'DCI000383','local','PREDNISOLONE','nationale','CORTICOIDES LOCAUX',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(384,'DCI000384','local','TRIAMCINOLONE','nationale','CORTICOIDES LOCAUX',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(385,'DCI000385','local','ATROPINE','nationale','MYDRIATIQUES',0,0,858,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(386,'DCI000386','local','ATROPINE','nationale','MYDRIATIQUES',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(387,'DCI000387','local','CYCLOPENTOLATE','nationale','MYDRIATIQUES',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(388,'DCI000388','local','PHENYLEPHRINE','nationale','MYDRIATIQUES',0,0,880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(389,'DCI000389','local','PHENYLEPHRINE','nationale','MYDRIATIQUES',0,0,1430,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(390,'DCI000390','local','TROPICAMIDE','nationale','MYDRIATIQUES',0,0,2431,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(391,'DCI000391','local','INDOMETACINE','nationale','PRODUITS POUR LE CRISTALLIN',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(392,'DCI000392','local','FLUORESCEINE','nationale','DIVERS',0,0,3700,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(393,'DCI000393','local','HYDROXYETHYLCELLULOSE','nationale','DIVERS',0,0,880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(394,'DCI000394','local','NANDROLONE','orse','DIVERS',0,0,682,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(395,'DCI000395','local','RETINOL','nationale','DIVERS',0,0,341,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(396,'DCI000396','local','RETINOL','nationale','DIVERS',0,0,11,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(397,'DCI000397','local','MEBENDAZOLE','orse','ANTI-HELMINTIQUES',0,0,1800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(398,'DCI000398','local','CHLOROQUINE','nationale','ANTI-PALUDEENS',0,0,38500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(399,'DCI000399','local','CHLOROQUINE','nationale','ANTI-PALUDEENS',0,0,400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(400,'DCI000400','local','ANTIMONIATE DE MEGLUMINE','nationale','AUTRES ANTIPARASITAIRES',0,0,10010,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(401,'DCI000401','local','BECLOMETASONE','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,33,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(402,'DCI000402','local','BECLOMETASONE','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(403,'DCI000403','local','SALBUTAMOL','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,54604,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(404,'DCI000404','local','SALBUTAMOL','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,1650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(405,'DCI000405','local','SALBUTAMOL','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(406,'DCI000406','local','SALBUTAMOL','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,3454,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(407,'DCI000407','local','TERBUTALINE','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,25696,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(408,'DCI000408','local','TERBUTALINE','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(409,'DCI000409','local','TERBUTALINE','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,44,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(410,'DCI000410','local','THEOPHYLLINE LA','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,2640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(411,'DCI000411','local','THEOPHYLLINE LA','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,1980,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(412,'DCI000412','local','THEOPHYLLINE','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,6160,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(413,'DCI000413','local','THEOPHYLLINE','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,1000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(414,'DCI000414','local','BROMHEXINE','orse','FLUIDIFIANTS BRONCHIQUES & MUCOREGULATEURS',0,0,21360,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(415,'DCI000415','local','CHYMOTRYPSINE','nationale','ANALGES. ANTIRHUMATISMAUX EXTERNES BAUMES REVULSIF',0,0,45,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(416,'DCI000416','local','ALLOPURINOL','nationale','ANTIGOUTTEUX',0,0,2530,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(417,'DCI000417','local','ALLOPURINOL','nationale','ANTIGOUTTEUX',0,0,7216,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(418,'DCI000418','local','COLCHICINE','nationale','ANTIGOUTTEUX',0,0,3740,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(419,'DCI000419','local','CALCITONINE DE SAUMON','orse','ANTIPAGETIQUES',0,0,400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(420,'DCI000420','local','CALCITONINE DE SAUMON','orse','ANTIPAGETIQUES',0,0,400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(421,'DCI000421','local','AUROTHIOPROPANOLSULFONATE DE SODIUM','nationale','ANTIRHUMATISMAUX DIVERS',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(422,'DCI000422','local','AUROTHIOPROPANOLSULFONATE DE SODIUM','nationale','ANTIRHUMATISMAUX DIVERS',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(423,'DCI000423','local','D PENICILLAMINE','nationale','ANTIRHUMATISMAUX DIVERS',0,0,18480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(424,'DCI000424','local','BACLOFENE','nationale','MYORELAXANTS',0,0,1650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(425,'DCI000425','local','NALOXONE','nationale','ANTAGONISTES DES MORPHINIQUES',0,0,4560,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(426,'DCI000426','local','PROTAMINE SULFATE','nationale','ANTIDOTE DE L\'HEPARINE',0,0,2808,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(427,'DCI000427','local','DEFEROXAMINE','nationale','CHELATEURS',0,0,20720,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(428,'DCI000428','local','BLEU DE METHYLENE','nationale','CHELATEURS',0,0,1600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(429,'DCI000429','local','ACIDE NALIDIXIQUE','nationale','ANTI-INFECTIEUX URINAIRES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(430,'DCI000430','local','ACIDE NALIDIXIQUE','nationale','ANTI-INFECTIEUX URINAIRES',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(431,'DCI000431','local','NITROXOLINE','nationale','ANTI-INFECTIEUX URINAIRES',0,0,33,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(432,'DCI000432','local','NITROXOLINE','nationale','ANTI-INFECTIEUX URINAIRES',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(433,'DCI000433','local','MANNITOL','nationale','DIURETIQUES',0,0,480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(434,'DCI000434','local','MANNITOL','nationale','DIURETIQUES',0,0,480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(435,'DCI000435','local','DIALYSE EN POCHE ISOTONIQUE','nationale','EPURATION EXTRA-RENALE',0,0,600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(436,'DCI000436','local','DIALYSE EN POCHE HYPERTONIQUE','nationale','EPURATION EXTRA-RENALE',0,0,360,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(437,'DCI000437','local','CONCENTRE D&#039;HEMODIALYSE','nationale','EPURATION EXTRA-RENALE',0,0,120,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(438,'DCI000438','local','BANDELETTES REACTIVES POUR DOSAGE DU GLUCOSE (SANG','nationale','PRODUITS-SOLUTIONS-BANDELETTES REACTIVES',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(439,'DCI000439','local','BANDELETTES REACTIVES POUR ANALYSE D&#039;URINE','nationale','PRODUITS-SOLUTIONS-BANDELETTES REACTIVES',0,0,33,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(440,'DCI000440','local','FORMALDEHYDE','nationale','ASEPSIE & DESINFECTION',0,0,24,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(441,'DCI000441','local','ETHER','nationale','ASEPSIE & DESINFECTION',0,0,11,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(442,'DCI000442','local','DAKIN','nationale','ASEPSIE & DESINFECTION',0,0,33,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(443,'DCI000443','local','EAU OXYGENEE','nationale','ASEPSIE & DESINFECTION',0,0,11,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(444,'DCI000444','local','EOSINE ALCOOLIQUE','nationale','ASEPSIE & DESINFECTION',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(445,'DCI000445','local','EOSINE AQUEUSE','nationale','ASEPSIE & DESINFECTION',0,0,11,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(446,'DCI000446','local','ALCOOL IODE','nationale','ASEPSIE & DESINFECTION',0,0,11,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(447,'DCI000447','local','MERCUROCHROME','nationale','ASEPSIE & DESINFECTION',0,0,11,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(448,'DCI000448','local','ACIDES AMINES/LIPIDES/GLUCIDES','nationale','ALIMENTATION PARENTERALE',0,0,1210,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(449,'DCI000449','local','ALFACALCIDOL','nationale','VITAMINES',0,0,400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(450,'DCI000450','local','AMINOPHYLLINE','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,450,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(451,'DCI000451','strategique','AMITRYPTILINE','strategique','ANTIDEPRESSEURS',0,0,1760,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(452,'DCI000452','local','AMPHOTERICINE B','nationale','ANTIFONGIQUES SYSTEMIQUES',0,0,2800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(453,'DCI000453','local','AUROTHIOPROPANOLSULFONATE DE SODIUM','nationale','ANTIRHUMATISMAUX DIVERS',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(454,'DCI000454','local','AZATHIOPRINE','nationale','IMMUNOSUPPRESSEURS',0,0,80,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(455,'DCI000455','local','BETAHISTINE','nationale','ANTIVERTIGINEUX',0,0,3000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(456,'DCI000456','local','BETAMETHASONE','nationale','MEDICAMENTS DE LA RECTOCOLITE HEMORRAGIQUE',0,0,1650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(457,'DCI000457','local','CALCIUM GLUCONATE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,390,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(458,'DCI000458','local','CALCIUM GLUCONOLACTATE/CARBONATE DE CALCIUM','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(459,'DCI000459','local','CARBAMAZEPINE LP','orse','ANTI-EPILEPTIQUES & ANTI-CONVULSIVANTS',0,0,11,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(460,'DCI000460','local','CETRIMIDE','nationale','ANTISEPTIQUES',0,0,24,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(461,'DCI000461','local','CHYMOTRYPSINE','nationale','MYDRIATIQUES',0,0,280,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(462,'DCI000462','local','CICLOSPORINE','nationale','IMMUNOSUPPRESSEURS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(463,'DCI000463','local','CICLOSPORINE','nationale','IMMUNOSUPPRESSEURS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(464,'DCI000464','strategique','CLORAZEPATE DIPOTASSIQUE','strategique','ANXIOLYTIQUES',0,0,400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(465,'DCI000465','local','COLECALCIFEROL','orse','VITAMINES',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(466,'DCI000466','local','DEHYDROEMETINE','orse','ANTI-AMIBIENS',0,0,432,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(467,'DCI000467','local','HYDROXYCHLOROQUINE','nationale','ANTIRHUMATISMAUX DIVERS',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(468,'DCI000468','strategique','HYDROXYZINE','strategique','ANXIOLYTIQUES',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(469,'DCI000469','local','BACITRACINE','nationale','ANTI-INFECTIEUX LOCAUX',0,0,9,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(470,'DCI000470','local','GLUCOSE','nationale','ELEMENTS MINERAUX & EQUILIBRE HYDRO-ELECTROLYTIQUE',0,0,720,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(471,'DCI000471','local','ONDANSETRON','nationale','MEDICAMENTS DE LA MOTRICITE DIGESTIVE',0,0,160,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(472,'DCI000472','local','BAUME DU PEROU (ESSENCE)','nationale','PRODUITS LOCAUX',0,0,20,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(473,'DCI000473','local','CHYMOTRYPSINE/VITAMINE E/RUTOSIDE/ACIDE ASCORBIQUE','nationale','MEDICAMENTS PAR VOIE ORALE',0,0,240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(474,'DCI000474','strategique','IMIPRAMINE','strategique','ANTIDEPRESSEURS',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(475,'DCI000475','local','TULLE GRAS AVEC ANTIBIOTIQUE','nationale','ANTI-BACTERIENS LOCAUX',0,0,1166,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(476,'DCI000476','local','POCHE PR PRELEV. DE SANG','nationale','AUTRES',0,0,2340,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(477,'DCI000477','local','POCHE PR PRELEV. DE SANG','nationale','AUTRES',0,0,936,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(478,'DCI000478','local','POCHE PR PRELEV. DE SANG','nationale','AUTRES',0,0,624,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(479,'DCI000479','local','TULLE OU GAZE (BAUME.PEROU) PM','nationale','ADJUVANTS DE LA CICATRISATION',0,0,10868,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(480,'DCI000480','local','AMUCHINA','nationale','ASEPSIE & DESINFECTION',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(481,'DCI000481','local','DIALYSE EN POCHE HYPERTONIQUE','nationale','EPURATION EXTRA-RENALE',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(482,'DCI000482','local','IOPAMIRO','nationale','OPACIFIANTS IODES',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(483,'DCI000483','local','IOPAMIRO','nationale','OPACIFIANTS IODES',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(484,'DCI000484','local','CIMENT SILICATE','nationale','AUTRES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(485,'DCI000485','local','NEOMYCINE','orse','ANTI-INFECTIEUX LOCAUX',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(486,'DCI000486','local','NICARDIPINE','nationale','ANTI-HYPERTENSEURS',0,0,30560,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(487,'DCI000487','local','INSULINE MIXTARD','nationale','INSULINES',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(488,'DCI000488','local','CARTEOLOL','nationale','ANTI-GLAUCOMATEUX',0,0,240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(489,'DCI000489','local','TIMOLOL','nationale','ANTI-GLAUCOMATEUX',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(490,'DCI000490','local','SAVON DOUX','nationale','PRODUITS CHIMIQUES',0,0,300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(491,'DCI000491','local','SULFADIAZINE ARGENTIQUE','nationale','ANTISEPTIQUES',0,0,688,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(492,'DCI000492','local','VACCIN MENINGO','nationale','VACCINS',0,0,400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(493,'DCI000493','local','INSULINE LENTE','nationale','INSULINES',0,0,80,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(494,'DCI000494','local','ACIDE TRICHLORACETIQUE','nationale','ANTI-INFLAMMATOIRES A USAGE BUCCAL',0,0,480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(495,'DCI000495','local','PULPITES + SOL.SEDATIVE','nationale','ANTI-INFLAMMATOIRES A USAGE BUCCAL',0,0,216,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(496,'DCI000496','local','EUGENOL PURE','nationale','ANTI-INFLAMMATOIRES A USAGE BUCCAL',0,0,320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(497,'DCI000497','local','OXYDE DE ZINC LEGER','nationale','ANTI-INFLAMMATOIRES A USAGE BUCCAL',0,0,168,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(498,'DCI000498','local','OXYDE DE ZINC LOURD','nationale','ANTI-INFLAMMATOIRES A USAGE BUCCAL',0,0,168,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(499,'DCI000499','local','ANESTHESIE SANS VASO','nationale','ANTI-INFLAMMATOIRES A USAGE BUCCAL',0,0,20080,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(500,'DCI000500','local','ANESTHESIE AVEC VASO','nationale','ANTI-INFLAMMATOIRES A USAGE BUCCAL',0,0,38400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(501,'DCI000501','local','VACCINS ANTI-POLIO','nationale','VACCINS',0,0,800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(502,'DCI000502','local','ENOXAPARINE','nationale','ANTICOAGULANTS ORAUX',0,0,59760,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(503,'DCI000503','local','ENOXAPARINE','nationale','ANTICOAGULANTS ORAUX',0,0,78560,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(504,'DCI000504','local','CYCLOPHOSPHAMIDE','nationale','CYTOSTATIQUES',0,0,7440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(505,'DCI000505','local','STREPTOKINASE','nationale','VASODILATATEURS & ANTI-ISCHEMIQUES',0,0,528,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(506,'DCI000506','local','SOLUTION ISOTONIQUE-HYPOTONIQUE','nationale','LAITS & FARINES',0,0,6400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(507,'DCI000507','local','DOCETAXEL','nationale','CYTOSTATIQUES',0,0,1600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(508,'DCI000508','local','DOCETAXEL','nationale','CYTOSTATIQUES',0,0,4000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(509,'DCI000509','local','LENOGRASTIM','nationale','CYTOSTATIQUES',0,0,1200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(510,'DCI000510','local','GEMCITABINE','nationale','CYTOSTATIQUES',0,0,320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(511,'DCI000511','local','ALIBUMINE HUMAINE 20 % FL 50 ML','nationale','FACTEURS SANGUINS',0,0,7728,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(512,'DCI000512','local','IOXYTALAMATE DE S&amp;M.20ML I=300','nationale','OPACIFIANTS IODES',0,0,9600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(513,'DCI000513','local','VINDESINE SULFATE','nationale','CYTOSTATIQUES',0,0,400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(514,'DCI000514','local','GANCICLOVIR','nationale','ANTIFONGIQUES SYSTEMIQUES',0,0,280,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(515,'DCI000515','local','FLUORO-URACILE','nationale','CYTOSTATIQUES',0,0,3680,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(516,'DCI000516','strategique','FLUNITRAZEPAM','strategique','HYPNOTIQUES',0,0,6640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(517,'DCI000517','local','CIMENT COMPOSITE AUTO-MICRO','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,160,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(518,'DCI000518','local','PATE DETARTRANTE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(519,'DCI000519','local','PATE OBTURATION','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,8,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(520,'DCI000520','local','SOLUTION SEDATIVE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,80,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(521,'DCI000521','local','CEFTRIAXONE','nationale','CEPHALOSPORINES',0,0,20320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(522,'DCI000522','local','PHYTOMENADIONE','nationale','VITAMINE K',0,0,160,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(523,'DCI000523','local','PHYTOMENADIONE','nationale','VITAMINE K',0,0,22560,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(524,'DCI000524','local','CLONAZEPAM','nationale','ANTI-EPILEPTIQUES & ANTI-CONVULSIVANTS',0,0,5024,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(525,'DCI000525','local','LENOGRASTIM','nationale','CYTOSTATIQUES',0,0,800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(526,'DCI000526','local','DEXAMETHASONE','nationale','GLUCOCORTICOIDES',0,0,78430,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(527,'DCI000527','local','OPTIRAY I=300MG','orse','DIAGNOSTIC',0,0,3850,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(528,'DCI000528','local','TINZAPARINE','nationale','ANTICOAGULANTS INJECTABLES',0,0,5120,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(529,'DCI000529','local','TINZAPARINE','nationale','ANTICOAGULANTS INJECTABLES',0,0,6320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(530,'DCI000530','local','TINZAPARINE','nationale','ANTICOAGULANTS INJECTABLES',0,0,19360,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(531,'DCI000531','local','TIEMONIUM METHYLSULFATE','orse','ANTISPASMODIQUE ANTISECRETOIRE ANTICHOLINERGIQUE',0,0,44110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(532,'DCI000532','local','ONDANSETRON','nationale','GASTRO-ENTEROLOGIE',0,0,8080,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(533,'DCI000533','local','ONDANSETRON','nationale','MEDICAMENTS DE LA MOTRICITE DIGESTIVE',0,0,12480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(534,'DCI000534','local','STREPTOKINASE','nationale','VASODILATATEURS & ANTI-ISCHEMIQUES',0,0,200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(535,'DCI000535','local','SURFALYSE','nationale','PRODUITS CHIMIQUES',0,0,960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(536,'DCI000536','local','CYCLOSERINE','nationale','ANTITUBERCULEUX',0,0,24000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(537,'DCI000537','local','IOXYTALAMATE DE SODIUM ET DE MEGLUMINE I=300MG','nationale','OPACIFIANTS IODES',0,0,4000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(538,'DCI000538','local','ATRACURIUM BESYLATE','nationale','CURARISANTS',0,0,5040,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(539,'DCI000539','local','EPHEDRINE CHTE 3%','nationale','ANALEPTIQUES CIRCULATOIRES & ANTI-HYPOTENSEURS',0,0,15120,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(540,'DCI000540','local','TINZAPARINE','nationale','ANTICOAGULANTS INJECTABLES',0,0,28640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(541,'DCI000541','local','TINZAPARINE','nationale','ANTICOAGULANTS INJECTABLES',0,0,29680,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(542,'DCI000542','local','IOBITRIDOL','nationale','OPACIFIANTS IODES',0,0,11600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(543,'DCI000543','local','MIVACURIUM CHLORURE','nationale','CURARISANTS',0,0,2320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(544,'DCI000544','local','TULLE GRAS AVEC ATB.','nationale','ANTI-BACTERIENS LOCAUX',0,0,2849,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(545,'DCI000545','strategique','MIDAZOLAM','strategique','HYPNOTIQUES',0,0,32280,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(546,'DCI000546','local','SALBUTAMOL','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,10582,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(547,'DCI000547','local','IRINOTECAM TRIHYDRATE CHLO.','nationale','DIVERS',0,0,800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(548,'DCI000548','local','ONDANSETRON','nationale','MEDICAMENTS DE LA MOTRICITE DIGESTIVE',0,0,320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(549,'DCI000549','local','ONDANSETRON','nationale','MEDICAMENTS DE LA MOTRICITE DIGESTIVE',0,0,800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(550,'DCI000550','local','POCHE DE DIALYSE PRET. ISO. 1,5','nationale','ALIMENTATION PARENTERALE',0,0,4000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(551,'DCI000551','local','POCHE DE DIALYSE PRET. HYPER. 4,25','nationale','ALIMENTATION PARENTERALE',0,0,4000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(552,'DCI000552','local','ACIDE AMINE (VAMIN)','nationale','ALIMENTATION PARENTERALE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(553,'DCI000553','local','CONCENTRE POUR HEMODIALYSE','nationale','ALIMENTATION PARENTERALE',0,0,1600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(554,'DCI000554','local','MANITOL','nationale','ALIMENTATION PARENTERALE',0,0,80,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(555,'DCI000555','local','MANITOL','nationale','ALIMENTATION PARENTERALE',0,0,160,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(556,'DCI000556','local','POCHE DE SANG SIMPLE','nationale','ALIMENTATION PARENTERALE',0,0,8000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(557,'DCI000557','local','POCHE DE SANG DOUBLE','nationale','ALIMENTATION PARENTERALE',0,0,8000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(558,'DCI000558','local','POCHE DE SANG TRIPLE','nationale','ALIMENTATION PARENTERALE',0,0,8000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(559,'DCI000559','local','POCHE DE DIALYSE PRET. 42,5','nationale','ALIMENTATION PARENTERALE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(560,'DCI000560','local','GEMCITABINE','nationale','CYTOSTATIQUES',0,0,480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(561,'DCI000561','local','SODIUMBICARBONATE SOL.INJ 1,4','nationale',NULL,0,0,14128,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(562,'DCI000562','local','SODIUM BICARBONATE SOL.INJ 1,4 %','nationale',NULL,0,0,22184,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(563,'DCI000563','local','SODIUM CHLORURE SOL.INJ 0,9%','nationale',NULL,0,0,350240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(564,'DCI000564','local','SODIUM CHLORURE SOL.INJ 0,9%','nationale',NULL,0,0,726208,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(565,'DCI000565','local','CONCENTRE POUR HEMODIALYSE','nationale',NULL,0,0,4800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(566,'DCI000566','local','HUILE DE SOJA/LECITHINES D&#039;OEUF SOL.INJ 20%','nationale',NULL,0,0,7976,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(567,'DCI000567','local','MANITOL 10%','nationale',NULL,0,0,12672,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(568,'DCI000568','local','MANITOL 20%','nationale',NULL,0,0,11440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(569,'DCI000569','local','ACIDES AMINES SOL.INJ. N=12,5G/L','nationale',NULL,0,0,17792,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(570,'DCI000570','local','GELATINE FLUIDE MODIFEE','nationale',NULL,0,0,27416,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(571,'DCI000571','local','POCHE DE SANG SIMPLE  450ML','nationale',NULL,0,0,8000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(572,'DCI000572','local','POCHE DE SANG DOUBLE  450ML','nationale',NULL,0,0,17600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(573,'DCI000573','local','POCHE DE POCHE TRIPLE 450ML','nationale',NULL,0,0,35200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(574,'DCI000574','local','GLUCOSE SOL.INJ 5%','nationale',NULL,0,0,611680,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(575,'DCI000575','local','GLUCOSE SOL.INJ 10%','nationale',NULL,0,0,39160,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(576,'DCI000576','local','GLUCOSE SOL.INJ. 15%','nationale',NULL,0,0,26464,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(577,'DCI000577','local','GLUCOSE SOL.INJ. 30%','nationale',NULL,0,0,26800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(578,'DCI000578','local','SOLUTE DE REHYDRATATION','nationale',NULL,0,0,36192,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(579,'DCI000579','local','POCHE DE DIALYSE PERET.ISO. 1,5','nationale',NULL,0,0,24400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(580,'DCI000580','local','POCHE DE DIALYSE PERET.HYPER. 4,25','nationale',NULL,0,0,24000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(581,'DCI000581','local','ACIDE AMINE (VAMINE) 12%','nationale',NULL,0,0,10816,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(582,'DCI000582','local','SODIUM LACTATE (SOL.MOLAIRE) 11,2%','nationale',NULL,0,0,22216,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(583,'DCI000583','local','ACIDE AMINE/GLUCOSE','nationale',NULL,0,0,10048,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(584,'DCI000584','local','GELATINE FLUIDE MODIFIEE DESODEE GLUCOSEE','nationale',NULL,0,0,6512,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(585,'DCI000585','local','ACIDE AMINES/LIPIDES/GLUCIDES N=8,77','nationale',NULL,0,0,9344,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(586,'DCI000586','local','IMIPENEME/CILASTATINE (TIENAM)','nationale','INFECTIOLOGIE',0,0,26440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(587,'DCI000587','local','AMIDOTRIZOATE DE SODIUM/MEGLUMINE','nationale','OPACIFIANTS IODES',0,0,1280,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(588,'DCI000588','local','IOPROMIDE I=300MG','nationale','DIVERS',0,0,6808,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(589,'DCI000589','local','INSULINES ACTRAPIDES','nationale','INSULINES',0,0,6264,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(590,'DCI000590','local','INSULINE NPH','nationale','INSULINES',0,0,3752,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(591,'DCI000591','local','CARBOPLATINE 450','nationale','DIVERS',0,0,600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(592,'DCI000592','local','INSULINE MIXTARE','nationale','INSULINES',0,0,64,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(593,'DCI000593','local','ENOXAPARINE','nationale','ANTICOAGULANTS INJECTABLES',0,0,48560,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(594,'DCI000594','local','OXYBUPROCAINE','nationale','ANESTHESIQUES LOCAUX',0,0,880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(595,'DCI000595','local','EUGENOL','nationale','STOMATOLOGIE',0,0,160,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(596,'DCI000596','local','PHARMAETHYL','nationale','STOMATOLOGIE',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(597,'DCI000597','local','OSYDE DE ZINC','nationale','STOMATOLOGIE',0,0,320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(598,'DCI000598','local','CIMENT PIERRE','nationale','STOMATOLOGIE',0,0,240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(599,'DCI000599','local','DETERSIF','nationale','STOMATOLOGIE',0,0,320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(600,'DCI000600','local','DAVIER','nationale','STOMATOLOGIE',0,0,320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(601,'DCI000601','local','ELEVATEUR','nationale','STOMATOLOGIE',0,0,320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(602,'DCI000602','local','FRAISE TURBINE','nationale','STOMATOLOGIE',0,0,320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(603,'DCI000603','local','CEFTAZIDIME','nationale','CEPHALOSPORINES',0,0,20400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(604,'DCI000604','local','CEFTIZOXIME SODIQUE IV','nationale','CEPHALOSPORINES',0,0,9360,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(605,'DCI000605','local','HUILE DE SOJA/LECITHINES 10%','nationale',NULL,0,0,6080,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(606,'DCI000606','local','FILGRASTIM','nationale','DIVERS',0,0,4000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(607,'DCI000607','local','DIALYSE PERITONEALE INTERMEDAIRE 2L','nationale',NULL,0,0,16000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(608,'DCI000608','local','STERILET 375ST','nationale','AUTRES',0,0,1600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(609,'DCI000609','local','ROCURONIUM BROMURE','nationale','CURARISANTS',0,0,7728,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(610,'DCI000610','local','INTERFERON ALPHA 2A OU ALPHA 2B','nationale','ANTIVIRAUX',0,0,3200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(611,'DCI000611','local','PROPRANOLOL','nationale','BETA-BLOQUANTS',0,0,6259,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(612,'DCI000612','local','CEFTIZOXIME SODIQUE','nationale','CEPHALOSPORINES',0,0,76890,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(613,'DCI000613','local','FILGRASTIM','nationale','DIVERS',0,0,4070,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(614,'DCI000614','local','CEFTRIAXONE','nationale','CEPHALOSPORINES',0,0,800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(615,'DCI000615','local','TULLE GRAS AVEC MADECASSOL','nationale','ADJUVANTS DE LA CICATRISATION',0,0,1650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(616,'DCI000616','local','RECHARGE PAPIER','nationale','PRODUITS CHIMIQUES',0,0,2439,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(617,'DCI000617','local','ANIOS SPECIAL DJP','nationale','PRODUITS CHIMIQUES',0,0,2790,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(618,'DCI000618','local','AMIKACINE','nationale','AMINOSIDES',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(619,'DCI000619','local','HYDROXYD DE CALCIUM+','nationale','STOMATOLOGIE',0,0,320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(620,'DCI000620','local','RIFAMPICINE/ISONIAZIDE/PYRAZNAMIDE/ETHAMBUTOL','nationale','ANTITUBERCULEUX',0,0,74140,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(621,'DCI000621','local','RIFAMPICINE/ISONIAZIDE','nationale','ANTITUBERCULEUX',0,0,80630,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(622,'DCI000622','local','TROLAMINE','nationale','ANTIFONGIQUES LOCAUX',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(623,'DCI000623','local','RIFAMPICINE/ISONIAZIDE/PYRAZINAMIDE','nationale','ANTITUBERCULEUX',0,0,163108,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(624,'DCI000624','local','ENOXAPARINE','nationale','ANTICOAGULANTS ORAUX',0,0,64900,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(625,'DCI000625','local','OFLOXACINE','nationale','QUINOLONES',0,0,161600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(626,'DCI000626','local','SULFATE D&#039;INDINAVIR','nationale','ANTIVIRAUX',0,0,118800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(627,'DCI000627','local','DIDANOSINE','nationale','ANTIVIRAUX',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(628,'DCI000628','local','EFAVIRENZ','nationale','ANTIVIRAUX',0,0,980100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(629,'DCI000629','local','STAVUDINE','nationale','ANTIVIRAUX',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(630,'DCI000630','local','STAVUDINE','nationale','ANTIVIRAUX',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(631,'DCI000631','local','DIDANOSINE','nationale','ANTIVIRAUX',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(632,'DCI000632','local','ZIDOVUDINE','nationale','ANTIVIRAUX',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(633,'DCI000633','local','ZIDOVUDINE','nationale','ANTIVIRAUX',0,0,139260,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(634,'DCI000634','local','INTERFERAN','nationale','ANTIVIRAUX',0,0,800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(635,'DCI000635','local','RIBAVIRINE USP24','nationale','ANTIVIRAUX',0,0,196800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(636,'DCI000636','local','VACCIN ANTI.HEPATITE B','nationale','VACCINS',0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(637,'DCI000637','local','FLUCONAZOLE','nationale','ANTIFONGIQUES SYSTEMIQUES',0,0,4720,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(638,'DCI000638','local','NORADRENALINE','nationale','ANALEPTIQUES CIRCULATOIRES & ANTI-HYPOTENSEURS',0,0,38640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(639,'DCI000639','local','DISTRIBUTEUR DE SAVON','nationale','PRODUITS CHIMIQUES',0,0,1072,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(640,'DCI000640','local','DISTRIBUTEUR D&#039;ESSUIE MAINS','nationale','PRODUITS CHIMIQUES',0,0,752,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(641,'DCI000641','local','ERYTHROPOETINE','nationale','ANTI-ANEMIQUES',0,0,5360,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(642,'DCI000642','local','MEFLOQUINE','nationale','ANTI-PALUDEENS',0,0,2400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(643,'DCI000643','local','ENXAPARINE','nationale','ANTICOAGULANTS INJECTABLES',0,0,800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(644,'DCI000644','local','HEPARINE A BAS POIDS MOLECULAIRE','nationale','ANTICOAGULANTS INJECTABLES',0,0,10400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(645,'DCI000645','local','STREPTOKINASE','nationale','VASODILATATEURS & ANTI-ISCHEMIQUES',0,0,280,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(646,'DCI000646','local','OXALIPLATINE','nationale','CYTOSTATIQUES',0,0,400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(647,'DCI000647','local','OXALIPLATINE','nationale','CYTOSTATIQUES',0,0,320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(648,'DCI000648','local','LITERS D&#039;ACIDE','nationale',NULL,0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(649,'DCI000649','local','CARTOUCHE BICAT','nationale',NULL,0,0,22000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(650,'DCI000650','local','PACLITAXEL','nationale','DIVERS',0,0,160,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(651,'DCI000651','local','AMSACRINE','nationale','CYTOSTATIQUES',0,0,1040,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(652,'DCI000652','local','ACIDE FUSIDIQUE','nationale','ANTI-INFECTIEUX LOCAUX',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(653,'DCI000653','local','NORFLOXACINE','nationale','ANTI-INFECTIEUX LOCAUX',0,0,4000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(654,'DCI000654','local','CITICOLINE','nationale','ANTIDIABETIQUES ORAUX',0,0,6400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(655,'DCI000655','local','TRINITRINE','nationale','CARDIOLOGIE  ET ANGEIOLOGIE',0,0,25190,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(656,'DCI000656','local','SODIUM CHLORURE','nationale',NULL,0,0,51200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(657,'DCI000657','local','RIFAMPICINE ISONIAZIDE PYRAZINAMIDE ENF','nationale','ANTITUBERCULEUX',0,0,9600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(658,'DCI000658','local','RIFAMPICINE ISONIAZIDE ENF','nationale','ANTITUBERCULEUX',0,0,4800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(659,'DCI000659','local','PROPOFOL','nationale','ANESTHESIQUES GENERAUX & GAZ',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(660,'DCI000660','local','VINORELBINE','nationale','CYTOSTATIQUES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(661,'DCI000661','local','AMOXICILLINE/ACIDE CLAVULANIQUE','nationale','PENICILLINES',0,0,55110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(662,'DCI000662','local','OMEPRAZOLE','nationale','ANTI-ULCEREUX & ANTI-H2',0,0,30580,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(663,'DCI000663','local','CEFUROXIMA','nationale','CEPHALOSPORINES',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(664,'DCI000664','local','PARACETAMOL','nationale','PARACETAMOL ET DERIVES',0,0,84678,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(665,'DCI000665','local','CHLORURE DE SODIUM SOL.INJ.9%','nationale',NULL,0,0,44000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(666,'DCI000666','local','OCTREOTIDE','nationale','HORMONES HYPOTHALAMIQUES & HYPOPHYSAIRES',0,0,3630,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(667,'DCI000667','local','LEFLUNOMIDE','nationale','IMMUNOSUPPRESSEURS',0,0,900,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(668,'DCI000668','local','VACCINE ANTI-RABIQUE IM','nationale','VACCINS',0,0,4070,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(669,'DCI000669','local','LEFLUNOMIDE','nationale','IMMUNOSUPPRESSEURS',0,0,33000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(670,'DCI000670','local','PARACETAMOL','nationale','PARACETAMOL ET DERIVES',0,0,67870,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(671,'DCI000671','local','INTERFERON BETA-1A','nationale','ANTIVIRAUX',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(672,'DCI000672','local','NEOMYCINE/POLYMYXINE B','nationale','ANTI-INFECTIEUX LOCAUX',0,0,1000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(673,'DCI000673','local','OCTREOTIDE','nationale','HORMONES HYPOTHALAMIQUES & HYPOPHYSAIRES',0,0,3520,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(674,'DCI000674','local','LAMIVUDINE','nationale','ANTIVIRAUX',0,0,4000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(675,'DCI000675','local','LAMIVUDINE','nationale','ANTIVIRAUX',0,0,104640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(676,'DCI000676','local','FLUDARABINE','nationale','CYTOSTATIQUES',0,0,800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(677,'DCI000677','local','IMMUNOGLOBULIN (HUMAN)','nationale','FACTEURS SANGUINS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(678,'DCI000678','local','SPIRAMYCINE','nationale','MACROLIDES & SYNERGISTINES',0,0,9600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(679,'DCI000679','local','PRISTINAMYCINE A 500MG','nationale','MACROLIDES & SYNERGISTINES',0,0,3200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(680,'DCI000680','local','AMSACRINE 75.00 MG','nationale','CYTOSTATIQUES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(681,'DCI000681','local','ALGINATE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,2420,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(682,'DCI000682','local','COMPRIME DENTIFRICE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,275,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(683,'DCI000683','local','PAMIDRONATE DE SODUIM','nationale','DIVERS',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(684,'DCI000684','local','PEGINTERFERONE-ALFA','nationale','ANTIVIRAUX',0,0,4620,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(685,'DCI000685','local','ACIDE EN SOLUTION P/DIALYSE','nationale',NULL,0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(686,'DCI000686','local','BICARBONATE EN SOLUTION','nationale',NULL,0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(687,'DCI000687','strategique','ETOMIDATE','strategique','HYPNOTIQUES',0,0,7920,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(688,'DCI000688','local','COMPOSITE PHOTOS ARABESK','nationale','STOMATOLOGIE',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(689,'DCI000689','local','PAPIER RADAR (ARTICULE)','nationale','STOMATOLOGIE',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(690,'DCI000690','local','AMALGAME MONODOSE','nationale','STOMATOLOGIE',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(691,'DCI000691','local','AMALGAME DOUBLES DOSE','nationale','STOMATOLOGIE',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(692,'DCI000692','local','ROCKLE&#039;S','nationale','STOMATOLOGIE',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(693,'DCI000693','local','CIMENT DE SCELLEMENT','nationale','STOMATOLOGIE',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(694,'DCI000694','local','STRIPS LISSE','nationale','STOMATOLOGIE',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(695,'DCI000695','local','SELICATE P+L','nationale','STOMATOLOGIE',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(696,'DCI000696','local','STRIPS ABRASIFS','nationale','STOMATOLOGIE',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(697,'DCI000697','local','SULFATIAZINE ARG/NITRATE DE CERIUM','nationale','ANTISEPTIQUES',0,0,240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(698,'DCI000698','local','HUMAN NORMAL IMMUNOGLOBULIN','nationale','FACTEURS SANGUINS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(699,'DCI000699','local','RITUXIMAB','nationale','DIVERS',0,0,770,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(700,'DCI000700','local','RITUXIMAB','nationale','DIVERS',0,0,990,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(701,'DCI000701','local','EFALIZUMAB','nationale','IMMUNOSUPPRESSEURS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(702,'DCI000702','local','CYTARABINE','nationale','CYTOSTATIQUES',0,0,4950,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(703,'DCI000703','local','CYTARABINE','nationale','CYTOSTATIQUES',0,0,4950,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(704,'DCI000704','local','IMATINIB','nationale','CYTOSTATIQUES',0,0,236588,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(705,'DCI000705','local','ACICLOVIR','nationale','ANTIVIRAUX',0,0,6380,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(706,'DCI000706','local','FUSIDATE DE SODIUM','nationale','MACROLIDES & SYNERGISTINES',0,0,2750,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(707,'DCI000707','local','FLUORO-URACILE','nationale','CYTOSTATIQUES',0,0,7260,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(708,'DCI000708','local','CIS-PLATINIUM','nationale','CYTOSTATIQUES',0,0,4070,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(709,'DCI000709','local','CARVEDILOL','nationale','ANTI-HYPERTENSEURS',0,0,16500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(710,'DCI000710','local','PIPERACILLINE','nationale','PENICILLINES',0,0,2090,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(711,'DCI000711','local','CLOPIDOGREL','nationale','ANTICOAGULANTS ORAUX',0,0,35552,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(712,'DCI000712','local','DESINFECTANT A FROID -INSTER.&amp; ENDOSCOP.','nationale','PRODUITS CHIMIQUES',0,0,6380,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(713,'DCI000713','local','DETERGENT LIQUID.','nationale','PRODUITS CHIMIQUES',0,0,4565,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(714,'DCI000714','local','DESINFECTANT DES SURF./VOIE AERIENNE','nationale','PRODUITS CHIMIQUES',0,0,3190,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(715,'DCI000715','local','CIPROFLOXACINE','nationale','QUINOLONES',0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(716,'DCI000716','local','POCHE A SANG QUADDRUPLE','nationale',NULL,0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(717,'DCI000717','local','DETERGENT DES SOLS','nationale','PRODUITS CHIMIQUES',0,0,4185,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(718,'DCI000718','local','SAVON DOUX','nationale','PRODUITS CHIMIQUES',0,0,6840,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(719,'DCI000719','local','IMMUNGLOBULINE HUMAINE/NORMALE','nationale','FACTEURS SANGUINS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(720,'DCI000720','local','MITOMYCINE','nationale','CYTOSTATIQUES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(721,'DCI000721','local','PHENYL-FREE*','nationale','NUTRITION ENTERALE',0,0,528,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(722,'DCI000722','local','BROMURE D&#039;IPRATROPIUM','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,23870,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(723,'DCI000723','local','BROMURE D&#039;IPRATROPIUM','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,16060,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(724,'DCI000724','local','LIDOCAINE . PRILOCAINE CREME','nationale','ANESTHESIQUES LOCAUX ET REGIONAUX',0,0,240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(725,'DCI000725','local','TERBUTALINE','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,16240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(726,'DCI000726','local','BOUCHONS BETADINE','nationale',NULL,0,0,55000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(727,'DCI000727','local','LAVOGYL','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(728,'DCI000728','local','ANESTHESIE DE GEL','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,1210,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(729,'DCI000729','local','BAGUES DE CUIVRE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(730,'DCI000730','local','BAGUES MOLAIRE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(731,'DCI000731','local','BAGUES MOLAIRES','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(732,'DCI000732','local','BROCHES N°15','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(733,'DCI000733','local','BROCHSE N°20','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(734,'DCI000734','local','BROCHES N°25','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(735,'DCI000735','local','BROCHES N°55','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(736,'DCI000736','local','CIMENT VERRE IONOM','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,770,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(737,'DCI000737','local','CIRE ROSE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(738,'DCI000738','local','COMPOSITE ORTHODENTIQUE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,770,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(739,'DCI000739','local','CONE DE GUTTA','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,770,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(740,'DCI000740','local','CONE DE GUTTA','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(741,'DCI000741','local','DETARTROL','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,132,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(742,'DCI000742','local','FIL METALIQUE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(743,'DCI000743','local','FILMS RETRO-ALVEOLAIRE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,495,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(744,'DCI000744','local','HYDROXYDE DE CALCUIM','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(745,'DCI000745','local','MATRICE LARGE EN ROULEAU','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,242,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(746,'DCI000746','local','MEPACYL','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(747,'DCI000747','local','MOLES-ODUS EN CELLULOID','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(748,'DCI000748','local','OXYDE DE ZINC','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(749,'DCI000749','local','RESINE A FAROID','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(750,'DCI000750','local','VERINS BLEUS','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(751,'DCI000751','local','CHLORPROMAZINE AMP','nationale','NEUROLEPTIQUES',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(752,'DCI000752','local','CIPROFLOXACINE','nationale','QUINOLONES',0,0,37290,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(753,'DCI000753','local','VISUDYNE','nationale','AUTRES MEDICAMENTS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(754,'DCI000754','local','PROPOFOL','nationale','ANESTHESIQUES GENERAUX & GAZ',0,0,14300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(755,'DCI000755','local','PROPOFOL','nationale','ANESTHESIQUES GENERAUX & GAZ',0,0,2420,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(756,'DCI000756','local','APEXITE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(757,'DCI000757','local','BRACKETS','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(758,'DCI000758','local','CIMENT PIERRE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(759,'DCI000759','local','COMPRIMES DENTIFRICE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(760,'DCI000760','local','CRYO-ANESTHESIE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(761,'DCI000761','local','DESOCHUSOL','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(762,'DCI000762','local','FIL 0,14','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(763,'DCI000763','local','FIL 0,16','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(764,'DCI000764','local','FILMS OCCLUSAUX','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(765,'DCI000765','local','KALSOGENE CALCIMOL','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,275,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(766,'DCI000766','local','HYDROXYDE DE CALCIUM','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(767,'DCI000767','local','COE PACK','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(768,'DCI000768','local','FILMS RETO-AHEOLAIRE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,275,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(769,'DCI000769','local','FILMS RETO-AHEOLAIRE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(770,'DCI000770','local','COMPOSITE ARISTON','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(771,'DCI000771','local','ROCKEL&#039;S','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(772,'DCI000772','local','MEULETTE POUR FINITION COMPOSITE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,770,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(773,'DCI000773','local','PATE A EMPRINTE SECONDAIR','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(774,'DCI000774','local','SCREW POST EN SACHET','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(775,'DCI000775','local','SILICATE CIMENT','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,275,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(776,'DCI000776','local','TENONS DENTAIRE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(777,'DCI000777','local','RACESTYPINE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(778,'DCI000778','local','BROCHE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(779,'DCI000779','local','BROCHE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(780,'DCI000780','local','ARC METALIQUE DE CONTENTION','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(781,'DCI000781','local','PLAQUES BASE HAUT','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(782,'DCI000782','local','PLAQUES BASE BASE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(783,'DCI000783','local','COURONE PEDODENTIQUE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(784,'DCI000784','local','COMPOSITE TETRIC-CERAM','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,242,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(785,'DCI000785','local','CIRE VERTE','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(786,'DCI000786','local','POLYVIDONE IODEE A 10 %','nationale','ANTISEPTIQUES',0,0,9408,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(787,'DCI000787','local','TULLE GRAS CURITY','nationale','ADJUVANTS DE LA CICATRISATION',0,0,4950,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(788,'DCI000788','local','TULLE GRAS CURITY','nationale','ADJUVANTS DE LA CICATRISATION',0,0,4444,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(789,'DCI000789','local','CARBOPLATINE','nationale','CYTOSTATIQUES',0,0,825,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(790,'DCI000790','local','DESINFECTANT SURFACES HAUTES','nationale','PRODUITS CHIMIQUES',0,0,4895,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(791,'DCI000791','local','ERYTHROPOIETINE BETA','nationale','ANTI-ANEMIQUES',0,0,7964,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(792,'DCI000792','local','SODIUM CHLORURE','nationale',NULL,0,0,27368,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(793,'DCI000793','local','ERYTHROPOETINE ALPHA','nationale','ANTI-ANEMIQUES',0,0,7810,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(794,'DCI000794','local','PACLITAXEL','nationale','DIVERS',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(795,'DCI000795','local','ACIDE ZOLEDRONIQUE','nationale','DIVERS',0,0,272,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(796,'DCI000796','local','POLYVIDONE IODEE A 125ML','nationale','ANTISEPTIQUES',0,0,1080,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(797,'DCI000797','local','ACIDE TRANEXAMIQUE','nationale','ANTIFIBRINOLYTIQUES',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(798,'DCI000798','local','IMIGLUCERASE','nationale','ANTI-ANEMIQUES',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(799,'DCI000799','local','TRASTUZUMAB','nationale','DIVERS',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(800,'DCI000800','local','SERINGUE','nationale','AUTRES',0,0,55000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(801,'DCI000801','local','SERINGUE','nationale','AUTRES',0,0,83600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(802,'DCI000802','local','LAMIVUDINE ET ZIDOVUDINE','nationale','ANTIVIRAUX',0,0,330000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(803,'DCI000803','local','DIDANOSINE','nationale','ANTIVIRAUX',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(804,'DCI000804','local','DIDANOSINE','nationale','ANTIVIRAUX',0,0,77000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(805,'DCI000805','local','CAPECITABINE','nationale','CYTOSTATIQUES',0,0,22000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(806,'DCI000806','local','ALTEPLASE','nationale','THROMBOLYTIQUES',0,0,1507,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(807,'DCI000807','local','TEMOZOLOMIDE','nationale','DIVERS',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(808,'DCI000808','local','ACETATE DE DESOXYCORTONE','nationale','MINERALOCORTICOIDES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(809,'DCI000809','local','BIBAG 650 G','nationale',NULL,0,0,22000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(810,'DCI000810','local','EFAVIRENZ','nationale','ANTIVIRAUX',0,0,357060,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(811,'DCI000811','local','TEMOZOLOMIDE','nationale','DIVERS',0,0,1650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(812,'DCI000812','local','CASPOFUNGINE','nationale','ANTIFONGIQUES SYSTEMIQUES',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(813,'DCI000813','local','CASPOFUNGINE','nationale','ANTIFONGIQUES SYSTEMIQUES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(814,'DCI000814','local','IOXITALAMATE DE SODIUM ET DE MEGLUMINE','nationale','OPACIFIANTS IODES',0,0,14190,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(815,'DCI000815','local','IOXITALAMATE DE SODIUM ET DE MEGLUMINE','nationale','OPACIFIANTS IODES',0,0,7491,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(816,'DCI000816','local','DIDANOSINE','nationale','ANTIFONGIQUES SYSTEMIQUES',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(817,'DCI000817','local','FACTEUR DE COAG II.IX,X ACTIVE VII','nationale','FACTEURS SANGUINS',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(818,'DCI000818','local','EPTACOG ALFA ACTIVE','nationale','FACTEURS SANGUINS',0,0,44,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(819,'DCI000819','local','BEVACIZUMAB','nationale','CYTOSTATIQUES',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(820,'DCI000820','local','VINORELBINE','nationale','CYTOSTATIQUES',0,0,5610,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(821,'DCI000821','local','NETILMICINE','nationale','AMINOSIDES',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(822,'DCI000822','local','NETILMICINE','nationale','AMINOSIDES',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(823,'DCI000823','local','IOBITRIDOL','nationale','OPACIFIANTS IODES',0,0,9405,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(824,'DCI000824','local','DESINFECTANT POUR GENERATEURS D&#039;HEMODIALYSE','nationale','PRODUITS CHIMIQUES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(825,'DCI000825','local','PEMETREXED','nationale','CYTOSTATIQUES',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(826,'DCI000826','local','ACIDE IBANDRONIQUE','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(827,'DCI000827','local','ALBUMINE HUMAINE','nationale','FACTEURS SANGUINS',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(828,'DCI000828','local','GRASSOLLIND','nationale','ADJUVANTS DE LA CICATRISATION',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(829,'DCI000829','local','ALPHA ALGLUCOSIDASE','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(830,'DCI000830','local','LAIT POUR LES PREMATURES','nationale','LAITS & FARINES',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(831,'DCI000831','local','COMPRESSE IMBIBEE DE VASELINE','nationale','ADJUVANTS DE LA CICATRISATION',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(832,'DCI000832','local','COMPRESSE IMBIBEE DE VASELINE','nationale','ADJUVANTS DE LA CICATRISATION',0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(833,'DCI000833','local','GEL ANTISEPTIQUE HYDROALCOOLIQUE','nationale','PRODUITS CHIMIQUES',0,0,4992,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(834,'DCI000834','local','ALTEPLASE','nationale','THROMBOLYTIQUES',0,0,880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(835,'DCI000835','local','ALTEPLASE','nationale','THROMBOLYTIQUES',0,0,160,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(836,'DCI000836','local','EPOETINE BETA','nationale','ANTI-ANEMIQUES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(837,'DCI000837','local','KIT POUR PLAQUETTES AVEC FILTRE','nationale',NULL,0,0,3960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(838,'DCI000838','local','ACD-A SOLUTION ANTICOAGULANTE','nationale',NULL,0,0,5060,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(839,'DCI000839','local','METHYLPREDNISOLONE','nationale','GLUCOCORTICOIDES',0,0,8250,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(840,'DCI000840','local','OLIGOELEMENTS','nationale','VITAMINES',0,0,18920,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(841,'DCI000841','local','MYCOPHENOLATE MOFETIL','nationale','IMMUNOSUPPRESSEURS',0,0,33000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(842,'DCI000842','local','EPTACOG ALPHA ACTIVE','nationale','FACTEURS SANGUINS',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(843,'DCI000843','local','EPTACOG ALPHA ACTIVE','nationale','FACTEURS SANGUINS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(844,'DCI000844','local','ISOSORBIDE DINITRATE','nationale','ANTI-ANGOREUX',0,0,17490,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(845,'DCI000845','local','ACIDE IBANRONIQUE','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(846,'DCI000846','local','MYCOPHENOLATE MOFETIL','nationale','IMMUNOSUPPRESSEURS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(847,'DCI000847','local','ACIDE ACETYLSALICYLIQUE','nationale','SALICYLES',0,0,44660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(848,'DCI000848','local','FER','nationale','ANTI-ANEMIQUES',0,0,7920,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(849,'DCI000849','local','VINORELBINE','nationale','CYTOSTATIQUES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(850,'DCI000850','local','INTERFERON BETA-1A','nationale','ANTIVIRAUX',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(851,'DCI000851','local','LOPINAVIR/RITONAVIR','nationale','ANTIVIRAUX',0,0,39600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(852,'DCI000852','local','CEFOPERAZONE SODIUM','nationale','CEPHALOSPORINES',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(853,'DCI000853','local','CEFOPERAZONE SODIUM','nationale','CEPHALOSPORINES',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(854,'DCI000854','local','MYCOPHENOLATE','nationale','IMMUNOSUPPRESSEURS',0,0,48928,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(855,'DCI000855','local','IOBITRIDOL','nationale','OPACIFIANTS IODES',0,0,1430,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(856,'DCI000856','local','IOHEXOL','nationale','OPACIFIANTS IODES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(857,'DCI000857','local','IOHEXOL','nationale','OPACIFIANTS IODES',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(858,'DCI000858','local','GLUCONATE DE QUININE','nationale','ANTI-PALUDEENS',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(859,'DCI000859','local','SUNITINIB','nationale','DIVERS',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(860,'DCI000860','local','SUNITINIB','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(861,'DCI000861','local','DEFERIPRONE','nationale','CHELATEURS',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(862,'DCI000862','local','VACCIN ANTI GRIPPAL','nationale','VACCINS',0,0,35288,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(863,'DCI000863','local','TINZAPARINE','nationale','ANTICOAGULANTS INJECTABLES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(864,'DCI000864','strategique','TOXINE BOTULIQUE TYPE A','strategique','AUTRES',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(865,'DCI000865','local','FACTEUR ANTI HEMOPHILIQUE VIII RECOMBINANT','nationale','FACTEURS SANGUINS',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(866,'DCI000866','local','KETOPROFENE','nationale','ANTI-INFLAMMATOIRES NON STEROIDIENS',0,0,12672,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(867,'DCI000867','local','GEL HYDROALCOOLIQUE','nationale','PRODUITS CHIMIQUES',0,0,8855,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(868,'DCI000868','local','SULFADIAZINE ARGENTIQUE + FACTEUR DE CROISSANCE','nationale','ADJUVANTS DE LA CICATRISATION',0,0,704,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(869,'DCI000869','local','DEFERASIROX','nationale','CHELATEURS',0,0,20900,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(870,'DCI000870','local','CARBAMAZEPINE','nationale','ANTI-EPILEPTIQUES & ANTI-CONVULSIVANTS',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(871,'DCI000871','local','INSULINE GLARGINE','nationale','INSULINES',0,0,16500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(872,'DCI000872','local','IMMUNOGLOBULINE HUMAINE NORMALE','nationale','FACTEURS SANGUINS',0,0,990,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(873,'DCI000873','local','IMMUNOGLOBULINE HUMAINE NORMALE','nationale','FACTEURS SANGUINS',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(874,'DCI000874','local','IMMUNOGLOBULINE HUMAINE NORMALE','nationale','FACTEURS SANGUINS',0,0,990,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(875,'DCI000875','local','LEVONORGESTREL /ETHINYLESTRADIOL','nationale','DIVERS',0,0,220000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(876,'DCI000876','local','LEVONORGESTREL/ETHINYLESTRADIOL','nationale','DIVERS',0,0,220000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(877,'DCI000877','local','LEVONORGESTREL (MICROVAL)','nationale','ANTI-OESTROGENES',0,0,330000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(878,'DCI000878','local','IOXITALAMATE VOIE ORALE ET RECLALE','nationale','OPACIFIANTS IODES',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(879,'DCI000879','local','IOBITRIDOL','nationale','OPACIFIANTS IODES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(880,'DCI000880','local','IOBITRIDOL','nationale','OPACIFIANTS IODES',0,0,12100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(881,'DCI000881','local','TERIPARATIDE','nationale','DIVERS',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(882,'DCI000882','local','B-SITOSTEROL','nationale','ADJUVANTS DE LA CICATRISATION',0,0,1760,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(883,'DCI000883','local','OSELTAMIVIR','nationale','ANTIVIRAUX',0,0,17930,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(884,'DCI000884','local','SORAFENIB','nationale','DIVERS',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(885,'DCI000885','local','EPOETINE ALFA','nationale','ANTI-ANEMIQUES',0,0,1980,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(886,'DCI000886','local','SOLUTION HEMOSTATIQUE','nationale','STOMATOLOGIE',0,0,77,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(887,'DCI000887','local','OPTOSIL','nationale','STOMATOLOGIE',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(888,'DCI000888','local','MIROIR','nationale','STOMATOLOGIE',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(889,'DCI000889','local','FIL ROND BOBINE','nationale','STOMATOLOGIE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(890,'DCI000890','local','FIL ROND BOBINE','nationale','STOMATOLOGIE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(891,'DCI000891','local','FRAISE POUR TURBINE DIAMENTE','nationale','STOMATOLOGIE',0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(892,'DCI000892','local','FRAISE EN CARBURE DE TUNGSTENE','nationale','STOMATOLOGIE',0,0,23100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(893,'DCI000893','local','FRAISE POUR CONTRE ANGLE','nationale','STOMATOLOGIE',0,0,3630,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(894,'DCI000894','local','FRAISE A OS FISSURE','nationale','STOMATOLOGIE',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(895,'DCI000895','local','FRAISE TUNGSTENE POUR FRAISE A MAIN','nationale','STOMATOLOGIE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(896,'DCI000896','local','TENONS EN FIBRE DE COMPOSITE','nationale','STOMATOLOGIE',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(897,'DCI000897','local','HUILE DE ENTRETIEN DE TURBINE ET CONTRE ANGLE','nationale','STOMATOLOGIE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(898,'DCI000898','local','MEPACYL','nationale','STOMATOLOGIE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(899,'DCI000899','local','LIQUIDE A FROID','nationale','STOMATOLOGIE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(900,'DCI000900','local','COMPOSITE AUTO','nationale','STOMATOLOGIE',0,0,154,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(901,'DCI000901','local','COMPOSITE PHOTO FLOW TETRIC','nationale','STOMATOLOGIE',0,0,605,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(902,'DCI000902','local','FRAISE TUNGESTENE POUR PIECE A MAIN','nationale','STOMATOLOGIE',0,0,1430,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(903,'DCI000903','local','BOUCHE','nationale','STOMATOLOGIE',0,0,8800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(904,'DCI000904','local','HEMOSOL BO','nationale',NULL,0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(905,'DCI000905','local','POCHE DE RECUEIL MULTIFILTRANTE','nationale',NULL,0,0,2310,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(906,'DCI000906','local','CARBOPLATINE','nationale','CYTOSTATIQUES',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(907,'DCI000907','local','IMMUNOGLOBULINE ANTI HBS','nationale','FACTEURS SANGUINS',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(908,'DCI000908','local','FACTEUR ANTI HEMOPHILIQUE VIII RECOMBINANT','nationale','FACTEURS SANGUINS',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(909,'DCI000909','local','FACTEUR ANTIHEMOPHILIQUE VIII RECOMBINANT','nationale','FACTEURS SANGUINS',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(910,'DCI000910','local','BEMIPARINE SODIQUE','nationale','THROMBOLYTIQUES',0,0,27170,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(911,'DCI000911','local','TENECTEPLASE','nationale','ANTICOAGULANTS INJECTABLES',0,0,616,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(912,'DCI000912','local','HYDROXY ETHYL AMIDON','nationale',NULL,0,0,34100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(913,'DCI000913','local','HUMAN HEMIN','nationale','FACTEURS SANGUINS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(914,'DCI000914','local','BEMIPARINE SODIQUE','nationale','ANTICOAGULANTS INJECTABLES',0,0,19030,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(915,'DCI000915','local','TEMOZOLOMIDE','nationale','CYTOSTATIQUES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(916,'DCI000916','local','FIL DE TORSAD','nationale','STOMATOLOGIE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(917,'DCI000917','local','PATE DE KERR','nationale','STOMATOLOGIE',0,0,88,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(918,'DCI000918','local','VERNIS ROUGE','nationale','STOMATOLOGIE',0,0,165,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(919,'DCI000919','local','GEL DE MORDANCAGE','nationale','STOMATOLOGIE',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(920,'DCI000920','local','ACIDE TRANEXAMIQUE','nationale','ANTIFIBRINOLYTIQUES',0,0,8030,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(921,'DCI000921','local','ENTECAVIR','nationale','ANTIVIRAUX',0,0,165000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(922,'DCI000922','local','VACCIN ANTI GRIPPAL ENFANT','nationale','VACCINS',0,0,5566,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(923,'DCI000923','local','VACCIN ANTIGRIPPAL DE 10DOSES ADULTE','nationale','VACCINS',0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(924,'DCI000924','local','OSELTAMIVIR','nationale','ANTIVIRAUX',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(925,'DCI000925','local','OSELTAMIVIR','nationale','ANTIVIRAUX',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(926,'DCI000926','local','DEFERASIROX','nationale','CHELATEURS',0,0,13200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(927,'DCI000927','local','GEL HYDROALCOOLIQUE','nationale','PRODUITS CHIMIQUES',0,0,4972,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(928,'DCI000928','local','GEL HYDROALCOOLIQUE','nationale','PRODUITS CHIMIQUES',0,0,10142,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(929,'DCI000929','local','CITRATE DE CAFEINE','nationale','FLUIDIFIANTS BRONCHIQUES & MUCOREGULATEURS',0,0,2288,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(930,'DCI000930','local','DITOSYLATE DE LAPATINIB','nationale','DIVERS',0,0,30800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(931,'DCI000931','local','DISPOSITIF INTRA UTERIN','nationale','OESTROGENES',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(932,'DCI000932','local','TRETINOIN','nationale','DIVERS',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(933,'DCI000933','local','VINORELBINE','nationale','DIVERS',0,0,5610,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(934,'DCI000934','local','MELANGE TERNAIRE','nationale',NULL,0,0,26290,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(935,'DCI000935','local','VORICONAZOLE','nationale','ANTIFONGIQUES SYSTEMIQUES',0,0,1540,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(936,'DCI000936','local','FACTEUR DE CROISSANCE EPIDERMIQUE HUMAINE RECOMBIN','nationale','DIVERS',0,0,3080,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(937,'DCI000937','local','VACCIN PNEUMOCOCCIQUE','nationale','VACCINS',0,0,385,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(938,'DCI000938','local','DESOGESTREL/ETH/EST','nationale','DIVERS',0,0,577500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(939,'DCI000939','local','SEVOFLURANE','nationale','ANESTHESIQUES GENERAUX & GAZ',0,0,1661,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(940,'DCI000940','local','DASATINIB','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(941,'DCI000941','local','DASATINIB','nationale','DIVERS',0,0,9900,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(942,'DCI000942','local','DASATINIB','nationale','DIVERS',0,0,165,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(943,'DCI000943','local','IMATINIB','nationale','DIVERS',0,0,11220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(944,'DCI000944','local','IOPROMIDE','nationale','OPACIFIANTS IODES',0,0,19250,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(945,'DCI000945','local','ADALIMUMAB','nationale','ANTIPAGETIQUES',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(946,'DCI000946','local','BORTEZOMIB','nationale','DIVERS',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(947,'DCI000947','local','MELANGE TERNAIRE ACIDE AM GLUCIDES LIPIDE','nationale',NULL,0,0,20438,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(948,'DCI000948','local','HEPARINE CALCIQUE','nationale','ANTICOAGULANTS INJECTABLES',0,0,55880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(949,'DCI000949','local','THALIDOMIDE','nationale','DIVERS',0,0,5280,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(950,'DCI000950','local','LAIT SANS PHENYLALANINE','nationale','LAITS & FARINES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(951,'DCI000951','local','LAITS 1 AGE','nationale','LAITS & FARINES',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(952,'DCI000952','local','VORICONAZOLE','nationale','ANTIFONGIQUES SYSTEMIQUES',0,0,5060,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(953,'DCI000953','local','LEVOFLOXACINE','nationale','QUINOLONES',0,0,1430,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(954,'DCI000954','local','ERYTHROPOETINE ALPHA','nationale','ANTI-ANEMIQUES',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(955,'DCI000955','local','NIMOTUZUMAB','nationale','DIVERS',0,0,880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(956,'DCI000956','local','BIOMIL LF','nationale','LAITS & FARINES',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(957,'DCI000957','local','SUNITINIB','nationale','DIVERS',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(958,'DCI000958','local','RIVAROXABAN','nationale','ANTICOAGULANTS INJECTABLES',0,0,67320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(959,'DCI000959','local','LAPROFIN MIX','nationale','LAITS & FARINES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(960,'DCI000960','local','BUPIVACAINE','nationale','ANESTHESIQUES LOCAUX ET REGIONAUX',0,0,7260,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(961,'DCI000961','local','CRISANTASPASE','nationale','CYTOSTATIQUES',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(962,'DCI000962','local','PHYTOMENADIONE','nationale','VITAMINE K',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(963,'DCI000963','local','TOCILIZUMAB','nationale','ANTIRHUMATISMAUX DIVERS',0,0,1430,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(964,'DCI000964','local','TOCILIZUMAB','nationale','ANTIRHUMATISMAUX DIVERS',0,0,2530,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(965,'DCI000965','local','NITISINONE','nationale','HORMONES THYROIDIENNES',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(966,'DCI000966','local','TENOFOVIR DISOPROXIL FUMARATE','nationale','ANTIVIRAUX',0,0,55000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(967,'DCI000967','local','INTERFERON ALFA 2B OU 2A','nationale','ANTIVIRAUX',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(968,'DCI000968','local','LARGAL OU CANAL','nationale','STOMATOLOGIE',0,0,682,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(969,'DCI000969','local','CIMENT VERRE IONOMER HYBRIDE PHOTO','nationale','STOMATOLOGIE',0,0,165,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(970,'DCI000970','local','CIMENT VERRE INOMER HYBRIDE PHOTO DE RESTAURATION','nationale','STOMATOLOGIE',0,0,88,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(971,'DCI000971','local','GLYDE','nationale','STOMATOLOGIE',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(972,'DCI000972','local','TENONS EN FIBRE DE VERRE','nationale','STOMATOLOGIE',0,0,44,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(973,'DCI000973','local','HYDROXDE DE CALCIUM POUR OBTURATION CANALAIRE','nationale','STOMATOLOGIE',0,0,627,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(974,'DCI000974','local','CADRE POUR DIGUE','nationale','STOMATOLOGIE',0,0,165,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(975,'DCI000975','local','BONDING POUR COMPOSITE','nationale','STOMATOLOGIE',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(976,'DCI000976','local','SERINGUE POUR BLANCHIMENT','nationale','STOMATOLOGIE',0,0,605,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(977,'DCI000977','local','PATE A POLIR','nationale','STOMATOLOGIE',0,0,770,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(978,'DCI000978','local','PLAQUE EN POLYVENYL','nationale','STOMATOLOGIE',0,0,11,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(979,'DCI000979','local','LAME DIFFERENT N','nationale','STOMATOLOGIE',0,0,1133,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(980,'DCI000980','local','FRAISE CHIRURGICAL','nationale','STOMATOLOGIE',0,0,198,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(981,'DCI000981','local','POMPE A SALIVE','nationale','STOMATOLOGIE',0,0,187,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(982,'DCI000982','local','HUMAN ANTI-D IMMUNOGLOBULIN','nationale','FACTEURS SANGUINS',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(983,'DCI000983','local','NIMODIPINE','nationale','AUTRES',0,0,1870,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(984,'DCI000984','local','LENTILOS DIFF N','nationale','STOMATOLOGIE',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(985,'DCI000985','local','TUBULURE AVEC Y','nationale','AUTRES',0,0,11242,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(986,'DCI000986','local','ZIDOVUDINE','nationale','ANTIVIRAUX',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(987,'DCI000987','local','TENOFOVIR','nationale','ANTIVIRAUX',0,0,220000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(988,'DCI000988','local','POLYVIDONE IODEE 10%','nationale','ANTISEPTIQUES',0,0,5665,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(989,'DCI000989','local','FLUDARABINE','nationale','DIVERS',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(990,'DCI000990','local','CETUXIMAB','nationale','DIVERS',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(991,'DCI000991','local','SOMATROPINE','nationale','HORMONES HYPOTHALAMIQUES & HYPOPHYSAIRES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(992,'DCI000992','local','INTERFERON BETA-1B','nationale','ANTIVIRAUX',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(993,'DCI000993','local','TEMOZOLOMIDE','nationale','DIVERS',0,0,2750,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(994,'DCI000994','local','FIBR H+FACXIII+FIBRONECTINE H+PLASMINOGENE H','nationale','HEMOSTATIQUES LOCAUX',0,0,275,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(995,'DCI000995','local','LOPINAVIR/RITONAVIR','nationale','ANTIVIRAUX',0,0,101200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(996,'DCI000996','local','ETANERCEPT','nationale','ANTIRHUMATISMAUX DIVERS',0,0,3388,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(997,'DCI000997','local','NEFOPAM','nationale','AUTRES ANALGESIQUES',0,0,24519,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(998,'DCI000998','local','ERTAPENEME','nationale','INFECTIOLOGIE',0,0,10120,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(999,'DCI000999','local','CIPROFLOXACINE','nationale','QUINOLONES',0,0,23738,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1000,'DCI001000','local','CITICOLINE','nationale','NEUROLEPTIQUES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1001,'DCI001001','local','B-SITOSTEROL','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1002,'DCI001002','local','DESOGESTREL','nationale','PROGESTATIFS (SAUF CONTRACEPTIFS)',0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1003,'DCI001003','local','CIPROFLOXACINE','nationale','QUINOLONES',0,0,47300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1004,'DCI001004','local','VACCIN HEPATITE B PEDIAT','nationale','VACCINS',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1005,'DCI001005','local','GEL DESINFECTANT','nationale','PRODUITS CHIMIQUES',0,0,2640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1006,'DCI001006','local','FACTEUR WILLEBRAND HUMAIN','nationale','FACTEURS SANGUINS',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1007,'DCI001007','local','CIPROFLOXACINE','nationale','QUINOLONES',0,0,1650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1008,'DCI001008','local','IOBITRIDOL','nationale','OPACIFIANTS IODES',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1009,'DCI001009','local','LAIT SANS LACTOSE','nationale','LAITS & FARINES',0,0,2266,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1010,'DCI001010','local','SOLUTION HYDROALCOOLIQUE','nationale','PRODUITS CHIMIQUES',0,0,4070,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1011,'DCI001011','local','SOLUTION HYDROALCOOLIQUE','nationale','PRODUITS CHIMIQUES',0,0,1144,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1012,'DCI001012','local','PAMIDRONATE DE SODIUM','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1013,'DCI001013','local','GADOBUTROL','nationale','I.R.M.',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1014,'DCI001014','local','ACIDE GADOTERIQUE','nationale','I.R.M.',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1015,'DCI001015','local','INTERFERON BETA-1B','nationale','ANTIVIRAUX',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1016,'DCI001016','local','EPTACOG ALFA','nationale','FACTEURS SANGUINS',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1017,'DCI001017','local','EPTACOG ALFA','nationale','FACTEURS SANGUINS',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1018,'DCI001018','local','INFLIXIMAB','nationale','ANTIRHUMATISMAUX DIVERS',0,0,4290,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1019,'DCI001019','local','PEGINTERFERON ALFA-2B','nationale','ANTIVIRAUX',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1020,'DCI001020','local','PEGINTERFERON ALFA 2B','nationale','ANTIVIRAUX',0,0,880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1021,'DCI001021','local','LARONIDASE','nationale','DIVERS',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1022,'DCI001022','local','BEMIPARINE SODIQUE','nationale','THROMBOLYTIQUES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1023,'DCI001023','local','LEVOSIMENDAN','nationale','ANALEPTIQUES CIRCULATOIRES & ANTI-HYPOTENSEURS',0,0,902,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1024,'DCI001024','local','PANITUMUMAB','nationale','DIVERS',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1025,'DCI001025','local','DENOSUMAB','nationale','DIVERS',0,0,770,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1026,'DCI001026','local','ROMIPLOSTIM','nationale','ANTI-ANEMIQUES',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1027,'DCI001027','local','ABACAVIR','nationale','ANTIVIRAUX',0,0,33000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1028,'DCI001028','local','RANIBIZUMAB','nationale','AUTRES MEDICAMENTS',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1029,'DCI001029','local','TELAPREVIR','nationale','ANTIVIRAUX',0,0,7392,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1030,'DCI001030','local','FOLINATE DE CALCIUM','nationale','ANTI-ANEMIQUES',0,0,7810,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1031,'DCI001031','local','NATALIZUMAB','nationale','ANTIVIRAUX',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1032,'DCI001032','local','BOCEPREVIR','nationale','ANTIVIRAUX',0,0,44000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1033,'DCI001033','local','LENALIDOMIDE','nationale','DIVERS',0,0,1155,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1034,'DCI001034','local','DEFERASIROX','nationale','CHELATEURS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1035,'DCI001035','local','PEGINTERFERON ALFA-2B','nationale','ANTIVIRAUX',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1036,'DCI001036','local','PEGINTERFERON ALFA-2B','nationale','ANTIVIRAUX',0,0,880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1037,'DCI001037','local','CLODRONATE DISODIQUE','nationale','DIVERS',0,0,550000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1038,'DCI001038','local','TEICOPLANINE','nationale','AUTRES ANTIBIOTIQUES & ANTIBACTERIENS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1039,'DCI001039','local','ILOPROST','nationale','ANTI-HYPERTENSEURS',0,0,52800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1040,'DCI001040','local','FOLINATE DE CALCIUM','nationale','ANTI-ANEMIQUES',0,0,7370,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1041,'DCI001041','local','ATAZANAVIR SULFATE','nationale','ANTIVIRAUX',0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1042,'DCI001042','local','IOPAMIDOL','nationale','OPACIFIANTS IODES',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1043,'DCI001043','local','GALSULFASE','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1044,'DCI001044','local','MITOTANE','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1045,'DCI001045','local','SAVON DOUX AVEC POMPE','nationale','PRODUITS CHIMIQUES',0,0,5423,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1046,'DCI001046','local','GEL HYDROALCOOLIQUE','nationale','PRODUITS CHIMIQUES',0,0,21879,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1047,'DCI001047','local','INSULINE GLARGINE','nationale','INSULINES',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1048,'DCI001048','strategique','CHLORHYDRATE DE TRAMADOL','strategique','AUTRES ANALGESIQUES',0,0,13310,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1049,'DCI001049','local','NILOTINIB','nationale','DIVERS',0,0,24640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1050,'DCI001050','local','ETONOGESTREL','nationale','DIVERS',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1051,'DCI001051','local','RALTEGRAVIR','nationale','ANTIVIRAUX',0,0,165000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1052,'DCI001052','local','RITONAVIR','nationale','ANTIVIRAUX',0,0,220000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1053,'DCI001053','local','BIBAG PLUS','nationale',NULL,0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1054,'DCI001054','local','LENALIDOMIDE','nationale','DIVERS',0,0,2640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1055,'DCI001055','local','LENALIDOMIDE','nationale','DIVERS',0,0,2640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1056,'DCI001056','local','ESOMEPRAZOLE','nationale','ANTI-ACIDES & PROTECTEURS GASTRO-INTESTINAUX',0,0,25080,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1057,'DCI001057','local','MEDROXYPROGESTERONE','nationale','PROGESTATIFS (SAUF CONTRACEPTIFS)',0,0,400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1058,'DCI001058','local','IMMUNOGLOBULINE ANTI HEPATITE B','nationale','FACTEURS SANGUINS',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1059,'DCI001059','local','BOSENTAN','nationale','ANTI-HYPERTENSEURS',0,0,36960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1060,'DCI001060','local','TOBRAMYCINE','nationale','AMINOSIDES',0,0,27500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1061,'DCI001061','local','CHLORHYDRATE DE QUININE','nationale','ANTI-PALUDEENS',0,0,495,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1062,'DCI001062','local','DETEMIR','nationale','INSULINES',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1063,'DCI001063','local','ASPARTE','nationale','INSULINES',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1064,'DCI001064','local','ABIRATERONE','nationale','DIVERS',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1065,'DCI001065','local','OCTREOTIDE','nationale','DIVERS',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1066,'DCI001066','local','ABACAVIR/LAMIVUDINE','nationale','ANTIVIRAUX',0,0,110000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1067,'DCI001067','local','TICAGRELOR','nationale','ANTICOAGULANTS ORAUX',0,0,176000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1068,'DCI001068','local','FULVESTRANT','nationale','DIVERS',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1069,'DCI001069','local','LANREOTIDE','nationale','DIVERS',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1070,'DCI001070','local','LANREOTIDE','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1071,'DCI001071','local','CHLORURE DE BENZALKONIUM','nationale','ANTISEPTIQUES',0,0,7557,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1072,'DCI001072','local','BROSSE BETADINEE','nationale','PRODUITS CHIMIQUES',0,0,13200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1073,'DCI001073','local','RITONAVIR/LOPINAVIR','nationale','ANTIVIRAUX',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1074,'DCI001074','local','ROMIPLOSTIM','nationale','ANTI-ANEMIQUES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1075,'DCI001075','local','THYROTROPINE ALFA','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1076,'DCI001076','local','DENOSUMAB','nationale','DIVERS',0,0,275,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1077,'DCI001077','local','EMTRICITABINE /TENOFOVIR','nationale','ANTIVIRAUX',0,0,330000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1078,'DCI001078','local','SOFOSBUVIR','nationale','ANTIVIRAUX',0,0,33880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1079,'DCI001079','local','PAZOPANIB','nationale','DIVERS',0,0,2400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1080,'DCI001080','local','CETUXIMAB','nationale','DIVERS',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1081,'DCI001081','local','VACCINS POLIO ORAL BIVALENT','nationale','VACCINS',0,0,800,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1082,'DCI001082','local','COMPOSITE ORTHODONTIQUE AUTO','nationale','STOMATOLOGIE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1083,'DCI001083','local','COMPOSITE ORTHODONTIQUE PHOTO','nationale','STOMATOLOGIE',0,0,132,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1084,'DCI001084','local','CIMENT VERRE IONOMERE POUR OBTURATION DEFINITIVE','nationale','STOMATOLOGIE',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1085,'DCI001085','local','BIODENTINE','nationale','STOMATOLOGIE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1086,'DCI001086','local','TENONS FIBRES POUR ANCRAGE RADICULAIRE','nationale','STOMATOLOGIE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1087,'DCI001087','local','HYDROXYDE DE CALCUIM AUTO POUR FOND DE CAVITE','nationale','STOMATOLOGIE',0,0,242,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1088,'DCI001088','local','HYDROXYDE CALCUIM PHOTO POUR FOND DE CAVITE','nationale','STOMATOLOGIE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1089,'DCI001089','local','KIT DE FINITION DES COMPOSITES','nationale','STOMATOLOGIE',0,0,132,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1090,'DCI001090','local','KIT D&#039;INSTRUMENT ROTATIF EN NICKEL-TITANE','nationale','STOMATOLOGIE',0,0,242,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1091,'DCI001091','local','BROSSETTES POUR NETTOYAGE DES FRAISES','nationale','STOMATOLOGIE',0,0,132,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1092,'DCI001092','local','PATE A EMPREINTE(SILICONE LEGER)+CATALYSEUR)','nationale','STOMATOLOGIE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1093,'DCI001093','local','PATE A EMPREINTE(SILICONE LOURD)+CATALYSEUR)','nationale','STOMATOLOGIE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1094,'DCI001094','local','RESINE A FROID ORTHOCRYL LIQUIDE(FLACON DE LITRE)','nationale','STOMATOLOGIE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1095,'DCI001095','local','RESINE A CUIRE LIQUIDE(FLACON DE 1 LITRE)PROTHESE','nationale','STOMATOLOGIE',0,0,165,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1096,'DCI001096','local','ECARTEUR(VERIN)SIMPLE GUIDE DENTAURUM OU FORESTADE','nationale','STOMATOLOGIE',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1097,'DCI001097','local','EMTRICITABINE/TENOFOVIR','nationale','ANTIVIRAUX',0,0,330000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1098,'DCI001098','local','GEFITINIB','nationale','DIVERS',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1099,'DCI001099','local','RIVAROXABAN','nationale','ANTICOAGULANTS INJECTABLES',0,0,39820,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1100,'DCI001100','local','RIVAROXABAN','nationale','ANTICOAGULANTS INJECTABLES',0,0,33000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1101,'DCI001101','local','BENDAMUSTINE','nationale','DIVERS',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1102,'DCI001102','local','VECURONIUM BROMURE','nationale','CURARISANTS',0,0,7480,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1103,'DCI001103','local','DARBEPOETINE ALFA','nationale','ANTI-ANEMIQUES',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1104,'DCI001104','local','DARBEPOETINE ALFA','nationale','ANTI-ANEMIQUES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1105,'DCI001105','local','DARBEPOETINE ALFA','nationale','ANTI-ANEMIQUES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1106,'DCI001106','local','SUGAMMADEX','nationale','ANTIMYASTHENIQUES',0,0,2090,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1107,'DCI001107','local','PAZOPANIB','nationale','DIVERS',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1108,'DCI001108','local','RIBOMUSTIN','nationale','DIVERS',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1109,'DCI001109','local','PIERRE PENCE ET ACIDE CHLORYDRIQUE A 33°/LIQUIDE','nationale','STOMATOLOGIE',0,0,16,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1110,'DCI001110','local','BROSSETTES DE PROPHYLAXIE','nationale','STOMATOLOGIE',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1111,'DCI001111','local','CIRE PREFORMEE POUR STELLITE CROCHET','nationale','STOMATOLOGIE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1112,'DCI001112','local','CIRE PREFORMEE POUR STELLITE GRILLE','nationale','STOMATOLOGIE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1113,'DCI001113','local','COFFRET EN SERINGUE POUR BLANCHIMENT','nationale','STOMATOLOGIE',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1114,'DCI001114','local','COIFFES PREDODONTIQUE PREFORMEES','nationale','STOMATOLOGIE',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1115,'DCI001115','local','COMPOSITE POUR BRIDGES TEM PAIRES','nationale','STOMATOLOGIE',0,0,132,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1116,'DCI001116','local','GUTTASOLV','nationale','STOMATOLOGIE',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1117,'DCI001117','local','LIMES N°8','nationale','STOMATOLOGIE',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1118,'DCI001118','local','LIMES N°10','nationale','STOMATOLOGIE',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1119,'DCI001119','local','LIMES N°15','nationale','STOMATOLOGIE',0,0,198,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1120,'DCI001120','local','LIMES N°20','nationale','STOMATOLOGIE',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1121,'DCI001121','local','PLATRE DUR','nationale','STOMATOLOGIE',0,0,165,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1122,'DCI001122','local','PLATRE ORDINAIRE FIN POUR MOULAGE','nationale','STOMATOLOGIE',0,0,165,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1123,'DCI001123','local','PULPERLY','nationale','STOMATOLOGIE',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1124,'DCI001124','local','RESINE A CUIRE BLANCHE POUDRE','nationale','STOMATOLOGIE',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1125,'DCI001125','local','RESINE A FROID ORTHOCRYL POUDRE','nationale','STOMATOLOGIE',0,0,66,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1126,'DCI001126','local','SUBSTITUT OSSEUX R,T,R','nationale','STOMATOLOGIE',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1127,'DCI001127','local','FIL RECTANGULAIRE 0.16*0,16(TUBE DE 10)','nationale','STOMATOLOGIE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1128,'DCI001128','local','FIL RECTANGULAIRE 0.16*22(TUBE DE 10)','nationale','STOMATOLOGIE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1129,'DCI001129','local','FIL RECTANGULAIRE 0.18*0.22(TUBE DE 10)','nationale','STOMATOLOGIE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1130,'DCI001130','local','FIL ROND 0.8MM(BOBINE 20M)','nationale','STOMATOLOGIE',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1131,'DCI001131','local','FIL ROND 0.9MM(BOBINE 20M)','nationale','STOMATOLOGIE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1132,'DCI001132','local','FIL RECTANGULAIRE 0.17*22(TUBE DE 10)','nationale','STOMATOLOGIE',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1133,'DCI001133','local','ECULIZUMAB','nationale','ANTI-ANEMIQUES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1134,'DCI001134','local','VINFLUMINE','nationale','CYTOSTATIQUES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1135,'DCI001135','local','COMPLEMENT NUTRITIONNEL HYPERPROTIDIQUE A/S','nationale','NUTRITION ENTERALE',0,0,33748,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1136,'DCI001136','local','COMPLEMENT NUTRITIONNEL HYPERPROTIDIQUE S/S','nationale','NUTRITION ENTERALE',0,0,33528,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1137,'DCI001137','local','ALIMENT DIETETIQUE','nationale','NUTRITION ENTERALE',0,0,23078,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1138,'DCI001138','local','FILMS NUMERIQUES LASER','nationale',NULL,0,0,1221,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1139,'DCI001139','local','POCHE POUR COLLECTE ET DE SEPARATION PSL','nationale',NULL,0,0,22000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1140,'DCI001140','local','POOLING SETS','nationale',NULL,0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1141,'DCI001141','local','LAMES POUR TSCD II','nationale',NULL,0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1142,'DCI001142','local','ATOSIBAN','nationale','UTEROTONIQUES',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1143,'DCI001143','local','ATOSIBAN','nationale','UTERORELAXANTS',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1144,'DCI001144','local','POSACONAZOLE','nationale','ANTIFONGIQUES SYSTEMIQUES',0,0,1650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1145,'DCI001145','local','DARUNAVIR','nationale','ANTIVIRAUX',0,0,110000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1146,'DCI001146','local','ACIDE ZOLEDRONIQUE','nationale','ANTIRHUMATISMAUX DIVERS',0,0,165,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1147,'DCI001147','local','REGORAFENIB','nationale','DIVERS',0,0,5544,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1148,'DCI001148','local','MIROIR POUR PHOTOS INTRA BUCCALES','nationale','STOMATOLOGIE',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1149,'DCI001149','local','DETERGENT POUR LAVEUR','nationale','PRODUITS CHIMIQUES',0,0,660,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1150,'DCI001150','local','RINCANT POUR LAVEUR','nationale','PRODUITS CHIMIQUES',0,0,770,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1151,'DCI001151','local','NEUTRALISANT POUR LAVEUR','nationale','PRODUITS CHIMIQUES',0,0,880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1152,'DCI001152','local','PLAQUES THERMOFORMEES','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1153,'DCI001153','local','FLUGEL','nationale','PRODUIT LOCAL GINGIVO-DENTAIRE & BUCCO-PHARYNGE',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1154,'DCI001154','local','SUGAMMADEX','nationale','ANTIMYASTHENIQUES',0,0,1120,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1155,'DCI001155','local','FOSAPREPITANT','nationale','DIVERS',0,0,3630,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1156,'DCI001156','local','MEROPENEME','nationale','AUTRES ANTIBIOTIQUES & ANTIBACTERIENS',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1157,'DCI001157','local','GEL HYDROALCOOLIQUE','nationale','PRODUITS CHIMIQUES',0,0,4862,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1158,'DCI001158','local','FILMS NUMERIQUES LASER','nationale',NULL,0,0,715,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1159,'DCI001159','local','FILMS NUMERIQUES LASER','nationale',NULL,0,0,825,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1160,'DCI001160','local','FILMS NUMERIQUES LASER','nationale',NULL,0,0,770,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1161,'DCI001161','local','CASSETTE FUJI DI HL','nationale',NULL,0,0,319,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1162,'DCI001162','local','BOSENTAN','nationale','ANTI-HYPERTENSEURS',0,0,36960,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1163,'DCI001163','local','FIBRINOGENE HUMAINE','nationale','FACTEURS SANGUINS',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1164,'DCI001164','local','CINACALCET','nationale','HORMONES THYROIDIENNES',0,0,33000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1165,'DCI001165','local','LOPINAVIR/ RITONAVIR','nationale','ANTIVIRAUX',0,0,330000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1166,'DCI001166','local','DARBEPOETINE ALFA','nationale','ANTI-ANEMIQUES',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1167,'DCI001167','local','PANITUMUMAB','nationale','DIVERS',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1168,'DCI001168','local','BLEU TRYPON','nationale','DIVERS',0,0,1560,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1169,'DCI001169','local','LAMIVUDINE','nationale','ANTIVIRAUX',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1170,'DCI001170','local','CASSETTE FUJI DI HL','nationale',NULL,0,0,253,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1171,'DCI001171','local','CASSETTE FUJI DI HL','nationale',NULL,0,0,286,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1172,'DCI001172','local','CASSETTE FUJI DI HL','nationale',NULL,0,0,286,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1173,'DCI001173','local','SOFOSBUVIR/LEDIPASVIR','nationale','ANTIVIRAUX',0,0,46200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1174,'DCI001174','local','PARECOXIB','nationale','ANTI-INFLAMMATOIRES NON STEROIDIENS',0,0,22110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1175,'DCI001175','local','BUDESONIDE','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,12870,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1176,'DCI001176','local','BUDESONIDE','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,12540,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1177,'DCI001177','local','CABAZITAXEL','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1178,'DCI001178','local','DARBEPOETINE ALPHA','nationale','ANTI-ANEMIQUES',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1179,'DCI001179','local','ABACAVIR SOLU','nationale','ANTIVIRAUX',0,0,240,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1180,'DCI001180','local','NEVIRAPINE','nationale','ANTIVIRAUX',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1181,'DCI001181','local','MIGLUSTAT','nationale','METABOLISME-NUTRITION-DIABETE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1182,'DCI001182','local','BLEU PATENTE','nationale','DIVERS',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1183,'DCI001183','local','AGALSIDASE','nationale','METABOLISME-NUTRITION-DIABETE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1184,'DCI001184','local','POLYVIDONE IODEE A 10%','nationale','ANTISEPTIQUES',0,0,11275,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1185,'DCI001185','local','EVEROLIMUS','nationale','DIVERS',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1186,'DCI001186','local','EVEROLIMUS','nationale','DIVERS',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1187,'DCI001187','local','POLYVIDONE IODEE A 10%','nationale','ANTISEPTIQUES',0,0,12012,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1188,'DCI001188','local','SULFADIAZINE ARGENTIQUE CRE 1%','nationale','DIVERS',0,0,7689,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1189,'DCI001189','local','EAU DISTILLEE STERILE','nationale','METABOLISME-NUTRITION-DIABETE',0,0,23100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1190,'DCI001190','local','EAU DISTILLEE STERILE','nationale','METABOLISME-NUTRITION-DIABETE',0,0,12650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1191,'DCI001191','local','DACLATASVIR','nationale','ANTIVIRAUX',0,0,79200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1192,'DCI001192','local','CICLOSPORINE','nationale','IMMUNOSUPPRESSEURS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1193,'DCI001193','local','CICLOSPORINE','nationale','IMMUNOSUPPRESSEURS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1194,'DCI001194','local','CICLOSPORINE','nationale','IMMUNOSUPPRESSEURS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1195,'DCI001195','local','VELAGLUCERASE ALFA','nationale','METABOLISME-NUTRITION-DIABETE',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1196,'DCI001196','local','AZACITIDINE','nationale','DIVERS',0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1197,'DCI001197','local','EPTACOG ALFA','nationale','FACTEURS SANGUINS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1198,'DCI001198','local','SOLUTION DE RINCAGE POUR PLAIES','nationale','ADJUVANTS DE LA CICATRISATION',0,0,5291,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1199,'DCI001199','local','GEL A BASE DE BETAINE ET DU POLYHEXANIDE','nationale','ADJUVANTS DE LA CICATRISATION',0,0,5291,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1200,'DCI001200','local','GEL X A BASE DE BETAINE ET DU POLYHEXANIDE','nationale','ADJUVANTS DE LA CICATRISATION',0,0,5291,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1201,'DCI001201','local','CLOPIDOGREL','nationale','ANTICOAGULANTS ORAUX',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1202,'DCI001202','local','DOXYCYCLINE','nationale','CYCLINES',0,0,2178,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1203,'DCI001203','local','CLADRIBINE','nationale','DIVERS',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1204,'DCI001204','local','NEVIRAPINE','nationale','ANTIVIRAUX',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1205,'DCI001205','local','SERUM ANTI VIPERIN','nationale','VACCINS',0,0,55,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1206,'DCI001206','local','ARTESUNATE','nationale','ANTI-PALUDEENS',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1207,'DCI001207','local','TIROFIBAN','nationale','THROMBOLYTIQUES',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1208,'DCI001208','local','TRASTUZUMAB','nationale','DIVERS',0,0,110,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1209,'DCI001209','local','IMMUNOGLOBULINE DE LAPIN ANTI THYMOCYTES HUMAINS','nationale','FACTEURS SANGUINS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1210,'DCI001210','local','CASSETTE AGFA','nationale',NULL,0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1211,'DCI001211','local','CASSETTE AGFA','nationale',NULL,0,0,242,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1212,'DCI001212','local','CASSETTE AGFA','nationale',NULL,0,0,242,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1213,'DCI001213','local','ATAZANAVIR','nationale','INFECTIOLOGIE',0,0,66000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1214,'DCI001214','local','TRASTUZUMAB*','nationale','DIVERS',0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1215,'DCI001215','local','FACTEUR ANTI HEMOPHILIQUE VIII RECOMBINANT*','nationale','FACTEURS SANGUINS',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1216,'DCI001216','local','FACTEUR ANTI HEMOPHILIQUE VIII RECOMBINANT*','nationale','FACTEURS SANGUINS',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1217,'DCI001217','local','ECHANGE PLASMATIQUE','nationale',NULL,0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1218,'DCI001218','local','ECHANGE PLASMATIQUE','nationale',NULL,0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1219,'DCI001219','local','CINACALCET','nationale','HORMONES THYROIDIENNES',0,0,13464,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1220,'DCI001220','local','FACTEUR ANTI HEMOPHILIQUE VIII RECOMBINANT**','nationale','FACTEURS SANGUINS',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1221,'DCI001221','local','FACTEUR ANTI HEMOPHILIQUE VIII RECOMBINANT**','nationale','FACTEURS SANGUINS',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1222,'DCI001222','local','FACTEUR ANTI HEMOPHILIQUE VIII RECOMBINANT**','nationale','FACTEURS SANGUINS',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1223,'DCI001223','local','COLLE PROTEINEE+THROMBINE HUMAINE','nationale','HEMOSTATIQUES LOCAUX',0,0,1760,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1224,'DCI001224','local','TACROLIMUS','nationale','IMMUNOSUPPRESSEURS',0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1225,'DCI001225','local','TACROLIMUS','nationale','IMMUNOSUPPRESSEURS',0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1226,'DCI001226','local','LEVONORGESTREL','nationale','PROGESTATIFS (SAUF CONTRACEPTIFS)',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1227,'DCI001227','local','DIAZOXIDE','nationale','HYPERGLYCEMIANTS',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1228,'DCI001228','local','IOPROMIDE','nationale','OPACIFIANTS IODES',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1229,'DCI001229','local','AFLIBERCEPT','nationale','AUTRES MEDICAMENTS',0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1230,'DCI001230','local','GAINE DE STERILISATION','nationale','PRODUITS CHIMIQUES',0,0,682,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1231,'DCI001231','local','GAINE DE STERILISATION','nationale','PRODUITS CHIMIQUES',0,0,682,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1232,'DCI001232','local','GAINE DE STERILISATION','nationale','PRODUITS CHIMIQUES',0,0,682,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1233,'DCI001233','local','GAINE DE STERILISATION','nationale','PRODUITS CHIMIQUES',0,0,682,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1234,'DCI001234','local','MIDAZOLAM','nationale','HYPNOTIQUES',0,0,22550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1235,'DCI001235','local','DEXAMETHASONE/SALICYLAMIDE','nationale','ANALGES. ANTIRHUMATISMAUX EXTERNES BAUMES REVULSIF',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1236,'DCI001236','local','ANAKINRA','nationale','ANTIRHUMATISMAUX DIVERS',0,0,3300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1237,'DCI001237','local','TIGECYCLINE','nationale','CYCLINES',0,0,13200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1238,'DCI001238','local','SEVELAMER CHLORHYDRATE','nationale','METABOLISME-NUTRITION-DIABETE',0,0,13000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1239,'DCI001239','local','GEL HYDRO-ALCOOLIQUE','nationale','PRODUITS CHIMIQUES',0,0,28490,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1240,'DCI001240','local','AZITHROMYCINE','nationale','INFECTIOLOGIE',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1241,'DCI001241','local','HYDROXYCHLOROQUINE','nationale','ANTI-PALUDEENS',0,0,176000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1242,'DCI001242','local','SOFOSBUVIR/DACLATASVIR','nationale','ANTIVIRAUX',0,0,110000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1243,'DCI001243','local','OMALIZUMAB','nationale','BRONCHODILATATEURS & ANTI-ASTHMATIQUES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1244,'DCI001244','local','AZITHROMYCINE','nationale','INFECTIOLOGIE',0,0,25300,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1245,'DCI001245','local','BERACTANT','nationale','MEDICAMENTS DES AFFECTIONS RESPIRATOIRES',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1246,'DCI001246','local','NILOTINIB','nationale','DIVERS',0,0,3696,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1247,'DCI001247','local','PROPRANOLOL','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1248,'DCI001248','local','THALIDOMIDE','nationale','DIVERS',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1249,'DCI001249','local','DESINFECTANT PAR VOIE AERIENNE PAR PULVERISATION','nationale','PRODUITS CHIMIQUES',0,0,4400,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1250,'DCI001250','local','ERIBULINE','nationale','CYTOSTATIQUES',0,0,650,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1251,'DCI001251','local','SOLUTION POUR IRRIGATION','nationale',NULL,0,0,2200,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1252,'DCI001252','local','KG70 CVVHDF8','nationale',NULL,0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1253,'DCI001253','local','MUITIBIC','nationale',NULL,0,0,880,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1254,'DCI001254','local','KG70 CVVHDF4','nationale',NULL,0,0,440,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1255,'DCI001255','local','DOLUTEGRAVIR','nationale','ANTIVIRAUX',0,0,110000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1256,'DCI001256','local','ARTEMETHER ET LUMEFANTRINE','nationale','INFECTIOLOGIE',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1257,'DCI001257','local','TACROLIMUS','nationale','IMMUNOSUPPRESSEURS',0,0,5500,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1258,'DCI001258','local','APREPITANT','nationale','DIVERS',0,0,1320,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1259,'DCI001259','local','ACETATE DE GLATIRAMERE','nationale','ANTIVIRAUX',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1260,'DCI001260','local','IOHEXOL','nationale','OPACIFIANTS IODES',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1261,'DCI001261','local','LAIT SANS PHENYLALANINE','nationale','LAITS & FARINES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1262,'DCI001262','local','RIZ HYPO PROTIDIQUE','nationale','LAITS & FARINES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1263,'DCI001263','local','VACCIN ANTI-GRIPPAL','nationale','VACCINS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1264,'DCI001264','local','VACCIN ANTI-MENINGOCOCCIQUE POLYOSIDES A+C','nationale','VACCINS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1265,'DCI001265','local','DIMETHYL FUMARATE','nationale','ANTIVIRAUX',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1266,'DCI001266','local','DIMETHYL FUMARATE','nationale','ANTIVIRAUX',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1267,'DCI001267','local','FARINE HYPOPROTIDIQUE + LEVURE DESHYDRATEE','nationale','LAITS & FARINES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1268,'DCI001268','local','DARUNAVIR','nationale','ANTIVIRAUX',0,0,66000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1269,'DCI001269','local','MIDI CVVHDF(10 ET 30 KG)','nationale',NULL,0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1270,'DCI001270','local','KG 10&gt;PEAD CRRT/SKUF','nationale',NULL,0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1271,'DCI001271','local','KG10&lt;MPS 1 DRY16','nationale',NULL,0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1272,'DCI001272','local','PLASMAPHERESE MPS 2 DRY16','nationale',NULL,0,0,550,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1273,'DCI001273','local','APIXABAN','nationale','ANTICOAGULANTS ORAUX',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1274,'DCI001274','local','APIXABAN','nationale','ANTICOAGULANTS ORAUX',0,0,6600,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1275,'DCI001275','local','FAMPRIDINE','nationale','METABOLISME-NUTRITION-DIABETE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1276,'DCI001276','local','PEGFILGRASTIM','nationale','DIVERS',0,0,1100,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1277,'DCI001277','local','CUPULE EN CAOUTCHOU','nationale','STOMATOLOGIE',0,0,3850,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1278,'DCI001278','local','POINTE ABSORBANTES','nationale','STOMATOLOGIE',0,0,22,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1279,'DCI001279','local','LUBRIFIANT','nationale','STOMATOLOGIE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1280,'DCI001280','local','COFFRET A DIGUE','nationale','STOMATOLOGIE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1281,'DCI001281','local','MEULETTE METALIQUE POUR FRAISE RESINE','nationale','STOMATOLOGIE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1282,'DCI001282','local','RESINE A PRISE RETARD','nationale','STOMATOLOGIE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1283,'DCI001283','local','MEULETTES METALIQUE POUR FRAISE RESINE TUNGESTEN','nationale','STOMATOLOGIE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1284,'DCI001284','local','FIL RECTANGULAIRE DUR ELASTIQUE','nationale','STOMATOLOGIE',0,0,220,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1285,'DCI001285','local','CARBOXYMALTOSE','nationale','ANTI-ANEMIQUES',0,0,2805,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1286,'DCI001286','local','POINTE SILICONNEES DE POLISSAGE','nationale','STOMATOLOGIE',0,0,330,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1287,'DCI001287','local','FORET DE GATES','nationale','STOMATOLOGIE',0,0,77,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1288,'DCI001288','local','MICRO 10 OU GLUTASSEPT','nationale','PRODUITS CHIMIQUES',0,0,77,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1289,'DCI001289','local','PATE HYPOPROTIDIQUE','nationale','LAITS & FARINES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1290,'DCI001290','local','DORAVIRINE/LAMIVUDINE/TENOFOVIR','nationale','ANTIVIRAUX',0,0,11000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1291,'DCI001291','local','TENOFOVIR/EMTRICITABINE/EFAVIRENZ','nationale','ANTIVIRAUX',0,0,33000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1292,'DCI001292','local','VALGANCICLOVIR','nationale','ANTIVIRAUX',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1293,'DCI001293','local','DORAVIRINE','nationale','ANTIVIRAUX',0,0,33000,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1294,'DCI001294','local','POLYVIDONE IODEE','nationale','ANTISEPTIQUES',0,0,2640,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1295,'DCI001295','local','IBRUTINIB','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1296,'DCI001296','local','EAU DISTILLEE STERILE 500ML','nationale',NULL,0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1297,'DCI001297','local','POLYVIDONE IODEE','nationale','ANTISEPTIQUES',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1298,'DCI001298','local','FINGOLIMOD','nationale','ANTIVIRAUX',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1299,'DCI001299','local','PALIVIZUMAB','nationale','MEDICAMENTS DES AFFECTIONS RESPIRATOIRES',0,0,275,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1300,'DCI001300','local','OCRELIZUMAB','nationale','INFECTIOLOGIE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1301,'DCI001301','local','EFMOROCTOCOG ALFA','nationale','FACTEURS SANGUINS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1302,'DCI001302','local','EFMOROCTOCOG ALFA','nationale','FACTEURS SANGUINS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1303,'DCI001303','local','EFMOROCTOCOG ALFA','nationale','FACTEURS SANGUINS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1304,'DCI001304','local','CARFILZOMIB','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1305,'DCI001305','local','BLINATUMOMAB','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1306,'DCI001306','local','ENZALUTAMIDE','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1307,'DCI001307','local','VISMODEGIB','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1308,'DCI001308','local','PEMBROLIZUMAB','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1309,'DCI001309','local','PERTUZUMAB','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1310,'DCI001310','local','BRENTUXIMAB VEDOTIN','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1311,'DCI001311','local','NIVOLUMAB','nationale','DIVERS',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41'),(1312,'DCI001312','local','TRASTUZUMAB/EMTANSINE','nationale','CANCEROLOGIE',0,0,0,NULL,'2026-05-25 10:38:29','2026-05-25 11:42:41');
/*!40000 ALTER TABLE `dci` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deaths`
--

DROP TABLE IF EXISTS `deaths`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deaths` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `admission_id` bigint unsigned NOT NULL,
  `patient_id` bigint unsigned NOT NULL,
  `date_deces` timestamp NOT NULL,
  `cause` text COLLATE utf8mb4_unicode_ci,
  `declared_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `deaths_declared_by_foreign` (`declared_by`),
  KEY `deaths_admission_id_index` (`admission_id`),
  KEY `deaths_patient_id_index` (`patient_id`),
  CONSTRAINT `deaths_admission_id_foreign` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `deaths_declared_by_foreign` FOREIGN KEY (`declared_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `deaths_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deaths`
--

LOCK TABLES `deaths` WRITE;
/*!40000 ALTER TABLE `deaths` DISABLE KEYS */;
/*!40000 ALTER TABLE `deaths` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `diagnosis_catalog`
--

DROP TABLE IF EXISTS `diagnosis_catalog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diagnosis_catalog` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `chapter` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `diagnosis_catalog_code_index` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diagnosis_catalog`
--

LOCK TABLES `diagnosis_catalog` WRITE;
/*!40000 ALTER TABLE `diagnosis_catalog` DISABLE KEYS */;
/*!40000 ALTER TABLE `diagnosis_catalog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discharge_modes`
--

DROP TABLE IF EXISTS `discharge_modes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discharge_modes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `discharge_modes_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discharge_modes`
--

LOCK TABLES `discharge_modes` WRITE;
/*!40000 ALTER TABLE `discharge_modes` DISABLE KEYS */;
INSERT INTO `discharge_modes` VALUES (1,'normal','Sortie normale','2026-05-18 17:05:52','2026-05-18 17:05:52'),(2,'evacuation','Ã‰vacuation','2026-05-18 17:05:52','2026-05-18 17:05:52'),(3,'deces','DÃ©cÃ¨s','2026-05-18 17:05:52','2026-05-18 17:05:52'),(4,'permission','Permission','2026-05-18 17:05:52','2026-05-18 17:05:52'),(5,'fugue','Fugue','2026-05-18 17:05:52','2026-05-18 17:05:52'),(6,'transfert','Transfert','2026-05-18 17:05:52','2026-05-18 17:05:52');
/*!40000 ALTER TABLE `discharge_modes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discharges`
--

DROP TABLE IF EXISTS `discharges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discharges` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `admission_id` bigint unsigned NOT NULL,
  `discharge_mode_id` bigint unsigned DEFAULT NULL,
  `date_medical` timestamp NULL DEFAULT NULL,
  `date_administrative` timestamp NULL DEFAULT NULL,
  `doctor_id` bigint unsigned DEFAULT NULL,
  `diagnostic_sortie` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `discharges_discharge_mode_id_foreign` (`discharge_mode_id`),
  KEY `discharges_doctor_id_foreign` (`doctor_id`),
  KEY `discharges_admission_id_index` (`admission_id`),
  CONSTRAINT `discharges_admission_id_foreign` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `discharges_discharge_mode_id_foreign` FOREIGN KEY (`discharge_mode_id`) REFERENCES `discharge_modes` (`id`) ON DELETE SET NULL,
  CONSTRAINT `discharges_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discharges`
--

LOCK TABLES `discharges` WRITE;
/*!40000 ALTER TABLE `discharges` DISABLE KEYS */;
/*!40000 ALTER TABLE `discharges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor_shift_assignments`
--

DROP TABLE IF EXISTS `doctor_shift_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor_shift_assignments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `service_id` bigint unsigned NOT NULL,
  `borne_id` bigint unsigned NOT NULL,
  `box_id` bigint unsigned DEFAULT NULL,
  `day_of_week` json NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `assigned_by` bigint unsigned NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `doctor_shift_assignments_borne_id_foreign` (`borne_id`),
  KEY `doctor_shift_assignments_assigned_by_foreign` (`assigned_by`),
  KEY `doctor_shift_assignments_service_id_borne_id_index` (`service_id`,`borne_id`),
  KEY `doctor_shift_assignments_user_id_is_active_index` (`user_id`,`is_active`),
  KEY `doctor_shift_assignments_box_id_foreign` (`box_id`),
  CONSTRAINT `doctor_shift_assignments_assigned_by_foreign` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `doctor_shift_assignments_borne_id_foreign` FOREIGN KEY (`borne_id`) REFERENCES `bornes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `doctor_shift_assignments_box_id_foreign` FOREIGN KEY (`box_id`) REFERENCES `boxes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `doctor_shift_assignments_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE,
  CONSTRAINT `doctor_shift_assignments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor_shift_assignments`
--

LOCK TABLES `doctor_shift_assignments` WRITE;
/*!40000 ALTER TABLE `doctor_shift_assignments` DISABLE KEYS */;
INSERT INTO `doctor_shift_assignments` VALUES (1,4,3,1,1,'[\"lundi\", \"mardi\", \"mercredi\", \"jeudi\", \"vendredi\"]','08:00:00','16:00:00',3,1,'2026-05-15 18:07:45','2026-05-15 18:07:45');
/*!40000 ALTER TABLE `doctor_shift_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dotation_service`
--

DROP TABLE IF EXISTS `dotation_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dotation_service` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `service_id` bigint unsigned NOT NULL,
  `produit_id` bigint unsigned NOT NULL,
  `type` enum('usuelle','psychotrope','stupefiant') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'usuelle',
  `qte_allouee` int NOT NULL DEFAULT '0',
  `qte_utilisee` int NOT NULL DEFAULT '0',
  `date_dotation` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `dotation_service_service_id_produit_id_date_dotation_unique` (`service_id`,`produit_id`,`date_dotation`),
  KEY `dotation_service_produit_id_foreign` (`produit_id`),
  CONSTRAINT `dotation_service_produit_id_foreign` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`) ON DELETE CASCADE,
  CONSTRAINT `dotation_service_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dotation_service`
--

LOCK TABLES `dotation_service` WRITE;
/*!40000 ALTER TABLE `dotation_service` DISABLE KEYS */;
/*!40000 ALTER TABLE `dotation_service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `establishment_types`
--

DROP TABLE IF EXISTS `establishment_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `establishment_types` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `label` varchar(135) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `establishment_types_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `establishment_types`
--

LOCK TABLES `establishment_types` WRITE;
/*!40000 ALTER TABLE `establishment_types` DISABLE KEYS */;
INSERT INTO `establishment_types` VALUES (1,'EPH','Établissement Public Hospitalier','2026-05-13 21:15:50','2026-05-13 21:15:50'),(2,'CHU','Centre Hospitalo-Universitaire','2026-05-13 21:15:50','2026-05-13 21:15:50'),(3,'EHS','Établissement Hospitalier Spécialisé','2026-05-13 21:15:51','2026-05-13 21:15:51'),(4,'EPSP','Établissement Public de Santé de Proximité','2026-05-13 21:15:51','2026-05-13 21:15:51'),(5,'EHU','Établissement Hospitalier Universitaire','2026-05-13 21:15:51','2026-05-13 21:15:51'),(6,'Clinique privée','Clinique privée','2026-05-13 21:15:51','2026-05-13 21:15:51'),(7,'Polyclinique','Polyclinique','2026-05-13 21:15:51','2026-05-13 21:15:51'),(8,'Centre de santé','Centre de santé','2026-05-13 21:15:51','2026-05-13 21:15:51');
/*!40000 ALTER TABLE `establishment_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `establishment_units`
--

DROP TABLE IF EXISTS `establishment_units`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `establishment_units` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `service_id` bigint unsigned DEFAULT NULL,
  `name` varchar(135) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_type` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `establishment_units_establishment_id_index` (`establishment_id`),
  KEY `establishment_units_service_id_foreign` (`service_id`),
  CONSTRAINT `establishment_units_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `establishment_units_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `establishment_units`
--

LOCK TABLES `establishment_units` WRITE;
/*!40000 ALTER TABLE `establishment_units` DISABLE KEYS */;
INSERT INTO `establishment_units` VALUES (1,3,'Cote Femme',NULL,'2026-05-17 23:11:36','2026-05-17 23:11:36',1),(2,3,'Cote Homme',NULL,'2026-05-17 23:11:36','2026-05-17 23:11:36',1),(3,3,'Cote Pediatrie',NULL,'2026-05-17 23:11:36','2026-05-17 23:11:36',1);
/*!40000 ALTER TABLE `establishment_units` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `establishments`
--

DROP TABLE IF EXISTS `establishments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `establishments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(96) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_ar` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `establishment_type_id` bigint unsigned NOT NULL,
  `province_id` bigint unsigned NOT NULL,
  `municipality_id` bigint unsigned DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fax` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `directeur` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` enum('seeded','custom') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'seeded',
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_by` bigint unsigned DEFAULT NULL,
  `admin_user_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `establishments_slug_unique` (`slug`),
  KEY `establishments_establishment_type_id_foreign` (`establishment_type_id`),
  KEY `establishments_municipality_id_foreign` (`municipality_id`),
  KEY `establishments_created_by_foreign` (`created_by`),
  KEY `establishments_province_id_establishment_type_id_index` (`province_id`,`establishment_type_id`),
  KEY `establishments_admin_user_id_foreign` (`admin_user_id`),
  CONSTRAINT `establishments_admin_user_id_foreign` FOREIGN KEY (`admin_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `establishments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  CONSTRAINT `establishments_establishment_type_id_foreign` FOREIGN KEY (`establishment_type_id`) REFERENCES `establishment_types` (`id`),
  CONSTRAINT `establishments_municipality_id_foreign` FOREIGN KEY (`municipality_id`) REFERENCES `municipalities` (`id`),
  CONSTRAINT `establishments_province_id_foreign` FOREIGN KEY (`province_id`) REFERENCES `provinces` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=148 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `establishments`
--

LOCK TABLES `establishments` WRITE;
/*!40000 ALTER TABLE `establishments` DISABLE KEYS */;
INSERT INTO `establishments` VALUES (1,'chu-constantine','CHU Ibn Badis Constantine',NULL,2,25,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,2,'2026-05-13 21:15:51','2026-05-14 08:51:42',NULL),(2,'ehs-daksi','EHS Daksi',NULL,3,25,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(3,'eph-didouche','EPH Didouche Mourad',NULL,1,25,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(4,'eph-el-khroub','EPH Mohamed Boudiaf El Khroub',NULL,1,25,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(5,'ehs-mere-enfant','EHS Mère et Enfant Sidi Mabrouk',NULL,3,25,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(6,'epsp-constantine','EPSP Constantine',NULL,4,25,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(7,'clinique-debussy','Clinique Debussy',NULL,6,25,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(8,'poly-ali-mendjeli','Polyclinique Ali Mendjeli',NULL,7,25,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(9,'cs-zighoud','Centre de santé Zighoud Youcef',NULL,8,25,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(10,'chu-mustapha','CHU Mustapha Pacha',NULL,2,16,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(11,'ehu-oran-alger','EHU 1er Novembre Oran (antenne Alger)',NULL,5,16,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(12,'eph-kouba','EPH Kouba',NULL,1,16,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(13,'eph-el-harrach','EPH El Harrach',NULL,1,16,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(14,'ehs-ait-idir','EHS Aït Idir',NULL,3,16,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(15,'eph-bab-el-oued','EPH Bab El Oued',NULL,1,16,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(16,'eph-birtraria','EPH Birtraria',NULL,1,16,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(17,'ehs-drid-hocine','EHS Drid Hocine',NULL,3,16,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(18,'eph-rouiba','EPH Rouiba',NULL,1,16,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(19,'epsp-draria','EPSP Draria',NULL,4,16,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(20,'clinique-alger-centre','Clinique El Azhar',NULL,6,16,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(21,'poly-bab-ezzouar','Polyclinique Bab Ezzouar',NULL,7,16,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(22,'cs-hussein-dey','Centre de santé Hussein Dey',NULL,8,16,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(23,'chu-oran','CHU Oran',NULL,2,31,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(24,'ehu-oran','EHU 1er Novembre 1954 Oran',NULL,5,31,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(25,'eph-ain-turck','EPH Aïn El Türck',NULL,1,31,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(26,'eph-oran-hai','EPH Haï Sabah',NULL,1,31,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(27,'ehs-canastel','EHS Canastel (psychiatrie)',NULL,3,31,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(28,'epsp-oran','EPSP Oran',NULL,4,31,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(29,'clinique-oran','Clinique Les Sources',NULL,6,31,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(30,'poly-es-senia','Polyclinique Es-Sénia',NULL,7,31,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(31,'chu-annaba','CHU Ibn Rochd Annaba',NULL,2,23,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(32,'eph-el-bouni','EPH El Bouni',NULL,1,23,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(33,'ehs-annaba-cardio','EHS Cardiologie Annaba',NULL,3,23,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(34,'epsp-annaba','EPSP Annaba',NULL,4,23,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(35,'clinique-seybouse','Clinique Seybouse',NULL,6,23,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(36,'chu-setif','CHU Sétif',NULL,2,19,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(37,'eph-ain-oulmene','EPH Aïn Oulmène',NULL,1,19,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(38,'eph-el-eulma','EPH El Eulma',NULL,1,19,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(39,'ehs-setif-neuro','EHS Neurochirurgie Sétif',NULL,3,19,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(40,'epsp-setif','EPSP Sétif',NULL,4,19,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(41,'chu-batna','CHU Batna',NULL,2,5,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(42,'eph-barika','EPH Barika',NULL,1,5,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(43,'eph-arris','EPH Arris',NULL,1,5,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(44,'epsp-batna','EPSP Batna',NULL,4,5,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(45,'chu-blida','CHU Frantz Fanon Blida',NULL,2,9,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(46,'eph-boufarik','EPH Boufarik',NULL,1,9,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(47,'ehs-blida-psychiatrie','EHS Psychiatrie Blida',NULL,3,9,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(48,'epsp-blida','EPSP Blida',NULL,4,9,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(49,'chu-tizi-ouzou','CHU Nedir Mohamed Tizi Ouzou',NULL,2,15,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(50,'eph-azazga','EPH Azazga',NULL,1,15,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(51,'eph-ain-el-hammam','EPH Aïn El Hammam',NULL,1,15,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(52,'epsp-tizi-ouzou','EPSP Tizi Ouzou',NULL,4,15,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(53,'chu-bejaia','CHU Khelil Amrane Béjaïa',NULL,2,6,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(54,'eph-akbou','EPH Akbou',NULL,1,6,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(55,'eph-kherrata','EPH Kherrata',NULL,1,6,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(56,'epsp-bejaia','EPSP Béjaïa',NULL,4,6,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(57,'chu-tlemcen','CHU Tlemcen',NULL,2,13,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(58,'eph-ghazaouet','EPH Ghazaouet',NULL,1,13,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(59,'eph-maghnia','EPH Maghnia',NULL,1,13,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(60,'epsp-tlemcen','EPSP Tlemcen',NULL,4,13,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(61,'eph-biskra','EPH Bachir Bennacer Biskra',NULL,1,7,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(62,'eph-tolga','EPH Tolga',NULL,1,7,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(63,'epsp-biskra','EPSP Biskra',NULL,4,7,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(64,'eph-skikda','EPH Skikda',NULL,1,21,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(65,'epsp-skikda','EPSP Skikda',NULL,4,21,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(66,'eph-medea','EPH Médéa',NULL,1,26,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(67,'epsp-medea','EPSP Médéa',NULL,4,26,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(68,'eph-djelfa','EPH Djelfa',NULL,1,17,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(69,'epsp-djelfa','EPSP Djelfa',NULL,4,17,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(70,'eph-msila','EPH M\'Sila',NULL,1,28,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(71,'epsp-msila','EPSP M\'Sila',NULL,4,28,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(72,'eph-ouargla','EPH Mohamed Boudiaf Ouargla',NULL,1,30,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(73,'epsp-ouargla','EPSP Ouargla',NULL,4,30,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(74,'eph-guelma','EPH Guelma',NULL,1,24,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(75,'epsp-guelma','EPSP Guelma',NULL,4,24,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(76,'eph-mila','EPH Mila',NULL,1,43,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(77,'epsp-mila','EPSP Mila',NULL,4,43,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(78,'eph-jijel','EPH Mohammed Seddik Benyahia Jijel',NULL,1,18,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(79,'epsp-jijel','EPSP Jijel',NULL,4,18,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(80,'eph-thenia','EPH Thénia',NULL,1,35,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(81,'epsp-boumerdes','EPSP Boumerdès',NULL,4,35,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(82,'eph-bouira','EPH Bouira',NULL,1,10,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(83,'epsp-bouira','EPSP Bouira',NULL,4,10,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(84,'eph-mostaganem','EPH Che Guevara Mostaganem',NULL,1,27,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(85,'epsp-mostaganem','EPSP Mostaganem',NULL,4,27,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(86,'chu-sba','CHU Sidi Bel Abbès',NULL,2,22,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(87,'eph-sba','EPH Sidi Bel Abbès',NULL,1,22,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(88,'eph-tiaret','EPH Youssef Damerdji Tiaret',NULL,1,14,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(89,'epsp-tiaret','EPSP Tiaret',NULL,4,14,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(90,'eph-saida','EPH Ahmed Medeghri Saïda',NULL,1,20,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(91,'epsp-saida','EPSP Saïda',NULL,4,20,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(92,'eph-mascara','EPH Meslem Tayeb Mascara',NULL,1,29,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(93,'epsp-mascara','EPSP Mascara',NULL,4,29,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(94,'eph-oeb','EPH Oum El Bouaghi',NULL,1,4,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(95,'epsp-oeb','EPSP Oum El Bouaghi',NULL,4,4,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(96,'eph-tebessa','EPH Tébessa',NULL,1,12,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(97,'epsp-tebessa','EPSP Tébessa',NULL,4,12,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(98,'eph-khenchela','EPH Khenchela',NULL,1,40,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(99,'epsp-khenchela','EPSP Khenchela',NULL,4,40,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(100,'eph-souk-ahras','EPH Souk Ahras',NULL,1,41,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(101,'epsp-souk-ahras','EPSP Souk Ahras',NULL,4,41,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(102,'eph-bba','EPH Bordj Bou Arréridj',NULL,1,34,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(103,'epsp-bba','EPSP Bordj Bou Arréridj',NULL,4,34,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(104,'eph-el-tarf','EPH El Tarf',NULL,1,36,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(105,'epsp-el-tarf','EPSP El Tarf',NULL,4,36,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(106,'eph-tipaza','EPH Tipaza',NULL,1,42,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(107,'epsp-tipaza','EPSP Tipaza',NULL,4,42,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(108,'eph-ain-defla','EPH Aïn Defla',NULL,1,44,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(109,'epsp-ain-defla','EPSP Aïn Defla',NULL,4,44,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(110,'eph-ain-temouchent','EPH Aïn Témouchent',NULL,1,46,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(111,'epsp-ain-temouchent','EPSP Aïn Témouchent',NULL,4,46,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(112,'eph-relizane','EPH Relizane',NULL,1,48,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(113,'epsp-relizane','EPSP Relizane',NULL,4,48,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(114,'eph-ghardaia','EPH Ghardaïa',NULL,1,47,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(115,'epsp-ghardaia','EPSP Ghardaïa',NULL,4,47,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(116,'eph-laghouat','EPH Laghouat',NULL,1,3,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(117,'epsp-laghouat','EPSP Laghouat',NULL,4,3,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(118,'eph-adrar','EPH Adrar',NULL,1,1,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(119,'epsp-adrar','EPSP Adrar',NULL,4,1,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(120,'eph-bechar','EPH Béchar',NULL,1,8,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(121,'epsp-bechar','EPSP Béchar',NULL,4,8,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(122,'eph-tamanrasset','EPH Tamanrasset',NULL,1,11,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(123,'epsp-tamanrasset','EPSP Tamanrasset',NULL,4,11,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(124,'eph-naama','EPH Naâma',NULL,1,45,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(125,'epsp-naama','EPSP Naâma',NULL,4,45,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(126,'eph-el-bayadh','EPH El Bayadh',NULL,1,32,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(127,'epsp-el-bayadh','EPSP El Bayadh',NULL,4,32,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(128,'eph-illizi','EPH Illizi',NULL,1,33,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(129,'epsp-illizi','EPSP Illizi',NULL,4,33,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(130,'eph-tissemsilt','EPH Tissemsilt',NULL,1,38,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(131,'epsp-tissemsilt','EPSP Tissemsilt',NULL,4,38,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(132,'eph-el-oued','EPH El Oued',NULL,1,39,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(133,'epsp-el-oued','EPSP El Oued',NULL,4,39,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(134,'eph-tindouf','EPH Tindouf',NULL,1,37,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(135,'epsp-tindouf','EPSP Tindouf',NULL,4,37,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(136,'eph-chlef','EPH Chlef',NULL,1,2,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(137,'epsp-chlef','EPSP Chlef',NULL,4,2,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(138,'eph-el-mghair','EPH El M\'Ghair',NULL,1,49,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(139,'eph-el-meniaa','EPH El Meniaa',NULL,1,50,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(140,'eph-ouled-djellal','EPH Ouled Djellal',NULL,1,51,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(141,'eph-bbm','EPH Bordj Badji Mokhtar',NULL,1,52,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(142,'eph-beni-abbes','EPH Béni Abbès',NULL,1,53,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(143,'eph-timimoun','EPH Timimoun',NULL,1,54,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:51','2026-05-13 21:15:51',NULL),(144,'eph-touggourt','EPH Touggourt',NULL,1,55,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:52','2026-05-13 21:15:52',NULL),(145,'eph-djanet','EPH Djanet',NULL,1,56,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:52','2026-05-13 21:15:52',NULL),(146,'eph-in-salah','EPH In Salah',NULL,1,57,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:52','2026-05-13 21:15:52',NULL),(147,'eph-in-guezzam','EPH In Guezzam',NULL,1,58,NULL,NULL,NULL,NULL,NULL,NULL,'seeded','active',NULL,NULL,'2026-05-13 21:15:52','2026-05-13 21:15:52',NULL);
/*!40000 ALTER TABLE `establishments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
INSERT INTO `failed_jobs` VALUES (1,'1aead5a5-2871-4060-9244-c259cfa6557e','redis','default','{\"uuid\":\"1aead5a5-2871-4060-9244-c259cfa6557e\",\"timeout\":null,\"maxExceptions\":null,\"id\":\"oASrAftKUsKk7zs7sUxkhupEsFugy2zF\",\"displayName\":\"App\\\\Events\\\\ExamRequested\",\"backoff\":null,\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"createdAt\":1779858570,\"failOnTimeout\":false,\"deleteWhenMissingModels\":false,\"retryUntil\":null,\"data\":{\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:24:\\\"App\\\\Events\\\\ExamRequested\\\":2:{s:6:\\\"module\\\";s:9:\\\"radiology\\\";s:7:\\\"payload\\\";O:29:\\\"Illuminate\\\\Support\\\\Collection\\\":2:{s:8:\\\"\\u0000*\\u0000items\\\";a:1:{i:0;O:41:\\\"App\\\\Modules\\\\Radiology\\\\Models\\\\RadioDemande\\\":33:{s:13:\\\"\\u0000*\\u0000connection\\\";s:5:\\\"mysql\\\";s:8:\\\"\\u0000*\\u0000table\\\";s:13:\\\"radio_demande\\\";s:13:\\\"\\u0000*\\u0000primaryKey\\\";s:2:\\\"id\\\";s:10:\\\"\\u0000*\\u0000keyType\\\";s:3:\\\"int\\\";s:12:\\\"incrementing\\\";b:1;s:7:\\\"\\u0000*\\u0000with\\\";a:0:{}s:12:\\\"\\u0000*\\u0000withCount\\\";a:0:{}s:19:\\\"preventsLazyLoading\\\";b:0;s:10:\\\"\\u0000*\\u0000perPage\\\";i:15;s:6:\\\"exists\\\";b:1;s:18:\\\"wasRecentlyCreated\\\";b:1;s:28:\\\"\\u0000*\\u0000escapeWhenCastingToString\\\";b:0;s:13:\\\"\\u0000*\\u0000attributes\\\";a:10:{s:15:\\\"consultation_id\\\";i:7;s:12:\\\"admission_id\\\";N;s:22:\\\"radiology_exam_type_id\\\";i:4;s:7:\\\"urgency\\\";s:7:\\\"normale\\\";s:6:\\\"status\\\";s:7:\\\"pending\\\";s:5:\\\"notes\\\";N;s:12:\\\"requested_by\\\";i:4;s:10:\\\"updated_at\\\";s:19:\\\"2026-05-27 05:09:28\\\";s:10:\\\"created_at\\\";s:19:\\\"2026-05-27 05:09:28\\\";s:2:\\\"id\\\";i:4;}s:11:\\\"\\u0000*\\u0000original\\\";a:10:{s:15:\\\"consultation_id\\\";i:7;s:12:\\\"admission_id\\\";N;s:22:\\\"radiology_exam_type_id\\\";i:4;s:7:\\\"urgency\\\";s:7:\\\"normale\\\";s:6:\\\"status\\\";s:7:\\\"pending\\\";s:5:\\\"notes\\\";N;s:12:\\\"requested_by\\\";i:4;s:10:\\\"updated_at\\\";s:19:\\\"2026-05-27 05:09:28\\\";s:10:\\\"created_at\\\";s:19:\\\"2026-05-27 05:09:28\\\";s:2:\\\"id\\\";i:4;}s:10:\\\"\\u0000*\\u0000changes\\\";a:0:{}s:11:\\\"\\u0000*\\u0000previous\\\";a:0:{}s:8:\\\"\\u0000*\\u0000casts\\\";a:1:{s:12:\\\"scheduled_at\\\";s:8:\\\"datetime\\\";}s:17:\\\"\\u0000*\\u0000classCastCache\\\";a:0:{}s:21:\\\"\\u0000*\\u0000attributeCastCache\\\";a:0:{}s:13:\\\"\\u0000*\\u0000dateFormat\\\";N;s:10:\\\"\\u0000*\\u0000appends\\\";a:0:{}s:19:\\\"\\u0000*\\u0000dispatchesEvents\\\";a:0:{}s:14:\\\"\\u0000*\\u0000observables\\\";a:0:{}s:12:\\\"\\u0000*\\u0000relations\\\";a:0:{}s:10:\\\"\\u0000*\\u0000touches\\\";a:0:{}s:27:\\\"\\u0000*\\u0000relationAutoloadCallback\\\";N;s:26:\\\"\\u0000*\\u0000relationAutoloadContext\\\";N;s:10:\\\"timestamps\\\";b:1;s:13:\\\"usesUniqueIds\\\";b:0;s:9:\\\"\\u0000*\\u0000hidden\\\";a:0:{}s:10:\\\"\\u0000*\\u0000visible\\\";a:0:{}s:11:\\\"\\u0000*\\u0000fillable\\\";a:8:{i:0;s:15:\\\"consultation_id\\\";i:1;s:12:\\\"admission_id\\\";i:2;s:22:\\\"radiology_exam_type_id\\\";i:3;s:7:\\\"urgency\\\";i:4;s:6:\\\"status\\\";i:5;s:12:\\\"scheduled_at\\\";i:6;s:5:\\\"notes\\\";i:7;s:12:\\\"requested_by\\\";}s:10:\\\"\\u0000*\\u0000guarded\\\";a:1:{i:0;s:1:\\\"*\\\";}}}s:28:\\\"\\u0000*\\u0000escapeWhenCastingToString\\\";b:0;}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"batchId\":null},\"delay\":null,\"attempts\":2}','Illuminate\\Broadcasting\\BroadcastException: Pusher error: cURL error 7: Failed to connect to localhost port 8080 after 0 ms: Could not connect to server (see https://curl.haxx.se/libcurl/c/libcurl-errors.html) for http://localhost:8080/apps/healthmap-app/events?auth_key=healthmap-key-local&auth_timestamp=1779858571&auth_version=1.0&body_md5=b65525ef0cb6de1053edd5178f4e441e&auth_signature=fd400f4a17756c39dcc1ae13804f02b90f25d44852e231d3fd9ca756c2153f57. in /var/www/vendor/laravel/framework/src/Illuminate/Broadcasting/Broadcasters/PusherBroadcaster.php:171\nStack trace:\n#0 /var/www/vendor/laravel/framework/src/Illuminate/Broadcasting/BroadcastEvent.php(107): Illuminate\\Broadcasting\\Broadcasters\\PusherBroadcaster->broadcast(Object(Illuminate\\Support\\Collection), \'App\\\\Events\\\\Exam...\', Array)\n#1 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Broadcasting\\BroadcastEvent->handle(Object(Illuminate\\Broadcasting\\BroadcastManager))\n#2 /var/www/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#3 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#4 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#5 /var/www/vendor/laravel/framework/src/Illuminate/Container/Container.php(799): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#6 /var/www/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(136): Illuminate\\Container\\Container->call(Array)\n#7 /var/www/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}(Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#8 /var/www/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#9 /var/www/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(140): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#10 /var/www/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(134): Illuminate\\Bus\\Dispatcher->dispatchNow(Object(Illuminate\\Broadcasting\\BroadcastEvent), false)\n#11 /var/www/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}(Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#12 /var/www/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#13 /var/www/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(127): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#14 /var/www/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(68): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware(Object(Illuminate\\Queue\\Jobs\\RedisJob), Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#15 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call(Object(Illuminate\\Queue\\Jobs\\RedisJob), Array)\n#16 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(502): Illuminate\\Queue\\Jobs\\Job->fire()\n#17 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(450): Illuminate\\Queue\\Worker->process(\'redis\', Object(Illuminate\\Queue\\Jobs\\RedisJob), Object(Illuminate\\Queue\\WorkerOptions))\n#18 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(215): Illuminate\\Queue\\Worker->runJob(Object(Illuminate\\Queue\\Jobs\\RedisJob), \'redis\', Object(Illuminate\\Queue\\WorkerOptions))\n#19 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(148): Illuminate\\Queue\\Worker->daemon(\'redis\', \'default\', Object(Illuminate\\Queue\\WorkerOptions))\n#20 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(131): Illuminate\\Queue\\Console\\WorkCommand->runWorker(\'redis\', \'default\')\n#21 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#22 /var/www/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#23 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#24 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#25 /var/www/vendor/laravel/framework/src/Illuminate/Container/Container.php(799): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#26 /var/www/vendor/laravel/framework/src/Illuminate/Console/Command.php(280): Illuminate\\Container\\Container->call(Array)\n#27 /var/www/vendor/symfony/console/Command/Command.php(341): Illuminate\\Console\\Command->execute(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#28 /var/www/vendor/laravel/framework/src/Illuminate/Console/Command.php(249): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#29 /var/www/vendor/symfony/console/Application.php(1117): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#30 /var/www/vendor/symfony/console/Application.php(356): Symfony\\Component\\Console\\Application->doRunCommand(Object(Illuminate\\Queue\\Console\\WorkCommand), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#31 /var/www/vendor/symfony/console/Application.php(195): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#32 /var/www/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#33 /var/www/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#34 /var/www/artisan(16): Illuminate\\Foundation\\Application->handleCommand(Object(Symfony\\Component\\Console\\Input\\ArgvInput))\n#35 {main}','2026-05-27 05:09:31'),(2,'42492a2b-454c-44b3-87ea-2cebb0ccd3ed','redis','default','{\"uuid\":\"42492a2b-454c-44b3-87ea-2cebb0ccd3ed\",\"timeout\":null,\"maxExceptions\":null,\"id\":\"xeCoElhu7yrY1VAZWCFN4y2bkXrpSpC3\",\"displayName\":\"App\\\\Events\\\\ExamRequested\",\"backoff\":null,\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"createdAt\":1780271646,\"failOnTimeout\":false,\"deleteWhenMissingModels\":false,\"retryUntil\":null,\"data\":{\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:24:\\\"App\\\\Events\\\\ExamRequested\\\":2:{s:6:\\\"module\\\";s:10:\\\"laboratory\\\";s:7:\\\"payload\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:41:\\\"App\\\\Modules\\\\Laboratory\\\\Models\\\\LaboDemande\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"items\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"batchId\":null},\"delay\":null,\"attempts\":2}','Illuminate\\Broadcasting\\BroadcastException: Pusher error: cURL error 7: Failed to connect to localhost port 8080 after 0 ms: Could not connect to server (see https://curl.haxx.se/libcurl/c/libcurl-errors.html) for http://localhost:8080/apps/healthmap-app/events?auth_key=healthmap-key-local&auth_timestamp=1780271648&auth_version=1.0&body_md5=ffd37db4a06e2150772facfccb389755&auth_signature=bd13aeac859d50d0795948f08a86b24933e54bb59d065f24a20e52db716cba39. in /var/www/vendor/laravel/framework/src/Illuminate/Broadcasting/Broadcasters/PusherBroadcaster.php:171\nStack trace:\n#0 /var/www/vendor/laravel/framework/src/Illuminate/Broadcasting/BroadcastEvent.php(107): Illuminate\\Broadcasting\\Broadcasters\\PusherBroadcaster->broadcast(Object(Illuminate\\Support\\Collection), \'App\\\\Events\\\\Exam...\', Array)\n#1 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Broadcasting\\BroadcastEvent->handle(Object(Illuminate\\Broadcasting\\BroadcastManager))\n#2 /var/www/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#3 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#4 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#5 /var/www/vendor/laravel/framework/src/Illuminate/Container/Container.php(799): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#6 /var/www/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(136): Illuminate\\Container\\Container->call(Array)\n#7 /var/www/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}(Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#8 /var/www/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#9 /var/www/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(140): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#10 /var/www/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(134): Illuminate\\Bus\\Dispatcher->dispatchNow(Object(Illuminate\\Broadcasting\\BroadcastEvent), false)\n#11 /var/www/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}(Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#12 /var/www/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#13 /var/www/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(127): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#14 /var/www/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(68): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware(Object(Illuminate\\Queue\\Jobs\\RedisJob), Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#15 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call(Object(Illuminate\\Queue\\Jobs\\RedisJob), Array)\n#16 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(502): Illuminate\\Queue\\Jobs\\Job->fire()\n#17 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(450): Illuminate\\Queue\\Worker->process(\'redis\', Object(Illuminate\\Queue\\Jobs\\RedisJob), Object(Illuminate\\Queue\\WorkerOptions))\n#18 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(215): Illuminate\\Queue\\Worker->runJob(Object(Illuminate\\Queue\\Jobs\\RedisJob), \'redis\', Object(Illuminate\\Queue\\WorkerOptions))\n#19 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(148): Illuminate\\Queue\\Worker->daemon(\'redis\', \'default\', Object(Illuminate\\Queue\\WorkerOptions))\n#20 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(131): Illuminate\\Queue\\Console\\WorkCommand->runWorker(\'redis\', \'default\')\n#21 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#22 /var/www/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#23 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#24 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#25 /var/www/vendor/laravel/framework/src/Illuminate/Container/Container.php(799): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#26 /var/www/vendor/laravel/framework/src/Illuminate/Console/Command.php(280): Illuminate\\Container\\Container->call(Array)\n#27 /var/www/vendor/symfony/console/Command/Command.php(341): Illuminate\\Console\\Command->execute(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#28 /var/www/vendor/laravel/framework/src/Illuminate/Console/Command.php(249): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#29 /var/www/vendor/symfony/console/Application.php(1117): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#30 /var/www/vendor/symfony/console/Application.php(356): Symfony\\Component\\Console\\Application->doRunCommand(Object(Illuminate\\Queue\\Console\\WorkCommand), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#31 /var/www/vendor/symfony/console/Application.php(195): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#32 /var/www/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#33 /var/www/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#34 /var/www/artisan(16): Illuminate\\Foundation\\Application->handleCommand(Object(Symfony\\Component\\Console\\Input\\ArgvInput))\n#35 {main}','2026-05-31 23:54:08'),(3,'a4aa7d95-d57c-48e9-b960-ad06568588d9','redis','default','{\"uuid\":\"a4aa7d95-d57c-48e9-b960-ad06568588d9\",\"timeout\":null,\"maxExceptions\":null,\"id\":\"AO1CGOvmpHxQmPLGBVnGn9gxn2PExAmB\",\"displayName\":\"App\\\\Events\\\\PatientAdmitted\",\"backoff\":null,\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"createdAt\":1781093841,\"failOnTimeout\":false,\"deleteWhenMissingModels\":false,\"retryUntil\":null,\"data\":{\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:26:\\\"App\\\\Events\\\\PatientAdmitted\\\":4:{s:11:\\\"admissionId\\\";i:24;s:9:\\\"serviceId\\\";i:3;s:5:\\\"bedId\\\";i:2;s:11:\\\"patientName\\\";s:14:\\\"HADJ ALI Nadia\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"batchId\":null},\"delay\":null,\"attempts\":2}','Illuminate\\Broadcasting\\BroadcastException: Pusher error: cURL error 7: Failed to connect to localhost port 8080 after 0 ms: Could not connect to server (see https://curl.haxx.se/libcurl/c/libcurl-errors.html) for http://localhost:8080/apps/healthmap-app/events?auth_key=healthmap-key-local&auth_timestamp=1781093842&auth_version=1.0&body_md5=62167a0bc25dfd35033354b371ec4fbe&auth_signature=b12b30f14769fc7ca756fdd8e6d1056e3f8d927209fd5532e565c69100e6dfa2. in /var/www/vendor/laravel/framework/src/Illuminate/Broadcasting/Broadcasters/PusherBroadcaster.php:171\nStack trace:\n#0 /var/www/vendor/laravel/framework/src/Illuminate/Broadcasting/BroadcastEvent.php(107): Illuminate\\Broadcasting\\Broadcasters\\PusherBroadcaster->broadcast(Object(Illuminate\\Support\\Collection), \'patient.admitte...\', Array)\n#1 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Broadcasting\\BroadcastEvent->handle(Object(Illuminate\\Broadcasting\\BroadcastManager))\n#2 /var/www/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#3 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#4 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#5 /var/www/vendor/laravel/framework/src/Illuminate/Container/Container.php(799): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#6 /var/www/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(136): Illuminate\\Container\\Container->call(Array)\n#7 /var/www/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}(Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#8 /var/www/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#9 /var/www/vendor/laravel/framework/src/Illuminate/Bus/Dispatcher.php(140): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#10 /var/www/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(134): Illuminate\\Bus\\Dispatcher->dispatchNow(Object(Illuminate\\Broadcasting\\BroadcastEvent), false)\n#11 /var/www/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}(Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#12 /var/www/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#13 /var/www/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(127): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#14 /var/www/vendor/laravel/framework/src/Illuminate/Queue/CallQueuedHandler.php(68): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware(Object(Illuminate\\Queue\\Jobs\\RedisJob), Object(Illuminate\\Broadcasting\\BroadcastEvent))\n#15 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Jobs/Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call(Object(Illuminate\\Queue\\Jobs\\RedisJob), Array)\n#16 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(502): Illuminate\\Queue\\Jobs\\Job->fire()\n#17 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(450): Illuminate\\Queue\\Worker->process(\'redis\', Object(Illuminate\\Queue\\Jobs\\RedisJob), Object(Illuminate\\Queue\\WorkerOptions))\n#18 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Worker.php(215): Illuminate\\Queue\\Worker->runJob(Object(Illuminate\\Queue\\Jobs\\RedisJob), \'redis\', Object(Illuminate\\Queue\\WorkerOptions))\n#19 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(148): Illuminate\\Queue\\Worker->daemon(\'redis\', \'default\', Object(Illuminate\\Queue\\WorkerOptions))\n#20 /var/www/vendor/laravel/framework/src/Illuminate/Queue/Console/WorkCommand.php(131): Illuminate\\Queue\\Console\\WorkCommand->runWorker(\'redis\', \'default\')\n#21 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#22 /var/www/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#23 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#24 /var/www/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#25 /var/www/vendor/laravel/framework/src/Illuminate/Container/Container.php(799): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#26 /var/www/vendor/laravel/framework/src/Illuminate/Console/Command.php(280): Illuminate\\Container\\Container->call(Array)\n#27 /var/www/vendor/symfony/console/Command/Command.php(341): Illuminate\\Console\\Command->execute(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#28 /var/www/vendor/laravel/framework/src/Illuminate/Console/Command.php(249): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#29 /var/www/vendor/symfony/console/Application.php(1117): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#30 /var/www/vendor/symfony/console/Application.php(356): Symfony\\Component\\Console\\Application->doRunCommand(Object(Illuminate\\Queue\\Console\\WorkCommand), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#31 /var/www/vendor/symfony/console/Application.php(195): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#32 /var/www/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(198): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#33 /var/www/vendor/laravel/framework/src/Illuminate/Foundation/Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#34 /var/www/artisan(16): Illuminate\\Foundation\\Application->handleCommand(Object(Symfony\\Component\\Console\\Input\\ArgvInput))\n#35 {main}','2026-06-10 12:17:22');
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fournisseurs`
--

DROP TABLE IF EXISTS `fournisseurs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fournisseurs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nom` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('fournisseur','laboratoire') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'fournisseur',
  `contact` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telephone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `adresse` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fournisseurs`
--

LOCK TABLES `fournisseurs` WRITE;
/*!40000 ALTER TABLE `fournisseurs` DISABLE KEYS */;
/*!40000 ALTER TABLE `fournisseurs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `identity_documents`
--

DROP TABLE IF EXISTS `identity_documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `identity_documents` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(135) COLLATE utf8mb4_unicode_ci NOT NULL,
  `number` varchar(135) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `identity_documents`
--

LOCK TABLES `identity_documents` WRITE;
/*!40000 ALTER TABLE `identity_documents` DISABLE KEYS */;
/*!40000 ALTER TABLE `identity_documents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `insurance_companies`
--

DROP TABLE IF EXISTS `insurance_companies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_companies` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `insurance_companies`
--

LOCK TABLES `insurance_companies` WRITE;
/*!40000 ALTER TABLE `insurance_companies` DISABLE KEYS */;
/*!40000 ALTER TABLE `insurance_companies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
INSERT INTO `jobs` VALUES (1,'default','{\"uuid\":\"038fac98-90f4-4884-9b8f-37820e187909\",\"displayName\":\"App\\\\Events\\\\PatientAdmitted\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:26:\\\"App\\\\Events\\\\PatientAdmitted\\\":4:{s:11:\\\"admissionId\\\";i:2;s:9:\\\"serviceId\\\";i:3;s:5:\\\"bedId\\\";i:8;s:11:\\\"patientName\\\";s:16:\\\"BENMOHAMED Karim\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1779187008,\"delay\":null}',0,NULL,1779187009,1779187009),(2,'default','{\"uuid\":\"b0b56905-8425-47db-9ede-504f2894b234\",\"displayName\":\"App\\\\Events\\\\PatientAdmitted\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:26:\\\"App\\\\Events\\\\PatientAdmitted\\\":4:{s:11:\\\"admissionId\\\";i:3;s:9:\\\"serviceId\\\";i:3;s:5:\\\"bedId\\\";i:8;s:11:\\\"patientName\\\";s:16:\\\"BENMOHAMED Karim\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1779188348,\"delay\":null}',0,NULL,1779188348,1779188348);
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `labo_bilan`
--

DROP TABLE IF EXISTS `labo_bilan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `labo_bilan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `labo_bilan`
--

LOCK TABLES `labo_bilan` WRITE;
/*!40000 ALTER TABLE `labo_bilan` DISABLE KEYS */;
INSERT INTO `labo_bilan` VALUES (1,'B.P.O',1,NULL,NULL),(2,'General',1,NULL,NULL),(3,'Hépatique',1,NULL,NULL),(4,'Immunologique',1,NULL,NULL),(5,'Inflammatoire',1,NULL,NULL),(6,'Lipidique',1,NULL,NULL),(7,'Phospho calcique',1,NULL,NULL),(8,'Prénuptial femme',1,NULL,NULL),(9,'Prénuptial homme',1,NULL,NULL),(10,'Preoperatoire',1,NULL,NULL),(11,'Rénal',1,NULL,NULL),(12,'Thyroidie',1,NULL,NULL),(13,'Thyroid enfant',1,NULL,NULL),(14,'Thrombose',1,NULL,NULL),(15,'B.DIABET',1,NULL,NULL);
/*!40000 ALTER TABLE `labo_bilan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `labo_bilan_analyse`
--

DROP TABLE IF EXISTS `labo_bilan_analyse`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `labo_bilan_analyse` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `bilan_id` bigint unsigned NOT NULL,
  `analyse_id` bigint unsigned NOT NULL,
  `order_aff` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `labo_bilan_analyse_bilan_id_analyse_id_unique` (`bilan_id`,`analyse_id`),
  KEY `labo_bilan_analyse_analyse_id_foreign` (`analyse_id`),
  CONSTRAINT `labo_bilan_analyse_analyse_id_foreign` FOREIGN KEY (`analyse_id`) REFERENCES `labo_test` (`id_analyse`) ON DELETE CASCADE,
  CONSTRAINT `labo_bilan_analyse_bilan_id_foreign` FOREIGN KEY (`bilan_id`) REFERENCES `labo_bilan` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `labo_bilan_analyse`
--

LOCK TABLES `labo_bilan_analyse` WRITE;
/*!40000 ALTER TABLE `labo_bilan_analyse` DISABLE KEYS */;
INSERT INTO `labo_bilan_analyse` VALUES (1,1,1,0,NULL,NULL),(2,2,1,0,NULL,NULL),(3,3,45,0,NULL,NULL),(4,3,28,1,NULL,NULL),(5,3,32,2,NULL,NULL);
/*!40000 ALTER TABLE `labo_bilan_analyse` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `labo_demande`
--

DROP TABLE IF EXISTS `labo_demande`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `labo_demande` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `consultation_id` bigint unsigned DEFAULT NULL,
  `admission_id` bigint unsigned DEFAULT NULL,
  `urgency` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `date_recep` timestamp NULL DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `requested_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `labo_demande_admission_id_foreign` (`admission_id`),
  KEY `labo_demande_consultation_id_index` (`consultation_id`),
  KEY `labo_demande_status_index` (`status`),
  KEY `labo_demande_requested_by_index` (`requested_by`),
  CONSTRAINT `labo_demande_admission_id_foreign` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`) ON DELETE SET NULL,
  CONSTRAINT `labo_demande_consultation_id_foreign` FOREIGN KEY (`consultation_id`) REFERENCES `consultations` (`id`) ON DELETE SET NULL,
  CONSTRAINT `labo_demande_requested_by_foreign` FOREIGN KEY (`requested_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `labo_demande`
--

LOCK TABLES `labo_demande` WRITE;
/*!40000 ALTER TABLE `labo_demande` DISABLE KEYS */;
INSERT INTO `labo_demande` VALUES (1,8,24,'normale','in_progress','2026-05-31 23:55:33',NULL,4,'2026-05-31 23:54:03','2026-05-31 23:55:33');
/*!40000 ALTER TABLE `labo_demande` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `labo_demande_item`
--

DROP TABLE IF EXISTS `labo_demande_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `labo_demande_item` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `labo_demande_id` bigint unsigned NOT NULL,
  `item_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_id` bigint unsigned NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `labo_demande_item_labo_demande_id_index` (`labo_demande_id`),
  CONSTRAINT `labo_demande_item_labo_demande_id_foreign` FOREIGN KEY (`labo_demande_id`) REFERENCES `labo_demande` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `labo_demande_item`
--

LOCK TABLES `labo_demande_item` WRITE;
/*!40000 ALTER TABLE `labo_demande_item` DISABLE KEYS */;
INSERT INTO `labo_demande_item` VALUES (1,1,'analysis',1,'pending','2026-05-31 23:54:03','2026-05-31 23:54:03');
/*!40000 ALTER TABLE `labo_demande_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `labo_groupe`
--

DROP TABLE IF EXISTS `labo_groupe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `labo_groupe` (
  `id_groupe` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `libel_groupe` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_groupe`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `labo_groupe`
--

LOCK TABLES `labo_groupe` WRITE;
/*!40000 ALTER TABLE `labo_groupe` DISABLE KEYS */;
INSERT INTO `labo_groupe` VALUES (1,'B','Biochemie',NULL,NULL),(2,'H','Hemobiologie',NULL,NULL),(3,'S','Serologie',NULL,NULL),(4,'HS','Hemostase',NULL,NULL),(5,'I','Immunologie',NULL,NULL),(6,'HR','Hormonologie',NULL,NULL),(7,'G','Genitique',NULL,NULL),(8,'T','Marqueurs tumoreaux',NULL,NULL),(9,'M','Microbilogie',NULL,NULL),(10,'D','Divers',NULL,NULL);
/*!40000 ALTER TABLE `labo_groupe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `labo_norm`
--

DROP TABLE IF EXISTS `labo_norm`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `labo_norm` (
  `id_norm` bigint unsigned NOT NULL AUTO_INCREMENT,
  `libel_norm` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Unit and display label, e.g. g/dL',
  `val_n_e` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Child range (age < 16)',
  `val_n_f` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Female range (adult)',
  `val_n_h` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Male range (adult)',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_norm`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `labo_norm`
--

LOCK TABLES `labo_norm` WRITE;
/*!40000 ALTER TABLE `labo_norm` DISABLE KEYS */;
INSERT INTO `labo_norm` VALUES (1,'mm/h','1-10 mm','3-10 mm','3-10 mm',NULL,NULL),(2,'mm/2h','5-20 mm','8-15 mm','8-15 mm',NULL,NULL),(3,'g/l','0.70-1.00 g/l','0.60-0.80 g/l','0.70-1.00 g/l',NULL,NULL),(4,'mg/l','1.9-166 mg/l','1.9-166 mg/l','1.9-166 mg/l',NULL,NULL),(5,'mg/l','0-2 mg/l','0-2 mg/l','0-2 mg/l',NULL,NULL),(6,'UI/l','10-40 UI/l','7-35 UI/l','10-40 UI/l',NULL,NULL),(7,'UI/l','7-35 UI/l','7-35 UI/l','10-40 UI/l',NULL,NULL),(8,'mmol/l','136-146','136-146','136-146',NULL,NULL),(9,'mmol/l','3.5-5.0','3.5-5.0','3.5-5.0',NULL,NULL),(10,'mg/l','0-5 mg/l','0-5 mg/l','0-5 mg/l',NULL,NULL),(11,'g/l','1.5-2.5 g/l','0.06-0.11 g/l','0.06-0.11 g/l',NULL,NULL),(12,'mmol/l','135-250','135-250','135-250',NULL,NULL),(13,'mg/l','60-110','44-80 mg/l','44-133 mg/l',NULL,NULL),(14,'g/l','1.20-1.50 g/l','1.20-1.50 g/l','1.20-1.50 g/l',NULL,NULL),(15,'g/l',NULL,'0.60-1.60 g/l','0.70-1.70 g/l',NULL,NULL),(16,'g/l',NULL,'0.35-1.50 g/l','0.40-1.70 g/l',NULL,NULL),(17,'µIU/ml','0.5-6.0','0.4-4.0','0.4-4.0',NULL,NULL),(18,'µg/l','7-140 µg/l','11-307 µg/l','24-336 µg/l',NULL,NULL);
/*!40000 ALTER TABLE `labo_norm` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `labo_reactif`
--

DROP TABLE IF EXISTS `labo_reactif`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `labo_reactif` (
  `id_reactif` bigint unsigned NOT NULL AUTO_INCREMENT,
  `libel_reactif` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_reactif`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `labo_reactif`
--

LOCK TABLES `labo_reactif` WRITE;
/*!40000 ALTER TABLE `labo_reactif` DISABLE KEYS */;
/*!40000 ALTER TABLE `labo_reactif` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `labo_result`
--

DROP TABLE IF EXISTS `labo_result`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `labo_result` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `analyse_id` bigint unsigned NOT NULL COMMENT 'Reference to labo_test',
  `admission_id` bigint unsigned NOT NULL,
  `labo_demande_id` bigint unsigned DEFAULT NULL,
  `date_prelev` datetime DEFAULT NULL COMMENT 'Date of sample collection',
  `per_prelev` bigint unsigned DEFAULT NULL,
  `date_recep` datetime DEFAULT NULL COMMENT 'Date sample received in lab',
  `per_recep` bigint unsigned DEFAULT NULL,
  `performed_by` bigint unsigned DEFAULT NULL,
  `date_res` datetime DEFAULT NULL COMMENT 'Date result was entered',
  `res` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'The actual result value',
  `unite` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Unit of measurement',
  `observ` text COLLATE utf8mb4_unicode_ci COMMENT 'Clinical observations',
  `medecin_validateur` bigint unsigned DEFAULT NULL,
  `etat` tinyint NOT NULL DEFAULT '0' COMMENT '0=Nouveau, 1=Prélevé, 2=Saisie, 3=Validé',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `labo_result_per_prelev_foreign` (`per_prelev`),
  KEY `labo_result_per_recep_foreign` (`per_recep`),
  KEY `labo_result_medecin_validateur_foreign` (`medecin_validateur`),
  KEY `labo_result_admission_id_etat_index` (`admission_id`,`etat`),
  KEY `labo_result_labo_demande_id_index` (`labo_demande_id`),
  KEY `labo_result_analyse_id_index` (`analyse_id`),
  KEY `labo_result_admission_id_index` (`admission_id`),
  KEY `labo_result_etat_index` (`etat`),
  CONSTRAINT `labo_result_admission_id_foreign` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `labo_result_analyse_id_foreign` FOREIGN KEY (`analyse_id`) REFERENCES `labo_test` (`id_analyse`) ON DELETE CASCADE,
  CONSTRAINT `labo_result_labo_demande_id_foreign` FOREIGN KEY (`labo_demande_id`) REFERENCES `labo_demande` (`id`) ON DELETE SET NULL,
  CONSTRAINT `labo_result_medecin_validateur_foreign` FOREIGN KEY (`medecin_validateur`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `labo_result_per_prelev_foreign` FOREIGN KEY (`per_prelev`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `labo_result_per_recep_foreign` FOREIGN KEY (`per_recep`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `labo_result`
--

LOCK TABLES `labo_result` WRITE;
/*!40000 ALTER TABLE `labo_result` DISABLE KEYS */;
/*!40000 ALTER TABLE `labo_result` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `labo_test`
--

DROP TABLE IF EXISTS `labo_test`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `labo_test` (
  `id_analyse` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_groupe` bigint unsigned DEFAULT NULL,
  `libel_analyse` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `libel_pseudo` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tube_id` bigint unsigned DEFAULT NULL,
  `reactif_id` bigint unsigned DEFAULT NULL,
  `norm_id` bigint unsigned DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_analyse`),
  KEY `labo_test_id_groupe_foreign` (`id_groupe`),
  KEY `labo_test_tube_id_foreign` (`tube_id`),
  KEY `labo_test_reactif_id_foreign` (`reactif_id`),
  KEY `labo_test_norm_id_foreign` (`norm_id`),
  CONSTRAINT `labo_test_id_groupe_foreign` FOREIGN KEY (`id_groupe`) REFERENCES `labo_groupe` (`id_groupe`) ON DELETE SET NULL,
  CONSTRAINT `labo_test_norm_id_foreign` FOREIGN KEY (`norm_id`) REFERENCES `labo_norm` (`id_norm`) ON DELETE SET NULL,
  CONSTRAINT `labo_test_reactif_id_foreign` FOREIGN KEY (`reactif_id`) REFERENCES `labo_reactif` (`id_reactif`) ON DELETE SET NULL,
  CONSTRAINT `labo_test_tube_id_foreign` FOREIGN KEY (`tube_id`) REFERENCES `labo_tube` (`id_tube`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `labo_test`
--

LOCK TABLES `labo_test` WRITE;
/*!40000 ALTER TABLE `labo_test` DISABLE KEYS */;
INSERT INTO `labo_test` VALUES (1,2,'FORMULE NUMERATION SANGUINE (FNS)','FNS',3,NULL,NULL,1,NULL,NULL),(13,1,'V.DE SEDIMENTATION','V.DE SEDIMENTATION',3,NULL,1,1,NULL,NULL),(14,1,'GROUPE RHESUS','GROUPE RHESUS',3,NULL,NULL,1,NULL,NULL),(15,1,'PHENOTYPE','PHENOTYPE',3,NULL,NULL,1,NULL,NULL),(16,1,'TAUX DE PROTHROMBINE','TAUX DE PROTHROMBINE',5,NULL,NULL,1,NULL,NULL),(17,1,'INR','INR',3,NULL,NULL,1,NULL,NULL),(18,1,'TCK','TCK',2,NULL,NULL,1,NULL,NULL),(19,1,'UREE SANGUIN','UREE SANGUIN',5,NULL,NULL,1,NULL,NULL),(20,1,'UREE POST_DIALYSE','UREE POST_DIALYSE',22,NULL,NULL,1,NULL,NULL),(21,1,'GLYCEMIE','GLYCEMIE',3,NULL,3,1,NULL,NULL),(22,1,'CREATININE SANGUINE','CREATININE SANGUINE',3,NULL,13,1,NULL,NULL),(23,1,'NATREMIE','NATREMIE',2,NULL,8,1,NULL,NULL),(24,1,'KALIEMIE(K+)','KALIEMIE(K+)',3,NULL,9,1,NULL,NULL),(25,1,'CHLORE(CL-)','CHLORE(CL-)',3,NULL,NULL,1,NULL,NULL),(26,1,'CALCEMIE','CALCEMIE',3,NULL,NULL,1,NULL,NULL),(27,1,'PHOSPHOREMIE','PHOSPHOREMIE',2,NULL,NULL,1,NULL,NULL),(28,1,'ACIDE URIQUE','ACIDE URIQUE',3,NULL,11,1,NULL,NULL),(29,1,'BILIRUBINE TOTALE','BILIRUBINE TOTALE',3,NULL,4,1,NULL,NULL),(30,1,'BILIRUBINE DIRECTE','BILIRUBINE DIRECTE',3,NULL,5,1,NULL,NULL),(31,1,'ASAT(TGO)','ASAT(TGO)',3,NULL,6,1,NULL,NULL),(32,1,'ALAT(TGP)','ALAT(TGP)',3,NULL,7,1,NULL,NULL),(33,1,'CHOLESTROL TOTAL','CHOLESTROL TOTAL',3,NULL,15,1,NULL,NULL),(34,1,'TRIGLYCERIDE','TRIGLYCERIDE',8,NULL,16,1,NULL,NULL),(35,1,'HDL','HDL',3,NULL,NULL,1,NULL,NULL),(36,1,'LDL','LDL',8,NULL,NULL,1,NULL,NULL),(37,1,'FER SERIQUE','FER SERIQUE',7,NULL,NULL,1,NULL,NULL),(38,1,'TIBC','TIBC',4,NULL,NULL,1,NULL,NULL),(39,1,'FERRITINE','FERRITINE',3,NULL,18,1,NULL,NULL),(40,1,'COEFFICIENT DE SATURATION','COEFFICIENT DE SATURATION',1,NULL,NULL,1,NULL,NULL),(41,1,'PROTIDES TOTAUX','PROTIDES TOTAUX',1,NULL,NULL,1,NULL,NULL),(42,1,'PROTEINES DES 24H','PROTEINES DES 24H',1,NULL,NULL,1,NULL,NULL),(43,3,'CRP','CRP',1,NULL,10,1,NULL,NULL),(44,1,'UREE URINAIRE','UREE URINAIRE',1,NULL,NULL,1,NULL,NULL),(45,1,'CREAT URINIARE','CREAT URINIARE',16,NULL,NULL,1,NULL,NULL),(46,1,'Na+ URINAIRE','Na+ URINAIRE',1,NULL,NULL,1,NULL,NULL),(47,1,'K+ URINAIRE','K+ URINAIRE',1,NULL,NULL,1,NULL,NULL),(48,1,'CHL URINAIRE','CHL URINAIRE',1,NULL,NULL,1,NULL,NULL),(49,1,'CA++ URINAIRE','CA++ URINAIRE',1,NULL,NULL,1,NULL,NULL),(50,1,'PHOS-URINAIRE','PHOS-URINAIRE',1,NULL,NULL,1,NULL,NULL),(51,1,'A.URIQUE URINAIRE','A.URIQUE URINAIRE',1,NULL,NULL,1,NULL,NULL),(52,1,'AMYLASE','AMYLASE',1,NULL,NULL,1,NULL,NULL),(53,1,'ALBUMINE','ALBUMINE',1,NULL,NULL,1,NULL,NULL),(54,1,'GLYCEMIE POST-PRANDIAL','GLYCEMIE POST-PRANDIAL',1,NULL,NULL,1,NULL,NULL),(55,1,'TROPONINE(TNHS)','TROPONINE(TNHS)',1,NULL,NULL,1,NULL,NULL),(56,1,'FT4(FT4N)','FT4(FT4N)',1,NULL,NULL,1,NULL,NULL),(57,1,'FT3','FT3',1,NULL,NULL,1,NULL,NULL),(58,1,'TSH3','TSH3',1,NULL,17,1,NULL,NULL),(59,1,'SEROLOGIE DE WRIGHTE','SEROLOGIE DE WRIGHTE',1,NULL,NULL,1,NULL,NULL),(60,3,'HIV','HIV',1,NULL,NULL,1,NULL,NULL),(61,1,'ECBU','ECBU',1,NULL,NULL,1,NULL,NULL),(62,1,'ATB','ATB',1,NULL,NULL,1,NULL,NULL),(63,1,'ECB LCR','ECB LCR',1,NULL,NULL,1,NULL,NULL),(64,1,'HEMOCULTURE','HEMOCULTURE',1,NULL,NULL,1,NULL,NULL),(65,1,'COPRO CUTRUE','COPRO CUTRUE',1,NULL,NULL,1,NULL,NULL),(66,1,'PARASITOLOGIE','PARASITOLOGIE',1,NULL,NULL,1,NULL,NULL),(67,1,'PRELEVEMENT VAGINAL','PRELEVEMENT VAGINAL',1,NULL,NULL,1,NULL,NULL),(68,1,'P.ORL','P.ORL',1,NULL,NULL,1,NULL,NULL),(69,1,'ECB DU PUS','ECB DU PUS',1,NULL,NULL,1,NULL,NULL);
/*!40000 ALTER TABLE `labo_test` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `labo_tube`
--

DROP TABLE IF EXISTS `labo_tube`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `labo_tube` (
  `id_tube` bigint unsigned NOT NULL AUTO_INCREMENT,
  `libel_tube` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_tube`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `labo_tube`
--

LOCK TABLES `labo_tube` WRITE;
/*!40000 ALTER TABLE `labo_tube` DISABLE KEYS */;
INSERT INTO `labo_tube` VALUES (1,'Test osultivan',NULL,NULL),(2,'BK crachats',NULL,NULL),(3,'Bk urines',NULL,NULL),(4,'Calcul urinaire',NULL,NULL),(5,'Chimie urin 10',NULL,NULL),(6,'chimie urinaire',NULL,NULL),(7,'Hgpo',NULL,NULL),(8,'Citraté',NULL,NULL),(9,'Compte ADDS',NULL,NULL),(10,'Coproculture',NULL,NULL),(11,'Ecb crachat',NULL,NULL),(12,'Ecb gorge',NULL,NULL),(13,'Ecb liqui synov',NULL,NULL),(14,'Ecb pus',NULL,NULL),(15,'Ecb pv',NULL,NULL),(16,'Ecbu',NULL,NULL),(17,'Edta',NULL,NULL),(18,'Eosino pharingé',NULL,NULL),(19,'Eosino nasale',NULL,NULL),(20,'Examen direct',NULL,NULL),(21,'HEPARINE',NULL,NULL),(22,'TUBE SEC',NULL,NULL),(23,'RECIPIENT STERILLE',NULL,NULL),(24,'CRACHOIR',NULL,NULL),(25,'ÉCOUVILLONS STERILLE',NULL,NULL),(26,'FROTTIS SUR LAME',NULL,NULL),(27,'MILIEU SPECIFIQUE',NULL,NULL);
/*!40000 ALTER TABLE `labo_tube` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ligne_commande`
--

DROP TABLE IF EXISTS `ligne_commande`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ligne_commande` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `commande_id` bigint unsigned NOT NULL,
  `produit_id` bigint unsigned NOT NULL,
  `qte_commandee` int NOT NULL,
  `qte_recue` int NOT NULL DEFAULT '0',
  `lot` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_expiration` date DEFAULT NULL,
  `prix_unitaire` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ligne_commande_commande_id_foreign` (`commande_id`),
  KEY `ligne_commande_produit_id_foreign` (`produit_id`),
  CONSTRAINT `ligne_commande_commande_id_foreign` FOREIGN KEY (`commande_id`) REFERENCES `commandes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ligne_commande_produit_id_foreign` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ligne_commande`
--

LOCK TABLES `ligne_commande` WRITE;
/*!40000 ALTER TABLE `ligne_commande` DISABLE KEYS */;
/*!40000 ALTER TABLE `ligne_commande` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marital_statuses`
--

DROP TABLE IF EXISTS `marital_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `marital_statuses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `label` varchar(135) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marital_statuses`
--

LOCK TABLES `marital_statuses` WRITE;
/*!40000 ALTER TABLE `marital_statuses` DISABLE KEYS */;
INSERT INTO `marital_statuses` VALUES (1,'CÃ©libataire','2026-05-17 06:09:15','2026-05-17 06:09:15'),(2,'MariÃ©(e)','2026-05-17 06:09:15','2026-05-17 06:09:15');
/*!40000 ALTER TABLE `marital_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medical_documents`
--

DROP TABLE IF EXISTS `medical_documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medical_documents` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `document_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `medical_documents_patient_id_foreign` (`patient_id`),
  KEY `medical_documents_user_id_foreign` (`user_id`),
  KEY `medical_documents_establishment_id_index` (`establishment_id`),
  CONSTRAINT `medical_documents_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `medical_documents_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`),
  CONSTRAINT `medical_documents_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medical_documents`
--

LOCK TABLES `medical_documents` WRITE;
/*!40000 ALTER TABLE `medical_documents` DISABLE KEYS */;
/*!40000 ALTER TABLE `medical_documents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_04_22_093326_create_roles_table',1),(5,'2026_04_22_093334_create_permissions_table',1),(6,'2026_04_22_093335_create_role_user_table',1),(7,'2026_04_22_093936_create_countries_table',1),(8,'2026_04_22_093937_create_provinces_table',1),(9,'2026_04_22_093938_create_identity_documents_table',1),(10,'2026_04_22_093938_create_marital_statuses_table',1),(11,'2026_04_22_093938_create_municipalities_table',1),(12,'2026_04_22_094156_create_patients_table',1),(13,'2026_04_22_094253_create_companions_table',1),(14,'2026_04_22_094314_create_establishment_types_table',1),(15,'2026_04_22_094314_create_service_types_table',1),(16,'2026_04_22_094315_create_establishment_units_table',1),(17,'2026_04_22_094315_create_services_table',1),(18,'2026_04_22_094550_create_admissions_table',1),(19,'2026_04_22_094550_create_waiting_lists_table',1),(20,'2026_04_22_094551_create_beds_table',1),(21,'2026_04_22_094551_create_bornes_table',1),(22,'2026_04_22_094552_create_consultations_table',1),(23,'2026_04_22_094553_create_consultation_symptoms_table',1),(24,'2026_04_22_094553_create_prescriptions_table',1),(25,'2026_04_22_094554_create_prescription_medications_table',1),(26,'2026_04_22_094555_create_medical_documents_table',1),(27,'2026_04_22_094555_create_observations_table',1),(28,'2026_04_26_000001_add_code_to_provinces_table',1),(29,'2026_04_26_000002_add_code_to_establishment_types_table',1),(30,'2026_04_26_000003_create_establishments_table',1),(31,'2026_04_26_000004_add_onboarding_columns_to_users_table',1),(32,'2026_04_27_000001_create_postes_table',1),(33,'2026_04_27_000002_add_personnel_columns_to_users_table',1),(34,'2026_04_27_000003_make_email_nullable_on_users_table',1),(35,'2026_04_28_200001_add_admin_user_id_to_establishments_table',1),(36,'2026_04_28_200002_add_establishment_id_to_tenant_tables',1),(37,'2026_04_28_210001_refactor_clinical_hierarchy',1),(38,'2026_04_28_210002_drop_old_service_unit_link',1),(39,'2026_04_29_000001_extend_admissions_with_bed_companion_and_mode',1),(40,'2026_05_14_000001_add_directeur_fax_to_establishments',2),(41,'2026_05_14_000002_create_service_user_table',3),(42,'2026_05_15_000001_clinical_workflow_schema',4),(43,'2026_05_16_000001_chef_de_service_schema',5),(44,'2026_05_16_000002_create_boxes_table',6),(45,'2026_05_16_000003_add_perf_indexes',7),(46,'2026_05_16_000004_add_consultation_dictionary',8),(47,'2026_05_17_000001_add_category_id_to_consultation_elements',9),(48,'2026_05_17_000002_create_radiology_exam_types_table',10),(49,'2026_05_17_100001_extend_radio_demande_table',11),(50,'2026_05_17_100002_create_radio_demande_items_table',11),(51,'2026_05_17_100003_create_radio_resultat_table',11),(52,'2026_05_17_100004_create_labo_demande_table',11),(53,'2026_05_17_100005_create_labo_demande_item_table',11),(54,'2026_05_17_100006_create_labo_result_table',11),(55,'2026_05_18_000001_create_patient_movements_and_link_consultation',12),(56,'2026_05_18_000002_create_clinical_tables',13),(57,'2026_05_18_000003_add_type_to_observations_table',14),(58,'2026_05_19_000001_add_scheduled_at_to_radio_demande',14),(59,'2026_05_21_000001_add_parent_id_to_roles_table',14),(60,'2026_05_21_000002_add_date_recep_to_labo_demande',15),(61,'2026_05_22_000001_add_coords_to_services_table',16),(62,'2026_05_25_000001_create_service_geolocations_table',17),(63,'2026_05_25_000002_create_pharmacy_tables',18),(64,'2026_05_25_000003_refine_dci_type_classification',19),(65,'2026_05_31_000001_create_lab_catalog_tables',20),(66,'2026_06_01_000001_create_labo_norm_and_link_tests',21),(67,'2026_06_02_000001_align_labo_result_schema',22);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mouvements_stock`
--

DROP TABLE IF EXISTS `mouvements_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mouvements_stock` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `produit_id` bigint unsigned NOT NULL,
  `type` enum('entree','sortie','ajustement') COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantite` int NOT NULL,
  `stock_avant` int NOT NULL,
  `stock_apres` int NOT NULL,
  `reference` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source_destination` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `commande_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `motif` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mouvements_stock_commande_id_foreign` (`commande_id`),
  KEY `mouvements_stock_user_id_foreign` (`user_id`),
  KEY `mouvements_stock_produit_id_created_at_index` (`produit_id`,`created_at`),
  CONSTRAINT `mouvements_stock_commande_id_foreign` FOREIGN KEY (`commande_id`) REFERENCES `commandes` (`id`) ON DELETE SET NULL,
  CONSTRAINT `mouvements_stock_produit_id_foreign` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`) ON DELETE CASCADE,
  CONSTRAINT `mouvements_stock_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mouvements_stock`
--

LOCK TABLES `mouvements_stock` WRITE;
/*!40000 ALTER TABLE `mouvements_stock` DISABLE KEYS */;
/*!40000 ALTER TABLE `mouvements_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `municipalities`
--

DROP TABLE IF EXISTS `municipalities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `municipalities` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(135) COLLATE utf8mb4_unicode_ci NOT NULL,
  `province_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `municipalities_province_id_foreign` (`province_id`),
  CONSTRAINT `municipalities_province_id_foreign` FOREIGN KEY (`province_id`) REFERENCES `provinces` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `municipalities`
--

LOCK TABLES `municipalities` WRITE;
/*!40000 ALTER TABLE `municipalities` DISABLE KEYS */;
/*!40000 ALTER TABLE `municipalities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `observations`
--

DROP TABLE IF EXISTS `observations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `observations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `observation_date` datetime NOT NULL,
  `observation_text` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medical',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `observations_patient_id_foreign` (`patient_id`),
  KEY `observations_user_id_foreign` (`user_id`),
  KEY `observations_establishment_id_index` (`establishment_id`),
  KEY `idx_observations_type` (`type`),
  CONSTRAINT `observations_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `observations_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`),
  CONSTRAINT `observations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `observations`
--

LOCK TABLES `observations` WRITE;
/*!40000 ALTER TABLE `observations` DISABLE KEYS */;
/*!40000 ALTER TABLE `observations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_antecedents`
--

DROP TABLE IF EXISTS `patient_antecedents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_antecedents` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` bigint unsigned NOT NULL,
  `recorded_by` bigint unsigned DEFAULT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `patient_antecedents_recorded_by_foreign` (`recorded_by`),
  KEY `patient_antecedents_patient_id_index` (`patient_id`),
  CONSTRAINT `patient_antecedents_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patient_antecedents_recorded_by_foreign` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_antecedents`
--

LOCK TABLES `patient_antecedents` WRITE;
/*!40000 ALTER TABLE `patient_antecedents` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_antecedents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_diagnoses`
--

DROP TABLE IF EXISTS `patient_diagnoses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_diagnoses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `admission_id` bigint unsigned DEFAULT NULL,
  `consultation_id` bigint unsigned DEFAULT NULL,
  `patient_id` bigint unsigned NOT NULL,
  `diagnosis_id` bigint unsigned DEFAULT NULL,
  `diagnosed_by` bigint unsigned DEFAULT NULL,
  `type` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `diagnosed_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `patient_diagnoses_diagnosis_id_foreign` (`diagnosis_id`),
  KEY `patient_diagnoses_diagnosed_by_foreign` (`diagnosed_by`),
  KEY `patient_diagnoses_admission_id_index` (`admission_id`),
  KEY `patient_diagnoses_consultation_id_index` (`consultation_id`),
  KEY `patient_diagnoses_patient_id_index` (`patient_id`),
  CONSTRAINT `patient_diagnoses_admission_id_foreign` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patient_diagnoses_consultation_id_foreign` FOREIGN KEY (`consultation_id`) REFERENCES `consultations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patient_diagnoses_diagnosed_by_foreign` FOREIGN KEY (`diagnosed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `patient_diagnoses_diagnosis_id_foreign` FOREIGN KEY (`diagnosis_id`) REFERENCES `diagnosis_catalog` (`id`) ON DELETE SET NULL,
  CONSTRAINT `patient_diagnoses_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_diagnoses`
--

LOCK TABLES `patient_diagnoses` WRITE;
/*!40000 ALTER TABLE `patient_diagnoses` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_diagnoses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_insurances`
--

DROP TABLE IF EXISTS `patient_insurances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_insurances` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `admission_id` bigint unsigned NOT NULL,
  `patient_id` bigint unsigned NOT NULL,
  `insurance_company_id` bigint unsigned DEFAULT NULL,
  `numero_ss` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `matricule_carte` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_assure` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `prenom_assure` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_naissance_assure` date DEFAULT NULL,
  `employeur` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `patient_insurances_insurance_company_id_foreign` (`insurance_company_id`),
  KEY `patient_insurances_admission_id_index` (`admission_id`),
  KEY `patient_insurances_patient_id_index` (`patient_id`),
  CONSTRAINT `patient_insurances_admission_id_foreign` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patient_insurances_insurance_company_id_foreign` FOREIGN KEY (`insurance_company_id`) REFERENCES `insurance_companies` (`id`) ON DELETE SET NULL,
  CONSTRAINT `patient_insurances_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_insurances`
--

LOCK TABLES `patient_insurances` WRITE;
/*!40000 ALTER TABLE `patient_insurances` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_insurances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_movements`
--

DROP TABLE IF EXISTS `patient_movements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_movements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` bigint unsigned NOT NULL,
  `admission_id` bigint unsigned NOT NULL,
  `bed_id` bigint unsigned NOT NULL,
  `moved_at` timestamp NOT NULL,
  `left_at` timestamp NULL DEFAULT NULL,
  `reason` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `patient_movements_bed_id_foreign` (`bed_id`),
  KEY `patient_movements_admission_id_bed_id_index` (`admission_id`,`bed_id`),
  KEY `patient_movements_patient_id_moved_at_index` (`patient_id`,`moved_at`),
  CONSTRAINT `patient_movements_admission_id_foreign` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patient_movements_bed_id_foreign` FOREIGN KEY (`bed_id`) REFERENCES `beds` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patient_movements_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_movements`
--

LOCK TABLES `patient_movements` WRITE;
/*!40000 ALTER TABLE `patient_movements` DISABLE KEYS */;
INSERT INTO `patient_movements` VALUES (3,2,22,8,'2026-05-19 10:59:07',NULL,'Admission depuis consultation','2026-05-19 10:59:07','2026-05-19 10:59:07'),(4,3,24,2,'2026-06-10 12:17:18',NULL,'Admission depuis consultation','2026-06-10 12:17:18','2026-06-10 12:17:18');
/*!40000 ALTER TABLE `patient_movements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_social_history`
--

DROP TABLE IF EXISTS `patient_social_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_social_history` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` bigint unsigned NOT NULL,
  `recorded_by` bigint unsigned DEFAULT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `patient_social_history_recorded_by_foreign` (`recorded_by`),
  KEY `patient_social_history_patient_id_index` (`patient_id`),
  CONSTRAINT `patient_social_history_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patient_social_history_recorded_by_foreign` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_social_history`
--

LOCK TABLES `patient_social_history` WRITE;
/*!40000 ALTER TABLE `patient_social_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_social_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_matricule` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nin` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name_ar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_ar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_of_birth` datetime DEFAULT NULL,
  `birth_place_id` bigint unsigned DEFAULT NULL,
  `father_first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mother_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mother_first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `father_first_name_ar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mother_name_ar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mother_first_name_ar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nationality_id` bigint unsigned DEFAULT NULL,
  `marital_status_id` bigint unsigned NOT NULL,
  `spouse_id` bigint unsigned DEFAULT NULL,
  `ins` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `patients_patient_matricule_unique` (`patient_matricule`),
  KEY `patients_birth_place_id_foreign` (`birth_place_id`),
  KEY `patients_nationality_id_foreign` (`nationality_id`),
  KEY `patients_marital_status_id_foreign` (`marital_status_id`),
  KEY `patients_spouse_id_foreign` (`spouse_id`),
  KEY `patients_establishment_id_index` (`establishment_id`),
  CONSTRAINT `patients_birth_place_id_foreign` FOREIGN KEY (`birth_place_id`) REFERENCES `municipalities` (`id`),
  CONSTRAINT `patients_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patients_marital_status_id_foreign` FOREIGN KEY (`marital_status_id`) REFERENCES `marital_statuses` (`id`),
  CONSTRAINT `patients_nationality_id_foreign` FOREIGN KEY (`nationality_id`) REFERENCES `countries` (`id`),
  CONSTRAINT `patients_spouse_id_foreign` FOREIGN KEY (`spouse_id`) REFERENCES `patients` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (2,'P-TEST-001','123456789012345678','BENMOHAMED','Karim','كريم','بن محمد','M','1985-03-15 00:00:00',NULL,'Mohamed','BENALI','Fatima',NULL,NULL,NULL,NULL,1,NULL,'INS-TEST-001','2026-05-17 06:09:35','2026-05-17 06:09:35',1),(3,'P-SIM-002','198501234500001','HADJ ALI','Nadia',NULL,NULL,'F','1992-07-22 00:00:00',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,'INS-SIM-002','2026-05-26 13:45:11','2026-05-26 13:45:11',1),(4,'P-SIM-003','197801234500002','BELARBI','Yacine',NULL,NULL,'M','1978-11-05 00:00:00',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,'INS-SIM-003','2026-05-26 13:45:11','2026-05-26 13:45:11',1),(5,NULL,'123456789012','SOUKOU','Amine',NULL,NULL,'M','1985-05-12 00:00:00',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,'INS123','2026-06-04 07:36:03','2026-06-10 12:00:26',1),(6,NULL,'987654321098','MANSOUR','Lina',NULL,NULL,'F','1992-11-20 00:00:00',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,'INS456','2026-06-04 07:36:03','2026-06-10 12:00:26',1);
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `performed_procedures`
--

DROP TABLE IF EXISTS `performed_procedures`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `performed_procedures` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `admission_id` bigint unsigned NOT NULL,
  `patient_id` bigint unsigned NOT NULL,
  `procedure_id` bigint unsigned DEFAULT NULL,
  `performed_by` bigint unsigned DEFAULT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `details` text COLLATE utf8mb4_unicode_ci,
  `cost` decimal(10,2) DEFAULT NULL,
  `is_external` tinyint(1) NOT NULL DEFAULT '0',
  `performed_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `performed_procedures_procedure_id_foreign` (`procedure_id`),
  KEY `performed_procedures_performed_by_foreign` (`performed_by`),
  KEY `performed_procedures_admission_id_index` (`admission_id`),
  KEY `performed_procedures_patient_id_index` (`patient_id`),
  CONSTRAINT `performed_procedures_admission_id_foreign` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `performed_procedures_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `performed_procedures_performed_by_foreign` FOREIGN KEY (`performed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `performed_procedures_procedure_id_foreign` FOREIGN KEY (`procedure_id`) REFERENCES `procedure_catalog` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `performed_procedures`
--

LOCK TABLES `performed_procedures` WRITE;
/*!40000 ALTER TABLE `performed_procedures` DISABLE KEYS */;
/*!40000 ALTER TABLE `performed_procedures` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permission_role`
--

DROP TABLE IF EXISTS `permission_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permission_role` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `permission_role_role_id_foreign` (`role_id`),
  CONSTRAINT `permission_role_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `permission_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission_role`
--

LOCK TABLES `permission_role` WRITE;
/*!40000 ALTER TABLE `permission_role` DISABLE KEYS */;
INSERT INTO `permission_role` VALUES (1,1),(15,2),(16,2),(17,2),(18,2),(19,2),(15,6),(19,6),(21,6),(22,6),(23,6),(9,7),(10,7),(11,7),(12,7),(2,8),(3,8),(4,8),(7,8),(2,11),(3,11),(8,13),(14,13),(8,14),(14,15),(29,16);
/*!40000 ALTER TABLE `permission_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permission_user`
--

DROP TABLE IF EXISTS `permission_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permission_user` (
  `permission_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`user_id`),
  KEY `permission_user_user_id_foreign` (`user_id`),
  CONSTRAINT `permission_user_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `permission_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission_user`
--

LOCK TABLES `permission_user` WRITE;
/*!40000 ALTER TABLE `permission_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `permission_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'Admin Wildcard','admin.*','2026-05-22 14:19:15','2026-05-22 14:19:15'),(2,'View Lab Dashboard','lab.view_dashboard','2026-05-22 14:19:15','2026-05-22 14:19:15'),(3,'View Lab Worklist','lab.view_worklist','2026-05-22 14:19:15','2026-05-22 14:19:15'),(4,'Submit Lab Results','lab.submit_results','2026-05-22 14:19:15','2026-05-22 14:19:15'),(5,'Approve Lab Results','lab.approve_results','2026-05-22 14:19:15','2026-05-22 14:19:15'),(6,'Manage Lab Config','lab.manage_config','2026-05-22 14:19:15','2026-05-22 14:19:15'),(7,'View Lab History','lab.view_history','2026-05-22 14:19:15','2026-05-22 14:19:15'),(8,'Lab Wildcard','lab.*','2026-05-22 14:19:15','2026-05-22 14:19:15'),(9,'View Radio Dashboard','radio.view_dashboard','2026-05-22 14:19:15','2026-05-22 14:19:15'),(10,'View Radio Worklist','radio.view_worklist','2026-05-22 14:19:15','2026-05-22 14:19:15'),(11,'Schedule Appointments','radio.schedule','2026-05-22 14:19:15','2026-05-22 14:19:15'),(12,'Submit Radio Results','radio.submit_results','2026-05-22 14:19:15','2026-05-22 14:19:15'),(13,'Manage Radio Config','radio.manage_config','2026-05-22 14:19:15','2026-05-22 14:19:15'),(14,'Radio Wildcard','radio.*','2026-05-22 14:19:15','2026-05-22 14:19:15'),(15,'View Patients','clinical.view_patients','2026-05-22 14:19:15','2026-05-22 14:19:15'),(16,'Manage Admissions','clinical.manage_admissions','2026-05-22 14:19:15','2026-05-22 14:19:15'),(17,'Create Consultations','clinical.create_consultations','2026-05-22 14:19:15','2026-05-22 14:19:15'),(18,'Request Exams','clinical.request_exams','2026-05-22 14:19:15','2026-05-22 14:19:15'),(19,'View Dossier','clinical.view_dossier','2026-05-22 14:19:15','2026-05-22 14:19:15'),(20,'Clinical Wildcard','clinical.*','2026-05-22 14:19:15','2026-05-22 14:19:15'),(21,'Manage Service','service.manage','2026-05-22 14:19:15','2026-05-22 14:19:15'),(22,'Assign Doctors','service.assign_doctors','2026-05-22 14:19:15','2026-05-22 14:19:15'),(23,'View Service Stats','service.view_stats','2026-05-22 14:19:15','2026-05-22 14:19:15'),(24,'View Pharmacy Dashboard','pharmacy.view_dashboard','2026-05-25 01:47:25','2026-05-25 01:47:25'),(25,'Manage Catalog','pharmacy.manage_catalog','2026-05-25 01:47:25','2026-05-25 01:47:25'),(26,'Manage Orders','pharmacy.manage_orders','2026-05-25 01:47:25','2026-05-25 01:47:25'),(27,'Manage Stock','pharmacy.manage_stock','2026-05-25 01:47:25','2026-05-25 01:47:25'),(28,'Dispense Medication','pharmacy.dispense','2026-05-25 01:47:25','2026-05-25 01:47:25'),(29,'Pharmacy Wildcard','pharmacy.*','2026-05-25 01:47:25','2026-05-25 01:47:25');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `postes`
--

DROP TABLE IF EXISTS `postes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `postes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `label` varchar(135) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label_ar` varchar(135) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `postes_label_unique` (`label`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `postes`
--

LOCK TABLES `postes` WRITE;
/*!40000 ALTER TABLE `postes` DISABLE KEYS */;
INSERT INTO `postes` VALUES (1,'Médecin','طبيب','2026-05-13 21:15:52','2026-05-13 21:15:52'),(2,'Infirmier','ممرض','2026-05-13 21:15:52','2026-05-13 21:15:52'),(3,'Sage-femme','قابلة','2026-05-13 21:15:52','2026-05-13 21:15:52'),(4,'Aide-soignant','مساعد تمريض','2026-05-13 21:15:52','2026-05-13 21:15:52'),(5,'Technicien labo','تقني مخبر','2026-05-13 21:15:52','2026-05-13 21:15:52'),(6,'Manipulateur radio','تقني أشعة','2026-05-13 21:15:52','2026-05-13 21:15:52'),(7,'Pharmacien','صيدلي','2026-05-13 21:15:52','2026-05-13 21:15:52'),(8,'Administratif','إداري','2026-05-13 21:15:52','2026-05-13 21:15:52'),(9,'LabReceptionist',NULL,'2026-05-22 14:48:17','2026-05-22 14:48:17'),(10,'LabAssistant',NULL,'2026-05-22 14:48:17','2026-05-22 14:48:17'),(11,'LabTechnician',NULL,'2026-05-22 14:48:17','2026-05-22 14:48:17'),(12,'LabHeadChief',NULL,'2026-05-22 14:48:17','2026-05-22 14:48:17');
/*!40000 ALTER TABLE `postes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescription_medications`
--

DROP TABLE IF EXISTS `prescription_medications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescription_medications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `prescription_id` bigint unsigned NOT NULL,
  `medication_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dosage` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `frequency` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prescription_medications_prescription_id_foreign` (`prescription_id`),
  KEY `prescription_medications_establishment_id_index` (`establishment_id`),
  CONSTRAINT `prescription_medications_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `prescription_medications_prescription_id_foreign` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescription_medications`
--

LOCK TABLES `prescription_medications` WRITE;
/*!40000 ALTER TABLE `prescription_medications` DISABLE KEYS */;
/*!40000 ALTER TABLE `prescription_medications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescriptions`
--

DROP TABLE IF EXISTS `prescriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescriptions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `consultation_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `prescription_date` datetime NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prescriptions_consultation_id_foreign` (`consultation_id`),
  KEY `prescriptions_user_id_foreign` (`user_id`),
  KEY `prescriptions_establishment_id_index` (`establishment_id`),
  CONSTRAINT `prescriptions_consultation_id_foreign` FOREIGN KEY (`consultation_id`) REFERENCES `consultations` (`id`),
  CONSTRAINT `prescriptions_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `prescriptions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescriptions`
--

LOCK TABLES `prescriptions` WRITE;
/*!40000 ALTER TABLE `prescriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `prescriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `procedure_catalog`
--

DROP TABLE IF EXISTS `procedure_catalog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `procedure_catalog` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cost` decimal(10,2) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `procedure_catalog`
--

LOCK TABLES `procedure_catalog` WRITE;
/*!40000 ALTER TABLE `procedure_catalog` DISABLE KEYS */;
/*!40000 ALTER TABLE `procedure_catalog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produits`
--

DROP TABLE IF EXISTS `produits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produits` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code_nomenclature` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom_commercial` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dci_id` bigint unsigned DEFAULT NULL,
  `fournisseur_id` bigint unsigned DEFAULT NULL,
  `forme` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dosage` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unite` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unité',
  `stock_actuel` int NOT NULL DEFAULT '0',
  `seuil_min` int NOT NULL DEFAULT '10',
  `seuil_securite` int NOT NULL DEFAULT '20',
  `prix_unitaire` decimal(10,2) DEFAULT NULL,
  `is_psychotrope` tinyint(1) NOT NULL DEFAULT '0',
  `is_stupefiant` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `produits_code_nomenclature_unique` (`code_nomenclature`),
  KEY `produits_dci_id_foreign` (`dci_id`),
  KEY `produits_fournisseur_id_foreign` (`fournisseur_id`),
  KEY `produits_stock_actuel_index` (`stock_actuel`),
  CONSTRAINT `produits_dci_id_foreign` FOREIGN KEY (`dci_id`) REFERENCES `dci` (`id`) ON DELETE SET NULL,
  CONSTRAINT `produits_fournisseur_id_foreign` FOREIGN KEY (`fournisseur_id`) REFERENCES `fournisseurs` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produits`
--

LOCK TABLES `produits` WRITE;
/*!40000 ALTER TABLE `produits` DISABLE KEYS */;
/*!40000 ALTER TABLE `produits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `provinces`
--

DROP TABLE IF EXISTS `provinces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `provinces` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` smallint unsigned DEFAULT NULL,
  `name` varchar(135) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `provinces_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `provinces`
--

LOCK TABLES `provinces` WRITE;
/*!40000 ALTER TABLE `provinces` DISABLE KEYS */;
INSERT INTO `provinces` VALUES (1,1,'Adrar','2026-05-13 21:15:50','2026-05-13 21:15:50'),(2,2,'Chlef','2026-05-13 21:15:50','2026-05-13 21:15:50'),(3,3,'Laghouat','2026-05-13 21:15:50','2026-05-13 21:15:50'),(4,4,'Oum El Bouaghi','2026-05-13 21:15:50','2026-05-13 21:15:50'),(5,5,'Batna','2026-05-13 21:15:50','2026-05-13 21:15:50'),(6,6,'Béjaïa','2026-05-13 21:15:50','2026-05-13 21:15:50'),(7,7,'Biskra','2026-05-13 21:15:50','2026-05-13 21:15:50'),(8,8,'Béchar','2026-05-13 21:15:50','2026-05-13 21:15:50'),(9,9,'Blida','2026-05-13 21:15:50','2026-05-13 21:15:50'),(10,10,'Bouira','2026-05-13 21:15:50','2026-05-13 21:15:50'),(11,11,'Tamanrasset','2026-05-13 21:15:50','2026-05-13 21:15:50'),(12,12,'Tébessa','2026-05-13 21:15:50','2026-05-13 21:15:50'),(13,13,'Tlemcen','2026-05-13 21:15:50','2026-05-13 21:15:50'),(14,14,'Tiaret','2026-05-13 21:15:50','2026-05-13 21:15:50'),(15,15,'Tizi Ouzou','2026-05-13 21:15:50','2026-05-13 21:15:50'),(16,16,'Alger','2026-05-13 21:15:50','2026-05-13 21:15:50'),(17,17,'Djelfa','2026-05-13 21:15:50','2026-05-13 21:15:50'),(18,18,'Jijel','2026-05-13 21:15:50','2026-05-13 21:15:50'),(19,19,'Sétif','2026-05-13 21:15:50','2026-05-13 21:15:50'),(20,20,'Saïda','2026-05-13 21:15:50','2026-05-13 21:15:50'),(21,21,'Skikda','2026-05-13 21:15:50','2026-05-13 21:15:50'),(22,22,'Sidi Bel Abbès','2026-05-13 21:15:50','2026-05-13 21:15:50'),(23,23,'Annaba','2026-05-13 21:15:50','2026-05-13 21:15:50'),(24,24,'Guelma','2026-05-13 21:15:50','2026-05-13 21:15:50'),(25,25,'Constantine','2026-05-13 21:15:50','2026-05-13 21:15:50'),(26,26,'Médéa','2026-05-13 21:15:50','2026-05-13 21:15:50'),(27,27,'Mostaganem','2026-05-13 21:15:50','2026-05-13 21:15:50'),(28,28,'M\'Sila','2026-05-13 21:15:50','2026-05-13 21:15:50'),(29,29,'Mascara','2026-05-13 21:15:50','2026-05-13 21:15:50'),(30,30,'Ouargla','2026-05-13 21:15:50','2026-05-13 21:15:50'),(31,31,'Oran','2026-05-13 21:15:50','2026-05-13 21:15:50'),(32,32,'El Bayadh','2026-05-13 21:15:50','2026-05-13 21:15:50'),(33,33,'Illizi','2026-05-13 21:15:50','2026-05-13 21:15:50'),(34,34,'Bordj Bou Arréridj','2026-05-13 21:15:50','2026-05-13 21:15:50'),(35,35,'Boumerdès','2026-05-13 21:15:50','2026-05-13 21:15:50'),(36,36,'El Tarf','2026-05-13 21:15:50','2026-05-13 21:15:50'),(37,37,'Tindouf','2026-05-13 21:15:50','2026-05-13 21:15:50'),(38,38,'Tissemsilt','2026-05-13 21:15:50','2026-05-13 21:15:50'),(39,39,'El Oued','2026-05-13 21:15:50','2026-05-13 21:15:50'),(40,40,'Khenchela','2026-05-13 21:15:50','2026-05-13 21:15:50'),(41,41,'Souk Ahras','2026-05-13 21:15:50','2026-05-13 21:15:50'),(42,42,'Tipaza','2026-05-13 21:15:50','2026-05-13 21:15:50'),(43,43,'Mila','2026-05-13 21:15:50','2026-05-13 21:15:50'),(44,44,'Aïn Defla','2026-05-13 21:15:50','2026-05-13 21:15:50'),(45,45,'Naâma','2026-05-13 21:15:50','2026-05-13 21:15:50'),(46,46,'Aïn Témouchent','2026-05-13 21:15:50','2026-05-13 21:15:50'),(47,47,'Ghardaïa','2026-05-13 21:15:50','2026-05-13 21:15:50'),(48,48,'Relizane','2026-05-13 21:15:50','2026-05-13 21:15:50'),(49,49,'El M\'Ghair','2026-05-13 21:15:50','2026-05-13 21:15:50'),(50,50,'El Meniaa','2026-05-13 21:15:50','2026-05-13 21:15:50'),(51,51,'Ouled Djellal','2026-05-13 21:15:50','2026-05-13 21:15:50'),(52,52,'Bordj Badji Mokhtar','2026-05-13 21:15:50','2026-05-13 21:15:50'),(53,53,'Béni Abbès','2026-05-13 21:15:50','2026-05-13 21:15:50'),(54,54,'Timimoun','2026-05-13 21:15:50','2026-05-13 21:15:50'),(55,55,'Touggourt','2026-05-13 21:15:50','2026-05-13 21:15:50'),(56,56,'Djanet','2026-05-13 21:15:50','2026-05-13 21:15:50'),(57,57,'In Salah','2026-05-13 21:15:50','2026-05-13 21:15:50'),(58,58,'In Guezzam','2026-05-13 21:15:50','2026-05-13 21:15:50');
/*!40000 ALTER TABLE `provinces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `radio_demande`
--

DROP TABLE IF EXISTS `radio_demande`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `radio_demande` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `consultation_id` bigint unsigned DEFAULT NULL,
  `admission_id` bigint unsigned DEFAULT NULL,
  `radiology_exam_type_id` bigint unsigned NOT NULL,
  `urgency` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `scheduled_at` timestamp NULL DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `requested_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `radio_demande_admission_id_foreign` (`admission_id`),
  KEY `radio_demande_radiology_exam_type_id_foreign` (`radiology_exam_type_id`),
  KEY `radio_demande_consultation_id_index` (`consultation_id`),
  KEY `radio_demande_status_index` (`status`),
  KEY `radio_demande_requested_by_index` (`requested_by`),
  CONSTRAINT `radio_demande_admission_id_foreign` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`) ON DELETE SET NULL,
  CONSTRAINT `radio_demande_consultation_id_foreign` FOREIGN KEY (`consultation_id`) REFERENCES `consultations` (`id`) ON DELETE SET NULL,
  CONSTRAINT `radio_demande_radiology_exam_type_id_foreign` FOREIGN KEY (`radiology_exam_type_id`) REFERENCES `radiology_exam_types` (`id`) ON DELETE CASCADE,
  CONSTRAINT `radio_demande_requested_by_foreign` FOREIGN KEY (`requested_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `radio_demande`
--

LOCK TABLES `radio_demande` WRITE;
/*!40000 ALTER TABLE `radio_demande` DISABLE KEYS */;
INSERT INTO `radio_demande` VALUES (1,NULL,NULL,2,'normale','pending',NULL,NULL,4,'2026-05-26 13:50:30','2026-05-26 13:50:30'),(2,NULL,NULL,2,'normale','pending',NULL,NULL,4,'2026-05-26 13:50:38','2026-05-26 13:50:38'),(3,NULL,NULL,2,'normale','pending',NULL,NULL,4,'2026-05-27 05:08:14','2026-05-27 05:08:14'),(4,NULL,NULL,4,'normale','pending',NULL,NULL,4,'2026-05-27 05:09:28','2026-05-27 05:09:28');
/*!40000 ALTER TABLE `radio_demande` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `radio_resultat`
--

DROP TABLE IF EXISTS `radio_resultat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `radio_resultat` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `radio_demande_id` bigint unsigned NOT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_uploaded_at` timestamp NULL DEFAULT NULL,
  `compte_rendu` text COLLATE utf8mb4_unicode_ci,
  `performed_by` bigint unsigned DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `radio_resultat_performed_by_foreign` (`performed_by`),
  KEY `radio_resultat_radio_demande_id_index` (`radio_demande_id`),
  CONSTRAINT `radio_resultat_performed_by_foreign` FOREIGN KEY (`performed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `radio_resultat_radio_demande_id_foreign` FOREIGN KEY (`radio_demande_id`) REFERENCES `radio_demande` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `radio_resultat`
--

LOCK TABLES `radio_resultat` WRITE;
/*!40000 ALTER TABLE `radio_resultat` DISABLE KEYS */;
/*!40000 ALTER TABLE `radio_resultat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `radiology_exam_types`
--

DROP TABLE IF EXISTS `radiology_exam_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `radiology_exam_types` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `radiology_exam_types`
--

LOCK TABLES `radiology_exam_types` WRITE;
/*!40000 ALTER TABLE `radiology_exam_types` DISABLE KEYS */;
INSERT INTO `radiology_exam_types` VALUES (1,'EPAULE (f)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(2,'CLAVICULE (f)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(3,'OMOPLATE',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(4,'HUMERUS (f/p)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(6,'COUDE (f/p)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(8,'AVANT-BRAS(f/p)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(10,'POIGNET(f/p)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(12,'MAIN(P)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(14,'DOIGT(P)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(16,'BASSIN(f)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(17,'HANCHE(f)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(18,'FEMUR(f/p)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(20,'GENOUX(P)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(22,'JAMBE(f/p)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(24,'CHEVILLE(f/p)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(26,'PIED(P)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(28,'ORTEILLE(f)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(29,'ORTEILLE(p)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(30,'THORAX(f)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(31,'GRIL-COSTAL (f)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(32,'GRIL-COSTAL (p)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(33,'STERNUM',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(34,'HEMITHORAX',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(35,'ARTICULATION STERNO CLAVICULAIRE',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(36,'A,S,P (f)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(37,'CRANE (P)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(39,'cavin',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(40,'sinus (f)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(41,'MAXILLAIRE (f)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(42,'OPN',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(43,'ATM',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(44,'RACHIS CERVICAL',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(45,'RACHIS DORSAL',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(46,'RACHIS LOMBAIRE',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(47,'RACHIS LOMBO SACRE',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(48,'RACHIS SACRE-COCCYGIEN',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(49,'RACHIS INCIDENCE OBLIQUE QUELQUE SOIT SEGMENT',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(51,'CHOLANGIOGRAPHIE',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(52,'PANORAMIQUE',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(53,'TDM',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(54,'MAMO BILATE',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(55,'MAMO UNILAT',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(56,'UROGRAPHIE',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(57,'C.UTERIN',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(58,'FISTULOGRAPHIE',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(59,'RADIOSCOPIE',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(60,'TRANSIT DE GRELE',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(61,'Echographie (K)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(63,'BLONDEAU',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(64,'THORAX(P)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(65,'O P N',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(66,'MAIN(f)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(67,'CRANE (F)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(68,'PIED(F)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(69,'DOIGT(F)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59'),(70,'GENOUX(F)',1,'2026-05-17 23:15:59','2026-05-17 23:15:59');
/*!40000 ALTER TABLE `radiology_exam_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_user`
--

DROP TABLE IF EXISTS `role_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_user` (
  `role_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`user_id`),
  KEY `role_user_user_id_foreign` (`user_id`),
  CONSTRAINT `role_user_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_user`
--

LOCK TABLES `role_user` WRITE;
/*!40000 ALTER TABLE `role_user` DISABLE KEYS */;
INSERT INTO `role_user` VALUES (1,1),(1,2),(2,3),(6,3),(2,4),(3,7),(7,8),(8,9),(11,10),(11,11),(8,12),(13,13),(16,14);
/*!40000 ALTER TABLE `role_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `roles_parent_id_foreign` (`parent_id`),
  CONSTRAINT `roles_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `roles` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Admin',NULL,'2026-05-13 21:15:50','2026-05-13 21:15:50'),(2,'Doctor',NULL,'2026-05-13 21:15:50','2026-05-13 21:15:50'),(3,'BDE',NULL,'2026-05-13 21:15:50','2026-05-13 21:15:50'),(4,'Pharmacy',NULL,'2026-05-13 21:15:50','2026-05-13 21:15:50'),(5,'Reception',NULL,'2026-05-13 21:15:50','2026-05-13 21:15:50'),(6,'ChefService',NULL,'2026-05-15 15:41:41','2026-05-15 15:41:41'),(7,'RadioTech',15,'2026-05-20 11:23:02','2026-05-25 01:47:25'),(8,'LabTech',14,'2026-05-22 11:29:50','2026-05-25 01:47:25'),(9,'Receptionist',NULL,'2026-05-22 14:19:15','2026-05-22 14:19:15'),(11,'LabAssistant',8,'2026-05-22 14:19:15','2026-05-22 14:19:15'),(13,'HeadChief',NULL,'2026-05-22 14:48:16','2026-05-22 14:48:16'),(14,'LabHeadChief',NULL,'2026-05-25 01:47:25','2026-05-25 01:47:25'),(15,'RadioHeadChief',NULL,'2026-05-25 01:47:25','2026-05-25 01:47:25'),(16,'Pharmacien',NULL,'2026-05-25 01:47:25','2026-05-25 01:47:25');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `establishment_unit_id` bigint unsigned NOT NULL,
  `establishment_id` bigint unsigned NOT NULL,
  `name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `capacity` smallint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `rooms_establishment_id_index` (`establishment_id`),
  KEY `rooms_establishment_unit_id_index` (`establishment_unit_id`),
  CONSTRAINT `rooms_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `rooms_establishment_unit_id_foreign` FOREIGN KEY (`establishment_unit_id`) REFERENCES `establishment_units` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,1,1,'Salle','Chambre',7,'2026-05-17 23:11:36','2026-05-17 23:11:36'),(2,2,1,'Salle','Chambre',10,'2026-05-17 23:11:36','2026-05-17 23:11:36'),(3,3,1,'Salle','Chambre',5,'2026-05-17 23:11:36','2026-05-17 23:11:36');
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_geolocations`
--

DROP TABLE IF EXISTS `service_geolocations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_geolocations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `service_id` bigint unsigned NOT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `service_geolocations_service_id_unique` (`service_id`),
  CONSTRAINT `service_geolocations_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_geolocations`
--

LOCK TABLES `service_geolocations` WRITE;
/*!40000 ALTER TABLE `service_geolocations` DISABLE KEYS */;
INSERT INTO `service_geolocations` VALUES (1,3,36.3742038,6.6157259,'2026-05-25 01:13:46','2026-05-25 01:13:46'),(2,4,36.3735050,6.6174237,'2026-05-25 01:13:46','2026-05-25 01:13:46'),(3,5,36.3736271,6.6160148,'2026-05-25 01:13:46','2026-05-25 01:13:46');
/*!40000 ALTER TABLE `service_geolocations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_types`
--

DROP TABLE IF EXISTS `service_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_types` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `label` varchar(135) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_types`
--

LOCK TABLES `service_types` WRITE;
/*!40000 ALTER TABLE `service_types` DISABLE KEYS */;
INSERT INTO `service_types` VALUES (1,'URGENCE','2026-05-13 21:15:52','2026-05-13 21:15:52'),(2,'CHIRURGIE','2026-05-13 21:15:52','2026-05-13 21:15:52'),(3,'MEDECINE','2026-05-13 21:15:52','2026-05-13 21:15:52'),(4,'CONSULTATION','2026-05-13 21:15:52','2026-05-13 21:15:52'),(5,'LABORATOIRE','2026-05-13 21:15:52','2026-05-13 21:15:52'),(6,'IMAGERIE','2026-05-13 21:15:52','2026-05-13 21:15:52'),(7,'PHARMACIE','2026-05-13 21:15:52','2026-05-13 21:15:52'),(8,'ADMINISTRATION','2026-05-13 21:15:52','2026-05-13 21:15:52'),(9,'LOGISTIQUE','2026-05-13 21:15:52','2026-05-13 21:15:52'),(10,'ENSEIGNEMENT','2026-05-13 21:15:52','2026-05-13 21:15:52'),(11,'URGENCES MEDICO-CHIR.','2026-05-14 08:04:38','2026-05-14 08:04:38'),(12,'MEDECINE INTERNE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(13,'MEDECINE INFANTILE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(14,'GASTRO-ENTEROLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(15,'CARDIOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(16,'DERMATOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(17,'NEUROLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(18,'PSYCHIATRIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(19,'DIABETOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(20,'REANIMATION MEDICALE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(21,'MALADIES RESPIRATOIRES','2026-05-14 08:04:38','2026-05-14 08:04:38'),(22,'RHUMATOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(23,'NEPHROLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(24,'ENDOCRINOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(25,'MALADIES INFECTUEUSES','2026-05-14 08:04:38','2026-05-14 08:04:38'),(26,'MEDECINE NUCLEAIRE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(27,'MEDECINE SPORTIVE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(28,'MALADIES INFECTUEUSES A','2026-05-14 08:04:38','2026-05-14 08:04:38'),(29,'MALADIES INFECTUEUSES B','2026-05-14 08:04:38','2026-05-14 08:04:38'),(30,'MALADIES INFECTUEUSES C','2026-05-14 08:04:38','2026-05-14 08:04:38'),(31,'MEDECINE LEGALE & ISOL.','2026-05-14 08:04:38','2026-05-14 08:04:38'),(32,'NEONATALOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(33,'SERVICE DES BRULES','2026-05-14 08:04:38','2026-05-14 08:04:38'),(34,'ALLERGOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(35,'HEMODIALYSE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(36,'ONCOLOGIE MEDICALE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(37,'RADIOTHERAPIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(38,'HEMATOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(39,'REEDUCATION FONCTIONNELLE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(40,'ACUPUNCTURE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(41,'PEDO-PSYCHIATRIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(42,'MEDECINE DU TRAVAIL','2026-05-14 08:04:38','2026-05-14 08:04:38'),(43,'ANESTHESIE-REANIMATION','2026-05-14 08:04:38','2026-05-14 08:04:38'),(44,'URGENCES CHIRURGICALES','2026-05-14 08:04:38','2026-05-14 08:04:38'),(45,'CHIRURGIE CARDIAQUE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(46,'GREFFE RENALE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(47,'CHIRURGIE INFANTILE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(48,'CHIRURGIE GENERALE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(49,'ORTHOPEDIE-TRAUMATOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(50,'CHIRURGIE MAXILLO FACIALE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(51,'UROLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(52,'O.R.L.','2026-05-14 08:04:38','2026-05-14 08:04:38'),(53,'NEURO CHIRURGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(54,'OPHTALMOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(55,'MATERNITE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(56,'CHIRURGIE THORACIQUE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(57,'GYNECOLOGIE OBSTETRIQUE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(58,'CHIRURGIE PLASTIQUE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(59,'SENOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(60,'CHIR. CARDIO-VASCULAIRE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(61,'CHIRURGIE VASCULAIRE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(62,'CHIRURGIE HEPATOBILAIRE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(63,'LABORATOIRE TOXICOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(64,'LABORATOIRE PARASITOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(65,'LABORATOIRE MICROBIOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(66,'CENTRE TRANS. SANGUINE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(67,'LABORATOIRE BIOCHIMIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(68,'LABO. ANATOMIE PATHOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(69,'LABORATOIRE HEMATHOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(70,'LABORATOIRE IMMUNOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(71,'LABORATOIRE HEMOBIOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(72,'LAB. HYDROBROMATOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(73,'NEURO RADIOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(74,'RADIOLOGIE CENTRALE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(75,'DENTIS. OPERAT.& CONSERV.','2026-05-14 08:04:38','2026-05-14 08:04:38'),(76,'PATHOLOGIE BUCCO DENTAIRE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(77,'O.D.F','2026-05-14 08:04:38','2026-05-14 08:04:38'),(78,'PROTHESE DENTAIRE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(79,'PARO-ODONTO','2026-05-14 08:04:38','2026-05-14 08:04:38'),(80,'MAGASIN','2026-05-14 08:04:38','2026-05-14 08:04:38'),(81,'MAGASIN INSTRUMENTATION','2026-05-14 08:04:38','2026-05-14 08:04:38'),(82,'CHIRURGIE CARCINOLOGIQUE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(83,'ONCOLOGIE PEDIATRIQUE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(84,'ONCOLOGIE MEDICALE ADULTE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(85,'CARDIOLOGIE A1','2026-05-14 08:04:38','2026-05-14 08:04:38'),(86,'CARDIOLOGIE A2','2026-05-14 08:04:38','2026-05-14 08:04:38'),(87,'CHIRURGIE GENERALE A','2026-05-14 08:04:38','2026-05-14 08:04:38'),(88,'CHIRURGIE GENERALE B','2026-05-14 08:04:38','2026-05-14 08:04:38'),(89,'CHIRURGIE ORTHOPEDIQUE TRAUMALOLOGIQUE A','2026-05-14 08:04:38','2026-05-14 08:04:38'),(90,'CHIRURGIE ORTHOPEDIQUE TRAUMALOLOGIQUE B','2026-05-14 08:04:38','2026-05-14 08:04:38'),(91,'CHIRURGIE THORACIQUE ET CARDIOVASCULAIRE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(92,'HEPATOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(93,'HEMOBIOLOGIE ET BANQUE DE SANG','2026-05-14 08:04:38','2026-05-14 08:04:38'),(94,'MEDECINE PHYSIQUE ET READAPTATION','2026-05-14 08:04:38','2026-05-14 08:04:38'),(95,'NEPHROLOGIE-HEMODIALYSE','2026-05-14 08:04:38','2026-05-14 08:04:38'),(96,'OPHTALMOLOGIE A','2026-05-14 08:04:38','2026-05-14 08:04:38'),(97,'OPHTALMOLOGIE B','2026-05-14 08:04:38','2026-05-14 08:04:38'),(98,'PNEUMOLOGIE-PHTISIOLOGIE','2026-05-14 08:04:38','2026-05-14 08:04:38');
/*!40000 ALTER TABLE `service_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_user`
--

DROP TABLE IF EXISTS `service_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_user` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `service_id` bigint unsigned NOT NULL,
  `is_chef` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `service_user_user_id_service_id_unique` (`user_id`,`service_id`),
  KEY `service_user_service_id_foreign` (`service_id`),
  KEY `service_user_user_is_chef_index` (`user_id`,`is_chef`),
  CONSTRAINT `service_user_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE,
  CONSTRAINT `service_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_user`
--

LOCK TABLES `service_user` WRITE;
/*!40000 ALTER TABLE `service_user` DISABLE KEYS */;
INSERT INTO `service_user` VALUES (2,3,3,1,'2026-05-15 15:38:44','2026-05-15 15:38:44'),(3,4,3,0,'2026-05-15 18:07:44','2026-05-15 18:07:44');
/*!40000 ALTER TABLE `service_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `services` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(135) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `chief_id` bigint unsigned DEFAULT NULL,
  `medical_chief_id` bigint unsigned DEFAULT NULL,
  `service_type_id` bigint unsigned DEFAULT NULL,
  `max_duration` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `services_chief_id_foreign` (`chief_id`),
  KEY `services_medical_chief_id_foreign` (`medical_chief_id`),
  KEY `services_service_type_id_foreign` (`service_type_id`),
  KEY `services_establishment_id_index` (`establishment_id`),
  CONSTRAINT `services_chief_id_foreign` FOREIGN KEY (`chief_id`) REFERENCES `users` (`id`),
  CONSTRAINT `services_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `services_medical_chief_id_foreign` FOREIGN KEY (`medical_chief_id`) REFERENCES `users` (`id`),
  CONSTRAINT `services_service_type_id_foreign` FOREIGN KEY (`service_type_id`) REFERENCES `service_types` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `services`
--

LOCK TABLES `services` WRITE;
/*!40000 ALTER TABLE `services` DISABLE KEYS */;
INSERT INTO `services` VALUES (3,'MEDECINE INTERNE',1,3,NULL,12,NULL,'2026-05-15 15:38:30','2026-05-23 02:01:31',1),(4,'Laboratoire Central',1,NULL,NULL,5,NULL,'2026-05-22 12:57:57','2026-05-23 02:01:51',1),(5,'Radiologie Centrale',1,NULL,NULL,6,NULL,'2026-05-23 01:58:25','2026-05-23 02:02:04',1);
/*!40000 ALTER TABLE `services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('529d3JMrJx6x55lRAAgaMPtintR4ykvsAhlkjpcH',4,'172.21.0.5','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','eyJfdG9rZW4iOiI5bTg4RHVQWkFBNzVSRXFpWFl0WkxGdjlpcmxvSjFhQzdKNU14UXl2IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdFwvYXBpXC9jbGluaWNhbC1jb3JlXC9zZXJ2aWNlc1wvM1wvYm94ZXMiLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjR9',1778872270),('HdU9ODDT7cNHSlvBte5JEbn35Ia2T3ymEJkChb8T',NULL,'172.21.0.5','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJRbExnVklxVEhSQzV0aTZyQm1ZZENEZlhtb1NycXpvcmpnaTZNZ21rIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdFwvYXBpXC9jbGluaWNhbC1jb3JlXC93YWl0aW5nLWxpc3RzP3NlcnZpY2VfaWQ9MyIsInJvdXRlIjoid2FpdGluZy1saXN0cy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1778958879),('Kkhj7jybeXfLDSzlKPsxljlzbYvzsmSEhemujwdV',4,'172.21.0.5','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJsU2VURncxbTdET1VlWXNwanpuNUF6ZXZWVFNYVGpFMmF6TE9YOVFDIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6NCwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdFwvYXBpXC9jbGluaWNhbC1jb3JlXC9zZXJ2aWNlc1wvM1wvYm94ZXMiLCJyb3V0ZSI6ImdlbmVyYXRlZDo6N2c4ckVDYklHdHlLRUdpNiJ9fQ==',1778995414),('TtHRpRYHQcqKfdWIhutJ7cMvVJA5e92YcSdCHDxU',4,'172.21.0.5','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJzcGR4T2x0cWZoVWwxMGd4WEZtM2p6SzJRZUxxbkRJTkJGeDdDWndRIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdFwvYXBpXC9jbGluaWNhbC1jb3JlXC9zZXJ2aWNlc1wvM1wvYm94ZXMiLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjR9',1778930181),('Zh47B4WKwKLetAIbK6qzQBTB4fSYyhxzo27rciWR',NULL,'172.21.0.5','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJzMWdIRXFKanh5cTFjZ1RlQkpyVEp2YkNvWXlaQU5hOVFBRUZzQ2ZUIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdFwvYXBpXC9jbGluaWNhbC1jb3JlXC9zZXJ2aWNlc1wvM1wvYm94ZXMiLCJyb3V0ZSI6ImdlbmVyYXRlZDo6N2c4ckVDYklHdHlLRUdpNiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1778958879);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `surgical_procedures`
--

DROP TABLE IF EXISTS `surgical_procedures`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `surgical_procedures` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `admission_id` bigint unsigned NOT NULL,
  `patient_id` bigint unsigned NOT NULL,
  `performed_by` bigint unsigned DEFAULT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `details` text COLLATE utf8mb4_unicode_ci,
  `performed_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `surgical_procedures_patient_id_foreign` (`patient_id`),
  KEY `surgical_procedures_performed_by_foreign` (`performed_by`),
  KEY `surgical_procedures_admission_id_index` (`admission_id`),
  CONSTRAINT `surgical_procedures_admission_id_foreign` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `surgical_procedures_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `surgical_procedures_performed_by_foreign` FOREIGN KEY (`performed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `surgical_procedures`
--

LOCK TABLES `surgical_procedures` WRITE;
/*!40000 ALTER TABLE `surgical_procedures` DISABLE KEYS */;
/*!40000 ALTER TABLE `surgical_procedures` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `triages`
--

DROP TABLE IF EXISTS `triages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `triages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `waiting_list_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `patient_id` bigint unsigned DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  `temperature` decimal(4,1) DEFAULT NULL,
  `tension_sys` smallint unsigned DEFAULT NULL,
  `tension_dia` smallint unsigned DEFAULT NULL,
  `heart_rate` smallint unsigned DEFAULT NULL,
  `spo2` smallint unsigned DEFAULT NULL,
  `weight` smallint unsigned DEFAULT NULL,
  `pain_score` smallint unsigned DEFAULT NULL,
  `urgency_level` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'green',
  `orientation` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `symptoms` json DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `triages_user_id_foreign` (`user_id`),
  KEY `triages_patient_id_foreign` (`patient_id`),
  KEY `triages_waiting_list_id_index` (`waiting_list_id`),
  KEY `triages_establishment_id_index` (`establishment_id`),
  CONSTRAINT `triages_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `triages_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE SET NULL,
  CONSTRAINT `triages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `triages_waiting_list_id_foreign` FOREIGN KEY (`waiting_list_id`) REFERENCES `waiting_lists` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `triages`
--

LOCK TABLES `triages` WRITE;
/*!40000 ALTER TABLE `triages` DISABLE KEYS */;
/*!40000 ALTER TABLE `triages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `matricule` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_ar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name_ar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `poste_id` bigint unsigned DEFAULT NULL,
  `service_id` bigint unsigned DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_consultant` tinyint(1) NOT NULL DEFAULT '0',
  `establishment_id` bigint unsigned DEFAULT NULL,
  `must_change_password` tinyint(1) NOT NULL DEFAULT '1',
  `password_changed_at` timestamp NULL DEFAULT NULL,
  `onboarding_completed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_username_unique` (`username`),
  KEY `users_establishment_id_foreign` (`establishment_id`),
  KEY `users_poste_id_foreign` (`poste_id`),
  KEY `users_service_id_foreign` (`service_id`),
  KEY `users_username_is_active_index` (`username`,`is_active`),
  CONSTRAINT `users_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE SET NULL,
  CONSTRAINT `users_poste_id_foreign` FOREIGN KEY (`poste_id`) REFERENCES `postes` (`id`) ON DELETE SET NULL,
  CONSTRAINT `users_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,NULL,'Administrator',NULL,NULL,NULL,NULL,NULL,'admin@healthmap.com',NULL,NULL,NULL,'$2y$12$W4W38qFNxWAbpabl6fIekuf9KSBuSSnk7cQ7n4LVM/oo4oQAUOAIS',0,1,NULL,NULL,NULL,NULL,'2026-05-13 21:38:00','2026-06-10 11:55:21'),(2,NULL,'Administrator (CHU Ibn Badis Constantine)',NULL,NULL,NULL,NULL,NULL,'admin@chu-constantine.local','admin-chu-constantine',1,NULL,'$2y$12$N3H3wpWo.l0153dsdtTpieENClJZUDCqqQVQeh97h2GeTG1Hwuf06',0,1,0,NULL,NULL,NULL,'2026-05-14 08:51:41','2026-05-14 18:39:41'),(3,NULL,'KITOUNI','Yacine',NULL,NULL,NULL,NULL,NULL,'ykitouni',1,NULL,'$2y$12$ngOGEp3wVnRyptFa/.fF5e5Y1QQqXdJIJaFOh6EjYt4rpT5EslIlu',0,1,1,NULL,NULL,NULL,'2026-05-14 21:26:18','2026-05-30 01:28:01'),(4,NULL,'BENALI','Ahmed',NULL,NULL,NULL,3,'a.benali@healthmap.dz','a.benali',1,NULL,'$2y$12$kA7fdu4ajkCXZR5VLEMnL.egk6S9rNAa9G64bIaT9vQOiGEV5HAKe',1,1,1,NULL,NULL,NULL,'2026-05-15 17:04:50','2026-05-15 17:04:50'),(7,NULL,'BUREAU','Entrées',NULL,NULL,NULL,NULL,'bde@healthmap.dz','bde',1,NULL,'$2y$12$9gHHt9bWeyxokV8yr0m10.dS7TRUc9rOGXUXa35Y//5InaAq3OC4G',0,1,1,NULL,NULL,NULL,'2026-05-18 15:21:25','2026-05-18 15:21:25'),(8,NULL,'Radiologue','Test',NULL,NULL,NULL,NULL,'radio@healthmap.dz','radio',1,NULL,'$2y$12$NWrA8h698z5kiYgmU5.IIux0twabDcpf7.DnjJewrpQzPdkzmFNx2',0,1,1,NULL,NULL,NULL,'2026-05-20 11:23:04','2026-05-20 11:25:38'),(9,NULL,'Laborantin','Test',NULL,NULL,NULL,4,'labo@healthmap.dz','labo',1,NULL,'$2y$12$dvww8Y8Bh3uo.BdNqVxHJurnpy9vyTFLVa6XDLubCjMg6DL9gPg8G',0,1,1,NULL,NULL,NULL,'2026-05-22 11:29:51','2026-05-22 11:29:51'),(10,NULL,'Réceptionniste','Labo',NULL,NULL,9,4,'lab.reception@healthmap.dz','lab_reception',1,NULL,'$2y$12$9nBNzTmpBerShImIK4k8pO5bQsK6ha/b02N8xHkGDJzvpBFPNibPC',0,1,1,NULL,NULL,NULL,'2026-05-22 14:48:17','2026-05-22 14:48:17'),(11,NULL,'Assistant','Labo',NULL,NULL,10,4,'lab.assistant@healthmap.dz','lab_assistant',1,NULL,'$2y$12$oCzZ85annK5c.wai7pzeSuuL1P2BalNYXDtX0ARisBcY0P5cqwV52',0,1,1,NULL,NULL,NULL,'2026-05-22 14:48:17','2026-05-22 14:48:17'),(12,NULL,'Technicien','Labo',NULL,NULL,11,4,'lab.tech@healthmap.dz','lab_tech',1,NULL,'$2y$12$1IflJo8DI9ZHOYYbnM.EX.GpwbfRzDTkBOfpgIR54nBkjZNbSgc4.',0,1,1,NULL,NULL,NULL,'2026-05-22 14:48:18','2026-05-22 14:48:18'),(13,NULL,'Chef','Laboratoire',NULL,NULL,12,4,'lab.chief@healthmap.dz','lab_chief',1,NULL,'$2y$12$vDG2VjZ5nSZsN0RdK3Cm..sfXVHlIQTm1sNoKIBqKJOYSpg5eDg/C',0,1,1,NULL,NULL,NULL,'2026-05-22 14:48:18','2026-05-22 14:48:18'),(14,NULL,'Pharmacien','Principal',NULL,NULL,NULL,NULL,NULL,'pharma',1,NULL,'$2y$12$5s48sbQVJP1evTHjtythIuI2wOguol2Y7J39k8hs7160gZ5NLOlvS',0,1,1,NULL,NULL,NULL,'2026-05-25 02:11:04','2026-05-25 02:11:04');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vital_sign_types`
--

DROP TABLE IF EXISTS `vital_sign_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vital_sign_types` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vital_sign_types`
--

LOCK TABLES `vital_sign_types` WRITE;
/*!40000 ALTER TABLE `vital_sign_types` DISABLE KEYS */;
INSERT INTO `vital_sign_types` VALUES (1,'Poids','kg','monitor_weight','blue',1,'2026-05-18 17:05:52','2026-05-18 17:05:52'),(2,'Taille','cm','height','green',2,'2026-05-18 17:05:52','2026-05-18 17:05:52'),(3,'TempÃ©rature','Â°C','thermostat','red',3,'2026-05-18 17:05:52','2026-05-18 17:05:52'),(4,'Pouls','bpm','favorite','pink',4,'2026-05-18 17:05:52','2026-05-18 17:05:52'),(5,'Tension artÃ©rielle (sys)','mmHg','speed','orange',5,'2026-05-18 17:05:52','2026-05-18 17:05:52'),(6,'Tension artÃ©rielle (dia)','mmHg','speed','orange',6,'2026-05-18 17:05:52','2026-05-18 17:05:52'),(7,'Saturation O2','%','air','cyan',7,'2026-05-18 17:05:52','2026-05-18 17:05:52'),(8,'FrÃ©quence respiratoire','/min','air','teal',8,'2026-05-18 17:05:52','2026-05-18 17:05:52'),(9,'GlycÃ©mie','g/L','water_drop','purple',9,'2026-05-18 17:05:52','2026-05-18 17:05:52');
/*!40000 ALTER TABLE `vital_sign_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vital_signs`
--

DROP TABLE IF EXISTS `vital_signs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vital_signs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `vital_sign_type_id` bigint unsigned NOT NULL,
  `admission_id` bigint unsigned NOT NULL,
  `patient_id` bigint unsigned NOT NULL,
  `value` decimal(8,2) NOT NULL,
  `measured_at` timestamp NOT NULL,
  `measured_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `vital_signs_vital_sign_type_id_foreign` (`vital_sign_type_id`),
  KEY `vital_signs_measured_by_foreign` (`measured_by`),
  KEY `vital_signs_admission_id_vital_sign_type_id_index` (`admission_id`,`vital_sign_type_id`),
  KEY `vital_signs_patient_id_measured_at_index` (`patient_id`,`measured_at`),
  CONSTRAINT `vital_signs_admission_id_foreign` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `vital_signs_measured_by_foreign` FOREIGN KEY (`measured_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `vital_signs_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `vital_signs_vital_sign_type_id_foreign` FOREIGN KEY (`vital_sign_type_id`) REFERENCES `vital_sign_types` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vital_signs`
--

LOCK TABLES `vital_signs` WRITE;
/*!40000 ALTER TABLE `vital_signs` DISABLE KEYS */;
/*!40000 ALTER TABLE `vital_signs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `waiting_lists`
--

DROP TABLE IF EXISTS `waiting_lists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `waiting_lists` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` bigint unsigned NOT NULL,
  `service_id` bigint unsigned NOT NULL,
  `box_id` bigint unsigned DEFAULT NULL,
  `priority` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'green',
  `added_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'waiting',
  `called_at` timestamp NULL DEFAULT NULL,
  `consultation_at` timestamp NULL DEFAULT NULL,
  `called_count` smallint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `establishment_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `waiting_lists_patient_id_foreign` (`patient_id`),
  KEY `waiting_lists_service_id_foreign` (`service_id`),
  KEY `waiting_lists_establishment_id_index` (`establishment_id`),
  KEY `waiting_lists_box_id_status_index` (`box_id`,`status`),
  CONSTRAINT `waiting_lists_box_id_foreign` FOREIGN KEY (`box_id`) REFERENCES `boxes` (`id`) ON DELETE SET NULL,
  CONSTRAINT `waiting_lists_establishment_id_foreign` FOREIGN KEY (`establishment_id`) REFERENCES `establishments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `waiting_lists_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `waiting_lists_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `waiting_lists`
--

LOCK TABLES `waiting_lists` WRITE;
/*!40000 ALTER TABLE `waiting_lists` DISABLE KEYS */;
INSERT INTO `waiting_lists` VALUES (1,2,3,1,'red','2026-05-17 06:09:35','completed','2026-05-19 10:58:48','2026-05-19 10:58:50',1,'2026-05-17 06:09:35','2026-05-19 10:58:50',1),(2,2,3,1,'red','2026-05-26 13:03:03','completed','2026-05-26 13:49:42','2026-05-26 13:49:42',1,'2026-05-26 13:03:03','2026-05-26 13:49:42',1),(3,3,3,1,'orange','2026-05-26 13:28:03','completed','2026-05-31 23:53:23','2026-06-10 12:17:18',2,'2026-05-26 13:28:03','2026-06-10 12:17:18',1),(4,4,3,1,'green','2026-05-26 13:43:03','completed',NULL,NULL,1,'2026-05-26 13:43:03','2026-06-10 16:10:53',1);
/*!40000 ALTER TABLE `waiting_lists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'healthmap'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-11 19:39:02
