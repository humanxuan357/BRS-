-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: bsr_system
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
-- Current Database: `bsr_system`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `bsr_system` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `bsr_system`;

--
-- Table structure for table `audit_log`
--

DROP TABLE IF EXISTS `audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_log` (
  `log_id` bigint NOT NULL AUTO_INCREMENT,
  `principal_id` int DEFAULT NULL,
  `employee_id` int DEFAULT NULL,
  `actor_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `operate_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `module` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `table_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `record_id` bigint DEFAULT NULL,
  `action` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `before_value` json DEFAULT NULL,
  `after_value` json DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_high_risk` tinyint NOT NULL DEFAULT '0',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `principal_id` (`principal_id`),
  KEY `employee_id` (`employee_id`),
  KEY `ix_audit_time` (`operate_time`),
  CONSTRAINT `audit_log_ibfk_1` FOREIGN KEY (`principal_id`) REFERENCES `principal` (`principal_id`),
  CONSTRAINT `audit_log_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=500 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_log`
--

LOCK TABLES `audit_log` WRITE;
/*!40000 ALTER TABLE `audit_log` DISABLE KEYS */;
INSERT INTO `audit_log` VALUES (1,1,1,'员工','2026-11-10 18:38:08','principal','principal',1,'登录',NULL,'{\"login_name\": \"admin\"}',NULL,0,NULL),(2,6,NULL,'顾客','2026-11-10 21:57:26','principal','principal',6,'登录',NULL,'{\"login_name\": \"19313008856@163.com\"}',NULL,0,NULL),(3,1,1,'员工','2026-11-10 22:07:43','principal','principal',1,'登录',NULL,'{\"login_name\": \"admin\"}',NULL,0,NULL),(4,1,1,'员工','2026-11-10 22:07:43','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(5,1,1,'员工','2026-11-10 22:14:30','principal','principal',1,'登录',NULL,'{\"login_name\": \"admin\"}',NULL,0,NULL),(6,1,1,'员工','2026-11-10 22:14:30','business_rule','business_rule',NULL,'核定规则','{\"rule_key\": \"booking_hold_minutes\", \"rule_value\": null, \"approved_at\": null, \"approved_by\": null, \"rule_version\": null}','{\"rule_key\": \"booking_hold_minutes\", \"rule_value\": 30, \"rule_version\": \"confirmed-20261110\"}',NULL,0,NULL),(7,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',1,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 08:00:00\", \"store_id\": 1}',NULL,0,NULL),(8,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',2,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 08:30:00\", \"store_id\": 1}',NULL,0,NULL),(9,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',3,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 09:00:00\", \"store_id\": 1}',NULL,0,NULL),(10,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',4,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 09:30:00\", \"store_id\": 1}',NULL,0,NULL),(11,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',5,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 10:00:00\", \"store_id\": 1}',NULL,0,NULL),(12,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',6,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 10:30:00\", \"store_id\": 1}',NULL,0,NULL),(13,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',7,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 11:00:00\", \"store_id\": 1}',NULL,0,NULL),(14,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',8,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 11:30:00\", \"store_id\": 1}',NULL,0,NULL),(15,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',9,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 12:00:00\", \"store_id\": 1}',NULL,0,NULL),(16,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',10,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 12:30:00\", \"store_id\": 1}',NULL,0,NULL),(17,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',11,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 13:00:00\", \"store_id\": 1}',NULL,0,NULL),(18,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',12,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 13:30:00\", \"store_id\": 1}',NULL,0,NULL),(19,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',13,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 14:00:00\", \"store_id\": 1}',NULL,0,NULL),(20,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',14,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 14:30:00\", \"store_id\": 1}',NULL,0,NULL),(21,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',15,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 15:00:00\", \"store_id\": 1}',NULL,0,NULL),(22,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',16,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 15:30:00\", \"store_id\": 1}',NULL,0,NULL),(23,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',17,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 16:00:00\", \"store_id\": 1}',NULL,0,NULL),(24,1,1,'员工','2026-11-10 22:14:30','booking_capacity','booking_capacity',18,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 16:30:00\", \"store_id\": 1}',NULL,0,NULL),(25,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',19,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 17:00:00\", \"store_id\": 1}',NULL,0,NULL),(26,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',20,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 17:30:00\", \"store_id\": 1}',NULL,0,NULL),(27,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',21,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 18:00:00\", \"store_id\": 1}',NULL,0,NULL),(28,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',22,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 18:30:00\", \"store_id\": 1}',NULL,0,NULL),(29,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',23,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 19:00:00\", \"store_id\": 1}',NULL,0,NULL),(30,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',24,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 19:30:00\", \"store_id\": 1}',NULL,0,NULL),(31,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',25,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 20:00:00\", \"store_id\": 1}',NULL,0,NULL),(32,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',26,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 20:30:00\", \"store_id\": 1}',NULL,0,NULL),(33,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',27,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 21:00:00\", \"store_id\": 1}',NULL,0,NULL),(34,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',28,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 21:30:00\", \"store_id\": 1}',NULL,0,NULL),(35,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',29,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 08:00:00\", \"store_id\": 1}',NULL,0,NULL),(36,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',30,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 08:30:00\", \"store_id\": 1}',NULL,0,NULL),(37,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',31,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 09:00:00\", \"store_id\": 1}',NULL,0,NULL),(38,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',32,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 09:30:00\", \"store_id\": 1}',NULL,0,NULL),(39,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',33,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 10:00:00\", \"store_id\": 1}',NULL,0,NULL),(40,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',34,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 10:30:00\", \"store_id\": 1}',NULL,0,NULL),(41,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',35,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 11:00:00\", \"store_id\": 1}',NULL,0,NULL),(42,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',36,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 11:30:00\", \"store_id\": 1}',NULL,0,NULL),(43,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',37,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 12:00:00\", \"store_id\": 1}',NULL,0,NULL),(44,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',38,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 12:30:00\", \"store_id\": 1}',NULL,0,NULL),(45,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',39,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 13:00:00\", \"store_id\": 1}',NULL,0,NULL),(46,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',40,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 13:30:00\", \"store_id\": 1}',NULL,0,NULL),(47,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',41,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 14:00:00\", \"store_id\": 1}',NULL,0,NULL),(48,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',42,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 14:30:00\", \"store_id\": 1}',NULL,0,NULL),(49,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',43,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 15:00:00\", \"store_id\": 1}',NULL,0,NULL),(50,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',44,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 15:30:00\", \"store_id\": 1}',NULL,0,NULL),(51,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',45,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 16:00:00\", \"store_id\": 1}',NULL,0,NULL),(52,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',46,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 16:30:00\", \"store_id\": 1}',NULL,0,NULL),(53,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',47,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 17:00:00\", \"store_id\": 1}',NULL,0,NULL),(54,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',48,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 17:30:00\", \"store_id\": 1}',NULL,0,NULL),(55,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',49,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 18:00:00\", \"store_id\": 1}',NULL,0,NULL),(56,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',50,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 18:30:00\", \"store_id\": 1}',NULL,0,NULL),(57,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',51,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 19:00:00\", \"store_id\": 1}',NULL,0,NULL),(58,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',52,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 19:30:00\", \"store_id\": 1}',NULL,0,NULL),(59,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',53,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 20:00:00\", \"store_id\": 1}',NULL,0,NULL),(60,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',54,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 20:30:00\", \"store_id\": 1}',NULL,0,NULL),(61,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',55,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 21:00:00\", \"store_id\": 1}',NULL,0,NULL),(62,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',56,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 21:30:00\", \"store_id\": 1}',NULL,0,NULL),(63,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',57,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 08:00:00\", \"store_id\": 1}',NULL,0,NULL),(64,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',58,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 08:30:00\", \"store_id\": 1}',NULL,0,NULL),(65,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',59,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 09:00:00\", \"store_id\": 1}',NULL,0,NULL),(66,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',60,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 09:30:00\", \"store_id\": 1}',NULL,0,NULL),(67,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',61,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 10:00:00\", \"store_id\": 1}',NULL,0,NULL),(68,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',62,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 10:30:00\", \"store_id\": 1}',NULL,0,NULL),(69,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',63,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 11:00:00\", \"store_id\": 1}',NULL,0,NULL),(70,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',64,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 11:30:00\", \"store_id\": 1}',NULL,0,NULL),(71,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',65,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 12:00:00\", \"store_id\": 1}',NULL,0,NULL),(72,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',66,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 12:30:00\", \"store_id\": 1}',NULL,0,NULL),(73,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',67,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 13:00:00\", \"store_id\": 1}',NULL,0,NULL),(74,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',68,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 13:30:00\", \"store_id\": 1}',NULL,0,NULL),(75,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',69,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 14:00:00\", \"store_id\": 1}',NULL,0,NULL),(76,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',70,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 14:30:00\", \"store_id\": 1}',NULL,0,NULL),(77,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',71,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 15:00:00\", \"store_id\": 1}',NULL,0,NULL),(78,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',72,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 15:30:00\", \"store_id\": 1}',NULL,0,NULL),(79,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',73,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 16:00:00\", \"store_id\": 1}',NULL,0,NULL),(80,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',74,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 16:30:00\", \"store_id\": 1}',NULL,0,NULL),(81,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',75,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 17:00:00\", \"store_id\": 1}',NULL,0,NULL),(82,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',76,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 17:30:00\", \"store_id\": 1}',NULL,0,NULL),(83,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',77,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 18:00:00\", \"store_id\": 1}',NULL,0,NULL),(84,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',78,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 18:30:00\", \"store_id\": 1}',NULL,0,NULL),(85,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',79,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 19:00:00\", \"store_id\": 1}',NULL,0,NULL),(86,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',80,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 19:30:00\", \"store_id\": 1}',NULL,0,NULL),(87,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',81,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 20:00:00\", \"store_id\": 1}',NULL,0,NULL),(88,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',82,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 20:30:00\", \"store_id\": 1}',NULL,0,NULL),(89,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',83,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 21:00:00\", \"store_id\": 1}',NULL,0,NULL),(90,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',84,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 21:30:00\", \"store_id\": 1}',NULL,0,NULL),(91,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',85,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 08:00:00\", \"store_id\": 1}',NULL,0,NULL),(92,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',86,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 08:30:00\", \"store_id\": 1}',NULL,0,NULL),(93,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',87,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 09:00:00\", \"store_id\": 1}',NULL,0,NULL),(94,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',88,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 09:30:00\", \"store_id\": 1}',NULL,0,NULL),(95,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',89,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 10:00:00\", \"store_id\": 1}',NULL,0,NULL),(96,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',90,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 10:30:00\", \"store_id\": 1}',NULL,0,NULL),(97,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',91,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 11:00:00\", \"store_id\": 1}',NULL,0,NULL),(98,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',92,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 11:30:00\", \"store_id\": 1}',NULL,0,NULL),(99,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',93,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 12:00:00\", \"store_id\": 1}',NULL,0,NULL),(100,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',94,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 12:30:00\", \"store_id\": 1}',NULL,0,NULL),(101,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',95,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 13:00:00\", \"store_id\": 1}',NULL,0,NULL),(102,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',96,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 13:30:00\", \"store_id\": 1}',NULL,0,NULL),(103,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',97,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 14:00:00\", \"store_id\": 1}',NULL,0,NULL),(104,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',98,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 14:30:00\", \"store_id\": 1}',NULL,0,NULL),(105,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',99,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 15:00:00\", \"store_id\": 1}',NULL,0,NULL),(106,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',100,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 15:30:00\", \"store_id\": 1}',NULL,0,NULL),(107,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',101,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 16:00:00\", \"store_id\": 1}',NULL,0,NULL),(108,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',102,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 16:30:00\", \"store_id\": 1}',NULL,0,NULL),(109,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',103,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 17:00:00\", \"store_id\": 1}',NULL,0,NULL),(110,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',104,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 17:30:00\", \"store_id\": 1}',NULL,0,NULL),(111,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',105,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 18:00:00\", \"store_id\": 1}',NULL,0,NULL),(112,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',106,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 18:30:00\", \"store_id\": 1}',NULL,0,NULL),(113,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',107,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 19:00:00\", \"store_id\": 1}',NULL,0,NULL),(114,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',108,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 19:30:00\", \"store_id\": 1}',NULL,0,NULL),(115,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',109,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 20:00:00\", \"store_id\": 1}',NULL,0,NULL),(116,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',110,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 20:30:00\", \"store_id\": 1}',NULL,0,NULL),(117,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',111,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 21:00:00\", \"store_id\": 1}',NULL,0,NULL),(118,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',112,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 21:30:00\", \"store_id\": 1}',NULL,0,NULL),(119,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',113,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 08:00:00\", \"store_id\": 1}',NULL,0,NULL),(120,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',114,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 08:30:00\", \"store_id\": 1}',NULL,0,NULL),(121,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',115,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 09:00:00\", \"store_id\": 1}',NULL,0,NULL),(122,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',116,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 09:30:00\", \"store_id\": 1}',NULL,0,NULL),(123,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',117,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 10:00:00\", \"store_id\": 1}',NULL,0,NULL),(124,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',118,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 10:30:00\", \"store_id\": 1}',NULL,0,NULL),(125,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',119,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 11:00:00\", \"store_id\": 1}',NULL,0,NULL),(126,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',120,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 11:30:00\", \"store_id\": 1}',NULL,0,NULL),(127,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',121,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 12:00:00\", \"store_id\": 1}',NULL,0,NULL),(128,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',122,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 12:30:00\", \"store_id\": 1}',NULL,0,NULL),(129,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',123,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 13:00:00\", \"store_id\": 1}',NULL,0,NULL),(130,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',124,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 13:30:00\", \"store_id\": 1}',NULL,0,NULL),(131,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',125,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 14:00:00\", \"store_id\": 1}',NULL,0,NULL),(132,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',126,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 14:30:00\", \"store_id\": 1}',NULL,0,NULL),(133,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',127,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 15:00:00\", \"store_id\": 1}',NULL,0,NULL),(134,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',128,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 15:30:00\", \"store_id\": 1}',NULL,0,NULL),(135,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',129,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 16:00:00\", \"store_id\": 1}',NULL,0,NULL),(136,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',130,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 16:30:00\", \"store_id\": 1}',NULL,0,NULL),(137,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',131,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 17:00:00\", \"store_id\": 1}',NULL,0,NULL),(138,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',132,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 17:30:00\", \"store_id\": 1}',NULL,0,NULL),(139,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',133,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 18:00:00\", \"store_id\": 1}',NULL,0,NULL),(140,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',134,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 18:30:00\", \"store_id\": 1}',NULL,0,NULL),(141,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',135,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 19:00:00\", \"store_id\": 1}',NULL,0,NULL),(142,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',136,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 19:30:00\", \"store_id\": 1}',NULL,0,NULL),(143,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',137,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 20:00:00\", \"store_id\": 1}',NULL,0,NULL),(144,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',138,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 20:30:00\", \"store_id\": 1}',NULL,0,NULL),(145,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',139,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 21:00:00\", \"store_id\": 1}',NULL,0,NULL),(146,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',140,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 21:30:00\", \"store_id\": 1}',NULL,0,NULL),(147,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',141,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 08:00:00\", \"store_id\": 1}',NULL,0,NULL),(148,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',142,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 08:30:00\", \"store_id\": 1}',NULL,0,NULL),(149,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',143,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 09:00:00\", \"store_id\": 1}',NULL,0,NULL),(150,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',144,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 09:30:00\", \"store_id\": 1}',NULL,0,NULL),(151,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',145,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 10:00:00\", \"store_id\": 1}',NULL,0,NULL),(152,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',146,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 10:30:00\", \"store_id\": 1}',NULL,0,NULL),(153,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',147,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 11:00:00\", \"store_id\": 1}',NULL,0,NULL),(154,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',148,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 11:30:00\", \"store_id\": 1}',NULL,0,NULL),(155,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',149,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 12:00:00\", \"store_id\": 1}',NULL,0,NULL),(156,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',150,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 12:30:00\", \"store_id\": 1}',NULL,0,NULL),(157,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',151,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 13:00:00\", \"store_id\": 1}',NULL,0,NULL),(158,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',152,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 13:30:00\", \"store_id\": 1}',NULL,0,NULL),(159,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',153,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 14:00:00\", \"store_id\": 1}',NULL,0,NULL),(160,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',154,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 14:30:00\", \"store_id\": 1}',NULL,0,NULL),(161,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',155,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 15:00:00\", \"store_id\": 1}',NULL,0,NULL),(162,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',156,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 15:30:00\", \"store_id\": 1}',NULL,0,NULL),(163,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',157,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 16:00:00\", \"store_id\": 1}',NULL,0,NULL),(164,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',158,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 16:30:00\", \"store_id\": 1}',NULL,0,NULL),(165,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',159,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 17:00:00\", \"store_id\": 1}',NULL,0,NULL),(166,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',160,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 17:30:00\", \"store_id\": 1}',NULL,0,NULL),(167,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',161,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 18:00:00\", \"store_id\": 1}',NULL,0,NULL),(168,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',162,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 18:30:00\", \"store_id\": 1}',NULL,0,NULL),(169,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',163,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 19:00:00\", \"store_id\": 1}',NULL,0,NULL),(170,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',164,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 19:30:00\", \"store_id\": 1}',NULL,0,NULL),(171,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',165,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 20:00:00\", \"store_id\": 1}',NULL,0,NULL),(172,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',166,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 20:30:00\", \"store_id\": 1}',NULL,0,NULL),(173,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',167,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 21:00:00\", \"store_id\": 1}',NULL,0,NULL),(174,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',168,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 21:30:00\", \"store_id\": 1}',NULL,0,NULL),(175,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',169,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 08:00:00\", \"store_id\": 1}',NULL,0,NULL),(176,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',170,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 08:30:00\", \"store_id\": 1}',NULL,0,NULL),(177,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',171,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 09:00:00\", \"store_id\": 1}',NULL,0,NULL),(178,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',172,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 09:30:00\", \"store_id\": 1}',NULL,0,NULL),(179,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',173,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 10:00:00\", \"store_id\": 1}',NULL,0,NULL),(180,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',174,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 10:30:00\", \"store_id\": 1}',NULL,0,NULL),(181,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',175,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 11:00:00\", \"store_id\": 1}',NULL,0,NULL),(182,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',176,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 11:30:00\", \"store_id\": 1}',NULL,0,NULL),(183,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',177,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 12:00:00\", \"store_id\": 1}',NULL,0,NULL),(184,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',178,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 12:30:00\", \"store_id\": 1}',NULL,0,NULL),(185,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',179,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 13:00:00\", \"store_id\": 1}',NULL,0,NULL),(186,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',180,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 13:30:00\", \"store_id\": 1}',NULL,0,NULL),(187,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',181,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 14:00:00\", \"store_id\": 1}',NULL,0,NULL),(188,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',182,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 14:30:00\", \"store_id\": 1}',NULL,0,NULL),(189,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',183,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 15:00:00\", \"store_id\": 1}',NULL,0,NULL),(190,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',184,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 15:30:00\", \"store_id\": 1}',NULL,0,NULL),(191,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',185,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 16:00:00\", \"store_id\": 1}',NULL,0,NULL),(192,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',186,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 16:30:00\", \"store_id\": 1}',NULL,0,NULL),(193,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',187,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 17:00:00\", \"store_id\": 1}',NULL,0,NULL),(194,1,1,'员工','2026-11-10 22:14:31','booking_capacity','booking_capacity',188,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 17:30:00\", \"store_id\": 1}',NULL,0,NULL),(195,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',189,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 18:00:00\", \"store_id\": 1}',NULL,0,NULL),(196,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',190,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 18:30:00\", \"store_id\": 1}',NULL,0,NULL),(197,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',191,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 19:00:00\", \"store_id\": 1}',NULL,0,NULL),(198,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',192,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 19:30:00\", \"store_id\": 1}',NULL,0,NULL),(199,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',193,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 20:00:00\", \"store_id\": 1}',NULL,0,NULL),(200,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',194,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 20:30:00\", \"store_id\": 1}',NULL,0,NULL),(201,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',195,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 21:00:00\", \"store_id\": 1}',NULL,0,NULL),(202,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',196,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 21:30:00\", \"store_id\": 1}',NULL,0,NULL),(203,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',197,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 08:00:00\", \"store_id\": 2}',NULL,0,NULL),(204,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',198,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 08:30:00\", \"store_id\": 2}',NULL,0,NULL),(205,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',199,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 09:00:00\", \"store_id\": 2}',NULL,0,NULL),(206,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',200,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 09:30:00\", \"store_id\": 2}',NULL,0,NULL),(207,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',201,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 10:00:00\", \"store_id\": 2}',NULL,0,NULL),(208,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',202,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 10:30:00\", \"store_id\": 2}',NULL,0,NULL),(209,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',203,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 11:00:00\", \"store_id\": 2}',NULL,0,NULL),(210,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',204,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 11:30:00\", \"store_id\": 2}',NULL,0,NULL),(211,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',205,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 12:00:00\", \"store_id\": 2}',NULL,0,NULL),(212,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',206,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 12:30:00\", \"store_id\": 2}',NULL,0,NULL),(213,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',207,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 13:00:00\", \"store_id\": 2}',NULL,0,NULL),(214,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',208,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 13:30:00\", \"store_id\": 2}',NULL,0,NULL),(215,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',209,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 14:00:00\", \"store_id\": 2}',NULL,0,NULL),(216,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',210,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 14:30:00\", \"store_id\": 2}',NULL,0,NULL),(217,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',211,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 15:00:00\", \"store_id\": 2}',NULL,0,NULL),(218,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',212,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 15:30:00\", \"store_id\": 2}',NULL,0,NULL),(219,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',213,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 16:00:00\", \"store_id\": 2}',NULL,0,NULL),(220,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',214,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 16:30:00\", \"store_id\": 2}',NULL,0,NULL),(221,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',215,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 17:00:00\", \"store_id\": 2}',NULL,0,NULL),(222,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',216,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 17:30:00\", \"store_id\": 2}',NULL,0,NULL),(223,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',217,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 18:00:00\", \"store_id\": 2}',NULL,0,NULL),(224,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',218,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 18:30:00\", \"store_id\": 2}',NULL,0,NULL),(225,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',219,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 19:00:00\", \"store_id\": 2}',NULL,0,NULL),(226,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',220,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 19:30:00\", \"store_id\": 2}',NULL,0,NULL),(227,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',221,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 20:00:00\", \"store_id\": 2}',NULL,0,NULL),(228,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',222,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 20:30:00\", \"store_id\": 2}',NULL,0,NULL),(229,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',223,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 21:00:00\", \"store_id\": 2}',NULL,0,NULL),(230,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',224,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-11 21:30:00\", \"store_id\": 2}',NULL,0,NULL),(231,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',225,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 08:00:00\", \"store_id\": 2}',NULL,0,NULL),(232,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',226,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 08:30:00\", \"store_id\": 2}',NULL,0,NULL),(233,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',227,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 09:00:00\", \"store_id\": 2}',NULL,0,NULL),(234,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',228,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 09:30:00\", \"store_id\": 2}',NULL,0,NULL),(235,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',229,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 10:00:00\", \"store_id\": 2}',NULL,0,NULL),(236,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',230,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 10:30:00\", \"store_id\": 2}',NULL,0,NULL),(237,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',231,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 11:00:00\", \"store_id\": 2}',NULL,0,NULL),(238,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',232,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 11:30:00\", \"store_id\": 2}',NULL,0,NULL),(239,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',233,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 12:00:00\", \"store_id\": 2}',NULL,0,NULL),(240,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',234,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 12:30:00\", \"store_id\": 2}',NULL,0,NULL),(241,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',235,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 13:00:00\", \"store_id\": 2}',NULL,0,NULL),(242,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',236,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 13:30:00\", \"store_id\": 2}',NULL,0,NULL),(243,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',237,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 14:00:00\", \"store_id\": 2}',NULL,0,NULL),(244,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',238,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 14:30:00\", \"store_id\": 2}',NULL,0,NULL),(245,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',239,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 15:00:00\", \"store_id\": 2}',NULL,0,NULL),(246,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',240,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 15:30:00\", \"store_id\": 2}',NULL,0,NULL),(247,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',241,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 16:00:00\", \"store_id\": 2}',NULL,0,NULL),(248,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',242,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 16:30:00\", \"store_id\": 2}',NULL,0,NULL),(249,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',243,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 17:00:00\", \"store_id\": 2}',NULL,0,NULL),(250,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',244,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 17:30:00\", \"store_id\": 2}',NULL,0,NULL),(251,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',245,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 18:00:00\", \"store_id\": 2}',NULL,0,NULL),(252,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',246,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 18:30:00\", \"store_id\": 2}',NULL,0,NULL),(253,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',247,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 19:00:00\", \"store_id\": 2}',NULL,0,NULL),(254,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',248,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 19:30:00\", \"store_id\": 2}',NULL,0,NULL),(255,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',249,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 20:00:00\", \"store_id\": 2}',NULL,0,NULL),(256,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',250,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 20:30:00\", \"store_id\": 2}',NULL,0,NULL),(257,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',251,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 21:00:00\", \"store_id\": 2}',NULL,0,NULL),(258,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',252,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-12 21:30:00\", \"store_id\": 2}',NULL,0,NULL),(259,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',253,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 08:00:00\", \"store_id\": 2}',NULL,0,NULL),(260,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',254,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 08:30:00\", \"store_id\": 2}',NULL,0,NULL),(261,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',255,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 09:00:00\", \"store_id\": 2}',NULL,0,NULL),(262,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',256,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 09:30:00\", \"store_id\": 2}',NULL,0,NULL),(263,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',257,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 10:00:00\", \"store_id\": 2}',NULL,0,NULL),(264,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',258,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 10:30:00\", \"store_id\": 2}',NULL,0,NULL),(265,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',259,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 11:00:00\", \"store_id\": 2}',NULL,0,NULL),(266,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',260,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 11:30:00\", \"store_id\": 2}',NULL,0,NULL),(267,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',261,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 12:00:00\", \"store_id\": 2}',NULL,0,NULL),(268,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',262,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 12:30:00\", \"store_id\": 2}',NULL,0,NULL),(269,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',263,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 13:00:00\", \"store_id\": 2}',NULL,0,NULL),(270,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',264,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 13:30:00\", \"store_id\": 2}',NULL,0,NULL),(271,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',265,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 14:00:00\", \"store_id\": 2}',NULL,0,NULL),(272,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',266,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 14:30:00\", \"store_id\": 2}',NULL,0,NULL),(273,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',267,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 15:00:00\", \"store_id\": 2}',NULL,0,NULL),(274,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',268,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 15:30:00\", \"store_id\": 2}',NULL,0,NULL),(275,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',269,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 16:00:00\", \"store_id\": 2}',NULL,0,NULL),(276,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',270,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 16:30:00\", \"store_id\": 2}',NULL,0,NULL),(277,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',271,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 17:00:00\", \"store_id\": 2}',NULL,0,NULL),(278,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',272,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 17:30:00\", \"store_id\": 2}',NULL,0,NULL),(279,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',273,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 18:00:00\", \"store_id\": 2}',NULL,0,NULL),(280,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',274,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 18:30:00\", \"store_id\": 2}',NULL,0,NULL),(281,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',275,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 19:00:00\", \"store_id\": 2}',NULL,0,NULL),(282,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',276,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 19:30:00\", \"store_id\": 2}',NULL,0,NULL),(283,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',277,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 20:00:00\", \"store_id\": 2}',NULL,0,NULL),(284,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',278,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 20:30:00\", \"store_id\": 2}',NULL,0,NULL),(285,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',279,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 21:00:00\", \"store_id\": 2}',NULL,0,NULL),(286,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',280,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-13 21:30:00\", \"store_id\": 2}',NULL,0,NULL),(287,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',281,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 08:00:00\", \"store_id\": 2}',NULL,0,NULL),(288,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',282,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 08:30:00\", \"store_id\": 2}',NULL,0,NULL),(289,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',283,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 09:00:00\", \"store_id\": 2}',NULL,0,NULL),(290,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',284,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 09:30:00\", \"store_id\": 2}',NULL,0,NULL),(291,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',285,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 10:00:00\", \"store_id\": 2}',NULL,0,NULL),(292,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',286,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 10:30:00\", \"store_id\": 2}',NULL,0,NULL),(293,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',287,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 11:00:00\", \"store_id\": 2}',NULL,0,NULL),(294,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',288,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 11:30:00\", \"store_id\": 2}',NULL,0,NULL),(295,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',289,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 12:00:00\", \"store_id\": 2}',NULL,0,NULL),(296,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',290,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 12:30:00\", \"store_id\": 2}',NULL,0,NULL),(297,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',291,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 13:00:00\", \"store_id\": 2}',NULL,0,NULL),(298,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',292,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 13:30:00\", \"store_id\": 2}',NULL,0,NULL),(299,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',293,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 14:00:00\", \"store_id\": 2}',NULL,0,NULL),(300,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',294,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 14:30:00\", \"store_id\": 2}',NULL,0,NULL),(301,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',295,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 15:00:00\", \"store_id\": 2}',NULL,0,NULL),(302,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',296,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 15:30:00\", \"store_id\": 2}',NULL,0,NULL),(303,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',297,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 16:00:00\", \"store_id\": 2}',NULL,0,NULL),(304,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',298,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 16:30:00\", \"store_id\": 2}',NULL,0,NULL),(305,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',299,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 17:00:00\", \"store_id\": 2}',NULL,0,NULL),(306,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',300,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 17:30:00\", \"store_id\": 2}',NULL,0,NULL),(307,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',301,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 18:00:00\", \"store_id\": 2}',NULL,0,NULL),(308,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',302,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 18:30:00\", \"store_id\": 2}',NULL,0,NULL),(309,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',303,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 19:00:00\", \"store_id\": 2}',NULL,0,NULL),(310,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',304,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 19:30:00\", \"store_id\": 2}',NULL,0,NULL),(311,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',305,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 20:00:00\", \"store_id\": 2}',NULL,0,NULL),(312,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',306,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 20:30:00\", \"store_id\": 2}',NULL,0,NULL),(313,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',307,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 21:00:00\", \"store_id\": 2}',NULL,0,NULL),(314,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',308,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-14 21:30:00\", \"store_id\": 2}',NULL,0,NULL),(315,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',309,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 08:00:00\", \"store_id\": 2}',NULL,0,NULL),(316,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',310,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 08:30:00\", \"store_id\": 2}',NULL,0,NULL),(317,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',311,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 09:00:00\", \"store_id\": 2}',NULL,0,NULL),(318,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',312,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 09:30:00\", \"store_id\": 2}',NULL,0,NULL),(319,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',313,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 10:00:00\", \"store_id\": 2}',NULL,0,NULL),(320,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',314,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 10:30:00\", \"store_id\": 2}',NULL,0,NULL),(321,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',315,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 11:00:00\", \"store_id\": 2}',NULL,0,NULL),(322,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',316,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 11:30:00\", \"store_id\": 2}',NULL,0,NULL),(323,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',317,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 12:00:00\", \"store_id\": 2}',NULL,0,NULL),(324,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',318,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 12:30:00\", \"store_id\": 2}',NULL,0,NULL),(325,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',319,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 13:00:00\", \"store_id\": 2}',NULL,0,NULL),(326,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',320,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 13:30:00\", \"store_id\": 2}',NULL,0,NULL),(327,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',321,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 14:00:00\", \"store_id\": 2}',NULL,0,NULL),(328,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',322,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 14:30:00\", \"store_id\": 2}',NULL,0,NULL),(329,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',323,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 15:00:00\", \"store_id\": 2}',NULL,0,NULL),(330,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',324,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 15:30:00\", \"store_id\": 2}',NULL,0,NULL),(331,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',325,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 16:00:00\", \"store_id\": 2}',NULL,0,NULL),(332,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',326,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 16:30:00\", \"store_id\": 2}',NULL,0,NULL),(333,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',327,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 17:00:00\", \"store_id\": 2}',NULL,0,NULL),(334,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',328,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 17:30:00\", \"store_id\": 2}',NULL,0,NULL),(335,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',329,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 18:00:00\", \"store_id\": 2}',NULL,0,NULL),(336,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',330,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 18:30:00\", \"store_id\": 2}',NULL,0,NULL),(337,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',331,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 19:00:00\", \"store_id\": 2}',NULL,0,NULL),(338,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',332,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 19:30:00\", \"store_id\": 2}',NULL,0,NULL),(339,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',333,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 20:00:00\", \"store_id\": 2}',NULL,0,NULL),(340,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',334,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 20:30:00\", \"store_id\": 2}',NULL,0,NULL),(341,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',335,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 21:00:00\", \"store_id\": 2}',NULL,0,NULL),(342,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',336,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-15 21:30:00\", \"store_id\": 2}',NULL,0,NULL),(343,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',337,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 08:00:00\", \"store_id\": 2}',NULL,0,NULL),(344,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',338,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 08:30:00\", \"store_id\": 2}',NULL,0,NULL),(345,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',339,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 09:00:00\", \"store_id\": 2}',NULL,0,NULL),(346,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',340,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 09:30:00\", \"store_id\": 2}',NULL,0,NULL),(347,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',341,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 10:00:00\", \"store_id\": 2}',NULL,0,NULL),(348,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',342,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 10:30:00\", \"store_id\": 2}',NULL,0,NULL),(349,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',343,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 11:00:00\", \"store_id\": 2}',NULL,0,NULL),(350,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',344,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 11:30:00\", \"store_id\": 2}',NULL,0,NULL),(351,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',345,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 12:00:00\", \"store_id\": 2}',NULL,0,NULL),(352,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',346,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 12:30:00\", \"store_id\": 2}',NULL,0,NULL),(353,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',347,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 13:00:00\", \"store_id\": 2}',NULL,0,NULL),(354,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',348,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 13:30:00\", \"store_id\": 2}',NULL,0,NULL),(355,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',349,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 14:00:00\", \"store_id\": 2}',NULL,0,NULL),(356,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',350,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 14:30:00\", \"store_id\": 2}',NULL,0,NULL),(357,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',351,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 15:00:00\", \"store_id\": 2}',NULL,0,NULL),(358,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',352,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 15:30:00\", \"store_id\": 2}',NULL,0,NULL),(359,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',353,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 16:00:00\", \"store_id\": 2}',NULL,0,NULL),(360,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',354,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 16:30:00\", \"store_id\": 2}',NULL,0,NULL),(361,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',355,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 17:00:00\", \"store_id\": 2}',NULL,0,NULL),(362,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',356,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 17:30:00\", \"store_id\": 2}',NULL,0,NULL),(363,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',357,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 18:00:00\", \"store_id\": 2}',NULL,0,NULL),(364,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',358,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 18:30:00\", \"store_id\": 2}',NULL,0,NULL),(365,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',359,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 19:00:00\", \"store_id\": 2}',NULL,0,NULL),(366,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',360,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 19:30:00\", \"store_id\": 2}',NULL,0,NULL),(367,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',361,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 20:00:00\", \"store_id\": 2}',NULL,0,NULL),(368,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',362,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 20:30:00\", \"store_id\": 2}',NULL,0,NULL),(369,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',363,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 21:00:00\", \"store_id\": 2}',NULL,0,NULL),(370,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',364,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-16 21:30:00\", \"store_id\": 2}',NULL,0,NULL),(371,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',365,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 08:00:00\", \"store_id\": 2}',NULL,0,NULL),(372,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',366,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 08:30:00\", \"store_id\": 2}',NULL,0,NULL),(373,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',367,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 09:00:00\", \"store_id\": 2}',NULL,0,NULL),(374,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',368,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 09:30:00\", \"store_id\": 2}',NULL,0,NULL),(375,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',369,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 10:00:00\", \"store_id\": 2}',NULL,0,NULL),(376,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',370,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 10:30:00\", \"store_id\": 2}',NULL,0,NULL),(377,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',371,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 11:00:00\", \"store_id\": 2}',NULL,0,NULL),(378,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',372,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 11:30:00\", \"store_id\": 2}',NULL,0,NULL),(379,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',373,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 12:00:00\", \"store_id\": 2}',NULL,0,NULL),(380,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',374,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 12:30:00\", \"store_id\": 2}',NULL,0,NULL),(381,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',375,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 13:00:00\", \"store_id\": 2}',NULL,0,NULL),(382,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',376,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 13:30:00\", \"store_id\": 2}',NULL,0,NULL),(383,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',377,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 14:00:00\", \"store_id\": 2}',NULL,0,NULL),(384,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',378,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 14:30:00\", \"store_id\": 2}',NULL,0,NULL),(385,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',379,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 15:00:00\", \"store_id\": 2}',NULL,0,NULL),(386,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',380,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 15:30:00\", \"store_id\": 2}',NULL,0,NULL),(387,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',381,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 16:00:00\", \"store_id\": 2}',NULL,0,NULL),(388,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',382,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 16:30:00\", \"store_id\": 2}',NULL,0,NULL),(389,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',383,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 17:00:00\", \"store_id\": 2}',NULL,0,NULL),(390,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',384,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 17:30:00\", \"store_id\": 2}',NULL,0,NULL),(391,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',385,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 18:00:00\", \"store_id\": 2}',NULL,0,NULL),(392,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',386,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 18:30:00\", \"store_id\": 2}',NULL,0,NULL),(393,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',387,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 19:00:00\", \"store_id\": 2}',NULL,0,NULL),(394,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',388,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 19:30:00\", \"store_id\": 2}',NULL,0,NULL),(395,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',389,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 20:00:00\", \"store_id\": 2}',NULL,0,NULL),(396,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',390,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 20:30:00\", \"store_id\": 2}',NULL,0,NULL),(397,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',391,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 21:00:00\", \"store_id\": 2}',NULL,0,NULL),(398,1,1,'员工','2026-11-10 22:14:32','booking_capacity','booking_capacity',392,'维护档案',NULL,'{\"capacity\": 5, \"resource\": \"slots\", \"start_at\": \"2026-11-17 21:30:00\", \"store_id\": 2}',NULL,0,NULL),(399,4,NULL,'顾客','2026-11-10 23:46:26','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL),(400,4,NULL,'顾客','2026-11-10 23:46:41','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL),(401,4,NULL,'顾客','2026-11-10 23:46:56','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL),(402,1,1,'员工','2026-11-10 23:47:01','principal','principal',1,'登录',NULL,'{\"login_name\": \"admin\"}',NULL,0,NULL),(403,1,1,'员工','2026-11-10 23:47:01','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(404,1,1,'员工','2026-11-10 23:47:02','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(405,4,NULL,'顾客','2026-11-10 23:48:18','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL),(406,1,1,'员工','2026-11-10 23:48:26','principal','principal',1,'登录',NULL,'{\"login_name\": \"admin\"}',NULL,0,NULL),(407,1,1,'员工','2026-11-10 23:48:26','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(408,1,1,'员工','2026-11-10 23:48:27','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(409,4,NULL,'顾客','2026-11-10 23:49:00','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL),(410,4,NULL,'顾客','2026-11-10 23:49:01','contract','contract',1,'预约锁定',NULL,'{\"total_amount\": 80.0, \"equipment_ids\": [10101]}',NULL,0,NULL),(411,4,NULL,'顾客','2026-11-10 23:49:01','contract','contract',1,'查询详情',NULL,NULL,NULL,0,NULL),(412,4,NULL,'顾客','2026-11-10 23:49:01','contract','contract',1,'取消释放','{\"status\": \"预约中\", \"slot_id\": 1, \"skill_id\": null, \"store_id\": 1, \"rent_days\": 1, \"created_at\": \"2026-11-10T23:49:01\", \"slot_quota\": 5, \"updated_at\": null, \"cancel_time\": null, \"contract_id\": 1, \"contract_no\": \"BSRCCCF98FBEEB347B185E7\", \"customer_id\": 1, \"employee_id\": null, \"booking_slot\": null, \"member_count\": null, \"overdue_flag\": 0, \"total_amount\": 80.0, \"cancel_reason\": null, \"contract_date\": \"2026-11-11\", \"contract_type\": \"预约预租\", \"deposit_amount\": 0.0, \"deposit_status\": \"未收\", \"return_store_id\": null, \"booking_expire_time\": \"2026-11-11T08:30:00\"}','{\"reason\": \"MySQL 预约联调验收完成，自动取消并释放库存\", \"contract_id\": 1}',NULL,0,NULL),(413,4,NULL,'顾客','2026-11-10 23:49:01','contract','contract',1,'查询详情',NULL,NULL,NULL,0,NULL),(414,2,2,'员工','2026-11-10 23:53:16','principal','principal',2,'登录',NULL,'{\"login_name\": \"manager\"}',NULL,0,NULL),(415,2,2,'员工','2026-11-10 23:53:17','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(416,3,3,'员工','2026-11-10 23:53:18','principal','principal',3,'登录',NULL,'{\"login_name\": \"clerk\"}',NULL,0,NULL),(417,3,3,'员工','2026-11-10 23:53:18','customer','customer',NULL,'查询',NULL,'{\"count\": 0}',NULL,0,NULL),(418,3,3,'员工','2026-11-10 23:53:19','security','security',NULL,'越权拒绝',NULL,'{\"reason\": \"需要总部管理员权限\"}',NULL,0,NULL),(419,4,NULL,'顾客','2026-11-10 23:53:19','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL),(420,4,NULL,'顾客','2026-11-10 23:53:56','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL),(421,1,1,'员工','2026-11-10 23:54:03','principal','principal',1,'登录',NULL,'{\"login_name\": \"admin\"}',NULL,0,NULL),(422,1,1,'员工','2026-11-10 23:54:03','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(423,1,1,'员工','2026-11-10 23:54:04','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(424,2,2,'员工','2026-11-10 23:54:59','principal','principal',2,'登录',NULL,'{\"login_name\": \"manager\"}',NULL,0,NULL),(425,2,2,'员工','2026-11-10 23:54:59','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(426,2,2,'员工','2026-11-10 23:55:00','booking_capacity','booking_capacity',NULL,'批量设置到店时段',NULL,'{\"result\": {\"created\": 0, \"skipped\": 196, \"store_id\": 1}, \"parameters\": {\"capacity\": 5, \"end_date\": \"2026-11-17\", \"store_id\": 1, \"start_date\": \"2026-11-11\", \"interval_minutes\": 30}}',NULL,0,NULL),(427,2,2,'员工','2026-11-10 23:55:00','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(428,3,3,'员工','2026-11-10 23:55:01','principal','principal',3,'登录',NULL,'{\"login_name\": \"clerk\"}',NULL,0,NULL),(429,3,3,'员工','2026-11-10 23:55:01','customer','customer',NULL,'查询',NULL,'{\"count\": 0}',NULL,0,NULL),(430,3,3,'员工','2026-11-10 23:55:01','security','security',NULL,'越权拒绝',NULL,'{\"reason\": \"需要总部管理员权限\"}',NULL,0,NULL),(431,4,NULL,'顾客','2026-11-10 23:55:02','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL),(432,6,NULL,'顾客','2026-11-10 23:56:57','principal','principal',6,'登录',NULL,'{\"login_name\": \"19313008856@163.com\"}',NULL,0,NULL),(433,6,NULL,'顾客','2026-11-10 23:57:39','contract','contract',2,'预约锁定',NULL,'{\"total_amount\": 240.0, \"equipment_ids\": [20102]}',NULL,0,NULL),(434,6,NULL,'顾客','2026-11-10 23:57:48','contract','contract',2,'查询详情',NULL,NULL,NULL,0,NULL),(435,6,NULL,'顾客','2026-11-10 23:58:14','principal','principal',6,'登录',NULL,'{\"login_name\": \"19313008856@163.com\"}',NULL,0,NULL),(436,6,NULL,'顾客','2026-11-10 23:58:17','contract','contract',2,'查询详情',NULL,NULL,NULL,0,NULL),(437,6,NULL,'顾客','2026-11-10 23:58:43','principal','principal',6,'登录',NULL,'{\"login_name\": \"19313008856@163.com\"}',NULL,0,NULL),(438,3,3,'员工','2026-11-11 00:04:29','principal','principal',3,'登录',NULL,'{\"login_name\": \"clerk\"}',NULL,0,NULL),(439,3,3,'员工','2026-11-11 00:04:29','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(440,3,3,'员工','2026-11-11 00:04:37','contract','contract',2,'查询详情',NULL,NULL,NULL,0,NULL),(441,3,3,'员工','2026-11-11 00:06:32','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(442,3,3,'员工','2026-11-11 00:06:32','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(443,3,3,'员工','2026-11-11 00:18:38','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(444,3,3,'员工','2026-11-11 00:18:38','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(445,3,3,'员工','2026-11-11 00:20:49','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(446,3,3,'员工','2026-11-11 00:20:49','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(447,3,3,'员工','2026-11-11 00:22:11','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(448,3,3,'员工','2026-11-11 00:22:11','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(449,3,3,'员工','2026-11-11 00:22:57','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(450,3,3,'员工','2026-11-11 00:22:57','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(451,3,3,'员工','2026-11-11 00:24:24','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(452,3,3,'员工','2026-11-11 00:24:24','customer','customer',NULL,'查询',NULL,'{\"count\": 1}',NULL,0,NULL),(453,4,NULL,'顾客','2026-11-11 00:30:57','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL),(454,4,NULL,'顾客','2026-11-11 00:31:01','booking_request','booking_request',1,'提交预约申请待核实',NULL,'{\"store_id\": 1, \"customer_id\": 1}',NULL,0,NULL),(455,4,NULL,'顾客','2026-11-11 00:32:27','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL),(456,4,NULL,'顾客','2026-11-11 00:32:30','booking_request','booking_request',2,'提交预约申请待核实',NULL,'{\"store_id\": 1, \"customer_id\": 1}',NULL,0,NULL),(457,1,1,'员工','2026-11-11 00:32:31','principal','principal',1,'登录',NULL,'{\"login_name\": \"admin\"}',NULL,0,NULL),(458,1,1,'员工','2026-11-11 00:32:31','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(459,1,1,'员工','2026-11-11 00:33:02','booking_request','booking_request',2,'撤回预约申请','{\"status\": \"待核实\", \"store_id\": 1, \"created_at\": \"2026-11-11T00:32:30\", \"contract_id\": null, \"customer_id\": 1, \"review_note\": null, \"reviewed_at\": null, \"reviewed_by\": null, \"submitted_by\": 4, \"application_id\": 2, \"application_no\": \"APP20A0AEF79DBC41BE84FE\", \"estimated_total\": 80.0, \"application_body\": \"{\\\"slot_id\\\": 4, \\\"skill_id\\\": \\\"\\\", \\\"store_id\\\": 1, \\\"rent_days\\\": 1, \\\"customer_id\\\": 1, \\\"quoted_total\\\": 80.0, \\\"equipment_ids\\\": [10101], \\\"deposit_amount\\\": 0, \\\"planned_start_at\\\": \\\"2026-11-11 09:30:00\\\", \\\"planned_return_at\\\": \\\"2026-11-11 16:30:00\\\"}\", \"planned_start_at\": \"2026-11-11T09:30:00\", \"planned_return_at\": \"2026-11-11T16:30:00\"}','{\"reason\": \"演示校验中止，撤回未确认申请\", \"application_id\": 2}',NULL,0,NULL),(460,4,NULL,'顾客','2026-11-11 00:34:52','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL),(461,4,NULL,'顾客','2026-11-11 00:34:56','booking_request','booking_request',3,'提交预约申请待核实',NULL,'{\"store_id\": 1, \"customer_id\": 1}',NULL,0,NULL),(462,1,1,'员工','2026-11-11 00:34:57','principal','principal',1,'登录',NULL,'{\"login_name\": \"admin\"}',NULL,0,NULL),(463,1,1,'员工','2026-11-11 00:34:57','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(464,1,1,'员工','2026-11-11 00:34:58','contract','contract',3,'预约锁定',NULL,'{\"total_amount\": 80.0, \"equipment_ids\": [10101]}',NULL,0,NULL),(465,1,1,'员工','2026-11-11 00:34:58','booking_request','booking_request',3,'核实确认预约','{\"status\": \"待核实\", \"store_id\": 1, \"created_at\": \"2026-11-11T00:34:56\", \"contract_id\": null, \"customer_id\": 1, \"review_note\": null, \"reviewed_at\": null, \"reviewed_by\": null, \"submitted_by\": 4, \"application_id\": 3, \"application_no\": \"APP1F2A7ACB887F420AADC4\", \"estimated_total\": 80.0, \"application_body\": \"{\\\"slot_id\\\": 4, \\\"skill_id\\\": \\\"\\\", \\\"store_id\\\": 1, \\\"rent_days\\\": 1, \\\"customer_id\\\": 1, \\\"quoted_total\\\": 80.0, \\\"equipment_ids\\\": [10101], \\\"deposit_amount\\\": 0, \\\"planned_start_at\\\": \\\"2026-11-11 09:30:00\\\", \\\"planned_return_at\\\": \\\"2026-11-11 16:30:00\\\"}\", \"planned_start_at\": \"2026-11-11T09:30:00\", \"planned_return_at\": \"2026-11-11T16:30:00\"}','{\"review_note\": \"演示验收：顾客信息、装备和到店安排已核实\"}',NULL,0,NULL),(466,1,1,'员工','2026-11-11 00:34:58','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(467,1,1,'员工','2026-11-11 00:35:00','rental_offer','rental_offer',1,'生成待签约合同',NULL,'{\"offer_no\": \"SIGNBD3A9B44FEA346CE96A3\", \"equipment_ids\": [10101]}',NULL,0,NULL),(468,1,1,'员工','2026-11-11 00:35:00','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(469,1,1,'员工','2026-11-11 00:35:00','rental_offer','rental_offer',1,'预览待签约合同',NULL,NULL,NULL,0,NULL),(470,1,1,'员工','2026-11-11 00:35:00','contract','contract',3,'查询详情',NULL,NULL,NULL,0,NULL),(471,1,1,'员工','2026-11-11 00:35:00','rental_offer','rental_offer',1,'取消待签约合同','{\"status\": \"待签约\", \"offer_id\": 1, \"offer_no\": \"SIGNBD3A9B44FEA346CE96A3\", \"store_id\": 1, \"agreement\": \"{\\\"items\\\": [{\\\"item_id\\\": 3, \\\"quantity\\\": 1, \\\"item_name\\\": \\\"双板 · 1\\\", \\\"created_at\\\": \\\"2026-11-11T00:34:58\\\", \\\"daily_rate\\\": 80.0, \\\"updated_at\\\": null, \\\"contract_id\\\": 3, \\\"item_status\\\": \\\"已锁定\\\", \\\"line_amount\\\": 80.0, \\\"return_time\\\": null, \\\"equipment_id\\\": 10101, \\\"rent_out_time\\\": null, \\\"overdue_amount\\\": 0.0, \\\"return_store_id\\\": null, \\\"return_employee_id\\\": null, \\\"active_equipment_id\\\": 10101}], \\\"store\\\": {\\\"phone\\\": null, \\\"status\\\": \\\"营业中\\\", \\\"address\\\": \\\"度假区东侧服务中心\\\", \\\"store_id\\\": 1, \\\"open_time\\\": \\\"08:00:00\\\", \\\"close_time\\\": \\\"22:00:00\\\", \\\"created_at\\\": \\\"2026-11-10T18:35:56\\\", \\\"store_name\\\": \\\"BSR 东店\\\", \\\"updated_at\\\": null, \\\"resort_area\\\": \\\"BSR 滑雪度假区\\\", \\\"is_main_store\\\": 1, \\\"peak_staff_base\\\": 15, \\\"offpeak_staff_base\\\": 2}, \\\"customer\\\": {\\\"name\\\": \\\"演示顾客\\\", \\\"email\\\": \\\"guest@bsr.example\\\", \\\"phone\\\": \\\"13800000000\\\", \\\"status\\\": \\\"正常\\\", \\\"address\\\": null, \\\"height_cm\\\": null, \\\"risk_flag\\\": 0, \\\"risk_note\\\": null, \\\"shoe_size\\\": null, \\\"weight_kg\\\": null, \\\"birth_year\\\": null, \\\"created_at\\\": \\\"2026-11-10T18:35:56\\\", \\\"updated_at\\\": null, \\\"customer_id\\\": 1, \\\"member_level\\\": null, \\\"member_points\\\": 0, \\\"created_store_id\\\": null, \\\"merged_to_customer_id\\\": null}, \\\"skill_id\\\": null, \\\"rent_days\\\": 1, \\\"contract_no\\\": \\\"BSR04DA2625010243DAAD7B\\\", \\\"total_amount\\\": 80.0, \\\"contract_type\\\": \\\"预约预租\\\", \\\"deposit_amount\\\": 0.0, \\\"planned_start_at\\\": \\\"2026-11-11T09:30:00\\\", \\\"planned_return_at\\\": \\\"2026-11-11T16:30:00\\\"}\", \"signed_at\": null, \"expires_at\": \"2026-11-11T01:05:00\", \"offer_body\": \"{\\\"risk_ack\\\": false, \\\"skill_id\\\": null, \\\"store_id\\\": 1, \\\"rent_days\\\": 1, \\\"customer_id\\\": 1, \\\"equipment_ids\\\": [10101], \\\"deposit_amount\\\": 0.0, \\\"booking_contract_id\\\": 3}\", \"contract_id\": null, \"customer_id\": 1, \"prepared_at\": \"2026-11-11T00:35:00\", \"prepared_by\": 1, \"delivered_at\": null, \"closed_reason\": null, \"booking_contract_id\": 3}','{\"reason\": \"演示验收结束，未签署未收费\", \"offer_id\": 1}',NULL,0,NULL),(472,1,1,'员工','2026-11-11 00:35:00','contract','contract',3,'取消释放','{\"status\": \"预约中\", \"slot_id\": 4, \"skill_id\": null, \"store_id\": 1, \"rent_days\": 1, \"signed_at\": null, \"created_at\": \"2026-11-11T00:34:58\", \"slot_quota\": 5, \"updated_at\": \"2026-11-11T00:34:58\", \"cancel_time\": null, \"contract_id\": 3, \"contract_no\": \"BSR04DA2625010243DAAD7B\", \"customer_id\": 1, \"employee_id\": null, \"booking_slot\": null, \"member_count\": null, \"overdue_flag\": 0, \"total_amount\": 80.0, \"cancel_reason\": null, \"contract_date\": \"2026-11-11\", \"contract_type\": \"预约预租\", \"deposit_amount\": 0.0, \"deposit_status\": \"未收\", \"return_store_id\": null, \"planned_start_at\": \"2026-11-11T09:30:00\", \"signature_method\": null, \"planned_return_at\": \"2026-11-11T16:30:00\", \"signed_employee_id\": null, \"booking_expire_time\": \"2026-11-11T10:00:00\"}','{\"reason\": \"演示预约验收结束，取消并释放库存\", \"contract_id\": 3}',NULL,0,NULL),(473,1,1,'员工','2026-11-11 00:35:01','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(474,NULL,NULL,'系统','2026-11-11 13:05:17','contract','contract',2,'预约到期释放','{\"status\": \"预约中\", \"slot_id\": 197, \"skill_id\": 4, \"store_id\": 2, \"rent_days\": 3, \"signed_at\": null, \"created_at\": \"2026-11-10T23:57:39\", \"slot_quota\": 5, \"updated_at\": null, \"cancel_time\": null, \"contract_id\": 2, \"contract_no\": \"BSRCB64EE61713244C9B2AD\", \"customer_id\": 2, \"employee_id\": null, \"booking_slot\": null, \"member_count\": null, \"overdue_flag\": 0, \"total_amount\": 240.0, \"cancel_reason\": null, \"contract_date\": \"2026-11-11\", \"contract_type\": \"预约预租\", \"deposit_amount\": 0.0, \"deposit_status\": \"未收\", \"return_store_id\": null, \"planned_start_at\": null, \"signature_method\": null, \"planned_return_at\": null, \"signed_employee_id\": null, \"booking_expire_time\": \"2026-11-11T08:30:00\"}',NULL,NULL,0,NULL),(475,NULL,NULL,'系统','2026-11-11 13:05:17','booking_request','booking_request',1,'未确认申请到期','{\"status\": \"待核实\", \"store_id\": 1, \"created_at\": \"2026-11-11T00:31:01\", \"contract_id\": null, \"customer_id\": 1, \"review_note\": null, \"reviewed_at\": null, \"reviewed_by\": null, \"submitted_by\": 4, \"application_id\": 1, \"application_no\": \"APPF9389368DA104078A257\", \"estimated_total\": 80.0, \"application_body\": \"{\\\"slot_id\\\": 4, \\\"skill_id\\\": \\\"\\\", \\\"store_id\\\": 1, \\\"rent_days\\\": 1, \\\"customer_id\\\": 1, \\\"quoted_total\\\": 80.0, \\\"equipment_ids\\\": [10101], \\\"deposit_amount\\\": 0, \\\"planned_start_at\\\": \\\"2026-11-11 09:30:00\\\", \\\"planned_return_at\\\": \\\"2026-11-11 16:30:00\\\"}\", \"planned_start_at\": \"2026-11-11T09:30:00\", \"planned_return_at\": \"2026-11-11T16:30:00\"}',NULL,NULL,0,NULL),(476,4,NULL,'顾客','2026-11-11 15:54:21','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL),(477,4,NULL,'顾客','2026-11-11 15:54:26','booking_request','booking_request',4,'提交预约申请待核实',NULL,'{\"store_id\": 1, \"customer_id\": 1}',NULL,0,NULL),(478,1,1,'员工','2026-11-11 15:54:28','principal','principal',1,'登录',NULL,'{\"login_name\": \"admin\"}',NULL,0,NULL),(479,1,1,'员工','2026-11-11 15:54:28','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(480,1,1,'员工','2026-11-11 15:54:29','contract','contract',4,'预约锁定',NULL,'{\"total_amount\": 80.0, \"equipment_ids\": [10101]}',NULL,0,NULL),(481,1,1,'员工','2026-11-11 15:54:29','booking_request','booking_request',4,'核实确认预约','{\"status\": \"待核实\", \"store_id\": 1, \"created_at\": \"2026-11-11T15:54:26\", \"contract_id\": null, \"customer_id\": 1, \"review_note\": null, \"reviewed_at\": null, \"reviewed_by\": null, \"submitted_by\": 4, \"application_id\": 4, \"application_no\": \"APP25886B5299484068AA75\", \"estimated_total\": 80.0, \"application_body\": \"{\\\"slot_id\\\": 32, \\\"skill_id\\\": \\\"\\\", \\\"store_id\\\": 1, \\\"rent_days\\\": 1, \\\"customer_id\\\": 1, \\\"quoted_total\\\": 80.0, \\\"equipment_ids\\\": [10101], \\\"deposit_amount\\\": 0, \\\"planned_start_at\\\": \\\"2026-11-12 09:30:00\\\", \\\"planned_return_at\\\": \\\"2026-11-12 16:30:00\\\"}\", \"planned_start_at\": \"2026-11-12T09:30:00\", \"planned_return_at\": \"2026-11-12T16:30:00\"}','{\"review_note\": \"演示验收：顾客信息、装备和到店安排已核实\"}',NULL,0,NULL),(482,1,1,'员工','2026-11-11 15:54:29','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(483,1,1,'员工','2026-11-11 15:54:30','rental_offer','rental_offer',2,'生成待签约合同',NULL,'{\"offer_no\": \"SIGN4EC309FAF8774693A15C\", \"equipment_ids\": [10101]}',NULL,0,NULL),(484,1,1,'员工','2026-11-11 15:54:30','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(485,1,1,'员工','2026-11-11 15:54:31','rental_offer','rental_offer',2,'预览待签约合同',NULL,NULL,NULL,0,NULL),(486,1,1,'员工','2026-11-11 15:54:31','contract','contract',4,'查询详情',NULL,NULL,NULL,0,NULL),(487,1,1,'员工','2026-11-11 15:54:31','rental_offer','rental_offer',2,'取消待签约合同','{\"status\": \"待签约\", \"offer_id\": 2, \"offer_no\": \"SIGN4EC309FAF8774693A15C\", \"store_id\": 1, \"agreement\": \"{\\\"items\\\": [{\\\"item_id\\\": 4, \\\"quantity\\\": 1, \\\"item_name\\\": \\\"双板 · 1\\\", \\\"created_at\\\": \\\"2026-11-11T15:54:29\\\", \\\"daily_rate\\\": 80.0, \\\"updated_at\\\": null, \\\"contract_id\\\": 4, \\\"item_status\\\": \\\"已锁定\\\", \\\"line_amount\\\": 80.0, \\\"return_time\\\": null, \\\"equipment_id\\\": 10101, \\\"rent_out_time\\\": null, \\\"overdue_amount\\\": 0.0, \\\"return_store_id\\\": null, \\\"return_employee_id\\\": null, \\\"active_equipment_id\\\": 10101}], \\\"store\\\": {\\\"phone\\\": null, \\\"status\\\": \\\"营业中\\\", \\\"address\\\": \\\"度假区东侧服务中心\\\", \\\"store_id\\\": 1, \\\"open_time\\\": \\\"08:00:00\\\", \\\"close_time\\\": \\\"22:00:00\\\", \\\"created_at\\\": \\\"2026-11-10T18:35:56\\\", \\\"store_name\\\": \\\"BSR 东店\\\", \\\"updated_at\\\": null, \\\"resort_area\\\": \\\"BSR 滑雪度假区\\\", \\\"is_main_store\\\": 1, \\\"peak_staff_base\\\": 15, \\\"offpeak_staff_base\\\": 2}, \\\"customer\\\": {\\\"name\\\": \\\"演示顾客\\\", \\\"email\\\": \\\"guest@bsr.example\\\", \\\"phone\\\": \\\"13800000000\\\", \\\"status\\\": \\\"正常\\\", \\\"address\\\": null, \\\"height_cm\\\": null, \\\"risk_flag\\\": 0, \\\"risk_note\\\": null, \\\"shoe_size\\\": null, \\\"weight_kg\\\": null, \\\"birth_year\\\": null, \\\"created_at\\\": \\\"2026-11-10T18:35:56\\\", \\\"updated_at\\\": null, \\\"customer_id\\\": 1, \\\"member_level\\\": null, \\\"member_points\\\": 0, \\\"created_store_id\\\": null, \\\"merged_to_customer_id\\\": null}, \\\"skill_id\\\": null, \\\"rent_days\\\": 1, \\\"contract_no\\\": \\\"BSR8B30F3DD2F0F4F1D9A8A\\\", \\\"total_amount\\\": 80.0, \\\"contract_type\\\": \\\"预约预租\\\", \\\"deposit_amount\\\": 0.0, \\\"planned_start_at\\\": \\\"2026-11-12T09:30:00\\\", \\\"planned_return_at\\\": \\\"2026-11-12T16:30:00\\\"}\", \"signed_at\": null, \"expires_at\": \"2026-11-11T16:24:31\", \"offer_body\": \"{\\\"risk_ack\\\": false, \\\"skill_id\\\": null, \\\"store_id\\\": 1, \\\"rent_days\\\": 1, \\\"customer_id\\\": 1, \\\"equipment_ids\\\": [10101], \\\"deposit_amount\\\": 0.0, \\\"booking_contract_id\\\": 4}\", \"contract_id\": null, \"customer_id\": 1, \"prepared_at\": \"2026-11-11T15:54:30\", \"prepared_by\": 1, \"delivered_at\": null, \"closed_reason\": null, \"booking_contract_id\": 4}','{\"reason\": \"演示验收结束，未签署未收费\", \"offer_id\": 2}',NULL,0,NULL),(488,1,1,'员工','2026-11-11 15:54:32','contract','contract',4,'取消释放','{\"status\": \"预约中\", \"slot_id\": 32, \"skill_id\": null, \"store_id\": 1, \"rent_days\": 1, \"signed_at\": null, \"created_at\": \"2026-11-11T15:54:29\", \"slot_quota\": 5, \"updated_at\": \"2026-11-11T15:54:29\", \"cancel_time\": null, \"contract_id\": 4, \"contract_no\": \"BSR8B30F3DD2F0F4F1D9A8A\", \"customer_id\": 1, \"employee_id\": null, \"booking_slot\": null, \"member_count\": null, \"overdue_flag\": 0, \"total_amount\": 80.0, \"cancel_reason\": null, \"contract_date\": \"2026-11-12\", \"contract_type\": \"预约预租\", \"deposit_amount\": 0.0, \"deposit_status\": \"未收\", \"return_store_id\": null, \"planned_start_at\": \"2026-11-12T09:30:00\", \"signature_method\": null, \"planned_return_at\": \"2026-11-12T16:30:00\", \"signed_employee_id\": null, \"booking_expire_time\": \"2026-11-12T10:00:00\"}','{\"reason\": \"演示预约验收结束，取消并释放库存\", \"contract_id\": 4}',NULL,0,NULL),(489,1,1,'员工','2026-11-11 15:54:32','customer','customer',NULL,'查询',NULL,'{\"count\": 2}',NULL,0,NULL),(490,1,1,'员工','2026-11-11 16:05:07','principal','principal',1,'登录',NULL,'{\"login_name\": \"admin\"}',NULL,0,NULL),(491,2,2,'员工','2026-11-11 16:05:08','principal','principal',2,'登录',NULL,'{\"login_name\": \"manager\"}',NULL,0,NULL),(492,3,3,'员工','2026-11-11 16:05:09','principal','principal',3,'登录',NULL,'{\"login_name\": \"clerk\"}',NULL,0,NULL),(493,5,NULL,'分包商','2026-11-11 16:05:09','principal','principal',5,'登录',NULL,'{\"login_name\": \"repair\"}',NULL,0,NULL),(494,4,NULL,'顾客','2026-11-11 16:05:10','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL),(495,1,1,'员工','2026-11-11 16:09:29','principal','principal',1,'登录',NULL,'{\"login_name\": \"admin\"}',NULL,0,NULL),(496,2,2,'员工','2026-11-11 16:09:30','principal','principal',2,'登录',NULL,'{\"login_name\": \"manager\"}',NULL,0,NULL),(497,3,3,'员工','2026-11-11 16:09:30','principal','principal',3,'登录',NULL,'{\"login_name\": \"clerk\"}',NULL,0,NULL),(498,5,NULL,'分包商','2026-11-11 16:09:31','principal','principal',5,'登录',NULL,'{\"login_name\": \"repair\"}',NULL,0,NULL),(499,4,NULL,'顾客','2026-11-11 16:09:32','principal','principal',4,'登录',NULL,'{\"login_name\": \"guest@bsr.example\"}',NULL,0,NULL);
/*!40000 ALTER TABLE `audit_log` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `audit_no_update` BEFORE UPDATE ON `audit_log` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Audit records are append only'; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `audit_no_delete` BEFORE DELETE ON `audit_log` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Audit records cannot be deleted'; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `booking_capacity`
--

DROP TABLE IF EXISTS `booking_capacity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_capacity` (
  `slot_id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `start_at` datetime NOT NULL,
  `capacity` int NOT NULL,
  `reserved` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`slot_id`),
  UNIQUE KEY `store_id` (`store_id`,`start_at`),
  CONSTRAINT `booking_capacity_ibfk_1` FOREIGN KEY (`store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `booking_capacity_chk_1` CHECK ((`capacity` > 0)),
  CONSTRAINT `booking_capacity_chk_2` CHECK (((`reserved` >= 0) and (`reserved` <= `capacity`)))
) ENGINE=InnoDB AUTO_INCREMENT=393 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_capacity`
--

LOCK TABLES `booking_capacity` WRITE;
/*!40000 ALTER TABLE `booking_capacity` DISABLE KEYS */;
INSERT INTO `booking_capacity` VALUES (1,1,'2026-11-11 08:00:00',5,0),(2,1,'2026-11-11 08:30:00',5,0),(3,1,'2026-11-11 09:00:00',5,0),(4,1,'2026-11-11 09:30:00',5,0),(5,1,'2026-11-11 10:00:00',5,0),(6,1,'2026-11-11 10:30:00',5,0),(7,1,'2026-11-11 11:00:00',5,0),(8,1,'2026-11-11 11:30:00',5,0),(9,1,'2026-11-11 12:00:00',5,0),(10,1,'2026-11-11 12:30:00',5,0),(11,1,'2026-11-11 13:00:00',5,0),(12,1,'2026-11-11 13:30:00',5,0),(13,1,'2026-11-11 14:00:00',5,0),(14,1,'2026-11-11 14:30:00',5,0),(15,1,'2026-11-11 15:00:00',5,0),(16,1,'2026-11-11 15:30:00',5,0),(17,1,'2026-11-11 16:00:00',5,0),(18,1,'2026-11-11 16:30:00',5,0),(19,1,'2026-11-11 17:00:00',5,0),(20,1,'2026-11-11 17:30:00',5,0),(21,1,'2026-11-11 18:00:00',5,0),(22,1,'2026-11-11 18:30:00',5,0),(23,1,'2026-11-11 19:00:00',5,0),(24,1,'2026-11-11 19:30:00',5,0),(25,1,'2026-11-11 20:00:00',5,0),(26,1,'2026-11-11 20:30:00',5,0),(27,1,'2026-11-11 21:00:00',5,0),(28,1,'2026-11-11 21:30:00',5,0),(29,1,'2026-11-12 08:00:00',5,0),(30,1,'2026-11-12 08:30:00',5,0),(31,1,'2026-11-12 09:00:00',5,0),(32,1,'2026-11-12 09:30:00',5,0),(33,1,'2026-11-12 10:00:00',5,0),(34,1,'2026-11-12 10:30:00',5,0),(35,1,'2026-11-12 11:00:00',5,0),(36,1,'2026-11-12 11:30:00',5,0),(37,1,'2026-11-12 12:00:00',5,0),(38,1,'2026-11-12 12:30:00',5,0),(39,1,'2026-11-12 13:00:00',5,0),(40,1,'2026-11-12 13:30:00',5,0),(41,1,'2026-11-12 14:00:00',5,0),(42,1,'2026-11-12 14:30:00',5,0),(43,1,'2026-11-12 15:00:00',5,0),(44,1,'2026-11-12 15:30:00',5,0),(45,1,'2026-11-12 16:00:00',5,0),(46,1,'2026-11-12 16:30:00',5,0),(47,1,'2026-11-12 17:00:00',5,0),(48,1,'2026-11-12 17:30:00',5,0),(49,1,'2026-11-12 18:00:00',5,0),(50,1,'2026-11-12 18:30:00',5,0),(51,1,'2026-11-12 19:00:00',5,0),(52,1,'2026-11-12 19:30:00',5,0),(53,1,'2026-11-12 20:00:00',5,0),(54,1,'2026-11-12 20:30:00',5,0),(55,1,'2026-11-12 21:00:00',5,0),(56,1,'2026-11-12 21:30:00',5,0),(57,1,'2026-11-13 08:00:00',5,0),(58,1,'2026-11-13 08:30:00',5,0),(59,1,'2026-11-13 09:00:00',5,0),(60,1,'2026-11-13 09:30:00',5,0),(61,1,'2026-11-13 10:00:00',5,0),(62,1,'2026-11-13 10:30:00',5,0),(63,1,'2026-11-13 11:00:00',5,0),(64,1,'2026-11-13 11:30:00',5,0),(65,1,'2026-11-13 12:00:00',5,0),(66,1,'2026-11-13 12:30:00',5,0),(67,1,'2026-11-13 13:00:00',5,0),(68,1,'2026-11-13 13:30:00',5,0),(69,1,'2026-11-13 14:00:00',5,0),(70,1,'2026-11-13 14:30:00',5,0),(71,1,'2026-11-13 15:00:00',5,0),(72,1,'2026-11-13 15:30:00',5,0),(73,1,'2026-11-13 16:00:00',5,0),(74,1,'2026-11-13 16:30:00',5,0),(75,1,'2026-11-13 17:00:00',5,0),(76,1,'2026-11-13 17:30:00',5,0),(77,1,'2026-11-13 18:00:00',5,0),(78,1,'2026-11-13 18:30:00',5,0),(79,1,'2026-11-13 19:00:00',5,0),(80,1,'2026-11-13 19:30:00',5,0),(81,1,'2026-11-13 20:00:00',5,0),(82,1,'2026-11-13 20:30:00',5,0),(83,1,'2026-11-13 21:00:00',5,0),(84,1,'2026-11-13 21:30:00',5,0),(85,1,'2026-11-14 08:00:00',5,0),(86,1,'2026-11-14 08:30:00',5,0),(87,1,'2026-11-14 09:00:00',5,0),(88,1,'2026-11-14 09:30:00',5,0),(89,1,'2026-11-14 10:00:00',5,0),(90,1,'2026-11-14 10:30:00',5,0),(91,1,'2026-11-14 11:00:00',5,0),(92,1,'2026-11-14 11:30:00',5,0),(93,1,'2026-11-14 12:00:00',5,0),(94,1,'2026-11-14 12:30:00',5,0),(95,1,'2026-11-14 13:00:00',5,0),(96,1,'2026-11-14 13:30:00',5,0),(97,1,'2026-11-14 14:00:00',5,0),(98,1,'2026-11-14 14:30:00',5,0),(99,1,'2026-11-14 15:00:00',5,0),(100,1,'2026-11-14 15:30:00',5,0),(101,1,'2026-11-14 16:00:00',5,0),(102,1,'2026-11-14 16:30:00',5,0),(103,1,'2026-11-14 17:00:00',5,0),(104,1,'2026-11-14 17:30:00',5,0),(105,1,'2026-11-14 18:00:00',5,0),(106,1,'2026-11-14 18:30:00',5,0),(107,1,'2026-11-14 19:00:00',5,0),(108,1,'2026-11-14 19:30:00',5,0),(109,1,'2026-11-14 20:00:00',5,0),(110,1,'2026-11-14 20:30:00',5,0),(111,1,'2026-11-14 21:00:00',5,0),(112,1,'2026-11-14 21:30:00',5,0),(113,1,'2026-11-15 08:00:00',5,0),(114,1,'2026-11-15 08:30:00',5,0),(115,1,'2026-11-15 09:00:00',5,0),(116,1,'2026-11-15 09:30:00',5,0),(117,1,'2026-11-15 10:00:00',5,0),(118,1,'2026-11-15 10:30:00',5,0),(119,1,'2026-11-15 11:00:00',5,0),(120,1,'2026-11-15 11:30:00',5,0),(121,1,'2026-11-15 12:00:00',5,0),(122,1,'2026-11-15 12:30:00',5,0),(123,1,'2026-11-15 13:00:00',5,0),(124,1,'2026-11-15 13:30:00',5,0),(125,1,'2026-11-15 14:00:00',5,0),(126,1,'2026-11-15 14:30:00',5,0),(127,1,'2026-11-15 15:00:00',5,0),(128,1,'2026-11-15 15:30:00',5,0),(129,1,'2026-11-15 16:00:00',5,0),(130,1,'2026-11-15 16:30:00',5,0),(131,1,'2026-11-15 17:00:00',5,0),(132,1,'2026-11-15 17:30:00',5,0),(133,1,'2026-11-15 18:00:00',5,0),(134,1,'2026-11-15 18:30:00',5,0),(135,1,'2026-11-15 19:00:00',5,0),(136,1,'2026-11-15 19:30:00',5,0),(137,1,'2026-11-15 20:00:00',5,0),(138,1,'2026-11-15 20:30:00',5,0),(139,1,'2026-11-15 21:00:00',5,0),(140,1,'2026-11-15 21:30:00',5,0),(141,1,'2026-11-16 08:00:00',5,0),(142,1,'2026-11-16 08:30:00',5,0),(143,1,'2026-11-16 09:00:00',5,0),(144,1,'2026-11-16 09:30:00',5,0),(145,1,'2026-11-16 10:00:00',5,0),(146,1,'2026-11-16 10:30:00',5,0),(147,1,'2026-11-16 11:00:00',5,0),(148,1,'2026-11-16 11:30:00',5,0),(149,1,'2026-11-16 12:00:00',5,0),(150,1,'2026-11-16 12:30:00',5,0),(151,1,'2026-11-16 13:00:00',5,0),(152,1,'2026-11-16 13:30:00',5,0),(153,1,'2026-11-16 14:00:00',5,0),(154,1,'2026-11-16 14:30:00',5,0),(155,1,'2026-11-16 15:00:00',5,0),(156,1,'2026-11-16 15:30:00',5,0),(157,1,'2026-11-16 16:00:00',5,0),(158,1,'2026-11-16 16:30:00',5,0),(159,1,'2026-11-16 17:00:00',5,0),(160,1,'2026-11-16 17:30:00',5,0),(161,1,'2026-11-16 18:00:00',5,0),(162,1,'2026-11-16 18:30:00',5,0),(163,1,'2026-11-16 19:00:00',5,0),(164,1,'2026-11-16 19:30:00',5,0),(165,1,'2026-11-16 20:00:00',5,0),(166,1,'2026-11-16 20:30:00',5,0),(167,1,'2026-11-16 21:00:00',5,0),(168,1,'2026-11-16 21:30:00',5,0),(169,1,'2026-11-17 08:00:00',5,0),(170,1,'2026-11-17 08:30:00',5,0),(171,1,'2026-11-17 09:00:00',5,0),(172,1,'2026-11-17 09:30:00',5,0),(173,1,'2026-11-17 10:00:00',5,0),(174,1,'2026-11-17 10:30:00',5,0),(175,1,'2026-11-17 11:00:00',5,0),(176,1,'2026-11-17 11:30:00',5,0),(177,1,'2026-11-17 12:00:00',5,0),(178,1,'2026-11-17 12:30:00',5,0),(179,1,'2026-11-17 13:00:00',5,0),(180,1,'2026-11-17 13:30:00',5,0),(181,1,'2026-11-17 14:00:00',5,0),(182,1,'2026-11-17 14:30:00',5,0),(183,1,'2026-11-17 15:00:00',5,0),(184,1,'2026-11-17 15:30:00',5,0),(185,1,'2026-11-17 16:00:00',5,0),(186,1,'2026-11-17 16:30:00',5,0),(187,1,'2026-11-17 17:00:00',5,0),(188,1,'2026-11-17 17:30:00',5,0),(189,1,'2026-11-17 18:00:00',5,0),(190,1,'2026-11-17 18:30:00',5,0),(191,1,'2026-11-17 19:00:00',5,0),(192,1,'2026-11-17 19:30:00',5,0),(193,1,'2026-11-17 20:00:00',5,0),(194,1,'2026-11-17 20:30:00',5,0),(195,1,'2026-11-17 21:00:00',5,0),(196,1,'2026-11-17 21:30:00',5,0),(197,2,'2026-11-11 08:00:00',5,0),(198,2,'2026-11-11 08:30:00',5,0),(199,2,'2026-11-11 09:00:00',5,0),(200,2,'2026-11-11 09:30:00',5,0),(201,2,'2026-11-11 10:00:00',5,0),(202,2,'2026-11-11 10:30:00',5,0),(203,2,'2026-11-11 11:00:00',5,0),(204,2,'2026-11-11 11:30:00',5,0),(205,2,'2026-11-11 12:00:00',5,0),(206,2,'2026-11-11 12:30:00',5,0),(207,2,'2026-11-11 13:00:00',5,0),(208,2,'2026-11-11 13:30:00',5,0),(209,2,'2026-11-11 14:00:00',5,0),(210,2,'2026-11-11 14:30:00',5,0),(211,2,'2026-11-11 15:00:00',5,0),(212,2,'2026-11-11 15:30:00',5,0),(213,2,'2026-11-11 16:00:00',5,0),(214,2,'2026-11-11 16:30:00',5,0),(215,2,'2026-11-11 17:00:00',5,0),(216,2,'2026-11-11 17:30:00',5,0),(217,2,'2026-11-11 18:00:00',5,0),(218,2,'2026-11-11 18:30:00',5,0),(219,2,'2026-11-11 19:00:00',5,0),(220,2,'2026-11-11 19:30:00',5,0),(221,2,'2026-11-11 20:00:00',5,0),(222,2,'2026-11-11 20:30:00',5,0),(223,2,'2026-11-11 21:00:00',5,0),(224,2,'2026-11-11 21:30:00',5,0),(225,2,'2026-11-12 08:00:00',5,0),(226,2,'2026-11-12 08:30:00',5,0),(227,2,'2026-11-12 09:00:00',5,0),(228,2,'2026-11-12 09:30:00',5,0),(229,2,'2026-11-12 10:00:00',5,0),(230,2,'2026-11-12 10:30:00',5,0),(231,2,'2026-11-12 11:00:00',5,0),(232,2,'2026-11-12 11:30:00',5,0),(233,2,'2026-11-12 12:00:00',5,0),(234,2,'2026-11-12 12:30:00',5,0),(235,2,'2026-11-12 13:00:00',5,0),(236,2,'2026-11-12 13:30:00',5,0),(237,2,'2026-11-12 14:00:00',5,0),(238,2,'2026-11-12 14:30:00',5,0),(239,2,'2026-11-12 15:00:00',5,0),(240,2,'2026-11-12 15:30:00',5,0),(241,2,'2026-11-12 16:00:00',5,0),(242,2,'2026-11-12 16:30:00',5,0),(243,2,'2026-11-12 17:00:00',5,0),(244,2,'2026-11-12 17:30:00',5,0),(245,2,'2026-11-12 18:00:00',5,0),(246,2,'2026-11-12 18:30:00',5,0),(247,2,'2026-11-12 19:00:00',5,0),(248,2,'2026-11-12 19:30:00',5,0),(249,2,'2026-11-12 20:00:00',5,0),(250,2,'2026-11-12 20:30:00',5,0),(251,2,'2026-11-12 21:00:00',5,0),(252,2,'2026-11-12 21:30:00',5,0),(253,2,'2026-11-13 08:00:00',5,0),(254,2,'2026-11-13 08:30:00',5,0),(255,2,'2026-11-13 09:00:00',5,0),(256,2,'2026-11-13 09:30:00',5,0),(257,2,'2026-11-13 10:00:00',5,0),(258,2,'2026-11-13 10:30:00',5,0),(259,2,'2026-11-13 11:00:00',5,0),(260,2,'2026-11-13 11:30:00',5,0),(261,2,'2026-11-13 12:00:00',5,0),(262,2,'2026-11-13 12:30:00',5,0),(263,2,'2026-11-13 13:00:00',5,0),(264,2,'2026-11-13 13:30:00',5,0),(265,2,'2026-11-13 14:00:00',5,0),(266,2,'2026-11-13 14:30:00',5,0),(267,2,'2026-11-13 15:00:00',5,0),(268,2,'2026-11-13 15:30:00',5,0),(269,2,'2026-11-13 16:00:00',5,0),(270,2,'2026-11-13 16:30:00',5,0),(271,2,'2026-11-13 17:00:00',5,0),(272,2,'2026-11-13 17:30:00',5,0),(273,2,'2026-11-13 18:00:00',5,0),(274,2,'2026-11-13 18:30:00',5,0),(275,2,'2026-11-13 19:00:00',5,0),(276,2,'2026-11-13 19:30:00',5,0),(277,2,'2026-11-13 20:00:00',5,0),(278,2,'2026-11-13 20:30:00',5,0),(279,2,'2026-11-13 21:00:00',5,0),(280,2,'2026-11-13 21:30:00',5,0),(281,2,'2026-11-14 08:00:00',5,0),(282,2,'2026-11-14 08:30:00',5,0),(283,2,'2026-11-14 09:00:00',5,0),(284,2,'2026-11-14 09:30:00',5,0),(285,2,'2026-11-14 10:00:00',5,0),(286,2,'2026-11-14 10:30:00',5,0),(287,2,'2026-11-14 11:00:00',5,0),(288,2,'2026-11-14 11:30:00',5,0),(289,2,'2026-11-14 12:00:00',5,0),(290,2,'2026-11-14 12:30:00',5,0),(291,2,'2026-11-14 13:00:00',5,0),(292,2,'2026-11-14 13:30:00',5,0),(293,2,'2026-11-14 14:00:00',5,0),(294,2,'2026-11-14 14:30:00',5,0),(295,2,'2026-11-14 15:00:00',5,0),(296,2,'2026-11-14 15:30:00',5,0),(297,2,'2026-11-14 16:00:00',5,0),(298,2,'2026-11-14 16:30:00',5,0),(299,2,'2026-11-14 17:00:00',5,0),(300,2,'2026-11-14 17:30:00',5,0),(301,2,'2026-11-14 18:00:00',5,0),(302,2,'2026-11-14 18:30:00',5,0),(303,2,'2026-11-14 19:00:00',5,0),(304,2,'2026-11-14 19:30:00',5,0),(305,2,'2026-11-14 20:00:00',5,0),(306,2,'2026-11-14 20:30:00',5,0),(307,2,'2026-11-14 21:00:00',5,0),(308,2,'2026-11-14 21:30:00',5,0),(309,2,'2026-11-15 08:00:00',5,0),(310,2,'2026-11-15 08:30:00',5,0),(311,2,'2026-11-15 09:00:00',5,0),(312,2,'2026-11-15 09:30:00',5,0),(313,2,'2026-11-15 10:00:00',5,0),(314,2,'2026-11-15 10:30:00',5,0),(315,2,'2026-11-15 11:00:00',5,0),(316,2,'2026-11-15 11:30:00',5,0),(317,2,'2026-11-15 12:00:00',5,0),(318,2,'2026-11-15 12:30:00',5,0),(319,2,'2026-11-15 13:00:00',5,0),(320,2,'2026-11-15 13:30:00',5,0),(321,2,'2026-11-15 14:00:00',5,0),(322,2,'2026-11-15 14:30:00',5,0),(323,2,'2026-11-15 15:00:00',5,0),(324,2,'2026-11-15 15:30:00',5,0),(325,2,'2026-11-15 16:00:00',5,0),(326,2,'2026-11-15 16:30:00',5,0),(327,2,'2026-11-15 17:00:00',5,0),(328,2,'2026-11-15 17:30:00',5,0),(329,2,'2026-11-15 18:00:00',5,0),(330,2,'2026-11-15 18:30:00',5,0),(331,2,'2026-11-15 19:00:00',5,0),(332,2,'2026-11-15 19:30:00',5,0),(333,2,'2026-11-15 20:00:00',5,0),(334,2,'2026-11-15 20:30:00',5,0),(335,2,'2026-11-15 21:00:00',5,0),(336,2,'2026-11-15 21:30:00',5,0),(337,2,'2026-11-16 08:00:00',5,0),(338,2,'2026-11-16 08:30:00',5,0),(339,2,'2026-11-16 09:00:00',5,0),(340,2,'2026-11-16 09:30:00',5,0),(341,2,'2026-11-16 10:00:00',5,0),(342,2,'2026-11-16 10:30:00',5,0),(343,2,'2026-11-16 11:00:00',5,0),(344,2,'2026-11-16 11:30:00',5,0),(345,2,'2026-11-16 12:00:00',5,0),(346,2,'2026-11-16 12:30:00',5,0),(347,2,'2026-11-16 13:00:00',5,0),(348,2,'2026-11-16 13:30:00',5,0),(349,2,'2026-11-16 14:00:00',5,0),(350,2,'2026-11-16 14:30:00',5,0),(351,2,'2026-11-16 15:00:00',5,0),(352,2,'2026-11-16 15:30:00',5,0),(353,2,'2026-11-16 16:00:00',5,0),(354,2,'2026-11-16 16:30:00',5,0),(355,2,'2026-11-16 17:00:00',5,0),(356,2,'2026-11-16 17:30:00',5,0),(357,2,'2026-11-16 18:00:00',5,0),(358,2,'2026-11-16 18:30:00',5,0),(359,2,'2026-11-16 19:00:00',5,0),(360,2,'2026-11-16 19:30:00',5,0),(361,2,'2026-11-16 20:00:00',5,0),(362,2,'2026-11-16 20:30:00',5,0),(363,2,'2026-11-16 21:00:00',5,0),(364,2,'2026-11-16 21:30:00',5,0),(365,2,'2026-11-17 08:00:00',5,0),(366,2,'2026-11-17 08:30:00',5,0),(367,2,'2026-11-17 09:00:00',5,0),(368,2,'2026-11-17 09:30:00',5,0),(369,2,'2026-11-17 10:00:00',5,0),(370,2,'2026-11-17 10:30:00',5,0),(371,2,'2026-11-17 11:00:00',5,0),(372,2,'2026-11-17 11:30:00',5,0),(373,2,'2026-11-17 12:00:00',5,0),(374,2,'2026-11-17 12:30:00',5,0),(375,2,'2026-11-17 13:00:00',5,0),(376,2,'2026-11-17 13:30:00',5,0),(377,2,'2026-11-17 14:00:00',5,0),(378,2,'2026-11-17 14:30:00',5,0),(379,2,'2026-11-17 15:00:00',5,0),(380,2,'2026-11-17 15:30:00',5,0),(381,2,'2026-11-17 16:00:00',5,0),(382,2,'2026-11-17 16:30:00',5,0),(383,2,'2026-11-17 17:00:00',5,0),(384,2,'2026-11-17 17:30:00',5,0),(385,2,'2026-11-17 18:00:00',5,0),(386,2,'2026-11-17 18:30:00',5,0),(387,2,'2026-11-17 19:00:00',5,0),(388,2,'2026-11-17 19:30:00',5,0),(389,2,'2026-11-17 20:00:00',5,0),(390,2,'2026-11-17 20:30:00',5,0),(391,2,'2026-11-17 21:00:00',5,0),(392,2,'2026-11-17 21:30:00',5,0);
/*!40000 ALTER TABLE `booking_capacity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking_request`
--

DROP TABLE IF EXISTS `booking_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_request` (
  `application_id` int NOT NULL AUTO_INCREMENT,
  `application_no` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_id` int NOT NULL,
  `customer_id` int NOT NULL,
  `submitted_by` int NOT NULL,
  `planned_start_at` datetime NOT NULL,
  `planned_return_at` datetime NOT NULL,
  `application_body` json NOT NULL,
  `estimated_total` decimal(12,2) NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '待核实',
  `contract_id` int DEFAULT NULL,
  `reviewed_by` int DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `review_note` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`application_id`),
  UNIQUE KEY `application_no` (`application_no`),
  KEY `customer_id` (`customer_id`),
  KEY `submitted_by` (`submitted_by`),
  KEY `contract_id` (`contract_id`),
  KEY `reviewed_by` (`reviewed_by`),
  KEY `ix_booking_review` (`store_id`,`status`,`planned_start_at`),
  CONSTRAINT `booking_request_ibfk_1` FOREIGN KEY (`store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `booking_request_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `booking_request_ibfk_3` FOREIGN KEY (`submitted_by`) REFERENCES `principal` (`principal_id`),
  CONSTRAINT `booking_request_ibfk_4` FOREIGN KEY (`contract_id`) REFERENCES `contract` (`contract_id`),
  CONSTRAINT `booking_request_ibfk_5` FOREIGN KEY (`reviewed_by`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `booking_request_chk_1` CHECK ((`planned_return_at` > `planned_start_at`)),
  CONSTRAINT `booking_request_chk_2` CHECK ((`estimated_total` >= 0)),
  CONSTRAINT `booking_request_chk_3` CHECK ((`status` in (_utf8mb4'待核实',_utf8mb4'已确认',_utf8mb4'已驳回',_utf8mb4'已撤回',_utf8mb4'已过期')))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_request`
--

LOCK TABLES `booking_request` WRITE;
/*!40000 ALTER TABLE `booking_request` DISABLE KEYS */;
INSERT INTO `booking_request` VALUES (1,'APPF9389368DA104078A257',1,1,4,'2026-11-11 09:30:00','2026-11-11 16:30:00','{\"slot_id\": 4, \"skill_id\": \"\", \"store_id\": 1, \"rent_days\": 1, \"customer_id\": 1, \"quoted_total\": 80.0, \"equipment_ids\": [10101], \"deposit_amount\": 0, \"planned_start_at\": \"2026-11-11 09:30:00\", \"planned_return_at\": \"2026-11-11 16:30:00\"}',80.00,'已过期',NULL,NULL,NULL,'起始时间已过，未获员工确认','2026-11-11 00:31:01'),(2,'APP20A0AEF79DBC41BE84FE',1,1,4,'2026-11-11 09:30:00','2026-11-11 16:30:00','{\"slot_id\": 4, \"skill_id\": \"\", \"store_id\": 1, \"rent_days\": 1, \"customer_id\": 1, \"quoted_total\": 80.0, \"equipment_ids\": [10101], \"deposit_amount\": 0, \"planned_start_at\": \"2026-11-11 09:30:00\", \"planned_return_at\": \"2026-11-11 16:30:00\"}',80.00,'已撤回',NULL,NULL,NULL,'演示校验中止，撤回未确认申请','2026-11-11 00:32:30'),(3,'APP1F2A7ACB887F420AADC4',1,1,4,'2026-11-11 09:30:00','2026-11-11 16:30:00','{\"slot_id\": 4, \"skill_id\": \"\", \"store_id\": 1, \"rent_days\": 1, \"customer_id\": 1, \"quoted_total\": 80.0, \"equipment_ids\": [10101], \"deposit_amount\": 0, \"planned_start_at\": \"2026-11-11 09:30:00\", \"planned_return_at\": \"2026-11-11 16:30:00\"}',80.00,'已确认',3,1,'2026-11-11 00:34:58','演示验收：顾客信息、装备和到店安排已核实','2026-11-11 00:34:56'),(4,'APP25886B5299484068AA75',1,1,4,'2026-11-12 09:30:00','2026-11-12 16:30:00','{\"slot_id\": 32, \"skill_id\": \"\", \"store_id\": 1, \"rent_days\": 1, \"customer_id\": 1, \"quoted_total\": 80.0, \"equipment_ids\": [10101], \"deposit_amount\": 0, \"planned_start_at\": \"2026-11-12 09:30:00\", \"planned_return_at\": \"2026-11-12 16:30:00\"}',80.00,'已确认',4,1,'2026-11-11 15:54:29','演示验收：顾客信息、装备和到店安排已核实','2026-11-11 15:54:26');
/*!40000 ALTER TABLE `booking_request` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `business_rule`
--

DROP TABLE IF EXISTS `business_rule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `business_rule` (
  `rule_key` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rule_value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rule_version` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `approved_by` int DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  PRIMARY KEY (`rule_key`),
  KEY `approved_by` (`approved_by`),
  CONSTRAINT `business_rule_ibfk_1` FOREIGN KEY (`approved_by`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `business_rule`
--

LOCK TABLES `business_rule` WRITE;
/*!40000 ALTER TABLE `business_rule` DISABLE KEYS */;
INSERT INTO `business_rule` VALUES ('booking_hold_minutes','30','confirmed-20261110',1,'2026-11-10 22:14:30'),('overdue_daily_multiplier',NULL,NULL,NULL,NULL),('points_discount_per_point',NULL,NULL,NULL,NULL),('salary_maint_bonus',NULL,NULL,NULL,NULL),('salary_order_bonus',NULL,NULL,NULL,NULL),('salary_return_bonus',NULL,NULL,NULL,NULL),('salary_sales_rate',NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `business_rule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compensation`
--

DROP TABLE IF EXISTS `compensation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compensation` (
  `comp_id` int NOT NULL AUTO_INCREMENT,
  `contract_id` int NOT NULL,
  `customer_id` int NOT NULL,
  `equipment_id` int NOT NULL,
  `item_id` int NOT NULL,
  `comp_reason` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `assessed_amount` decimal(12,2) NOT NULL,
  `actual_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `deposit_offset` decimal(12,2) NOT NULL DEFAULT '0.00',
  `employee_id` int NOT NULL,
  `comp_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`comp_id`),
  UNIQUE KEY `item_id` (`item_id`),
  KEY `contract_id` (`contract_id`),
  KEY `customer_id` (`customer_id`),
  KEY `equipment_id` (`equipment_id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `compensation_ibfk_1` FOREIGN KEY (`contract_id`) REFERENCES `contract` (`contract_id`),
  CONSTRAINT `compensation_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `compensation_ibfk_3` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`),
  CONSTRAINT `compensation_ibfk_4` FOREIGN KEY (`item_id`) REFERENCES `contract_item` (`item_id`),
  CONSTRAINT `compensation_ibfk_5` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `compensation_chk_1` CHECK ((`assessed_amount` >= 0)),
  CONSTRAINT `compensation_chk_2` CHECK (((`actual_amount` >= 0) and (`deposit_offset` >= 0) and ((`actual_amount` + `deposit_offset`) <= `assessed_amount`)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compensation`
--

LOCK TABLES `compensation` WRITE;
/*!40000 ALTER TABLE `compensation` DISABLE KEYS */;
/*!40000 ALTER TABLE `compensation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contract`
--

DROP TABLE IF EXISTS `contract`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contract` (
  `contract_id` int NOT NULL AUTO_INCREMENT,
  `contract_no` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contract_date` date NOT NULL,
  `rent_days` int NOT NULL,
  `contract_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` int NOT NULL,
  `employee_id` int DEFAULT NULL,
  `skill_id` tinyint DEFAULT NULL,
  `store_id` int NOT NULL,
  `return_store_id` int DEFAULT NULL,
  `total_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `deposit_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `deposit_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '未收',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slot_id` int DEFAULT NULL,
  `booking_slot` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `booking_expire_time` datetime DEFAULT NULL,
  `slot_quota` int DEFAULT NULL,
  `member_count` int DEFAULT NULL,
  `cancel_time` datetime DEFAULT NULL,
  `cancel_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `overdue_flag` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  `planned_start_at` datetime DEFAULT NULL,
  `planned_return_at` datetime DEFAULT NULL,
  `signed_at` datetime DEFAULT NULL,
  `signed_employee_id` int DEFAULT NULL,
  `signature_method` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`contract_id`),
  UNIQUE KEY `contract_no` (`contract_no`),
  KEY `customer_id` (`customer_id`),
  KEY `employee_id` (`employee_id`),
  KEY `skill_id` (`skill_id`),
  KEY `return_store_id` (`return_store_id`),
  KEY `slot_id` (`slot_id`),
  KEY `ix_contract_store` (`store_id`,`status`,`contract_date`),
  KEY `fk_contract_signer` (`signed_employee_id`),
  CONSTRAINT `contract_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `contract_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `contract_ibfk_3` FOREIGN KEY (`skill_id`) REFERENCES `skill_level` (`skill_id`),
  CONSTRAINT `contract_ibfk_4` FOREIGN KEY (`store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `contract_ibfk_5` FOREIGN KEY (`return_store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `contract_ibfk_6` FOREIGN KEY (`slot_id`) REFERENCES `booking_capacity` (`slot_id`),
  CONSTRAINT `fk_contract_signer` FOREIGN KEY (`signed_employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `ck_contract_planned_period` CHECK ((((`planned_start_at` is null) and (`planned_return_at` is null)) or ((`planned_start_at` is not null) and (`planned_return_at` is not null) and (`planned_return_at` > `planned_start_at`)))),
  CONSTRAINT `contract_chk_1` CHECK ((`rent_days` > 0)),
  CONSTRAINT `contract_chk_2` CHECK ((`total_amount` >= 0)),
  CONSTRAINT `contract_chk_3` CHECK ((`deposit_amount` >= 0)),
  CONSTRAINT `contract_chk_4` CHECK ((`contract_type` in (_utf8mb4'即时到店',_utf8mb4'预约预租',_utf8mb4'团体'))),
  CONSTRAINT `contract_chk_5` CHECK ((`status` in (_utf8mb4'预约中',_utf8mb4'执行中',_utf8mb4'已逾期',_utf8mb4'已完成',_utf8mb4'已取消'))),
  CONSTRAINT `contract_chk_6` CHECK (((`status` in (_utf8mb4'预约中',_utf8mb4'已取消')) or (`employee_id` is not null)))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contract`
--

LOCK TABLES `contract` WRITE;
/*!40000 ALTER TABLE `contract` DISABLE KEYS */;
INSERT INTO `contract` VALUES (1,'BSRCCCF98FBEEB347B185E7','2026-11-11',1,'预约预租',1,NULL,NULL,1,NULL,80.00,0.00,'未收','已取消',1,NULL,'2026-11-11 08:30:00',5,NULL,'2026-11-10 23:49:01','MySQL 预约联调验收完成，自动取消并释放库存',0,'2026-11-10 23:49:01','2026-11-10 23:49:01',NULL,NULL,NULL,NULL,NULL),(2,'BSRCB64EE61713244C9B2AD','2026-11-11',3,'预约预租',2,NULL,4,2,NULL,240.00,0.00,'未收','已取消',197,NULL,'2026-11-11 08:30:00',5,NULL,'2026-11-11 13:05:17','预约到期自动释放',0,'2026-11-10 23:57:39','2026-11-11 13:05:17',NULL,NULL,NULL,NULL,NULL),(3,'BSR04DA2625010243DAAD7B','2026-11-11',1,'预约预租',1,NULL,NULL,1,NULL,80.00,0.00,'未收','已取消',4,NULL,'2026-11-11 10:00:00',5,NULL,'2026-11-11 00:35:00','演示预约验收结束，取消并释放库存',0,'2026-11-11 00:34:58','2026-11-11 00:35:00','2026-11-11 09:30:00','2026-11-11 16:30:00',NULL,NULL,NULL),(4,'BSR8B30F3DD2F0F4F1D9A8A','2026-11-12',1,'预约预租',1,NULL,NULL,1,NULL,80.00,0.00,'未收','已取消',32,NULL,'2026-11-12 10:00:00',5,NULL,'2026-11-11 15:54:32','演示预约验收结束，取消并释放库存',0,'2026-11-11 15:54:29','2026-11-11 15:54:32','2026-11-12 09:30:00','2026-11-12 16:30:00',NULL,NULL,NULL);
/*!40000 ALTER TABLE `contract` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `contract_updated_timestamp` BEFORE UPDATE ON `contract` FOR EACH ROW BEGIN SET NEW.updated_at=CURRENT_TIMESTAMP; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `contract_change`
--

DROP TABLE IF EXISTS `contract_change`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contract_change` (
  `change_id` int NOT NULL AUTO_INCREMENT,
  `contract_id` int NOT NULL,
  `item_id` int DEFAULT NULL,
  `change_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `before_data` json NOT NULL,
  `after_data` json NOT NULL,
  `diff_amount` decimal(12,2) NOT NULL,
  `employee_id` int NOT NULL,
  `change_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`change_id`),
  KEY `contract_id` (`contract_id`),
  KEY `item_id` (`item_id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `contract_change_ibfk_1` FOREIGN KEY (`contract_id`) REFERENCES `contract` (`contract_id`),
  CONSTRAINT `contract_change_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `contract_item` (`item_id`),
  CONSTRAINT `contract_change_ibfk_3` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contract_change`
--

LOCK TABLES `contract_change` WRITE;
/*!40000 ALTER TABLE `contract_change` DISABLE KEYS */;
/*!40000 ALTER TABLE `contract_change` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contract_item`
--

DROP TABLE IF EXISTS `contract_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contract_item` (
  `item_id` int NOT NULL AUTO_INCREMENT,
  `contract_id` int NOT NULL,
  `equipment_id` int NOT NULL,
  `item_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `daily_rate` decimal(10,2) NOT NULL,
  `line_amount` decimal(12,2) NOT NULL,
  `rent_out_time` datetime DEFAULT NULL,
  `return_time` datetime DEFAULT NULL,
  `return_store_id` int DEFAULT NULL,
  `return_employee_id` int DEFAULT NULL,
  `item_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '已锁定',
  `overdue_amount` decimal(12,2) DEFAULT '0.00',
  `active_equipment_id` int GENERATED ALWAYS AS ((case when (`item_status` in (_utf8mb4'已锁定',_utf8mb4'在租')) then `equipment_id` else NULL end)) STORED,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`item_id`),
  UNIQUE KEY `active_equipment_id` (`active_equipment_id`),
  KEY `contract_id` (`contract_id`),
  KEY `equipment_id` (`equipment_id`),
  KEY `return_store_id` (`return_store_id`),
  KEY `return_employee_id` (`return_employee_id`),
  CONSTRAINT `contract_item_ibfk_1` FOREIGN KEY (`contract_id`) REFERENCES `contract` (`contract_id`),
  CONSTRAINT `contract_item_ibfk_2` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`),
  CONSTRAINT `contract_item_ibfk_3` FOREIGN KEY (`return_store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `contract_item_ibfk_4` FOREIGN KEY (`return_employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `contract_item_chk_1` CHECK ((`quantity` = 1))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contract_item`
--

LOCK TABLES `contract_item` WRITE;
/*!40000 ALTER TABLE `contract_item` DISABLE KEYS */;
INSERT INTO `contract_item` (`item_id`, `contract_id`, `equipment_id`, `item_name`, `quantity`, `daily_rate`, `line_amount`, `rent_out_time`, `return_time`, `return_store_id`, `return_employee_id`, `item_status`, `overdue_amount`, `created_at`, `updated_at`) VALUES (1,1,10101,'双板 · 1',1,80.00,80.00,NULL,NULL,NULL,NULL,'已取消',0.00,'2026-11-10 23:49:01','2026-11-10 23:49:01'),(2,2,20102,'双板 · 2',1,80.00,240.00,NULL,NULL,NULL,NULL,'已取消',0.00,'2026-11-10 23:57:39','2026-11-11 13:05:17'),(3,3,10101,'双板 · 1',1,80.00,80.00,NULL,NULL,NULL,NULL,'已取消',0.00,'2026-11-11 00:34:58','2026-11-11 00:35:00'),(4,4,10101,'双板 · 1',1,80.00,80.00,NULL,NULL,NULL,NULL,'已取消',0.00,'2026-11-11 15:54:29','2026-11-11 15:54:31');
/*!40000 ALTER TABLE `contract_item` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `contract_item_updated_timestamp` BEFORE UPDATE ON `contract_item` FOR EACH ROW BEGIN SET NEW.updated_at=CURRENT_TIMESTAMP; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `contractor`
--

DROP TABLE IF EXISTS `contractor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contractor` (
  `contractor_id` int NOT NULL AUTO_INCREMENT,
  `contractor_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `current_hourly_rate` decimal(10,2) NOT NULL DEFAULT '0.00',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '合作中',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`contractor_id`),
  CONSTRAINT `contractor_chk_1` CHECK ((`current_hourly_rate` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractor`
--

LOCK TABLES `contractor` WRITE;
/*!40000 ALTER TABLE `contractor` DISABLE KEYS */;
INSERT INTO `contractor` VALUES (1,'雪具维修工作室',NULL,NULL,NULL,120.00,'合作中','2026-11-10 18:35:56',NULL);
/*!40000 ALTER TABLE `contractor` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `contractor_updated_timestamp` BEFORE UPDATE ON `contractor` FOR EACH ROW BEGIN SET NEW.updated_at=CURRENT_TIMESTAMP; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `birth_year` smallint DEFAULT NULL,
  `height_cm` decimal(5,1) DEFAULT NULL,
  `weight_kg` decimal(5,1) DEFAULT NULL,
  `shoe_size` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `member_points` int NOT NULL DEFAULT '0',
  `member_level` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `risk_flag` tinyint NOT NULL DEFAULT '0',
  `risk_note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '正常',
  `merged_to_customer_id` int DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  `created_store_id` int DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `email` (`email`),
  KEY `merged_to_customer_id` (`merged_to_customer_id`),
  KEY `fk_customer_created_store` (`created_store_id`),
  CONSTRAINT `customer_ibfk_1` FOREIGN KEY (`merged_to_customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `fk_customer_created_store` FOREIGN KEY (`created_store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `customer_chk_1` CHECK ((`member_points` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,'演示顾客','guest@bsr.example','13800000000',NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'正常',NULL,'2026-11-10 18:35:56',NULL,NULL),(2,'胡曼轩','19313008856@163.com','19313008856',NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'正常',NULL,'2026-11-10 21:57:13',NULL,NULL);
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `customer_updated_timestamp` BEFORE UPDATE ON `customer` FOR EACH ROW BEGIN SET NEW.updated_at=CURRENT_TIMESTAMP; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `employee_no` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `home_store_id` int NOT NULL,
  `position` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hire_date` date NOT NULL,
  `rotation_note` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `base_salary` decimal(12,2) NOT NULL DEFAULT '0.00',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '在职',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  UNIQUE KEY `employee_no` (`employee_no`),
  KEY `home_store_id` (`home_store_id`),
  CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`home_store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `employee_chk_1` CHECK ((`role` in (_utf8mb4'前台员工',_utf8mb4'门店店长',_utf8mb4'总部管理员'))),
  CONSTRAINT `employee_chk_2` CHECK ((`base_salary` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,'EMP-ADMIN','总部管理员',NULL,NULL,NULL,'总部管理员',1,'总部运营','2026-11-10',NULL,0.00,'在职','2026-11-10 18:35:56',NULL),(2,'EMP-EAST-MGR','东店店长',NULL,NULL,NULL,'门店店长',1,'门店运营','2026-11-10',NULL,6000.00,'在职','2026-11-10 18:35:56',NULL),(3,'EMP-WEST-CLERK','西店前台',NULL,NULL,NULL,'前台员工',2,'租赁服务','2026-11-10',NULL,4000.00,'在职','2026-11-10 18:35:56',NULL);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `employee_updated_timestamp` BEFORE UPDATE ON `employee` FOR EACH ROW BEGIN SET NEW.updated_at=CURRENT_TIMESTAMP; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `equip_category`
--

DROP TABLE IF EXISTS `equip_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equip_category` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `need_skill_flag` tinyint NOT NULL DEFAULT '1',
  `is_unique_item` tinyint NOT NULL DEFAULT '1',
  `safety_stock` int NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`),
  CONSTRAINT `equip_category_chk_1` CHECK ((`safety_stock` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equip_category`
--

LOCK TABLES `equip_category` WRITE;
/*!40000 ALTER TABLE `equip_category` DISABLE KEYS */;
INSERT INTO `equip_category` VALUES (1,'双板',1,1,3,'2026-11-10 18:35:56',NULL),(2,'雪靴',1,1,3,'2026-11-10 18:35:56',NULL),(3,'雪杖',1,0,3,'2026-11-10 18:35:56',NULL),(4,'单板',1,1,3,'2026-11-10 18:35:56',NULL),(5,'头盔',0,1,3,'2026-11-10 18:35:56',NULL),(6,'护目镜',0,1,3,'2026-11-10 18:35:56',NULL);
/*!40000 ALTER TABLE `equip_category` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `category_skill_update` BEFORE UPDATE ON `equip_category` FOR EACH ROW BEGIN
 IF NEW.need_skill_flag=0 AND EXISTS(SELECT 1 FROM equipment WHERE category_id=NEW.category_id AND skill_id IS NOT NULL) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing equipment has a skill level'; END IF;
 IF NEW.need_skill_flag=1 AND EXISTS(SELECT 1 FROM equipment WHERE category_id=NEW.category_id AND skill_id IS NULL) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing equipment has no skill level'; END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `equip_category_updated_timestamp` BEFORE UPDATE ON `equip_category` FOR EACH ROW BEGIN SET NEW.updated_at=CURRENT_TIMESTAMP; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `equipment`
--

DROP TABLE IF EXISTS `equipment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipment` (
  `equipment_id` int NOT NULL,
  `equipment_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` int NOT NULL,
  `skill_id` tinyint DEFAULT NULL,
  `purchase_date` date DEFAULT NULL,
  `purchase_cost` decimal(10,2) DEFAULT NULL,
  `retail_price` decimal(10,2) DEFAULT NULL,
  `daily_rate` decimal(10,2) NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '可租',
  `storage_location` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `store_id` int NOT NULL,
  `current_store_id` int NOT NULL,
  `purchase_line_id` int DEFAULT NULL,
  `in_transfer_id` int DEFAULT NULL,
  `lock_flag` tinyint NOT NULL DEFAULT '0',
  `lock_time` datetime DEFAULT NULL,
  `lock_contract_id` int DEFAULT NULL,
  `rent_count` int NOT NULL DEFAULT '0',
  `maint_count` int NOT NULL DEFAULT '0',
  `aging_alert` tinyint NOT NULL DEFAULT '0',
  `scrap_status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `scrap_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `scrap_residual_value` decimal(10,2) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  `lock_offer_id` int DEFAULT NULL,
  PRIMARY KEY (`equipment_id`),
  KEY `category_id` (`category_id`),
  KEY `skill_id` (`skill_id`),
  KEY `store_id` (`store_id`),
  KEY `purchase_line_id` (`purchase_line_id`),
  KEY `lock_contract_id` (`lock_contract_id`),
  KEY `fk_equipment_transfer` (`in_transfer_id`),
  KEY `ix_equipment_current` (`current_store_id`,`status`,`category_id`),
  KEY `fk_equipment_offer` (`lock_offer_id`),
  CONSTRAINT `equipment_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `equip_category` (`category_id`),
  CONSTRAINT `equipment_ibfk_2` FOREIGN KEY (`skill_id`) REFERENCES `skill_level` (`skill_id`),
  CONSTRAINT `equipment_ibfk_3` FOREIGN KEY (`store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `equipment_ibfk_4` FOREIGN KEY (`current_store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `equipment_ibfk_5` FOREIGN KEY (`purchase_line_id`) REFERENCES `purchase_line` (`line_id`),
  CONSTRAINT `equipment_ibfk_6` FOREIGN KEY (`lock_contract_id`) REFERENCES `contract` (`contract_id`),
  CONSTRAINT `fk_equipment_offer` FOREIGN KEY (`lock_offer_id`) REFERENCES `rental_offer` (`offer_id`),
  CONSTRAINT `fk_equipment_transfer` FOREIGN KEY (`in_transfer_id`) REFERENCES `transfer` (`transfer_id`),
  CONSTRAINT `equipment_chk_1` CHECK ((`daily_rate` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipment`
--

LOCK TABLES `equipment` WRITE;
/*!40000 ALTER TABLE `equipment` DISABLE KEYS */;
INSERT INTO `equipment` VALUES (10101,'双板 · 1',NULL,1,1,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 1号架',1,1,1,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56','2026-11-11 15:54:31',NULL),(10102,'双板 · 2',NULL,1,2,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 1号架',1,1,1,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10103,'双板 · 3',NULL,1,3,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 1号架',1,1,1,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10201,'雪靴 · 1',NULL,2,1,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 2号架',1,1,2,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10202,'雪靴 · 2',NULL,2,2,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 2号架',1,1,2,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10203,'雪靴 · 3',NULL,2,3,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 2号架',1,1,2,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10301,'雪杖 · 1',NULL,3,1,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 3号架',1,1,3,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10302,'雪杖 · 2',NULL,3,2,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 3号架',1,1,3,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10303,'雪杖 · 3',NULL,3,3,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 3号架',1,1,3,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10401,'单板 · 1',NULL,4,1,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 4号架',1,1,4,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10402,'单板 · 2',NULL,4,2,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 4号架',1,1,4,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10403,'单板 · 3',NULL,4,3,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 4号架',1,1,4,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10501,'头盔 · 1',NULL,5,NULL,'2026-11-10',1000.00,1500.00,30.00,'可租','A区 / 5号架',1,1,5,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10502,'头盔 · 2',NULL,5,NULL,'2026-11-10',1000.00,1500.00,30.00,'可租','A区 / 5号架',1,1,5,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10503,'头盔 · 3',NULL,5,NULL,'2026-11-10',1000.00,1500.00,30.00,'可租','A区 / 5号架',1,1,5,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10601,'护目镜 · 1',NULL,6,NULL,'2026-11-10',1000.00,1500.00,30.00,'可租','A区 / 6号架',1,1,6,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10602,'护目镜 · 2',NULL,6,NULL,'2026-11-10',1000.00,1500.00,30.00,'可租','A区 / 6号架',1,1,6,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(10603,'护目镜 · 3',NULL,6,NULL,'2026-11-10',1000.00,1500.00,30.00,'可租','A区 / 6号架',1,1,6,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20101,'双板 · 1',NULL,1,1,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 1号架',2,2,7,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20102,'双板 · 2',NULL,1,2,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 1号架',2,2,7,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56','2026-11-11 13:05:17',NULL),(20103,'双板 · 3',NULL,1,3,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 1号架',2,2,7,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20201,'雪靴 · 1',NULL,2,1,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 2号架',2,2,8,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20202,'雪靴 · 2',NULL,2,2,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 2号架',2,2,8,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20203,'雪靴 · 3',NULL,2,3,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 2号架',2,2,8,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20301,'雪杖 · 1',NULL,3,1,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 3号架',2,2,9,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20302,'雪杖 · 2',NULL,3,2,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 3号架',2,2,9,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20303,'雪杖 · 3',NULL,3,3,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 3号架',2,2,9,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20401,'单板 · 1',NULL,4,1,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 4号架',2,2,10,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20402,'单板 · 2',NULL,4,2,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 4号架',2,2,10,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20403,'单板 · 3',NULL,4,3,'2026-11-10',1000.00,1500.00,80.00,'可租','A区 / 4号架',2,2,10,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20501,'头盔 · 1',NULL,5,NULL,'2026-11-10',1000.00,1500.00,30.00,'可租','A区 / 5号架',2,2,11,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20502,'头盔 · 2',NULL,5,NULL,'2026-11-10',1000.00,1500.00,30.00,'可租','A区 / 5号架',2,2,11,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20503,'头盔 · 3',NULL,5,NULL,'2026-11-10',1000.00,1500.00,30.00,'可租','A区 / 5号架',2,2,11,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20601,'护目镜 · 1',NULL,6,NULL,'2026-11-10',1000.00,1500.00,30.00,'可租','A区 / 6号架',2,2,12,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20602,'护目镜 · 2',NULL,6,NULL,'2026-11-10',1000.00,1500.00,30.00,'可租','A区 / 6号架',2,2,12,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL),(20603,'护目镜 · 3',NULL,6,NULL,'2026-11-10',1000.00,1500.00,30.00,'可租','A区 / 6号架',2,2,12,NULL,0,NULL,NULL,0,0,0,NULL,NULL,NULL,'2026-11-10 18:35:56',NULL,NULL);
/*!40000 ALTER TABLE `equipment` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `equipment_skill_insert` BEFORE INSERT ON `equipment` FOR EACH ROW BEGIN
 DECLARE needs_skill INT;
 SELECT need_skill_flag INTO needs_skill FROM equip_category WHERE category_id=NEW.category_id;
 IF needs_skill=0 AND NEW.skill_id IS NOT NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Accessory equipment cannot have a skill level'; END IF;
 IF needs_skill=1 AND NEW.skill_id IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='This equipment requires a skill level'; END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `equipment_skill_update` BEFORE UPDATE ON `equipment` FOR EACH ROW BEGIN
 DECLARE needs_skill INT;
 SELECT need_skill_flag INTO needs_skill FROM equip_category WHERE category_id=NEW.category_id;
 IF needs_skill=0 AND NEW.skill_id IS NOT NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Accessory equipment cannot have a skill level'; END IF;
 IF needs_skill=1 AND NEW.skill_id IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='This equipment requires a skill level'; END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `equipment_updated_timestamp` BEFORE UPDATE ON `equipment` FOR EACH ROW BEGIN SET NEW.updated_at=CURRENT_TIMESTAMP; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `flyway_schema_history`
--

DROP TABLE IF EXISTS `flyway_schema_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flyway_schema_history` (
  `installed_rank` int NOT NULL,
  `version` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `script` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `checksum` int DEFAULT NULL,
  `installed_by` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `installed_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `execution_time` int NOT NULL,
  `success` tinyint(1) NOT NULL,
  PRIMARY KEY (`installed_rank`),
  KEY `flyway_schema_history_s_idx` (`success`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flyway_schema_history`
--

LOCK TABLES `flyway_schema_history` WRITE;
/*!40000 ALTER TABLE `flyway_schema_history` DISABLE KEYS */;
INSERT INTO `flyway_schema_history` VALUES (1,'1','schema','SQL','V1__schema.sql',1074496909,'bsr_migrate','2026-11-10 15:41:40',1549,1),(2,'2','integrity triggers','SQL','V2__integrity_triggers.sql',-996004189,'bsr_migrate','2026-11-10 15:41:40',57,1),(3,'3','timestamps','SQL','V3__timestamps.sql',1160220227,'bsr_migrate','2026-11-10 15:41:40',44,1),(4,'4','booking period','SQL','V4__booking_period.sql',1323337122,'bsr_migrate','2026-11-10 16:29:43',128,1),(5,'5','signing workflow','SQL','V5__signing_workflow.sql',-1374797678,'bsr_migrate','2026-11-10 16:29:43',383,1),(6,'6','booking applications','SQL','V6__booking_applications.sql',2084075757,'bsr_migrate','2026-11-10 16:29:43',51,1),(7,'7','stocktake snapshot','SQL','V7__stocktake_snapshot.sql',-2070750199,'bsr_migrate','2026-11-10 16:29:43',63,1);
/*!40000 ALTER TABLE `flyway_schema_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maint_material`
--

DROP TABLE IF EXISTS `maint_material`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maint_material` (
  `material_id` int NOT NULL AUTO_INCREMENT,
  `mo_id` int NOT NULL,
  `material_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `unit_cost` decimal(10,2) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `replace_time` datetime DEFAULT NULL,
  `active_flag` tinyint NOT NULL DEFAULT '1',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`material_id`),
  KEY `mo_id` (`mo_id`),
  CONSTRAINT `maint_material_ibfk_1` FOREIGN KEY (`mo_id`) REFERENCES `maint_order` (`mo_id`),
  CONSTRAINT `maint_material_chk_1` CHECK (((`quantity` > 0) and (`unit_cost` >= 0) and (`amount` >= 0)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maint_material`
--

LOCK TABLES `maint_material` WRITE;
/*!40000 ALTER TABLE `maint_material` DISABLE KEYS */;
/*!40000 ALTER TABLE `maint_material` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maint_order`
--

DROP TABLE IF EXISTS `maint_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maint_order` (
  `mo_id` int NOT NULL AUTO_INCREMENT,
  `mo_no` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `equipment_id` int NOT NULL,
  `store_id` int NOT NULL,
  `apply_date` date NOT NULL,
  `fault_desc` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '待分配',
  `contractor_id` int DEFAULT NULL,
  `prev_contractor_id` int DEFAULT NULL,
  `reassign_time` datetime DEFAULT NULL,
  `repair_date` date DEFAULT NULL,
  `repair_minutes` int DEFAULT NULL,
  `hourly_rate` decimal(10,2) DEFAULT NULL,
  `repair_fee` decimal(12,2) DEFAULT NULL,
  `accept_score` tinyint DEFAULT NULL,
  `accept_employee_id` int DEFAULT NULL,
  `accept_time` datetime DEFAULT NULL,
  `is_rework` tinyint NOT NULL DEFAULT '0',
  `create_employee_id` int NOT NULL,
  `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `active_equipment_id` int GENERATED ALWAYS AS ((case when ((`accept_time` is null) and (`status` <> _utf8mb4'无法修复')) then `equipment_id` else NULL end)) STORED,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`mo_id`),
  UNIQUE KEY `mo_no` (`mo_no`),
  UNIQUE KEY `active_equipment_id` (`active_equipment_id`),
  KEY `equipment_id` (`equipment_id`),
  KEY `store_id` (`store_id`),
  KEY `contractor_id` (`contractor_id`),
  KEY `accept_employee_id` (`accept_employee_id`),
  KEY `create_employee_id` (`create_employee_id`),
  CONSTRAINT `maint_order_ibfk_1` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`),
  CONSTRAINT `maint_order_ibfk_2` FOREIGN KEY (`store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `maint_order_ibfk_3` FOREIGN KEY (`contractor_id`) REFERENCES `contractor` (`contractor_id`),
  CONSTRAINT `maint_order_ibfk_4` FOREIGN KEY (`accept_employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `maint_order_ibfk_5` FOREIGN KEY (`create_employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `maint_order_chk_1` CHECK (((`repair_minutes` is null) or ((`repair_minutes` >= 0) and ((`repair_minutes` % 15) = 0)))),
  CONSTRAINT `maint_order_chk_2` CHECK (((`accept_score` is null) or (`accept_score` between 1 and 5)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maint_order`
--

LOCK TABLES `maint_order` WRITE;
/*!40000 ALTER TABLE `maint_order` DISABLE KEYS */;
/*!40000 ALTER TABLE `maint_order` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `maint_order_updated_timestamp` BEFORE UPDATE ON `maint_order` FOR EACH ROW BEGIN SET NEW.updated_at=CURRENT_TIMESTAMP; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` bigint NOT NULL AUTO_INCREMENT,
  `payment_no` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contract_id` int DEFAULT NULL,
  `source_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_id` int NOT NULL,
  `flow_direction` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biz_category` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `count_in_revenue` tinyint NOT NULL,
  `pay_channel` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `receipt_ref` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pay_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '已支付',
  `occurred_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `settle_period` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `settle_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '未结算',
  `store_id` int NOT NULL,
  `employee_id` int NOT NULL,
  `reversal_of` bigint DEFAULT NULL,
  `refund_of` bigint DEFAULT NULL,
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `payment_no` (`payment_no`),
  UNIQUE KEY `receipt_ref` (`receipt_ref`),
  KEY `contract_id` (`contract_id`),
  KEY `employee_id` (`employee_id`),
  KEY `reversal_of` (`reversal_of`),
  KEY `refund_of` (`refund_of`),
  KEY `ix_payment_period` (`store_id`,`occurred_at`,`settle_status`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`contract_id`) REFERENCES `contract` (`contract_id`),
  CONSTRAINT `payment_ibfk_2` FOREIGN KEY (`store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `payment_ibfk_3` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `payment_ibfk_4` FOREIGN KEY (`reversal_of`) REFERENCES `payment` (`payment_id`),
  CONSTRAINT `payment_ibfk_5` FOREIGN KEY (`refund_of`) REFERENCES `payment` (`payment_id`),
  CONSTRAINT `payment_chk_1` CHECK ((`amount` > 0)),
  CONSTRAINT `payment_chk_2` CHECK ((`flow_direction` in (_utf8mb4'收入',_utf8mb4'支出'))),
  CONSTRAINT `payment_chk_3` CHECK (((`biz_category` not in (_utf8mb4'押金收',_utf8mb4'押金退')) or (`count_in_revenue` = 0)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `payment_no_overwrite` BEFORE UPDATE ON `payment` FOR EACH ROW BEGIN
 IF NOT(NEW.payment_id<=>OLD.payment_id) OR NOT(NEW.payment_no<=>OLD.payment_no) OR NOT(NEW.contract_id<=>OLD.contract_id)
 OR NOT(NEW.source_type<=>OLD.source_type) OR NOT(NEW.source_id<=>OLD.source_id) OR NOT(NEW.flow_direction<=>OLD.flow_direction)
 OR NOT(NEW.biz_category<=>OLD.biz_category) OR NOT(NEW.amount<=>OLD.amount) OR NOT(NEW.count_in_revenue<=>OLD.count_in_revenue)
 OR NOT(NEW.pay_channel<=>OLD.pay_channel) OR NOT(NEW.receipt_ref<=>OLD.receipt_ref) OR NOT(NEW.pay_status<=>OLD.pay_status)
 OR NOT(NEW.occurred_at<=>OLD.occurred_at) OR NOT(NEW.store_id<=>OLD.store_id) OR NOT(NEW.employee_id<=>OLD.employee_id)
 OR NOT(NEW.reversal_of<=>OLD.reversal_of) OR NOT(NEW.refund_of<=>OLD.refund_of) OR NOT(NEW.remark<=>OLD.remark)
 OR NOT(NEW.created_at<=>OLD.created_at) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Append a reversal instead of overwriting a ledger entry'; END IF;
 IF OLD.settle_status='已结算' AND (NOT(NEW.settle_status<=>OLD.settle_status) OR NOT(NEW.settle_period<=>OLD.settle_period)) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='A closed ledger period cannot be changed'; END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `payment_no_delete` BEFORE DELETE ON `payment` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Ledger entries cannot be deleted'; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `period_close`
--

DROP TABLE IF EXISTS `period_close`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `period_close` (
  `close_id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `period_key` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `closed_by` int NOT NULL,
  `snapshot` json NOT NULL,
  `closed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`close_id`),
  UNIQUE KEY `store_id` (`store_id`,`period_key`),
  KEY `closed_by` (`closed_by`),
  CONSTRAINT `period_close_ibfk_1` FOREIGN KEY (`store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `period_close_ibfk_2` FOREIGN KEY (`closed_by`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `period_close`
--

LOCK TABLES `period_close` WRITE;
/*!40000 ALTER TABLE `period_close` DISABLE KEYS */;
/*!40000 ALTER TABLE `period_close` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `close_no_update` BEFORE UPDATE ON `period_close` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Closed period snapshots are immutable'; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `close_no_delete` BEFORE DELETE ON `period_close` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Closed period snapshots cannot be deleted'; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `principal`
--

DROP TABLE IF EXISTS `principal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `principal` (
  `principal_id` int NOT NULL AUTO_INCREMENT,
  `login_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `employee_id` int DEFAULT NULL,
  `customer_id` int DEFAULT NULL,
  `contractor_id` int DEFAULT NULL,
  `enabled` tinyint NOT NULL DEFAULT '1',
  PRIMARY KEY (`principal_id`),
  UNIQUE KEY `login_name` (`login_name`),
  KEY `employee_id` (`employee_id`),
  KEY `customer_id` (`customer_id`),
  KEY `contractor_id` (`contractor_id`),
  CONSTRAINT `principal_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `principal_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `principal_ibfk_3` FOREIGN KEY (`contractor_id`) REFERENCES `contractor` (`contractor_id`),
  CONSTRAINT `principal_chk_1` CHECK (((((case when (`employee_id` is null) then 0 else 1 end) + (case when (`customer_id` is null) then 0 else 1 end)) + (case when (`contractor_id` is null) then 0 else 1 end)) = 1))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `principal`
--

LOCK TABLES `principal` WRITE;
/*!40000 ALTER TABLE `principal` DISABLE KEYS */;
INSERT INTO `principal` VALUES (1,'admin','$2a$12$FHxu2.QbjX.EAvI2qxHW7O3cDfacerkLFIjIaIxQSRqoIJSis8cpS',1,NULL,NULL,1),(2,'manager','$2a$12$FHxu2.QbjX.EAvI2qxHW7O3cDfacerkLFIjIaIxQSRqoIJSis8cpS',2,NULL,NULL,1),(3,'clerk','$2a$12$FHxu2.QbjX.EAvI2qxHW7O3cDfacerkLFIjIaIxQSRqoIJSis8cpS',3,NULL,NULL,1),(4,'guest@bsr.example','$2a$12$FHxu2.QbjX.EAvI2qxHW7O3cDfacerkLFIjIaIxQSRqoIJSis8cpS',NULL,1,NULL,1),(5,'repair','$2a$12$FHxu2.QbjX.EAvI2qxHW7O3cDfacerkLFIjIaIxQSRqoIJSis8cpS',NULL,NULL,1,1),(6,'19313008856@163.com','$2a$12$JTxDBzDabt9OvatAFOnxDOgmcm/Ou4YJYKtK6QrzDj.vJKYlZ4bb2',NULL,2,NULL,1);
/*!40000 ALTER TABLE `principal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_line`
--

DROP TABLE IF EXISTS `purchase_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_line` (
  `line_id` int NOT NULL AUTO_INCREMENT,
  `po_id` int NOT NULL,
  `category_id` int NOT NULL,
  `qty` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `accepted_qty` int NOT NULL DEFAULT '0',
  `rejected_qty` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`line_id`),
  KEY `po_id` (`po_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `purchase_line_ibfk_1` FOREIGN KEY (`po_id`) REFERENCES `purchase_order` (`po_id`),
  CONSTRAINT `purchase_line_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `equip_category` (`category_id`),
  CONSTRAINT `purchase_line_chk_1` CHECK (((`qty` > 0) and (`price` >= 0))),
  CONSTRAINT `purchase_line_chk_2` CHECK (((`accepted_qty` >= 0) and (`rejected_qty` >= 0) and ((`accepted_qty` + `rejected_qty`) <= `qty`)))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_line`
--

LOCK TABLES `purchase_line` WRITE;
/*!40000 ALTER TABLE `purchase_line` DISABLE KEYS */;
INSERT INTO `purchase_line` VALUES (1,1,1,3,1000.00,3,0),(2,1,2,3,1000.00,3,0),(3,1,3,3,1000.00,3,0),(4,1,4,3,1000.00,3,0),(5,1,5,3,1000.00,3,0),(6,1,6,3,1000.00,3,0),(7,2,1,3,1000.00,3,0),(8,2,2,3,1000.00,3,0),(9,2,3,3,1000.00,3,0),(10,2,4,3,1000.00,3,0),(11,2,5,3,1000.00,3,0),(12,2,6,3,1000.00,3,0);
/*!40000 ALTER TABLE `purchase_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_order`
--

DROP TABLE IF EXISTS `purchase_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_order` (
  `po_id` int NOT NULL AUTO_INCREMENT,
  `po_no` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier_id` int NOT NULL,
  `supplier_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier_contact` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supplier_phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supplier_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_date` date NOT NULL,
  `item_detail` json NOT NULL,
  `total_amount` decimal(12,2) NOT NULL,
  `accept_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '待到货',
  `accept_date` date DEFAULT NULL,
  `accept_employee_id` int DEFAULT NULL,
  `reject_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `store_id` int NOT NULL,
  `stock_in_date` date DEFAULT NULL,
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`po_id`),
  UNIQUE KEY `po_no` (`po_no`),
  KEY `supplier_id` (`supplier_id`),
  KEY `store_id` (`store_id`),
  KEY `accept_employee_id` (`accept_employee_id`),
  CONSTRAINT `purchase_order_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`supplier_id`),
  CONSTRAINT `purchase_order_ibfk_2` FOREIGN KEY (`store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `purchase_order_ibfk_3` FOREIGN KEY (`accept_employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `purchase_order_chk_1` CHECK ((`total_amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_order`
--

LOCK TABLES `purchase_order` WRITE;
/*!40000 ALTER TABLE `purchase_order` DISABLE KEYS */;
INSERT INTO `purchase_order` VALUES (1,'DEMO89CC5891588E47D99E27',1,'雪山装备供应商',NULL,NULL,NULL,'2026-11-10','[]',18000.00,'验收合格','2026-11-10',1,NULL,1,'2026-11-10','演示初始验收记录','2026-11-10 18:35:56',NULL),(2,'DEMOEE275A2E312D47B989B2',1,'雪山装备供应商',NULL,NULL,NULL,'2026-11-10','[]',18000.00,'验收合格','2026-11-10',1,NULL,2,'2026-11-10','演示初始验收记录','2026-11-10 18:35:56',NULL);
/*!40000 ALTER TABLE `purchase_order` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `purchase_order_updated_timestamp` BEFORE UPDATE ON `purchase_order` FOR EACH ROW BEGIN SET NEW.updated_at=CURRENT_TIMESTAMP; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `rental_offer`
--

DROP TABLE IF EXISTS `rental_offer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental_offer` (
  `offer_id` int NOT NULL AUTO_INCREMENT,
  `offer_no` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_id` int NOT NULL,
  `customer_id` int NOT NULL,
  `prepared_by` int NOT NULL,
  `booking_contract_id` int DEFAULT NULL,
  `contract_id` int DEFAULT NULL,
  `offer_body` json NOT NULL,
  `agreement` json NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '待签约',
  `prepared_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `expires_at` datetime NOT NULL,
  `signed_at` datetime DEFAULT NULL,
  `delivered_at` datetime DEFAULT NULL,
  `closed_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`offer_id`),
  UNIQUE KEY `offer_no` (`offer_no`),
  KEY `customer_id` (`customer_id`),
  KEY `prepared_by` (`prepared_by`),
  KEY `booking_contract_id` (`booking_contract_id`),
  KEY `contract_id` (`contract_id`),
  KEY `ix_offer_worklist` (`store_id`,`status`,`expires_at`),
  CONSTRAINT `rental_offer_ibfk_1` FOREIGN KEY (`store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `rental_offer_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `rental_offer_ibfk_3` FOREIGN KEY (`prepared_by`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `rental_offer_ibfk_4` FOREIGN KEY (`booking_contract_id`) REFERENCES `contract` (`contract_id`),
  CONSTRAINT `rental_offer_ibfk_5` FOREIGN KEY (`contract_id`) REFERENCES `contract` (`contract_id`),
  CONSTRAINT `rental_offer_chk_1` CHECK ((`status` in (_utf8mb4'待签约',_utf8mb4'已交付',_utf8mb4'已取消',_utf8mb4'已过期')))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_offer`
--

LOCK TABLES `rental_offer` WRITE;
/*!40000 ALTER TABLE `rental_offer` DISABLE KEYS */;
INSERT INTO `rental_offer` VALUES (1,'SIGNBD3A9B44FEA346CE96A3',1,1,1,3,NULL,'{\"risk_ack\": false, \"skill_id\": null, \"store_id\": 1, \"rent_days\": 1, \"customer_id\": 1, \"equipment_ids\": [10101], \"deposit_amount\": 0.0, \"booking_contract_id\": 3}','{\"items\": [{\"item_id\": 3, \"quantity\": 1, \"item_name\": \"双板 · 1\", \"created_at\": \"2026-11-11T00:34:58\", \"daily_rate\": 80.0, \"updated_at\": null, \"contract_id\": 3, \"item_status\": \"已锁定\", \"line_amount\": 80.0, \"return_time\": null, \"equipment_id\": 10101, \"rent_out_time\": null, \"overdue_amount\": 0.0, \"return_store_id\": null, \"return_employee_id\": null, \"active_equipment_id\": 10101}], \"store\": {\"phone\": null, \"status\": \"营业中\", \"address\": \"度假区东侧服务中心\", \"store_id\": 1, \"open_time\": \"08:00:00\", \"close_time\": \"22:00:00\", \"created_at\": \"2026-11-10T18:35:56\", \"store_name\": \"BSR 东店\", \"updated_at\": null, \"resort_area\": \"BSR 滑雪度假区\", \"is_main_store\": 1, \"peak_staff_base\": 15, \"offpeak_staff_base\": 2}, \"customer\": {\"name\": \"演示顾客\", \"email\": \"guest@bsr.example\", \"phone\": \"13800000000\", \"status\": \"正常\", \"address\": null, \"height_cm\": null, \"risk_flag\": 0, \"risk_note\": null, \"shoe_size\": null, \"weight_kg\": null, \"birth_year\": null, \"created_at\": \"2026-11-10T18:35:56\", \"updated_at\": null, \"customer_id\": 1, \"member_level\": null, \"member_points\": 0, \"created_store_id\": null, \"merged_to_customer_id\": null}, \"skill_id\": null, \"rent_days\": 1, \"contract_no\": \"BSR04DA2625010243DAAD7B\", \"total_amount\": 80.0, \"contract_type\": \"预约预租\", \"deposit_amount\": 0.0, \"planned_start_at\": \"2026-11-11T09:30:00\", \"planned_return_at\": \"2026-11-11T16:30:00\"}','已取消','2026-11-11 00:35:00','2026-11-11 01:05:00',NULL,NULL,'演示验收结束，未签署未收费'),(2,'SIGN4EC309FAF8774693A15C',1,1,1,4,NULL,'{\"risk_ack\": false, \"skill_id\": null, \"store_id\": 1, \"rent_days\": 1, \"customer_id\": 1, \"equipment_ids\": [10101], \"deposit_amount\": 0.0, \"booking_contract_id\": 4}','{\"items\": [{\"item_id\": 4, \"quantity\": 1, \"item_name\": \"双板 · 1\", \"created_at\": \"2026-11-11T15:54:29\", \"daily_rate\": 80.0, \"updated_at\": null, \"contract_id\": 4, \"item_status\": \"已锁定\", \"line_amount\": 80.0, \"return_time\": null, \"equipment_id\": 10101, \"rent_out_time\": null, \"overdue_amount\": 0.0, \"return_store_id\": null, \"return_employee_id\": null, \"active_equipment_id\": 10101}], \"store\": {\"phone\": null, \"status\": \"营业中\", \"address\": \"度假区东侧服务中心\", \"store_id\": 1, \"open_time\": \"08:00:00\", \"close_time\": \"22:00:00\", \"created_at\": \"2026-11-10T18:35:56\", \"store_name\": \"BSR 东店\", \"updated_at\": null, \"resort_area\": \"BSR 滑雪度假区\", \"is_main_store\": 1, \"peak_staff_base\": 15, \"offpeak_staff_base\": 2}, \"customer\": {\"name\": \"演示顾客\", \"email\": \"guest@bsr.example\", \"phone\": \"13800000000\", \"status\": \"正常\", \"address\": null, \"height_cm\": null, \"risk_flag\": 0, \"risk_note\": null, \"shoe_size\": null, \"weight_kg\": null, \"birth_year\": null, \"created_at\": \"2026-11-10T18:35:56\", \"updated_at\": null, \"customer_id\": 1, \"member_level\": null, \"member_points\": 0, \"created_store_id\": null, \"merged_to_customer_id\": null}, \"skill_id\": null, \"rent_days\": 1, \"contract_no\": \"BSR8B30F3DD2F0F4F1D9A8A\", \"total_amount\": 80.0, \"contract_type\": \"预约预租\", \"deposit_amount\": 0.0, \"planned_start_at\": \"2026-11-12T09:30:00\", \"planned_return_at\": \"2026-11-12T16:30:00\"}','已取消','2026-11-11 15:54:30','2026-11-11 16:24:31',NULL,NULL,'演示验收结束，未签署未收费');
/*!40000 ALTER TABLE `rental_offer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `request_log`
--

DROP TABLE IF EXISTS `request_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `request_log` (
  `request_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `digest` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `result_ref` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `principal_id` int NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`request_id`),
  KEY `principal_id` (`principal_id`),
  CONSTRAINT `request_log_ibfk_1` FOREIGN KEY (`principal_id`) REFERENCES `principal` (`principal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `request_log`
--

LOCK TABLES `request_log` WRITE;
/*!40000 ALTER TABLE `request_log` DISABLE KEYS */;
INSERT INTO `request_log` VALUES ('00046600-1fab-4405-a54e-46503876bc31','5e37db20023a5a12dbbeaaec746edcd3a46950b959b1010c7258f59e37703490','{\"request_id\":\"00046600-1fab-4405-a54e-46503876bc31\",\"result\":94,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('0048d65e-4e7c-4088-b50d-ea734bf4b7b8','a0de0ea35275596461c5a15c15e1416fa457f3d52fdd313fe837bc2ccc66bc55','{\"request_id\":\"0048d65e-4e7c-4088-b50d-ea734bf4b7b8\",\"result\":120,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('012798c0-20c0-4abc-a301-df1095f2bc7e','279118e85115c82ae9f18881c1130fb472a497aea888370368d21c25b8a46fb5','{\"message\":\"操作成功\",\"result\":1,\"request_id\":\"012798c0-20c0-4abc-a301-df1095f2bc7e\"}',4,'2026-11-10 23:49:01'),('015a47fd-f90f-44e2-a701-6b56831fb165','cbd56d0cc3d4c03c23368b0f4df036cbce34e01b6350912fb191b6f4f955ae09','{\"request_id\":\"015a47fd-f90f-44e2-a701-6b56831fb165\",\"result\":6,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('01ba5eba-dd8c-4681-a6b9-1319653e0df4','eb5e1184c2e9637912fcee0daff959bdae7c12def68da0dfe2a1063c45d1aeda','{\"request_id\":\"01ba5eba-dd8c-4681-a6b9-1319653e0df4\",\"result\":20,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('02755ab0-6cd4-48cb-acdb-b98d73be6789','43fd22cc326de8963b789b33f4735ac1e7bdcfca2a02b9a1f19798ac19d427a7','{\"request_id\":\"02755ab0-6cd4-48cb-acdb-b98d73be6789\",\"result\":184,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('038732e8-9d98-4731-91bc-831d12e51fc7','df3d642d53368fd64fb03f0428ca820514a3be3775d4586d07ae665b75017d83','{\"request_id\":\"038732e8-9d98-4731-91bc-831d12e51fc7\",\"result\":286,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('05b5e09a-179e-44d6-be15-462d02902744','7653e34838c3d5e784cdeacd2b0884e5d67ddce2ae7bbd2ce09f031e87b6c1fa','{\"request_id\":\"05b5e09a-179e-44d6-be15-462d02902744\",\"result\":91,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('07e2e9bf-0900-45fb-a7da-ba4e5755800e','56c1f08b70203532a63c6aa348d53c16595b437362e12b874aefabbad4287ddc','{\"request_id\":\"07e2e9bf-0900-45fb-a7da-ba4e5755800e\",\"result\":48,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('07f3ee43-b1f4-466b-bfdf-7f76aef2b0bd','558793f50430e52fb8d4670f83f0a80f154a3b3fe9a52484b3897bd19d7303e7','{\"request_id\":\"07f3ee43-b1f4-466b-bfdf-7f76aef2b0bd\",\"result\":249,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('081fc7ad-d536-4676-9357-e8e2dc56ea5c','65b48ef8698515cdeddcd6ec4c42d1bd86ff25e8f8f9319d5c311b928d893491','{\"request_id\":\"081fc7ad-d536-4676-9357-e8e2dc56ea5c\",\"result\":114,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('0883f5bc-9f48-4c31-90e3-2abc7afa44a3','1d04177d2403b7392b6e7ede63da6659dca6a3ce32c20a4cf6627d613af3ce88','{\"request_id\":\"0883f5bc-9f48-4c31-90e3-2abc7afa44a3\",\"result\":264,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('08cb22c4-9e52-48c4-a906-e4acbec78f8e','bc60efab13f4b29eac7bd12bc14f369957714c7d7050e58308ef00348b82f9da','{\"request_id\":\"08cb22c4-9e52-48c4-a906-e4acbec78f8e\",\"result\":239,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('09134590-ea62-4068-807e-2e49c8b1417e','fa5e670910310a67ed83ab2d60f8ab0472bbc8a514326c22793540bc096f3759','{\"request_id\":\"09134590-ea62-4068-807e-2e49c8b1417e\",\"result\":255,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('098f43f2-8a7c-4f32-914a-30eb71e9f9d5','d2be754755860abb24af60e5823acc8652413473829b191223defc367a34508a','{\"request_id\":\"098f43f2-8a7c-4f32-914a-30eb71e9f9d5\",\"result\":39,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('0a0e7b73-e77b-4be7-aad1-42476d5d552c','2fa7e3a229f8eb0c1deff4f6c94618fe415c9671bfaad554dd360b5710400ba6','{\"request_id\":\"0a0e7b73-e77b-4be7-aad1-42476d5d552c\",\"result\":122,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('0afe8952-ba4b-426e-b13d-9a21ca9a1bd5','9ce08b12801d760f0cf6b4327bea4eced84a2a1d1fa13cebb19814fcbe9a7422','{\"request_id\":\"0afe8952-ba4b-426e-b13d-9a21ca9a1bd5\",\"result\":142,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('0b152f7c-c1f5-41e7-a0c8-e6f72c684ca0','f85fc05f80ba0ba4ffd742ca895b113633bd82394cd2be20d66c1ca1d53fa6fe','{\"request_id\":\"0b152f7c-c1f5-41e7-a0c8-e6f72c684ca0\",\"result\":156,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('0b3d9ccd-c79f-4b63-bf3f-9aeda8bb505f','5b07b915d1eec1d750eb1df2ff00c5a6a0fb0205d48b7b97765c8491df9c24e7','{\"request_id\":\"0b3d9ccd-c79f-4b63-bf3f-9aeda8bb505f\",\"result\":378,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('0b3db46f-56ab-4152-97e5-b5979247f341','d0b6d1cd16a99b711df69257d65ea3c85dc53fd77b03c0596563c3917c299ce5','{\"request_id\":\"0b3db46f-56ab-4152-97e5-b5979247f341\",\"result\":165,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('0b8b5957-3ed1-4fd7-98bf-84f7a46ff2be','5020f3417a862492514f323d7b43ffda80149853dd2fc5dbfa42f2d3188bf477','{\"request_id\":\"0b8b5957-3ed1-4fd7-98bf-84f7a46ff2be\",\"result\":113,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('0bdb9906-738f-4e77-9634-355e870e0ff2','e7688d1918f2a85403f34ecd54fd4140a4c1c23b8cfff4f9f63323a6fd9683d6','{\"request_id\":\"0bdb9906-738f-4e77-9634-355e870e0ff2\",\"result\":215,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('0cac6b3a-d4a2-4e16-82cb-03889e1c14ed','35984ba52da111d7a11aa904ad720bdd6a60e7328e7d8d08b571c089d4fd2097','{\"request_id\":\"0cac6b3a-d4a2-4e16-82cb-03889e1c14ed\",\"result\":77,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('0e59d543-e3f2-4524-8e0c-a2485d3895a0','e4eb092be489e789ed086b3ac6473f86bbcdf99a890217008510855c4ba284c8','{\"request_id\":\"0e59d543-e3f2-4524-8e0c-a2485d3895a0\",\"result\":97,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('0ef71845-57a8-4f3a-a2a8-290c77db656d','952cbb8351f05e974c5c905113e22acc5d4125be842d5d50fd54cb9c788cd001','{\"request_id\":\"0ef71845-57a8-4f3a-a2a8-290c77db656d\",\"result\":139,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('0f83f109-e271-4c03-98c0-0227c10e4a85','11cb9de3b321f074e48d98f6f032d1f920fa83a7f42fbc716278c115ee830f77','{\"request_id\":\"0f83f109-e271-4c03-98c0-0227c10e4a85\",\"result\":149,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('100d33be-0e73-4606-8daf-661a6ea24425','4277101b345dd48465a4a4ec78cdfae400b3e8cb9c364f415c1c93eb4f3c836d','{\"request_id\":\"100d33be-0e73-4606-8daf-661a6ea24425\",\"result\":376,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('10c5feb3-641c-464a-b6aa-ca244b27081a','cbe9ed298c9d66ac1d9e474b7fb2387a495e3a19da007526a6adf476bef9d99e','{\"message\":\"操作成功\",\"result\":2,\"request_id\":\"10c5feb3-641c-464a-b6aa-ca244b27081a\"}',1,'2026-11-11 15:54:30'),('1177eb03-9115-4a8c-b517-4b431b7e6cf8','6ba273abaffbdd5971262954c6c65bda79c0fc0da4cbdd79d194ce723a9d7534','{\"request_id\":\"1177eb03-9115-4a8c-b517-4b431b7e6cf8\",\"result\":323,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('11f1d235-d527-4ace-a749-320111b5070d','66e633e1e38f91e76b1782c554a73a68c5305a684f67318d5456bd8ea66b5121','{\"request_id\":\"11f1d235-d527-4ace-a749-320111b5070d\",\"result\":381,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('1309a075-0e18-493a-aa36-817c4ed4e972','2f9230c7c4c85363f878657f3336405ff67e2c901df03485302c566389d978e6','{\"request_id\":\"1309a075-0e18-493a-aa36-817c4ed4e972\",\"result\":159,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('134fbf85-e3e6-4b87-8bff-ca1acb405cb3','6bf9d1e727a0ba84c1be6b87532676606a6c51a708df6f463c9888a98869bed8','{\"request_id\":\"134fbf85-e3e6-4b87-8bff-ca1acb405cb3\",\"result\":345,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('1353190c-be24-4b98-914c-5774d82503f7','3ef2180b249d5a9d06257283fed44399ddc14d92c298c4e830d7b8db416d3d35','{\"request_id\":\"1353190c-be24-4b98-914c-5774d82503f7\",\"result\":354,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('15db916d-4365-4c98-afa5-97cfc690bcbc','ee327883876314182355c8376e5f77efc3090c28bcce4389c7792bfbf023b081','{\"request_id\":\"15db916d-4365-4c98-afa5-97cfc690bcbc\",\"result\":270,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('1611d45d-4ece-4f69-86f2-cdc8979e6f90','77c843c605b6b7f1cbdbcc59587446287db9d2394a14c71a8dd9d36b5318e95a','{\"request_id\":\"1611d45d-4ece-4f69-86f2-cdc8979e6f90\",\"result\":377,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('18b46b42-774d-4489-b843-9246294579a2','fb2b305891a1983715599d4dc961a74e7d5989e30c280da3cb4c9d64fbbf2ea8','{\"request_id\":\"18b46b42-774d-4489-b843-9246294579a2\",\"result\":369,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('1963af8c-adfe-4bf3-9719-82f306ff97d7','ee957e7007b349c96329c6592b417b1683fb4afa0e69b7e8458bf4b68fb1f8db','{\"request_id\":\"1963af8c-adfe-4bf3-9719-82f306ff97d7\",\"result\":238,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('1966761a-5c6f-48b6-9f69-6623a27ca7b4','f4d042974198dafbbfd4011bf316263df5d648d8c4a313b5ed81f308346b9220','{\"request_id\":\"1966761a-5c6f-48b6-9f69-6623a27ca7b4\",\"result\":195,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('197461ab-ea94-4b76-af6d-6c2b6edade08','14c792d8542f6eb392d38fc8d882926c41657f8422fdf8b10cd14e2be9bb4ccb','{\"request_id\":\"197461ab-ea94-4b76-af6d-6c2b6edade08\",\"result\":79,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('19e5769f-3af5-4c4d-93b2-8687f98ab101','85f946685852e3e8d972d53dce1daf05414746510bce415e7a199058fab65502','{\"request_id\":\"19e5769f-3af5-4c4d-93b2-8687f98ab101\",\"result\":102,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('1b33a64c-145b-4199-98a4-98c7d9049012','2c2b248ad9e124773674ce2e94852fab5da0e03dec06ff13020adece5c45b43e','{\"request_id\":\"1b33a64c-145b-4199-98a4-98c7d9049012\",\"result\":335,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('1d7429ef-d025-42ec-a2a5-76ce7142b18a','43fb8d8ea7ef760e2bd23d40f74980640b38386ae56f5dfd721be7d57582c685','{\"request_id\":\"1d7429ef-d025-42ec-a2a5-76ce7142b18a\",\"result\":53,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('1e7a67b4-97f9-460e-aaf9-cb0af3bee811','8278479367b6517f66276720f5166bc3a7e560485c2b12f3d97c6a9d12683496','{\"request_id\":\"1e7a67b4-97f9-460e-aaf9-cb0af3bee811\",\"result\":326,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('1ef07a65-ea2e-4e41-803a-830edbf86b43','08bcab4545763eb060b105b666bda2aa27df374238efa506e9c99356955123a7','{\"request_id\":\"1ef07a65-ea2e-4e41-803a-830edbf86b43\",\"result\":368,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('1fa0abf0-d7c5-41b1-9ffe-ff854428f411','a4428b74e7d31ddf87afbb6c7b4eedb7b7abec55b96e1ceb45f028d74f5a222f','{\"request_id\":\"1fa0abf0-d7c5-41b1-9ffe-ff854428f411\",\"result\":150,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('1fc428bd-ab07-4ea5-bcba-38f4e5d6c18c','f11bfc19d53e348a089bbe5021ca1d21eb6cdf4c2038bceb4a73b99b2ced2c4b','{\"request_id\":\"1fc428bd-ab07-4ea5-bcba-38f4e5d6c18c\",\"result\":70,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('203f7c41-bc57-4dac-b108-b323bf9f2196','9ae41654e166b430916122421a20e7c5dcdd26d1d8e711d9a9419ee825830c66','{\"request_id\":\"203f7c41-bc57-4dac-b108-b323bf9f2196\",\"result\":3,\"message\":\"操作成功\"}',1,'2026-11-11 00:34:58'),('20d60e7f-c07f-4a53-809c-e1132485e3db','8a08e863b5d269f5b1d90028cd7f3caf114b66fd9097116fc1488f031f44972d','{\"request_id\":\"20d60e7f-c07f-4a53-809c-e1132485e3db\",\"result\":1,\"message\":\"操作成功\"}',1,'2026-11-11 00:35:00'),('20fb6136-a16b-49c9-9760-8164a988a78a','6daca2a2df46bb5e59eada786a8c3438515a57da896f1d45729d0d24c32a5828','{\"request_id\":\"20fb6136-a16b-49c9-9760-8164a988a78a\",\"result\":387,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('2146567e-9771-40c0-b537-51c48e6c2d0e','2c680ceb9e6527a4dd16b2ad7c878dee9eb9b4586d80cc5a6729997444e8f8bb','{\"request_id\":\"2146567e-9771-40c0-b537-51c48e6c2d0e\",\"result\":37,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('22098690-1e85-4b5a-9fda-e439704863f3','c6f6d0685d23a12292081a57444902f4a0eb12728fcc967c11c3b9332e96358f','{\"request_id\":\"22098690-1e85-4b5a-9fda-e439704863f3\",\"result\":143,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('24d821ba-d5cc-44f1-8300-0081baeee44f','7d9728420c9ca710c68591b9aac1cfba12a3edb4f30904d5a677615f06088599','{\"request_id\":\"24d821ba-d5cc-44f1-8300-0081baeee44f\",\"result\":278,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('2720c875-e4d9-43e2-8b51-81e3de08036d','9fedc22dba199f46e1eccdff422a9dbe727e09fc368b1a713dba1b07f109fc19','{\"result\":2,\"request_id\":\"2720c875-e4d9-43e2-8b51-81e3de08036d\",\"message\":\"操作成功\"}',6,'2026-11-10 23:57:39'),('28bd1c7f-c48b-4d27-8b61-da328f889c58','44dad312deac45252cb4c9b9495e8f30f4867232ca851435a5410816f678568e','{\"request_id\":\"28bd1c7f-c48b-4d27-8b61-da328f889c58\",\"result\":314,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('2a4b83eb-397c-4662-92b9-1f5ad7a8df06','2ac9a0eb01aeff3acaf6c6cb51a2d19e91a48830c85611a1145c83172b4fac5e','{\"request_id\":\"2a4b83eb-397c-4662-92b9-1f5ad7a8df06\",\"result\":84,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('2aa8dd33-b644-41a1-a2ea-e30fe628a3f4','349768df9e680bd95f149f9333628db3081da598774dea0ffa3ab36e3354ecad','{\"request_id\":\"2aa8dd33-b644-41a1-a2ea-e30fe628a3f4\",\"result\":54,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('2b3041ac-9db5-4c13-952c-a0b3f4504e0f','3bb457780eb75817bba3dfd973ba9de2a755ff57ed934ad8b4454c0331fb575b','{\"request_id\":\"2b3041ac-9db5-4c13-952c-a0b3f4504e0f\",\"result\":34,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('2bb85757-c99f-473e-ad9d-0aa8f35f1be4','6cb5a0963c5da8ee3515036d4a9fbc5d74ff541b5615c6b477347baa88f1847d','{\"request_id\":\"2bb85757-c99f-473e-ad9d-0aa8f35f1be4\",\"result\":282,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('2bf25821-4934-4273-b129-0ec4bc8198f6','3e349681621fa47991c1fabf741564d361a6066657dd72dc4f5a59901dde0722','{\"request_id\":\"2bf25821-4934-4273-b129-0ec4bc8198f6\",\"result\":22,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('2c5c2fc8-4ed9-4027-8f6d-32e781226fb0','2c2db9e8ef4c97406fe5ee020a174779512695e441c886f196402da6fd7f5eba','{\"request_id\":\"2c5c2fc8-4ed9-4027-8f6d-32e781226fb0\",\"result\":391,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('2d995f80-5470-4f42-994e-7a5fbfa0dff5','12afaf98821a4ca4ff981a3e8a53a826cf9a85c5cc58f0da756dba91eb3dc22f','{\"request_id\":\"2d995f80-5470-4f42-994e-7a5fbfa0dff5\",\"result\":57,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('2e1f41b0-755f-4f71-865b-170b035a4554','8b95e4e4b6055670e07fd8f80ae29cc0d511b2bf05a9f2692b9d587ad9ae96fb','{\"request_id\":\"2e1f41b0-755f-4f71-865b-170b035a4554\",\"result\":59,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('2e2f02ca-d4bb-448b-afec-6328e65daf1f','50fc3bfc1676d9f96212bf0e6b2ba12212796852e5bd9151685b573cdac06fdc','{\"request_id\":\"2e2f02ca-d4bb-448b-afec-6328e65daf1f\",\"result\":173,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('2f0c602b-6bc3-4ad1-8b41-3af24aa35707','d32d6b5219161e67e3cbfa2d13d6ca9d47b1a1862bddd019475e8997ea26d85f','{\"request_id\":\"2f0c602b-6bc3-4ad1-8b41-3af24aa35707\",\"result\":296,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('3141b055-c1e8-4ce2-b079-94bdd6d1c552','7eae7d5f79e0066b66bd0238178fb7ed0eaada1d22ef8e7c7ffe584821127bce','{\"request_id\":\"3141b055-c1e8-4ce2-b079-94bdd6d1c552\",\"result\":240,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('3275411b-b722-40b5-9224-1d6479926e85','25b0c24f3bba25834e2d943fc407a035cc01a4f0440023ac2249948261205b72','{\"request_id\":\"3275411b-b722-40b5-9224-1d6479926e85\",\"result\":38,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('333614d9-35f1-44b5-81c9-0d8802ca8c9f','7b2eaefffc927af554ab4bcbfa6b2d5392ceb8aa4856c718e49840fb9ab73099','{\"request_id\":\"333614d9-35f1-44b5-81c9-0d8802ca8c9f\",\"result\":359,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('34517a3c-1aeb-4d72-9f4f-bf2495b0cdb8','bd76ff687ab5354dcb1b405af486d5d0ea26a2ca66e72dde2572108b65abc034','{\"request_id\":\"34517a3c-1aeb-4d72-9f4f-bf2495b0cdb8\",\"result\":158,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('347c0908-4cac-4185-b3b5-adf47adfb6c5','e1cc6bf2ef15c15b515f11a122b1e4f057b29b8443e985a1b82888429672b571','{\"request_id\":\"347c0908-4cac-4185-b3b5-adf47adfb6c5\",\"result\":230,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('3570c393-c95c-4811-96b8-a9d64017f31a','18b81f03dc08706a0d54083cae8af490a29cc9873a7c8e2f876e4adf1e50c491','{\"request_id\":\"3570c393-c95c-4811-96b8-a9d64017f31a\",\"result\":35,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('36577db3-4944-4773-adc5-9113ab8648b8','3075ac65315874d560c6bbe12efbf8edb6fda484fe3551a733f0e6848b47f6b0','{\"request_id\":\"36577db3-4944-4773-adc5-9113ab8648b8\",\"result\":185,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('366fcebb-ec6d-4cea-9b1a-e53442465631','ea32531ff33e5da246a0313ce64dff74610ecb3068938f121568c3c8f2ccfc7c','{\"request_id\":\"366fcebb-ec6d-4cea-9b1a-e53442465631\",\"result\":372,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('38747547-b32e-4679-9cc5-08426c05c373','d8c1f46f54b0f8adf1f2b68862759e80f5a06b35c1a18b649445971d2463298b','{\"request_id\":\"38747547-b32e-4679-9cc5-08426c05c373\",\"result\":319,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('3893f033-0696-4206-b039-8e22339c460a','5553216be87a8d5bebe921f85a3494584e90dd15330ffe78fd1d03fc19c545b8','{\"request_id\":\"3893f033-0696-4206-b039-8e22339c460a\",\"result\":183,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('3957575e-5587-41bc-a75b-da1b8d2dd9b2','5f96cbcb511773c1304fc19bb386e4a8018c34d8eefdec1794bd5cd082a59622','{\"request_id\":\"3957575e-5587-41bc-a75b-da1b8d2dd9b2\",\"result\":250,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('39793dd4-8b86-4105-8564-25710ce673fc','e8add99808bb2d9f98d0a993f64456260ea21a91c42b71d98d0de8da5f1adfcf','{\"request_id\":\"39793dd4-8b86-4105-8564-25710ce673fc\",\"result\":68,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('3b52dd0b-a1a1-4230-9291-347c6246a8fa','9e20e3ec2fbfb7439bd287a42b04e9dfa3d477c150a20b6dd33984aaa8cfee5b','{\"request_id\":\"3b52dd0b-a1a1-4230-9291-347c6246a8fa\",\"result\":263,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('3b8a83eb-bc6f-463f-b0f9-3836f2b31aaa','c23430f67a30aeafb68c5b5bc8f45614e490003de1595a60798aa030c5bc5599','{\"request_id\":\"3b8a83eb-bc6f-463f-b0f9-3836f2b31aaa\",\"result\":3,\"message\":\"操作成功\"}',4,'2026-11-11 00:34:56'),('3ba7799a-3fef-4c0b-8e68-861e8df1954f','c9b012cae4eee08f6596de27ea7a1ea30138663260955af557a9fe6676af5f2c','{\"request_id\":\"3ba7799a-3fef-4c0b-8e68-861e8df1954f\",\"result\":55,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('3c02b2e7-a2ce-4a5b-b1b7-ea7ba5aff307','37d8014c25344f264c951e7775872d7b9887ec54f65d0b818a975e591714d1b3','{\"request_id\":\"3c02b2e7-a2ce-4a5b-b1b7-ea7ba5aff307\",\"result\":279,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('3cb98fc1-7fcf-47e0-9cac-b3cb9bcaf18e','ede747d3bd3e0ae0beddbed350ada563a1e87ea5bf0346b9be899653c66ceeeb','{\"request_id\":\"3cb98fc1-7fcf-47e0-9cac-b3cb9bcaf18e\",\"result\":3,\"message\":\"操作成功\"}',1,'2026-11-11 00:35:00'),('3d8f6b41-8761-48ac-8e79-1c01c0134f92','0d66ab7c50cb0418d20a7cdb538c67e8459ee79ec0b451732c607863ad1c4e88','{\"request_id\":\"3d8f6b41-8761-48ac-8e79-1c01c0134f92\",\"result\":62,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('3de4eaf7-870e-41f4-89d0-27359b7b2958','f7ee9e469c1a89dbb16080d3dc5576300c474400370fdbf5319e56037e23a8ca','{\"request_id\":\"3de4eaf7-870e-41f4-89d0-27359b7b2958\",\"result\":200,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('3eb40e70-2eab-4990-a30c-bf5fd2ba11ae','9228394f0160db8bee8cf48dcff09f16aa65744868e56ec71cf32bdca97b2305','{\"request_id\":\"3eb40e70-2eab-4990-a30c-bf5fd2ba11ae\",\"result\":231,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('40009d7e-0706-420d-928e-49e690186d2c','3fff26220f0c87617d79a8bc69201d4be88449ab9adc47c65bdeeacdb1aa204b','{\"request_id\":\"40009d7e-0706-420d-928e-49e690186d2c\",\"result\":339,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('400ba520-0349-4f64-838a-3ead93096d56','0b86d6fea24bc38a92dc495c473b49d4e1f02711498ff86da70fd10eeb64bba4','{\"request_id\":\"400ba520-0349-4f64-838a-3ead93096d56\",\"result\":1,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('419d4299-a038-435a-b614-794de0d57903','a12670b78ffeead6379884f5cfe5ac8d71f51912220f4691c96036928ede2088','{\"request_id\":\"419d4299-a038-435a-b614-794de0d57903\",\"result\":380,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('42427e6f-50e2-4782-896b-824df0a9a647','a1b9a5f600f656c0bf32ebf23281223fe723a2fd5b066055a78d51cc80073aeb','{\"request_id\":\"42427e6f-50e2-4782-896b-824df0a9a647\",\"result\":226,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('426c9d7e-17a7-44e8-9e47-4e9cf90fb43c','c4a4c408469215ad22221c5c1d4c69e202b13244e0ed60632b3f43f88578e9c6','{\"request_id\":\"426c9d7e-17a7-44e8-9e47-4e9cf90fb43c\",\"result\":167,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('42ef2082-daa2-4f55-a87b-9f7e56f5ec73','09e434e6daf8bcb00f446e450a8c47c3a1d23e45bf6d0ddbf2c569f7181e8836','{\"request_id\":\"42ef2082-daa2-4f55-a87b-9f7e56f5ec73\",\"result\":144,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('430b42eb-ef84-4604-bf5e-7c7bde12207b','1b5195331c9477bca75051afae77baf9d34323d84e1b1c0d1357cd0ed719b56a','{\"request_id\":\"430b42eb-ef84-4604-bf5e-7c7bde12207b\",\"result\":340,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('432be595-5a9a-4b93-ab08-af254309da58','4c8f0793b272f2563287951bfc719b902f62e58b89e0243da1ed3087a04bf060','{\"request_id\":\"432be595-5a9a-4b93-ab08-af254309da58\",\"result\":353,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('4334210a-eecc-4b22-a436-615daede1203','67325f15b2321e16e0223aaf4fbffb041aac9f027e5994aced1b3898415b1aff','{\"request_id\":\"4334210a-eecc-4b22-a436-615daede1203\",\"result\":259,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('442b2601-6833-4e75-9ee7-746441489457','17b669e1cc93e8dbbfad8888b1b02c9ceb39fb21c32b5881418beb3b03b34103','{\"request_id\":\"442b2601-6833-4e75-9ee7-746441489457\",\"result\":80,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('44c7d62c-531f-4c2d-bac4-b68e92021902','8e7562e229024a5d275b51e435771f41803c8d3da2c6f5ff201bdb6f6f0f9d73','{\"request_id\":\"44c7d62c-531f-4c2d-bac4-b68e92021902\",\"result\":217,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('45421534-238f-444b-b17c-b53e34994569','643ae3ca01634b920088d00c31f51cf8694ba554f62c1667c3fdb4398b5d1c04','{\"request_id\":\"45421534-238f-444b-b17c-b53e34994569\",\"result\":346,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('45fb51e2-7c1d-4039-a857-e6037aa4ee9b','3de14fcbe0c81901015ed466c5144588bbcadc327cc849aedde5fb6d302957b3','{\"request_id\":\"45fb51e2-7c1d-4039-a857-e6037aa4ee9b\",\"result\":205,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('4613797b-5971-4284-a7e8-981d9e414e90','c50179b2f3963f07325e6e2f98002d0b6484047140b8122396ebf3dbe3d4fa8a','{\"request_id\":\"4613797b-5971-4284-a7e8-981d9e414e90\",\"result\":386,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('479d5884-7e3b-4f35-8030-898303a4c3fc','c9cc9fef0b928f95c6e89081c450ae457587710ddd161e9d99a9609bfb69e6bc','{\"request_id\":\"479d5884-7e3b-4f35-8030-898303a4c3fc\",\"result\":298,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('48581df9-ab67-4a03-bd4f-c6a902b7ed90','70a55d67940e9627d122db7e7d4f56fe2dc60aea041e9a4e15a13054d9693cc3','{\"request_id\":\"48581df9-ab67-4a03-bd4f-c6a902b7ed90\",\"result\":108,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('4878645f-0368-4d3f-9616-f5c509ee9ca7','b82d8c1683a2d63ee4c83e78ef2fb1de8fb75b691dd6aeb2a39dcf901a570fe7','{\"request_id\":\"4878645f-0368-4d3f-9616-f5c509ee9ca7\",\"result\":88,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('48c8a50a-f021-40bd-aa54-faa9ac98f950','7dfc0329dd37676dec810547fe85622811cb453f19c6cde7ddff05490ceaca6d','{\"request_id\":\"48c8a50a-f021-40bd-aa54-faa9ac98f950\",\"result\":161,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('4b1a4bb3-fda4-4199-bf75-a030e2941847','289c439bd99eb2ba2b548703c3f41f4e3c91052f38b8a186df43cc9ca25c4fac','{\"request_id\":\"4b1a4bb3-fda4-4199-bf75-a030e2941847\",\"result\":99,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('4b7c6a64-cf5b-44e8-af90-78332846127c','551fc9a81d05b34f30383937721922501962c01eb18dfe29c7f3b29de255752a','{\"request_id\":\"4b7c6a64-cf5b-44e8-af90-78332846127c\",\"result\":8,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('4bf083e7-f8e7-4450-89ba-5974d11224a1','f4f234381bc074c28fc303552b1a5920e4a610de30c920e00bea8f19d134230b','{\"request_id\":\"4bf083e7-f8e7-4450-89ba-5974d11224a1\",\"result\":132,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('4daeafd8-0910-4ef6-89fa-818d6a7dd0c4','f47455e1e4a963db8fcda78464286280f0bcd43fd9a380e1fa2686ab9b0d4b6b','{\"request_id\":\"4daeafd8-0910-4ef6-89fa-818d6a7dd0c4\",\"result\":320,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('4ded955d-7f6b-4ae5-bc47-63ba4ab2c358','98e55503fcab2d520f5088362349abc197a7104dde8795fc5c1cea89238f8100','{\"request_id\":\"4ded955d-7f6b-4ae5-bc47-63ba4ab2c358\",\"result\":18,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('4e5eb780-271c-4663-9515-28228af57975','ed228ad7e13862a1e62f58fc0373ab65f0677be9e6c700fb6b92a98f0021894e','{\"request_id\":\"4e5eb780-271c-4663-9515-28228af57975\",\"result\":58,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('4edb3b3c-16d6-4d3b-bf4d-ec48cb2710c0','7c48cfbe28b98db1652d8cd1db5fdc0bbbb1fff14e4e93c0b6dd81195f2dbb82','{\"request_id\":\"4edb3b3c-16d6-4d3b-bf4d-ec48cb2710c0\",\"result\":10,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('4ee7f917-321a-4097-9971-4524963b3d36','dce7ead696685d09344e29af28c42ba67edc86c7901a7eb74550f5f23f99b160','{\"request_id\":\"4ee7f917-321a-4097-9971-4524963b3d36\",\"result\":274,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('4f6d1cd1-caea-4c82-8818-2e3440c10a64','13f18dc3227bb8b9b8b2cb98d0c208eeba9b8d8d304f7feff09b1ea5c509ea11','{\"request_id\":\"4f6d1cd1-caea-4c82-8818-2e3440c10a64\",\"result\":117,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('50ea923d-dad8-4e98-99ce-0eaaf2b41eff','3aef9333c6c63f95d7201c34c481edd2930f005b9b7348c210ea4e9e6a434859','{\"request_id\":\"50ea923d-dad8-4e98-99ce-0eaaf2b41eff\",\"result\":126,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('52111086-b03e-44df-ae29-1fd8dd846db8','efd2938715e2c7231eae2606a8e23d8e12e8e43c19442a29d23b0c083fbd8279','{\"request_id\":\"52111086-b03e-44df-ae29-1fd8dd846db8\",\"result\":283,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('521afedc-dc81-4988-bd0d-63d86543da73','3a7de1f55dc683cd8c09458c12fc14e106c0c518c401b0aad7d0ff7aa837fdbb','{\"request_id\":\"521afedc-dc81-4988-bd0d-63d86543da73\",\"result\":50,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('525a2422-baad-4ecc-9154-5aeedf7c49ab','dac734606c1d66d2c6f3843a04a3c42bb314b043099824b40d7aa1097818f890','{\"request_id\":\"525a2422-baad-4ecc-9154-5aeedf7c49ab\",\"result\":82,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('52b06d29-cc0e-4748-b6f0-7d9b7a652d9d','89b5e6d64ba0eee2c8870083ae0d8079b106067851fddc30af4b6482ef0267ad','{\"request_id\":\"52b06d29-cc0e-4748-b6f0-7d9b7a652d9d\",\"result\":41,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('53954e15-eb95-4959-a68c-b413a40729a8','39cdb96c0e41645b333ff7a8702dba917e76f398379d1e03bfda8ab26ae227bd','{\"request_id\":\"53954e15-eb95-4959-a68c-b413a40729a8\",\"result\":96,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('544362a5-1460-4e1c-8e22-e5ee7028cecf','2b31fe339a43b8b8fc760ced2aee16ae6fc2c3a40f0ae11867675cdea9189cbb','{\"request_id\":\"544362a5-1460-4e1c-8e22-e5ee7028cecf\",\"result\":201,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('54e285e9-6095-47c9-90e2-7f1d68fd53dd','f78af6de96e36151a8ee4477e83fe683cea724291889c49bd51557aaa47465f3','{\"request_id\":\"54e285e9-6095-47c9-90e2-7f1d68fd53dd\",\"result\":112,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('552e8613-b121-4fcd-a82e-a892bd383a79','d26d105493dee5a397f643da3bedca35c1bc48f60d671f9c4b4985837d2a63e7','{\"request_id\":\"552e8613-b121-4fcd-a82e-a892bd383a79\",\"result\":87,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('5637a9d7-0d52-402d-aa7c-3faf9e748d6b','6c98a9ca866f9f223aa8ab6b4235243e36d40026f548433fb189e4dac26cc4a2','{\"request_id\":\"5637a9d7-0d52-402d-aa7c-3faf9e748d6b\",\"result\":186,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('565acce9-84f0-46f1-a905-e5bf2ff95785','f558ffe1817a50e1c558c51a27ef2d487e1edf8b7f7582366f2309ef3c3fee77','{\"request_id\":\"565acce9-84f0-46f1-a905-e5bf2ff95785\",\"result\":92,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('581be08c-e840-4528-ba4b-abd9fb28a142','060d884809e9f27d7f58d442c0d8d3b0db341c5663edcc4a81a3f32c64d21e56','{\"request_id\":\"581be08c-e840-4528-ba4b-abd9fb28a142\",\"result\":29,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('58dc04d2-8f8a-49ee-a77d-3f024d129e12','1b681d96037798397aeae599dc85a2320158db640bf47ab1c97ae02286fe5e13','{\"request_id\":\"58dc04d2-8f8a-49ee-a77d-3f024d129e12\",\"result\":218,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('596b664f-18f1-4acf-b22f-eac3958bf3ca','e1dc51e98c217fa270575155a47d17ba56b9ce98f89142911baefb6b88fd2d31','{\"request_id\":\"596b664f-18f1-4acf-b22f-eac3958bf3ca\",\"result\":364,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('59dfc4a5-e2d9-4730-9d56-7720a94e6bac','5a0030daa22a371a0c421112fd1bb166057c54fc8abfe1b2595d5349cd033886','{\"request_id\":\"59dfc4a5-e2d9-4730-9d56-7720a94e6bac\",\"result\":371,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('59e2576a-6cb9-424f-ad18-5147c008f0ed','0718eb320f627e9b838a62cd964d59490121dd23c5931c05802161d0b5503075','{\"request_id\":\"59e2576a-6cb9-424f-ad18-5147c008f0ed\",\"result\":256,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('5a4784ec-ee88-4e6d-b623-80112dcdb86c','572831ec306e34e86965007446f3aec48421d7a4c2de529f83609cb816e69803','{\"request_id\":\"5a4784ec-ee88-4e6d-b623-80112dcdb86c\",\"result\":24,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('5c96c6fd-720c-4862-9432-cde13d9d4c8f','82c4d425c7fa5bdefd107c4c6e586d91288a5c63748dd000a1e43e0ebcd995b0','{\"request_id\":\"5c96c6fd-720c-4862-9432-cde13d9d4c8f\",\"result\":289,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('5c98f337-1d9e-48b5-9de4-c67ad6210d73','8596c9929eadb1c52ec0ca57562c275721a72ee05ecdc7a826f10eab6750f146','{\"request_id\":\"5c98f337-1d9e-48b5-9de4-c67ad6210d73\",\"result\":227,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('5d6691ca-7b17-4fa2-97c2-30547c54e0fb','13efc2f205b1828c5010b4e4fda03d0bf703f977a945cbcaf2a80b7b07b16e00','{\"request_id\":\"5d6691ca-7b17-4fa2-97c2-30547c54e0fb\",\"result\":214,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('5deba613-f239-4bfc-b41a-191e386ee3e9','9ebe485aa306241725ee1113a5e06783e9475da12e499ccfe3cadc2117343958','{\"request_id\":\"5deba613-f239-4bfc-b41a-191e386ee3e9\",\"result\":46,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('60a44e9f-7acd-4189-a35f-548cd88cbdd4','65bc1aa245ec2893f9806a4b5d1d5cf874bd207216c2517226855b8cae61889c','{\"request_id\":\"60a44e9f-7acd-4189-a35f-548cd88cbdd4\",\"result\":209,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('60e0233a-5c9c-4e0b-9bc8-c4887e8c7bb1','76b4bb770c2f54b64b41d9d54de1a50915d08eea1cca0ecc74c033a050578b63','{\"request_id\":\"60e0233a-5c9c-4e0b-9bc8-c4887e8c7bb1\",\"result\":300,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('61ca0228-a482-4de1-ac90-575ac7fb2581','f848a554ec3620bead45dcd62fdc148a8caf486e3b1c5aedce8767286dd4bcc6','{\"request_id\":\"61ca0228-a482-4de1-ac90-575ac7fb2581\",\"result\":119,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('624a9597-0f06-49d1-9fcf-95f1ae14c5c8','be2fe7ab73acfab975126a9a32de3941681785cd7ab53f0421205ca74cb97b06','{\"request_id\":\"624a9597-0f06-49d1-9fcf-95f1ae14c5c8\",\"result\":229,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('62f49380-acda-458a-9222-8531a1a3c94c','548f025a447a7d61ee768c4d71ef2a02811244817e71ea9a60409697da9668f6','{\"request_id\":\"62f49380-acda-458a-9222-8531a1a3c94c\",\"result\":344,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('63c092b0-47e6-4566-afad-f165656ad055','1a2c1e6b4470df6950fea290001c70a4c7bfd27f9babe71444b9cec74d7e5ef2','{\"request_id\":\"63c092b0-47e6-4566-afad-f165656ad055\",\"result\":148,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('64ca8934-bacb-4ae2-bff9-12caf2719111','ce0dfaf2f2e80e5e03fc2a8e117c28c0bd3ddcd341ae67eb39847a55fa3d48e9','{\"request_id\":\"64ca8934-bacb-4ae2-bff9-12caf2719111\",\"result\":338,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('65c4d9a0-2765-4c89-9178-00384394f6bf','0d4ff37d32db23a556f5876de25bf620ceba4b3e0643136077c79f78e0ca6f46','{\"request_id\":\"65c4d9a0-2765-4c89-9178-00384394f6bf\",\"result\":375,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('65ecc667-2de3-42be-8213-2da4129792b8','fd6457177629781914911f899550c96f57c53fec2cfdf45e6d1290bf4fcc3def','{\"request_id\":\"65ecc667-2de3-42be-8213-2da4129792b8\",\"result\":308,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('662d4109-8fcb-4e3c-9ff9-a2f86539acae','99177e4992b890b3a93ab3e7934e1be77ef0e94a479fdd41fa31702b2db47d3d','{\"request_id\":\"662d4109-8fcb-4e3c-9ff9-a2f86539acae\",\"result\":32,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('67a6bc0a-06f3-458b-806a-ed66cfdaec02','9f613c8b7e771fdf87be2d3993f2702bf963dac1b6406ee774b140ecac93c607','{\"request_id\":\"67a6bc0a-06f3-458b-806a-ed66cfdaec02\",\"result\":190,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('67d4adb8-dfdc-4761-9c73-290b6c1b9895','90551d5423d2b61737b7397d2e7dc1e17fae20488d2771078c026076c195a90a','{\"request_id\":\"67d4adb8-dfdc-4761-9c73-290b6c1b9895\",\"result\":362,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('68073ab1-bfb0-441a-a808-fb8327248929','15d12f22d05f8f8302300345d3247f4b1e0a56e9806ba57563291f2b28fbb54d','{\"request_id\":\"68073ab1-bfb0-441a-a808-fb8327248929\",\"result\":42,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('680d8376-deef-42ad-960a-db65de23fca0','45adf9da35fec923ba38c2c88f43a06db7b935341e85d0faacb5929d8d3342ca','{\"request_id\":\"680d8376-deef-42ad-960a-db65de23fca0\",\"result\":260,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('685234dd-c3b8-4322-bed8-2eefc6f359ce','eb59c5fa69353103b321be5bfdf0d1eb1f13422c48f43d219bfac57a54b39557','{\"request_id\":\"685234dd-c3b8-4322-bed8-2eefc6f359ce\",\"result\":81,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('68ef01b3-dd35-4dee-8405-9793ac85351c','bca62ecbd60809a218959578b676c069ea61f9992aa7003e508bc939a3b2f065','{\"request_id\":\"68ef01b3-dd35-4dee-8405-9793ac85351c\",\"result\":336,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('6914c430-204f-492b-99c3-409396a5817c','82a84bac17b80a3967dbb2777ddd01bd14153260c05fa69c438103c3d174db78','{\"request_id\":\"6914c430-204f-492b-99c3-409396a5817c\",\"result\":310,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('6a875513-6cf6-4968-8d20-8bdd77a80df8','34bcb686760e767369e8903e5e3caafd26518991069e4c31411e3a59e899ab5d','{\"request_id\":\"6a875513-6cf6-4968-8d20-8bdd77a80df8\",\"result\":118,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('6c2ccf3a-e5a9-4fa9-a0fd-2efc465ce458','b6c7e3f222586880cc832cbe03a0839a540a7697dcf8bd2e6cf5b0ed746184c7','{\"request_id\":\"6c2ccf3a-e5a9-4fa9-a0fd-2efc465ce458\",\"result\":224,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('6d41f178-908e-4f64-9972-6deb2511a1b7','448198410e57f4fb29c681ce62ac8a8db6e2d69e52b92402e1b2a20422d7b0b1','{\"request_id\":\"6d41f178-908e-4f64-9972-6deb2511a1b7\",\"result\":64,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('6e935433-5996-46ad-b1b7-8be90e190721','8d73baa5e0500c19dee97808b11ac14e0fbde5e0220c5ffe2e54c6f98063296b','{\"request_id\":\"6e935433-5996-46ad-b1b7-8be90e190721\",\"result\":28,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('6febd864-15af-4a51-915d-95eb6ff59544','8af8db83cbfa752f6350f648ee1a7255f2c2195e544a4b03e3a591e8281be589','{\"request_id\":\"6febd864-15af-4a51-915d-95eb6ff59544\",\"result\":147,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('7012ec15-919f-4b81-b9da-5f12602a14bf','0594c371cb6826a86fda8a65cd95f63507709e964a69458ee83a4053fcf936c0','{\"request_id\":\"7012ec15-919f-4b81-b9da-5f12602a14bf\",\"result\":365,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('701523ac-e622-47f9-9aec-110638c20ea9','394880c340751d379a2cf05384de64c329244b16e4af3f8a672f6834cc73b4e7','{\"request_id\":\"701523ac-e622-47f9-9aec-110638c20ea9\",\"result\":168,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('70584c45-a906-4c14-9e89-413e2062ac0c','784823e985bdd0ec1f53b8be0dcea95c7af02a1a34db90584b63819c51a0fbb5','{\"request_id\":\"70584c45-a906-4c14-9e89-413e2062ac0c\",\"result\":25,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('70b3cb6f-557e-47e0-98a6-de0ed05bb0c2','32e145036e3ad03a690af3bbf28328c6699c1403f80e1456b32d6c960be84b6d','{\"request_id\":\"70b3cb6f-557e-47e0-98a6-de0ed05bb0c2\",\"result\":21,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('70c388a3-cadb-4298-a811-342d5121c6de','73cd8f59de4734ab227233afa7b0b4e09b236efe8cb2b4a9c34d312ecc067850','{\"request_id\":\"70c388a3-cadb-4298-a811-342d5121c6de\",\"result\":309,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('721b8ef2-16a0-484f-b336-1baedec5cd74','ac4612533b5629e3e73e7b68459ae7981c49bda96b66b9664de998c5712a5b8e','{\"request_id\":\"721b8ef2-16a0-484f-b336-1baedec5cd74\",\"result\":145,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('72e39536-6e89-4ef8-9fee-1db301eefe9a','f760ea32250716c221709ed905bd8310f29a4d85290a24646dc44b4f6b3798f9','{\"request_id\":\"72e39536-6e89-4ef8-9fee-1db301eefe9a\",\"result\":125,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('73445d2d-99e8-4602-972d-7e449ece190a','806731a14f2ebc8daac8a067426ee0a2de365a230e768c08d01dc6ea86334b78','{\"request_id\":\"73445d2d-99e8-4602-972d-7e449ece190a\",\"result\":311,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('74f9a2d9-a6f5-49f5-846f-3c4c483ecbc3','0f68db46766f4fd1cfaa66baefcde4d8e78cade328c486d7d78ff784b58937f9','{\"request_id\":\"74f9a2d9-a6f5-49f5-846f-3c4c483ecbc3\",\"result\":157,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('76eae6ad-451c-422c-b511-94bd7d5a41d8','0969fdfa32db909f2663e175b6828acf1d5f2c9d7af55856484c494932e63f99','{\"request_id\":\"76eae6ad-451c-422c-b511-94bd7d5a41d8\",\"result\":232,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('7766fc83-aaf4-45a0-a954-ec5b170fa8d8','6e1a274dc4fcda9fdffbf4793ec87ba2dd822381381c80a47070ae0438623932','{\"request_id\":\"7766fc83-aaf4-45a0-a954-ec5b170fa8d8\",\"result\":331,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('77ff7e1b-1f2b-4b2b-b58d-1693edada010','300d4fc3cac8df9c879d5d3ec18dd4a7c410620fae4e85b8f7b1aedef0724632','{\"request_id\":\"77ff7e1b-1f2b-4b2b-b58d-1693edada010\",\"result\":73,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('78331873-c198-4c55-a359-79dbfbb2cf69','b9a758ff42b91e0845b91195ef09812bac9d51b5baf1e5e1be03f1b9b5f0aa20','{\"request_id\":\"78331873-c198-4c55-a359-79dbfbb2cf69\",\"result\":383,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('7838cf70-9ba1-4b20-9fb2-6eb002019c2d','103be5fad07ce9ce4fe55b5ad99ab9a4cd9f7e01a090c56e55c6741bf9453b92','{\"request_id\":\"7838cf70-9ba1-4b20-9fb2-6eb002019c2d\",\"result\":138,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('79c611a3-d8a9-4ada-b9dd-390a06a0be3d','147996e4121a9cdcc82db5ade9fc823cc04a6d6c6d755706c1e0a93b483593f7','{\"request_id\":\"79c611a3-d8a9-4ada-b9dd-390a06a0be3d\",\"result\":89,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('7a4bb1e9-0b8e-4ed5-84a0-5e876d5285bd','edaa1e08277ac5ad5134b0771fea1a2b9fb576bd4735815906a80b6cc6e79ba4','{\"request_id\":\"7a4bb1e9-0b8e-4ed5-84a0-5e876d5285bd\",\"result\":154,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('7aa25ec6-d25e-401a-84ca-67cc2a0d42cd','040dc684d9e6c9455d1d73e7d21d57e388b225a9db9caa8336a876e74219e0f1','{\"request_id\":\"7aa25ec6-d25e-401a-84ca-67cc2a0d42cd\",\"result\":360,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('7adee5b2-decd-4a5c-8a5f-a52182edd80e','3ec51bba0b4e5c96060b58cbc913e2a21f7ea969a9b2bb7e8e8d19cd0af01bdf','{\"request_id\":\"7adee5b2-decd-4a5c-8a5f-a52182edd80e\",\"result\":197,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('7b5f250f-89d1-4a47-8e2f-7f1016b59eba','5953da70e30eb4825ba7566692288cbf11ef0bf2e55b8acea71a4a2a9a60a01d','{\"request_id\":\"7b5f250f-89d1-4a47-8e2f-7f1016b59eba\",\"result\":146,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('7ba8dbb1-6624-43dc-b426-b3d909e9d16e','141f0fa30d8f95fdeb76c73fb3e6ec804b98e44b01a0cca36d929e6b6ceba585','{\"request_id\":\"7ba8dbb1-6624-43dc-b426-b3d909e9d16e\",\"result\":210,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('7ca52a33-8b3b-4548-84bf-5f59e4b98701','13fbddc3674e8144bc61ba12daf004229b77c95a00b7a79f69c169f706698eb3','{\"request_id\":\"7ca52a33-8b3b-4548-84bf-5f59e4b98701\",\"result\":1,\"message\":\"操作成功\"}',1,'2026-11-11 00:35:00'),('7ca7e824-c3fd-4f3d-b8f0-fc72c155b636','0669c091ef3bf98da798563c97dfc597150f235dc891e6c6f032a95aeeb9e887','{\"request_id\":\"7ca7e824-c3fd-4f3d-b8f0-fc72c155b636\",\"result\":194,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('7cc15454-2098-4b80-9cec-3cd399a898e1','a6c77eedaba8a90717a052fed67791f7659f697d4daed68dc30c21c588b85dba','{\"request_id\":\"7cc15454-2098-4b80-9cec-3cd399a898e1\",\"result\":211,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('7cd7f5cb-44eb-422f-9242-9d413a2aa9be','4ae07684f728cde94ac75db09ebcb677ac1249a85695408f108c90f7ef9ea964','{\"request_id\":\"7cd7f5cb-44eb-422f-9242-9d413a2aa9be\",\"result\":275,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('7d831bed-0788-4358-9e76-1c3ad1b8726a','567316a560739c4b4ffc57742842e1350909566263122b376469af5f1a6dce3c','{\"request_id\":\"7d831bed-0788-4358-9e76-1c3ad1b8726a\",\"result\":277,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('7da8cd58-8330-4809-b039-72dcfbf50c6d','2338129ce7b2af495f1af67b16f5037ae3f3da9a4cea61ec807a8adf53408cf3','{\"request_id\":\"7da8cd58-8330-4809-b039-72dcfbf50c6d\",\"result\":384,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('7dd12a21-13d3-455b-a5f3-04432c64d233','c0c246b4d8ace79b66402ca7993bfd02a10376e42bf10b9fb7c16839458994e9','{\"request_id\":\"7dd12a21-13d3-455b-a5f3-04432c64d233\",\"result\":212,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('7fc9d55f-3dfb-456e-9462-0bf1f863f2b4','d0c7efa3c97479d4aeae22669cd7b04a5d97ebd4a781deda9adabbf632569e12','{\"request_id\":\"7fc9d55f-3dfb-456e-9462-0bf1f863f2b4\",\"result\":294,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('80ca410d-33b5-40fd-b505-bbc5193f7a58','fe52399876cbb2f9f17c2a504549fdb0accefdb4cac9997e2c018b2d794fa8ec','{\"request_id\":\"80ca410d-33b5-40fd-b505-bbc5193f7a58\",\"result\":301,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('80ed9062-5fd0-46f6-b0d7-28eeccc609bb','22b82672e8ecb2bd8124459adcade34096d666a1b5cc9a4911a74525d252dbb3','{\"request_id\":\"80ed9062-5fd0-46f6-b0d7-28eeccc609bb\",\"result\":374,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('81a74796-64fd-40d7-ab8d-9f0226b14ffd','8c6bb810473aaf8a4b86398a584bee394d84b19f6988ef5be4bd105751483da2','{\"request_id\":\"81a74796-64fd-40d7-ab8d-9f0226b14ffd\",\"result\":304,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('81a983e8-f837-4207-a3ee-66bf1701d76e','8a65c662b2c3a22ea08077af42c9b7241fb9aec12ad87b6c53c7fdeaad95798c','{\"request_id\":\"81a983e8-f837-4207-a3ee-66bf1701d76e\",\"result\":7,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('825d83e2-a86a-447b-9632-8bab93a3e6c7','2e30c5ce0c7865be6c7d5144e7dd746df58e3d21bb2cec1cfd61a506495b6101','{\"request_id\":\"825d83e2-a86a-447b-9632-8bab93a3e6c7\",\"result\":72,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('825e94af-2bf3-4a5f-b292-a4babbe5350d','b6514658d83910e490f590c1d5d426bc6ef45698cd93a271cb0921f1dd27a6c2','{\"request_id\":\"825e94af-2bf3-4a5f-b292-a4babbe5350d\",\"result\":23,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('82d1b097-966f-4d82-b2e7-5ce4284cb48e','1187545faeaceca284897a3b4b18d55fdb84f91a014d01ab8827c5d3883919fb','{\"request_id\":\"82d1b097-966f-4d82-b2e7-5ce4284cb48e\",\"result\":164,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('833b8d88-df75-4a42-8558-8b5866d39846','36ecaeec195038e03a295470809b4b1c2d7b9c38b7162b0260cdaebe1030d190','{\"request_id\":\"833b8d88-df75-4a42-8558-8b5866d39846\",\"result\":110,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('833e213f-40cf-4aa3-a327-94f5e915e9ae','a21ade9520d0b79c6ee6d5d7fced1b8ad0b1c272d70052de1c4fba49c8191d96','{\"request_id\":\"833e213f-40cf-4aa3-a327-94f5e915e9ae\",\"result\":219,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('836603f5-1209-4eb7-8a38-feb98c05288c','ed40177c59af76527eacc1281c3d9a092086c6f2df4791e4b17a4e23eb11063b','{\"request_id\":\"836603f5-1209-4eb7-8a38-feb98c05288c\",\"result\":5,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('83b2fbe5-a99e-476c-835a-7d94b73f521a','5eb5755dccc74925bf2e82fdeb292d6acb30fde927de0e0ce6b27a8f0366d2d0','{\"request_id\":\"83b2fbe5-a99e-476c-835a-7d94b73f521a\",\"result\":208,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('83d344a5-aea8-4f4d-a69c-03edb5844715','011d903e5d79c18d4dfc4f5dee8c08ba43c0220d9de7de510a178d0b69763f1c','{\"request_id\":\"83d344a5-aea8-4f4d-a69c-03edb5844715\",\"result\":290,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('83d63b40-1e06-49bf-8bce-1c0b1d0583e5','da8d54f85cee185a1ee149b7f147aa06b88f1fed77e699a283ad6a5b637d70fe','{\"request_id\":\"83d63b40-1e06-49bf-8bce-1c0b1d0583e5\",\"result\":155,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('843b4adb-e1c9-4022-bf0b-67d5e2618440','19f02b18e032466b4aabf6730600e5a72e4c5019cb202fb98a886a5c2981f093','{\"request_id\":\"843b4adb-e1c9-4022-bf0b-67d5e2618440\",\"result\":343,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('8578076f-e6a0-42ec-a380-a5a61a7a9855','3b1236f95f72046bdda9224c0187b62494c0c0ced14f637511339fe7704b0709','{\"request_id\":\"8578076f-e6a0-42ec-a380-a5a61a7a9855\",\"result\":182,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('85ba6d38-86a8-4e6e-9255-7c33f2872453','d2e301c50d30e600c2691311267db8cbe781c813392865f0a81a4158ebfa0b70','{\"request_id\":\"85ba6d38-86a8-4e6e-9255-7c33f2872453\",\"result\":352,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('85cf348f-644d-408b-832e-ffe16cdbf6db','ef7edef2dbe1dd161bde1a4c210c1f67a0bf658eddf2de899cee37ed7e1f0b74','{\"request_id\":\"85cf348f-644d-408b-832e-ffe16cdbf6db\",\"result\":281,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('860a3a07-6487-47a7-9ba6-2c369cbff6c1','1438e658890d6370cec9c44115e6c40630b0ef8305981ae0c2677f5f9ba482e5','{\"request_id\":\"860a3a07-6487-47a7-9ba6-2c369cbff6c1\",\"result\":61,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('86563895-31a5-47ba-acae-1665f1dfd275','0e5c5b28e100c866fe6170dc513c64f58fe972edbe53e313cda09edb07034f41','{\"request_id\":\"86563895-31a5-47ba-acae-1665f1dfd275\",\"result\":367,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('87b0a152-306a-48f2-9d11-e1c98ca87a2e','47d049774cdb36062d2496b5deaf9468132ba45db16e87875b292060a7af908c','{\"request_id\":\"87b0a152-306a-48f2-9d11-e1c98ca87a2e\",\"result\":285,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('88d94729-554b-4746-a3dc-b1500ed5b39d','49e6f9f5ffe44eda0963cc48df21f7506376db29ba963db94719aca58b744898','{\"request_id\":\"88d94729-554b-4746-a3dc-b1500ed5b39d\",\"result\":316,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('89012a58-a86c-484c-829b-b3e8e1c0df10','a4b8e8a46c21cdfb93a2b1bc047423f62d505463e46c2d83af8421ae643a79fb','{\"request_id\":\"89012a58-a86c-484c-829b-b3e8e1c0df10\",\"result\":9,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('89497480-d181-4df9-aacd-184cc6c1edb1','86f6e66892a08754b0476ea00e35810d665acc900e74ca5522cce7610de39fcc','{\"request_id\":\"89497480-d181-4df9-aacd-184cc6c1edb1\",\"result\":95,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('897aede7-288a-49f8-9cf9-004a85a778b8','79256ec235b8b7c71ea8266e4ee311539d9169c89efc34f655379aa5d65df840','{\"request_id\":\"897aede7-288a-49f8-9cf9-004a85a778b8\",\"result\":389,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('89985e00-9151-4bc3-8b7f-8d1bd9389187','634c40151d5abeb563eeb52661303bc5aa4a05b24f3a8dcc897f83f096c6b4f5','{\"request_id\":\"89985e00-9151-4bc3-8b7f-8d1bd9389187\",\"result\":76,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('89dadac1-2727-4dad-8851-3a6982d108df','e1d11329427b2f7db35413016d5bd37fa977d28c96d3993e71c4583f16be1e0f','{\"request_id\":\"89dadac1-2727-4dad-8851-3a6982d108df\",\"result\":236,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('8a58ee2e-8f0b-4dd3-84d4-5075e2251248','650b4d5847e72286a31bed8c37ab3229d63479519c811971379da1b05dbbc46e','{\"request_id\":\"8a58ee2e-8f0b-4dd3-84d4-5075e2251248\",\"result\":223,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('8ad9f344-be32-4ae7-9efe-a61494cd1a10','4794beebab47f58272dfeb7320694e337d534678f8bc5cef583d60107b46b63f','{\"request_id\":\"8ad9f344-be32-4ae7-9efe-a61494cd1a10\",\"result\":52,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('8b1740c5-b382-435f-907a-886b2b1f3724','2896622e4aa8cd7dce7c34b03214596078e355f4d4538c439a77fba11e625d4a','{\"request_id\":\"8b1740c5-b382-435f-907a-886b2b1f3724\",\"result\":237,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('8b4e35bc-2529-4f24-a05a-09f3b77d5387','9f5c7e821d843ec17c16ff9040191006cc24d908e124fde76e516bae42e8857b','{\"request_id\":\"8b4e35bc-2529-4f24-a05a-09f3b77d5387\",\"result\":271,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('8b675172-bde9-4aa4-a083-0c781ea13b2a','60b3cee1e90c6f6f0cec039d688436db2ca5a4829ecba43b53ae6616530e2dd8','{\"request_id\":\"8b675172-bde9-4aa4-a083-0c781ea13b2a\",\"result\":252,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('8bacf870-da3c-4bd8-8619-e77e73cb1047','0969a781666cfa77e6834cc76f5199375b48a13085afa3b9044128addd6646c9','{\"request_id\":\"8bacf870-da3c-4bd8-8619-e77e73cb1047\",\"result\":136,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('8c3d7a5e-6d28-43b5-8165-43f78faedfc0','3377061dc3279c3c14adc0bb29143649a5941099b2c868e33b24a7f1ff9534bd','{\"request_id\":\"8c3d7a5e-6d28-43b5-8165-43f78faedfc0\",\"result\":133,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('8cc8fc42-5fdd-496d-b9ae-555ba1f57395','d0cbce92008ba2dfa1c32a38d5092385531b0bac7ab7ed147d42402f4cf8078f','{\"request_id\":\"8cc8fc42-5fdd-496d-b9ae-555ba1f57395\",\"result\":90,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('8cfc183c-6115-41ac-826b-1193c3a8b1f0','f9524aecc3dc77596a191285be6dc110ab5771447d7f2c59d93a94ca563d9148','{\"request_id\":\"8cfc183c-6115-41ac-826b-1193c3a8b1f0\",\"result\":235,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('8da22c69-0559-412f-8798-9b6bebd4776a','43667aad6f8f1f0b4987b09bad909aa3fae8edb5cd268a4da6b7a76964b5db39','{\"request_id\":\"8da22c69-0559-412f-8798-9b6bebd4776a\",\"result\":199,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('8e70e991-f7dd-4472-9614-131b42b8da56','ad522a8c156fc6adf2f886cad689a55a57c744ee30486c310bee5983cbefdc01','{\"request_id\":\"8e70e991-f7dd-4472-9614-131b42b8da56\",\"result\":101,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('8f02c842-4d68-4458-9d7b-93040aed2646','ed99ffbd5d91e74ce37331158f84489e9768bd49241764488817f792065b51bd','{\"request_id\":\"8f02c842-4d68-4458-9d7b-93040aed2646\",\"result\":65,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('904d19c6-0afd-440e-8746-d6ee4d1a02ce','e3450122fba0734a73dc0301faa5adf6a23e783691357cc0b8f9f4ba3916d6cd','{\"request_id\":\"904d19c6-0afd-440e-8746-d6ee4d1a02ce\",\"result\":342,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('91072b7e-e5b5-4211-be70-0aea86d3f4c0','1db872271a7c6fdeaf39eea27de36281c1dc302844ec4da4fb78a0b6c278b25d','{\"request_id\":\"91072b7e-e5b5-4211-be70-0aea86d3f4c0\",\"result\":116,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('910a8946-4f5c-478c-893a-7033f0a237fd','93a677007a5906aa682e2bd2facff1fb8900d7902c8bc8089283318013d521b7','{\"request_id\":\"910a8946-4f5c-478c-893a-7033f0a237fd\",\"result\":284,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('9139e20e-62b0-4690-98e4-8e631a2b9622','a50ed45dd0f9df05e2df50999f9b179771ec537f9658a877e9571c10644fb7c3','{\"request_id\":\"9139e20e-62b0-4690-98e4-8e631a2b9622\",\"result\":357,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('9174790e-1ec1-40d6-a29a-75d30113ef29','12d6adf3bf60e442b65d8df28666c7144e22f0db6b39bd3c193cae2b319025ea','{\"request_id\":\"9174790e-1ec1-40d6-a29a-75d30113ef29\",\"result\":3,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('91e501dd-8053-42c5-893d-1e5a26ca77f7','7761d360f501279d0ffa32a35919508f88f815d11d29abd45f1a986d7d2eafee','{\"request_id\":\"91e501dd-8053-42c5-893d-1e5a26ca77f7\",\"result\":36,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('925481bd-1e61-48a9-ae70-e571ec052ed3','f4298682fe792e3a132e37961d7979a602d4c1ffa474082f32c272e797cd4a05','{\"request_id\":\"925481bd-1e61-48a9-ae70-e571ec052ed3\",\"result\":16,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('93021900-4601-45d2-ab01-bf29062e8679','2d13e43726a30961f86fadfdf4dd2d6da1cb02aa960ca65d2fc1185d11c1ea14','{\"request_id\":\"93021900-4601-45d2-ab01-bf29062e8679\",\"result\":93,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('9319b47e-7213-4cc2-979a-0a1f77de08d6','cc8811dcf0975e9dff8ca1ca0ea1e8172760793201457e3694c8976cadf0631d','{\"request_id\":\"9319b47e-7213-4cc2-979a-0a1f77de08d6\",\"result\":181,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('93971b39-90d5-4a77-9f93-f9573571c7b3','f71aca28be6bc63870fcaf9a9883bce23a2bf2d8f7e7ca906d8bc3fd278fe56f','{\"request_id\":\"93971b39-90d5-4a77-9f93-f9573571c7b3\",\"result\":115,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('9409e455-5caf-45cb-a013-9b76f19962fe','7f0bafe9e808cdcfeef85a8d2b1abf8f6fb877379a2e2f1baa059bba23aae15f','{\"request_id\":\"9409e455-5caf-45cb-a013-9b76f19962fe\",\"result\":222,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('942ee8b1-f70d-49cb-af9f-f2f70a54cfe6','1c86e27d674ef19794163126f36bc207e1fd41eaf25f9c1cbb839f65297a30fb','{\"request_id\":\"942ee8b1-f70d-49cb-af9f-f2f70a54cfe6\",\"result\":152,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('94d3d880-eba5-4c6b-80f8-5a14053dd84c','8b9f2aeaeb822da779509d8b70da8527fcb0644c724f92288e2f16e17fc5e8e2','{\"request_id\":\"94d3d880-eba5-4c6b-80f8-5a14053dd84c\",\"result\":348,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('954ad5cd-e992-4eed-a03e-95aef5f6923f','f07bdabdc0ce8c666bcbb91f78ad7bf2896286f520ae18323107796afc62a4af','{\"request_id\":\"954ad5cd-e992-4eed-a03e-95aef5f6923f\",\"result\":51,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('95e45391-23b7-4076-9646-ec4e520291fe','20378868f466d571808fa3f34f6d0970a9c525ada75deef3f733e5b4a34baef0','{\"request_id\":\"95e45391-23b7-4076-9646-ec4e520291fe\",\"result\":105,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('96814776-a4e4-471a-9285-5cef68e1e1b3','4379366ace3a043a55e690d7c0b60952a5152c582bebc73a0cbb750c214362f5','{\"request_id\":\"96814776-a4e4-471a-9285-5cef68e1e1b3\",\"result\":179,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('974ea8e0-5535-4f1a-977b-097befaf3a58','6bf0fbbae2b09f80a32fdaf401aecff48301141b6726f4215a5d159ecd192485','{\"request_id\":\"974ea8e0-5535-4f1a-977b-097befaf3a58\",\"result\":325,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('9787cb3a-a959-46de-998d-daecc062f3cc','b436f2e1500a29c20567cf14e1712bce762b2ac61650fcfc4d829d06b07eb1ca','{\"request_id\":\"9787cb3a-a959-46de-998d-daecc062f3cc\",\"result\":175,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('98a6ebaa-a52a-44dc-995f-8095c9f4a4d2','4f4260ea5eb531e32af7f8ea92fa99ca45a25a785e4bf24c38c7dec3064eaca0','{\"request_id\":\"98a6ebaa-a52a-44dc-995f-8095c9f4a4d2\",\"result\":247,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('98ba1477-88f8-46c9-a673-efecec827016','79260d696a93b29269cad831b5fccb69dec1e55e33f393451db9cf5bd00f3c89','{\"request_id\":\"98ba1477-88f8-46c9-a673-efecec827016\",\"result\":213,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('98ba602d-6917-4fe7-8b71-ed30cf1ab0af','c024c4908828b173d51aa07457aba65758fe3e9a7bc6817d67d3b93019e5aee8','{\"request_id\":\"98ba602d-6917-4fe7-8b71-ed30cf1ab0af\",\"result\":160,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('992ecb89-842f-4921-9fd4-b66383cce636','b370ed34b1525900ed5bf4ed50541518b07e6b3fb051f20dbdf4e116ee3fed36','{\"request_id\":\"992ecb89-842f-4921-9fd4-b66383cce636\",\"result\":56,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('9a28b4d9-f4e8-4608-96d8-d9d09272bd7e','90d5527c9ec056c3ac9874fbb7798c45bb011491299efccb73ad880383c561c8','{\"request_id\":\"9a28b4d9-f4e8-4608-96d8-d9d09272bd7e\",\"result\":174,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('9aa1939f-00b2-4898-8e8f-bf98f935031e','0a515d4d87b055fe4aa64fbfc558aebf05e1cdc727d662c734f981a076f34821','{\"request_id\":\"9aa1939f-00b2-4898-8e8f-bf98f935031e\",\"result\":151,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('9ba84122-b77a-40ef-a351-1ee2b7357186','5b8ca298c84a17db6be838331680c54926adf7e98b3a4cd30c5271d0b23db2de','{\"request_id\":\"9ba84122-b77a-40ef-a351-1ee2b7357186\",\"result\":203,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('9c1b8b01-3d0f-4e81-b72a-193a54e92e77','c4feb97954d86a96d70a96bb82b63a307d893e998275c47931c1b570edd50c0a','{\"request_id\":\"9c1b8b01-3d0f-4e81-b72a-193a54e92e77\",\"result\":295,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('9c2734e8-eff9-4d6c-8440-4cc99cf36893','c23430f67a30aeafb68c5b5bc8f45614e490003de1595a60798aa030c5bc5599','{\"request_id\":\"9c2734e8-eff9-4d6c-8440-4cc99cf36893\",\"result\":2,\"message\":\"操作成功\"}',4,'2026-11-11 00:32:30'),('9d49dc33-ea39-4484-9646-ee83ef4fa437','e7e9b42a1499422ce8df722149c67e32b8c629a5dfb611d03742c7d70f541f58','{\"request_id\":\"9d49dc33-ea39-4484-9646-ee83ef4fa437\",\"result\":313,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('9e6a4616-2927-4f39-9274-ad0001b1ae83','cc7ed3e733556ce36b7a4795c90d78c2ec1776e84bb25a40e2976e8f43dbca74','{\"request_id\":\"9e6a4616-2927-4f39-9274-ad0001b1ae83\",\"result\":251,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('9ef28ea1-a90c-4080-879b-cbf9468f64f5','97863e758c6a023d780d59288246e6c824b1d7c89c159fa4ee2afbdd392dea61','{\"request_id\":\"9ef28ea1-a90c-4080-879b-cbf9468f64f5\",\"result\":169,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('a00d7e30-3510-4394-a0d3-4fcb03950ac6','1adc40882a9ad454c6a70b4b34eb55da1b86c8f91cc17271a17554476d2c02d1','{\"request_id\":\"a00d7e30-3510-4394-a0d3-4fcb03950ac6\",\"result\":330,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('a0ae0bb5-7046-422b-bbb7-0d553cb49397','454ccf2c4f26a98bfd3eda8d0b2f78cbdc391fdb6060cf119f6a5e4445e6ec08','{\"request_id\":\"a0ae0bb5-7046-422b-bbb7-0d553cb49397\",\"result\":361,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('a1e80fd0-f25a-440c-9be9-61e129387c10','420386205cd89b3755bb5ef81d468c199415143763b0debfdb3ed244d56bf47a','{\"request_id\":\"a1e80fd0-f25a-440c-9be9-61e129387c10\",\"result\":98,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('a2492037-10cb-453f-ad58-069a4ec714c9','de3b9f0e27523a66b73160c4928052856ad16f351bb7019be0309e381dbb7958','{\"request_id\":\"a2492037-10cb-453f-ad58-069a4ec714c9\",\"result\":220,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('a27ec363-fe18-4d34-af40-bd4fb9d5ba1c','6cf02bc108af09f569af8fd1dd74499237b991864177f82a8aed9589c161a381','{\"request_id\":\"a27ec363-fe18-4d34-af40-bd4fb9d5ba1c\",\"result\":363,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('a3cb71c2-01f8-4fd4-8cad-1b8332ae3232','5531354699fad12a6d7af1f70ca2227d1a0d74622e658e62cf28bcc7b742f9f7','{\"request_id\":\"a3cb71c2-01f8-4fd4-8cad-1b8332ae3232\",\"result\":207,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('a53bbb37-31e1-40e4-b4c3-6e592e1e16cd','31633f7e679c95d7e3d4859ddfeb12e83b69087811c84396bb5a695cb8451687','{\"request_id\":\"a53bbb37-31e1-40e4-b4c3-6e592e1e16cd\",\"result\":198,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('a5e64a23-3b99-4e37-8c89-de6d0d6ff33c','15333c5c39b7f16f435ab02067d6c26bcb2e8b0e39d73079ee13ca97cf0f8591','{\"request_id\":\"a5e64a23-3b99-4e37-8c89-de6d0d6ff33c\",\"result\":109,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('a62919dd-9d0f-4c08-82bd-0936e1e49062','737c9a5a52cb4b3a851b47718f3530d0905d879fa74c020e7c3c861c5530e63b','{\"request_id\":\"a62919dd-9d0f-4c08-82bd-0936e1e49062\",\"result\":162,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('a6cdbe8e-e05d-4410-acd7-17a3a1d2d3b4','bc1fdc86e79be3c4ad1d44fb12ea2fddc560138c94a0f25640dcd827ef2e6902','{\"request_id\":\"a6cdbe8e-e05d-4410-acd7-17a3a1d2d3b4\",\"result\":349,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('a7f604ac-5772-48a5-b9d8-efc40480b0b1','41122b048639e0be9b0f59a23b72d6dd0d8fee869d32be2357a9618f8b0c28fe','{\"request_id\":\"a7f604ac-5772-48a5-b9d8-efc40480b0b1\",\"result\":355,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('a7f98a76-2562-4335-bbc3-215d4bb1bd15','2e38f70ddd89c15780fe2ab65a5ffd1bd8420878afff8ad01d8cd33e05336a93','{\"request_id\":\"a7f98a76-2562-4335-bbc3-215d4bb1bd15\",\"result\":74,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('a9ea748c-7558-4c3a-8165-066d37ec9a93','94a6befbd3c33265eb669dc29db9c15b11ba3cf550b0930927f54de43fa98b4f','{\"request_id\":\"a9ea748c-7558-4c3a-8165-066d37ec9a93\",\"result\":171,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('aac240a9-5b16-4d8c-b3be-dbb57bb7c744','ea2cb26055e4aca1ca378b29c3f25f21f177d39ac6f2a427ed4c26b8706364e3','{\"message\":\"操作成功\",\"result\":1,\"request_id\":\"aac240a9-5b16-4d8c-b3be-dbb57bb7c744\"}',4,'2026-11-10 23:49:01'),('ab677e39-538b-417c-8ab8-cf7d04152e25','18aad39990049e83356a327500620c630ce9d3463916bee3e1db6a77a6a6941f','{\"request_id\":\"ab677e39-538b-417c-8ab8-cf7d04152e25\",\"result\":358,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('ab88110c-9d08-415e-be7e-d4bac3e933f2','949226d465531274168bfe9197e199d70f95893f5c8691f122c1937121ab3d0f','{\"request_id\":\"ab88110c-9d08-415e-be7e-d4bac3e933f2\",\"result\":350,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('aba09b6d-40f2-4016-9931-2ad1c9dabb76','665cea85275ba80627800f1716c01ad97f0a454e027016c230dca16037c85cd1','{\"request_id\":\"aba09b6d-40f2-4016-9931-2ad1c9dabb76\",\"result\":26,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('ac008ad7-9a7b-4c9f-b0ef-f43b2870075a','a4b80189f4da300bcc6e984a1dd58f57cf2321a680641e58a5428bdd036cad0f','{\"request_id\":\"ac008ad7-9a7b-4c9f-b0ef-f43b2870075a\",\"result\":299,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('ac7a0ebe-9715-4bc9-ae46-533e15eab9d8','0df09c4321a7149a1de02f14ca36afef7eb48573e05badb040f05e02b0c7f20d','{\"request_id\":\"ac7a0ebe-9715-4bc9-ae46-533e15eab9d8\",\"result\":221,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('ad2f8f30-3d83-43a6-8b18-2062c994b1d7','4ce30328ded31a8923a79f9101b1de38808835eb5346e96a7b5b3fcb3afc4c4d','{\"request_id\":\"ad2f8f30-3d83-43a6-8b18-2062c994b1d7\",\"result\":234,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('ad9262d7-1c25-4533-905f-f10717c5dea2','932151877557d68e97914bbed995a43662e729e88a270dbcd128cb5c95e7f3d3','{\"request_id\":\"ad9262d7-1c25-4533-905f-f10717c5dea2\",\"result\":321,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('af24332d-bd8a-4d68-bae6-ee9e68ff4293','f36078e10b77962b24706a3d7a6a2b6380652a4c204782353d4140555041d61f','{\"request_id\":\"af24332d-bd8a-4d68-bae6-ee9e68ff4293\",\"result\":385,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b049c6dd-552f-44cc-a479-2975dc10ba9b','fbb1c3804622d231a2664846741d9ee4fd1a307948b22eacf5ed1966852aa237','{\"request_id\":\"b049c6dd-552f-44cc-a479-2975dc10ba9b\",\"result\":370,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b059538f-feb7-464b-afdc-0c4812a51523','f4b3116824c3c59619f2c6fd7c06dcd3c8053619d2437eba132d2244728f5e29','{\"request_id\":\"b059538f-feb7-464b-afdc-0c4812a51523\",\"result\":69,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('b0b2db03-ccbb-49be-9c76-a42581b5f971','903cd546e6f54130e832bcfd9341809dada1febf6bbf4b8e87b77dba0cca66dd','{\"request_id\":\"b0b2db03-ccbb-49be-9c76-a42581b5f971\",\"result\":276,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b0f74c4c-a061-4390-a1c6-50a5dda74221','48a1d76a366c85b207d2759a040e57b1446a0670a73510fd7716799dae48fa48','{\"request_id\":\"b0f74c4c-a061-4390-a1c6-50a5dda74221\",\"result\":243,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b1584868-a6a3-494e-9873-975b8838d83a','bf3c83dc6ea64d7e3fa7bcaac53c02e7a6542dfe2b5b2664c8a870b5c3b93071','{\"request_id\":\"b1584868-a6a3-494e-9873-975b8838d83a\",\"result\":303,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b27f7805-c6f5-483d-ade2-f6d6c5568071','1455ecfc6c95dce64d1dc5a24b4e416047afefbf54080e098f40d5f03739440e','{\"request_id\":\"b27f7805-c6f5-483d-ade2-f6d6c5568071\",\"result\":388,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b34c8430-cd1b-440c-81ab-864f85679eac','04866f4ca5d9a25103083a8667c136ae231dc98b24ae666e47f52a0b50ab7981','{\"request_id\":\"b34c8430-cd1b-440c-81ab-864f85679eac\",\"result\":337,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b470a59a-50e8-4e21-ac2e-8b89f75e902c','cbda36c3b254d819dab9b23e20de51412e3a0e387d411e5c0231f6108fb674e1','{\"request_id\":\"b470a59a-50e8-4e21-ac2e-8b89f75e902c\",\"result\":261,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b6322bfd-2455-49d5-9ace-718473a94080','2c16691d71b89cce3d8b25b0acd125c5b823d9a149f01dc20167bbf7602b54b5','{\"request_id\":\"b6322bfd-2455-49d5-9ace-718473a94080\",\"result\":189,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b64ba458-0734-4f3c-814b-e5e7b418205a','810c6eb11d50c6a8d99d537dcf9648802f367f633b04fa8707f2b339c123c6e5','{\"request_id\":\"b64ba458-0734-4f3c-814b-e5e7b418205a\",\"result\":241,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b6754819-c07b-4dfe-b94a-221869cc6078','a7c9b813774acee5aaf7807565442452e658eac5310205d81169aa475249671f','{\"request_id\":\"b6754819-c07b-4dfe-b94a-221869cc6078\",\"result\":334,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b68364ba-0099-4836-84c8-7fd575ec5e0b','0aa6d8d67565740872257f7f2d1c3768a7d4b405b8abd8b6f0f6f18686cc3cab','{\"request_id\":\"b68364ba-0099-4836-84c8-7fd575ec5e0b\",\"result\":262,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b72bedc2-478e-4926-a20c-fb202ef4164c','9d75e44e3b9ac8d710967907248543fe1c87cd36d065655ed67b64e5f7ea8129','{\"request_id\":\"b72bedc2-478e-4926-a20c-fb202ef4164c\",\"result\":103,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('b7c7fd9a-9b4c-4277-af79-55efc2bd11bd','2d7cfb3dc825fb4cf173c3f9ac16387dbd2a84771e9f00fcaba5bbac9a23a7df','{\"request_id\":\"b7c7fd9a-9b4c-4277-af79-55efc2bd11bd\",\"result\":192,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b93db839-2757-4263-9a35-db1c3286b146','db6704ad1f31b989db222c1df458f16442e6d4f08d3b94a464a79f22ce92d731','{\"request_id\":\"b93db839-2757-4263-9a35-db1c3286b146\",\"result\":86,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('b9aa701c-3844-4e18-ab4a-f2c0c0b44644','1d2153997d3ec5eea27e7df5ea16e5f86ab46a9e79aea68483a6730649cc9365','{\"request_id\":\"b9aa701c-3844-4e18-ab4a-f2c0c0b44644\",\"result\":347,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('b9b86ef4-fe72-4212-9dd7-1bb28d22d58c','4568023f5ba92d7f482296830e6fc7c64ab39833b252416c5df728d619985845','{\"request_id\":\"b9b86ef4-fe72-4212-9dd7-1bb28d22d58c\",\"result\":379,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('bacbe4a5-85d5-46f9-9342-14daae0292c9','08690abcb367723d380dca16c72b1200625b38e322c4fb27d9b0440220c9533e','{\"request_id\":\"bacbe4a5-85d5-46f9-9342-14daae0292c9\",\"result\":66,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('bbcaadf2-84c9-42bf-b4d8-6cacfc7044e9','414c9acdf6cb6041265e3a91cb43808cd2a52c01077dc513c8a842a15451c06f','{\"request_id\":\"bbcaadf2-84c9-42bf-b4d8-6cacfc7044e9\",\"result\":292,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('bc1104e1-b1b2-4554-99df-100f4cabd076','6fc0488d243dcc3875d4531babcaee16f270745ae12dddd231c843eeb8aa7f19','{\"request_id\":\"bc1104e1-b1b2-4554-99df-100f4cabd076\",\"result\":17,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('bc2ce82b-aafa-4841-8a67-10249d9854cb','cf1aaa1404e84e3c4cdc42cf0ee9a1c0ce43f006a6e351f9010d4f2f6fa027ef','{\"request_id\":\"bc2ce82b-aafa-4841-8a67-10249d9854cb\",\"result\":242,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('bc65471d-e96c-4726-9b9f-9a4cf63986da','b00abbdb2dc08f8c4d14262a9a201f37d9bff145264eff59c8c14f6796156749','{\"request_id\":\"bc65471d-e96c-4726-9b9f-9a4cf63986da\",\"result\":11,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('bc9d275f-5a14-42d9-bf22-f78667f5ad26','9d858012ab378c22d4d08ff646c7b9af8d9e16fe1c782615c2ca3bff0395e5cb','{\"request_id\":\"bc9d275f-5a14-42d9-bf22-f78667f5ad26\",\"result\":163,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('bcd20078-ff63-4016-8691-1eed641042b0','8e5235d522b74fdec0b47df818d7b83a0d9d290c180d4cfa1f8d88a3ff4cf552','{\"request_id\":\"bcd20078-ff63-4016-8691-1eed641042b0\",\"result\":134,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('bced9758-9a93-4a4a-8ed0-324f45d6404d','843375c024af2e45001a7212f1ec87766858bce060132465c54a5d9c959597a1','{\"request_id\":\"bced9758-9a93-4a4a-8ed0-324f45d6404d\",\"result\":193,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('bcf31876-9366-457c-a641-b1f0857d30d0','7d817bb91c388fa68073b83f58527b042d3cc327f2f7d0d773eaa864d2a4357d','{\"request_id\":\"bcf31876-9366-457c-a641-b1f0857d30d0\",\"result\":121,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('bd39fd67-7198-4b8f-b90d-046d1f96d9b5','570fc860740b429521891335e6a205c194ebe92a75d2217aa687d666d0fc7fe2','{\"request_id\":\"bd39fd67-7198-4b8f-b90d-046d1f96d9b5\",\"result\":4,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('bdb4af1b-f430-4e69-afd3-931bb40aba93','6f44d315dffd20cfc6ba83801fa4a1e0540fb66d2c2240bb4f5f5a6d6d293142','{\"request_id\":\"bdb4af1b-f430-4e69-afd3-931bb40aba93\",\"result\":106,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('be968a77-3b4c-4c4e-b37f-59386c0837d8','65ac06ab2d3f3b1c0f4d02289eaa3dccab791b035ae5100e5225bcd81455df7b','{\"request_id\":\"be968a77-3b4c-4c4e-b37f-59386c0837d8\",\"result\":341,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('bedd0d52-6aed-4ae4-a279-750112b89afa','85509a17a2d4ca1e9c3b464f4088a089ca5bfe6b24e213d10a8612a5668d012f','{\"request_id\":\"bedd0d52-6aed-4ae4-a279-750112b89afa\",\"result\":244,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('bf189dae-1aac-4c0f-b10f-e5253158a0d3','84df7091604fef0869edd737695bad11290706c1462c492ef1579e238402178d','{\"request_id\":\"bf189dae-1aac-4c0f-b10f-e5253158a0d3\",\"result\":104,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('bf9a0af8-eb06-4494-b541-c1fb1512f2b7','9abb1102084b69b1e7d16f5dec2e2b8d11dd46c86b65513b49a0da37f739b373','{\"request_id\":\"bf9a0af8-eb06-4494-b541-c1fb1512f2b7\",\"result\":305,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('bfd7043f-d3f5-4988-ab7c-196a8b6612ee','f4f60c6e16755e19dbd9e551be742fd6ef62dae2d1677f66840afa406f5aa643','{\"request_id\":\"bfd7043f-d3f5-4988-ab7c-196a8b6612ee\",\"result\":131,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('bfe299fb-4779-499c-98c1-8800d2ac4a07','4d574bfcb9765e4d77df9e3cf90f7b84a37d01d7e115b3f894b89905e80ed3aa','{\"request_id\":\"bfe299fb-4779-499c-98c1-8800d2ac4a07\",\"result\":258,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c07a3bb6-d200-4bb3-bc8d-815b273fc659','92ff974dae784219d9baba5fbb09a9370265b2a79933c6912cbef9b2fd616b63','{\"result\":{\"store_id\":1,\"skipped\":196,\"created\":0},\"request_id\":\"c07a3bb6-d200-4bb3-bc8d-815b273fc659\",\"message\":\"操作成功\"}',2,'2026-11-10 23:55:00'),('c17def46-2c0f-4217-967a-4b8e424716f0','abbdf7beadae0878ced12ab81618b4b50986cfe45a6dd7b566d2cd3a1b0a41ba','{\"request_id\":\"c17def46-2c0f-4217-967a-4b8e424716f0\",\"result\":206,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c18961de-e70d-4d8a-bff8-ea65d6984514','90a6c51df7cca1a40edd7a1ca250a39f8e5bd9054c62e79f277e3dde7b73d65d','{\"request_id\":\"c18961de-e70d-4d8a-bff8-ea65d6984514\",\"result\":268,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c245aeae-1733-435b-860a-6f768a29e20d','bccdcaac8aab4ec255a1bb6361d0c3869d377c7beaf2fdb4c9bd8eeca977fbe6','{\"request_id\":\"c245aeae-1733-435b-860a-6f768a29e20d\",\"result\":228,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c24e3f24-1e3c-4559-ae21-dfe01197b86a','c245b3a9a06f6167cef00beec6cfbb3e07f3038c10fc0188796931285c930ae7','{\"request_id\":\"c24e3f24-1e3c-4559-ae21-dfe01197b86a\",\"result\":307,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c2be726a-6d1f-432d-991d-c9e43dc58238','e194f449606efe24639eb26b31203f81fc6ed0976b0647d2e182f255f58ff504','{\"request_id\":\"c2be726a-6d1f-432d-991d-c9e43dc58238\",\"result\":31,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('c2e28a6b-e1ef-42e1-8c09-87be900b3ab1','0f18d7f55117a90bf5301e660e8607f987e38db7532c74476d57237acfc1a351','{\"request_id\":\"c2e28a6b-e1ef-42e1-8c09-87be900b3ab1\",\"result\":328,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c3c6dce8-be3d-4b5c-b3ee-c376122ba0c1','11f5349be38561d2c969aa2df47b59b376cd04fdbb780fd9be6ebc8555d2961d','{\"request_id\":\"c3c6dce8-be3d-4b5c-b3ee-c376122ba0c1\",\"result\":233,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c55ac426-3351-45db-9857-6ad630e0b95d','f7cf27aa7661afa3cf6fa611b6a7e68459abb53770cb59b006b625757a40f953','{\"request_id\":\"c55ac426-3351-45db-9857-6ad630e0b95d\",\"result\":288,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c5d66860-8542-4831-8ac5-9b569082c37a','df061bc38f45b6923e8331334280e2043fec8f745b02a9caea6d2f4542217ef6','{\"request_id\":\"c5d66860-8542-4831-8ac5-9b569082c37a\",\"result\":123,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('c5df2d13-4ec8-433a-807f-a4066d87a421','76a5617d5209d163f9070f15dd0824937d8eed725404b0a348bdb7074f4a623d','{\"request_id\":\"c5df2d13-4ec8-433a-807f-a4066d87a421\",\"result\":324,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c60b4476-b18e-4a9f-aefe-00d3d95377ce','91ed0503fc2d1d18b48bd31d4d09558c3cc52b9c84f289d8de30cea21ef1955c','{\"request_id\":\"c60b4476-b18e-4a9f-aefe-00d3d95377ce\",\"result\":216,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c6308434-ce0e-4e44-9304-d6818fdee8e6','76e956cb029167f27256f462899e09003d01d6001e7ca0b70feb3d253dbe211f','{\"request_id\":\"c6308434-ce0e-4e44-9304-d6818fdee8e6\",\"result\":287,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c6c1b785-0371-4b2e-a9e1-bfbf52436a3b','eae97da0f1107050f699ff0511f3d79899c430be392cf09d4740ab2d8aa1626c','{\"request_id\":\"c6c1b785-0371-4b2e-a9e1-bfbf52436a3b\",\"result\":317,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c6f48dbd-a59d-4eb4-b77b-abdf8b6a8fa5','c19b7e0d9ec719ee79d8564005befc0dcb58454467420412bb42fb1f44978a3a','{\"request_id\":\"c6f48dbd-a59d-4eb4-b77b-abdf8b6a8fa5\",\"result\":180,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('c75351c7-4433-4e97-bf1e-cb2214e7311f','9bffef7f1ceae8d0e71799fafa97c0c7c1ab9501ba596c1f7fb1f8241792bdb3','{\"request_id\":\"c75351c7-4433-4e97-bf1e-cb2214e7311f\",\"result\":272,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c7846483-c20b-47a1-9a2c-4db8c27abb94','c056335b42fa47fb717bb335e783a20daab59448cce6f621006b761820b7c619','{\"request_id\":\"c7846483-c20b-47a1-9a2c-4db8c27abb94\",\"result\":356,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c7b1bb91-3145-4228-8eda-35554bdae665','995ebe16d447f0cc859c234be2f227622a43c75d548726bf941983dd2f3a6205','{\"request_id\":\"c7b1bb91-3145-4228-8eda-35554bdae665\",\"result\":392,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('c8a127c1-781a-413d-b140-47527de4ca2d','78f4beab3dbc15a09587ed2b27bc07fb829e5682b17a0d917cf99d3ae5c1b445','{\"request_id\":\"c8a127c1-781a-413d-b140-47527de4ca2d\",\"result\":67,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('c992990f-42fc-47c0-896e-56c1e68118df','c23430f67a30aeafb68c5b5bc8f45614e490003de1595a60798aa030c5bc5599','{\"request_id\":\"c992990f-42fc-47c0-896e-56c1e68118df\",\"result\":1,\"message\":\"操作成功\"}',4,'2026-11-11 00:31:01'),('ca0a22e8-047f-4f24-823b-d78f0aef1cd7','59c7cd99af6c9e947092cc5804355985e97517ecdb65332e22bce98f43af594b','{\"request_id\":\"ca0a22e8-047f-4f24-823b-d78f0aef1cd7\",\"result\":14,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('ca1b828e-5977-40ac-b328-7d7e87306ab3','5bf8440676a6c23329a7359197f03b7dabb5aa436abdf8734fc05c4de2c1b9ba','{\"request_id\":\"ca1b828e-5977-40ac-b328-7d7e87306ab3\",\"result\":\"booking_hold_minutes\",\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('cad47713-fce0-4693-8e27-9829c22abad0','7f9d20a6fbd0c4c69a86d17772bc7b258312b10e0728bd00c07a2eda7a803ab9','{\"request_id\":\"cad47713-fce0-4693-8e27-9829c22abad0\",\"result\":293,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('cb1d2462-94b1-47a5-a2aa-934f1f769e22','0e2b0ff99b28d5005b5c5fe77dac57be9836be6c4e7086364cc7d7784b2fdf4c','{\"request_id\":\"cb1d2462-94b1-47a5-a2aa-934f1f769e22\",\"result\":170,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('cb607460-ece5-44be-a09f-8574d3c0d7e2','80a0a9dedf62ea16c0a20284b2798f95e239afab3f4f421915600f998770e06d','{\"request_id\":\"cb607460-ece5-44be-a09f-8574d3c0d7e2\",\"result\":63,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('cb71ad5e-58de-483b-81e4-b6ada9d0c912','ac00692776f2bafe60c7428f9c2ac5e09cf484561eb2175021d942769d3932e5','{\"request_id\":\"cb71ad5e-58de-483b-81e4-b6ada9d0c912\",\"result\":44,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('cb86d812-48be-41bd-b054-39b56c7fb0fd','23d41a9043a7703f9d466a6cacfb8e83d4a088734b5f24f9e75eca4a3c559e64','{\"message\":\"操作成功\",\"result\":4,\"request_id\":\"cb86d812-48be-41bd-b054-39b56c7fb0fd\"}',1,'2026-11-11 15:54:29'),('cc2010c4-e4ad-4cae-90f5-80a6a89a9b17','eda273c69f2107bc09f03be3b344762a167b837c054ab7ffc1eecf4c320c13e3','{\"request_id\":\"cc2010c4-e4ad-4cae-90f5-80a6a89a9b17\",\"result\":188,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('cd1a7a8b-5455-40b4-8841-05d8660f3abe','9836561249be12453d0178a24aa9330924f1f114b3ec8619de44d25246f931ea','{\"request_id\":\"cd1a7a8b-5455-40b4-8841-05d8660f3abe\",\"result\":225,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('cd6c9cd1-0f97-4be5-9f68-6ccd6a085a1e','d0c4b2a07a1a3b898ec8ddf77b5efcf5f70b54beff3a097d7ff871df633bdd1f','{\"request_id\":\"cd6c9cd1-0f97-4be5-9f68-6ccd6a085a1e\",\"result\":280,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('cd8e0819-18b2-4a51-ae0e-ec0c1fc06a68','3b3a1c79fabfdde3e4a8cbb4ea3555d7623f832c47cfb6f7ce762979d17c68d8','{\"request_id\":\"cd8e0819-18b2-4a51-ae0e-ec0c1fc06a68\",\"result\":390,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('d0326b48-3f92-4708-8030-d44451b932e0','8a3e857ee85a762b70616b6c5b21c492bb1f725a10493e2566c02b8c4aca36da','{\"request_id\":\"d0326b48-3f92-4708-8030-d44451b932e0\",\"result\":178,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('d0db170a-e9aa-4207-b8af-b656cf008e2b','4ba94049b57e8d0cf9e066d4234435ba5e55d852ae42542457cc09383b1cab6b','{\"request_id\":\"d0db170a-e9aa-4207-b8af-b656cf008e2b\",\"result\":128,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('d19773cd-aef2-436f-a590-348913b75a66','d110cd8e1d2fe374958e76828cd738961bbdd5fcd4294fc8c9da9d8f62e40c48','{\"request_id\":\"d19773cd-aef2-436f-a590-348913b75a66\",\"result\":107,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('d258ef1d-3255-4c59-a866-dc25ff9c66ae','47b0b33f9bbcf3ed1450f99d61ea0f959bb3caaa6c83cdaf032315bce53abc92','{\"request_id\":\"d258ef1d-3255-4c59-a866-dc25ff9c66ae\",\"result\":382,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('d33808d7-e0ad-49a3-ac42-e239f57eb3f8','0609453fb9c1efc4bdd88392f275a23fcd4392cb69d6a8d7db0a5b398c8ba704','{\"request_id\":\"d33808d7-e0ad-49a3-ac42-e239f57eb3f8\",\"result\":266,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('d46d6477-8d01-434d-810c-c47b4245614f','9edcb2bc61acc826b31d81c1b193fb4be5a9037753ac6ca6ace9b3e4f00f4c94','{\"request_id\":\"d46d6477-8d01-434d-810c-c47b4245614f\",\"result\":265,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('d4f5ef56-efab-4e78-8850-bfbcc443af85','d04d8ad55d486e337deb329d550b68e476e6ed19de60f3db7da0cf63269f6917','{\"request_id\":\"d4f5ef56-efab-4e78-8850-bfbcc443af85\",\"result\":100,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('d524cca6-b188-4224-877b-ab358590275f','29188dea138c47230cbabda5a008e43cb576d0ecbcc8f7b20a8e9116906bb665','{\"request_id\":\"d524cca6-b188-4224-877b-ab358590275f\",\"result\":75,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('d62888e2-d9a4-46b4-92c6-3173d57e9432','0767ff636ccb0371eae347ea52be25e4cb2f491db4ab234efabb1a9894215726','{\"request_id\":\"d62888e2-d9a4-46b4-92c6-3173d57e9432\",\"result\":351,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('d65cdf4a-19aa-4bd4-ab5d-71a709d75196','ad9a534821d45f7d98eb31c8b1f76e6ddb7d0e9421d9c728cca71fd1f0498f0a','{\"request_id\":\"d65cdf4a-19aa-4bd4-ab5d-71a709d75196\",\"result\":267,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('da2677aa-fb34-4e01-98b3-740dbd661549','6228e55b961f57ae60bdbd338e9942be5b75d909e1170356c1549081b7365c59','{\"request_id\":\"da2677aa-fb34-4e01-98b3-740dbd661549\",\"result\":141,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('da28695e-bbb9-495a-af52-400dfe121475','df4c36c5b77701d38143100566bf2b8ddf19021d8764016b85b254895d1ce9a5','{\"request_id\":\"da28695e-bbb9-495a-af52-400dfe121475\",\"result\":13,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('da7d64c4-a179-47ff-adcd-46172103f96f','25024ac6dc71e8c8b147ea3262a507f8481f4024a1289f7f05835205425f39c3','{\"request_id\":\"da7d64c4-a179-47ff-adcd-46172103f96f\",\"result\":257,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('da88f532-b6fc-42ba-a49e-778da82656eb','bd6b5f5f49ffab545cba223b8382a2e2862da38cc71f4253dfaf4b9405689035','{\"request_id\":\"da88f532-b6fc-42ba-a49e-778da82656eb\",\"result\":253,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('daa9ac07-d732-4ae7-9dcd-c30f57c63ce3','441b268013663129df9cb26fc8cfba517fd533a8c8b922838637a9ca6dac9201','{\"request_id\":\"daa9ac07-d732-4ae7-9dcd-c30f57c63ce3\",\"result\":196,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('dac32f8c-e6d7-4e6b-a87e-9f4825aaf307','be8c3fcc4da125316718d92abee8fab4e9a559dbfb3e2156fd545ae6f09644f4','{\"request_id\":\"dac32f8c-e6d7-4e6b-a87e-9f4825aaf307\",\"result\":254,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('dac33a74-d75e-4756-a2f1-f940de674547','b78a18eba8675513429c64c402a53ace4de1ad0ef01870afcf0f29ab69411b03','{\"request_id\":\"dac33a74-d75e-4756-a2f1-f940de674547\",\"result\":15,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('db5fd52b-753d-47f6-abaa-5889440b51a6','9553202406288067d523ad6acf6861174045e86129d8e7802c9163f6ce6eaead','{\"request_id\":\"db5fd52b-753d-47f6-abaa-5889440b51a6\",\"result\":327,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('dbbf3aa5-74ce-437b-bf18-a1842a095354','5718f8fde8d14422b36ac96a0e70d047aad8c1fad5e58238b68a0f61d09c0e2a','{\"request_id\":\"dbbf3aa5-74ce-437b-bf18-a1842a095354\",\"result\":2,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('dbc58e0e-4959-4bcb-a6d2-6b3a43ee481f','a8ed5f6d221fab7d450b0e0fa0998d5c583a3c68c6da65671b8ec42a68308847','{\"request_id\":\"dbc58e0e-4959-4bcb-a6d2-6b3a43ee481f\",\"result\":2,\"message\":\"操作成功\"}',1,'2026-11-11 00:33:02'),('dbf2f367-aaf7-4e94-9344-ed3c2a40c8cf','f4ed8c9bb356785f268f16459705308e3e9c1f9fa052f21945e0c84cf058c670','{\"request_id\":\"dbf2f367-aaf7-4e94-9344-ed3c2a40c8cf\",\"result\":85,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('dc02c7d3-fff7-4efb-aa27-a2074151b4fe','a2e416bc890aa8ed2f41f8128528842c1afaac7bf65ddf9cc2f0ad9fbfed1522','{\"request_id\":\"dc02c7d3-fff7-4efb-aa27-a2074151b4fe\",\"result\":202,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('dcdffa99-4440-40c2-821c-bcd0a5168967','72e960cb1704f97eb30ac848616901f82bcaba195834711582066eec1839c38f','{\"request_id\":\"dcdffa99-4440-40c2-821c-bcd0a5168967\",\"result\":27,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('dd29bc75-cdd6-4f70-b916-0f193b8d2e37','351f89d2ca979438cc8e3a97ae6061dfcbc0380e9426f8f80c1a7e4385d2094c','{\"request_id\":\"dd29bc75-cdd6-4f70-b916-0f193b8d2e37\",\"result\":332,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('df887039-99ab-43ff-a593-8d7785ce83e5','a5b9273d320511e53f952179d564f94cd87685408b147cc8037069eb32f2c377','{\"request_id\":\"df887039-99ab-43ff-a593-8d7785ce83e5\",\"result\":315,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('df908e02-3465-4b79-b975-0dc1a5df26e4','e3a4c62dbc0294bce3f38358df1857846785da9c898d8e87e7baf68602008484','{\"request_id\":\"df908e02-3465-4b79-b975-0dc1a5df26e4\",\"result\":153,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('e046c56f-919e-46f9-b170-b0cc5d7ac593','bc68b2ed6633af04a93aabdf1616fd62986a7b56900836836aa7fa4d67721b02','{\"request_id\":\"e046c56f-919e-46f9-b170-b0cc5d7ac593\",\"result\":111,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('e083d647-87e5-4ec9-bc6e-3221c1950b23','00d615fd08a3410e71c1afb959db0e7f2f1b6b00fba45d8fa0534d06b838ba65','{\"request_id\":\"e083d647-87e5-4ec9-bc6e-3221c1950b23\",\"result\":60,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('e1dfd9e1-f344-4f25-ac18-d172d23cc17c','9d7d86af9945d615cfe4e74efcd2613440cd9844ecf0f1a26aace5b541180320','{\"request_id\":\"e1dfd9e1-f344-4f25-ac18-d172d23cc17c\",\"result\":135,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('e24178fb-98bd-4ffd-a1d1-437c494e683a','972b825676450e97fe570a7abf9a7cb92434c41be79e1c8734f285f286a56113','{\"request_id\":\"e24178fb-98bd-4ffd-a1d1-437c494e683a\",\"result\":191,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('e393b389-20b0-4f8a-a6bf-41b61c38da5c','6cd5f66277e64bf0a1346151669243cdb4c3bd0981d4e5e6cd115bbb474035ff','{\"request_id\":\"e393b389-20b0-4f8a-a6bf-41b61c38da5c\",\"result\":140,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('e4fa4df3-803a-440c-b54e-cc75cfda86d8','91f32428653719edd0d61c33758b67b381895cec498e74375a0dacd03dca8a1b','{\"request_id\":\"e4fa4df3-803a-440c-b54e-cc75cfda86d8\",\"result\":12,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:30'),('e522492a-25fc-4a48-9866-70f76715a1c7','cefcfd1b6883864712880712fab9732ef80d61cdc109393f97e1583b5390a621','{\"request_id\":\"e522492a-25fc-4a48-9866-70f76715a1c7\",\"result\":373,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('e55171b6-43e1-4bb3-8794-bc506187121b','8636cd0557b9e374f8b309842b76e7e8422c5321823be2ef3eea0f68103a9e3b','{\"request_id\":\"e55171b6-43e1-4bb3-8794-bc506187121b\",\"result\":172,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('e5c52afd-76ca-4d64-9a09-73829dee26d0','ee4ac41cf4b8c2a5ba1f8003fcf527e61daacc18fa8fa3a4c293a5e4ddf6c850','{\"request_id\":\"e5c52afd-76ca-4d64-9a09-73829dee26d0\",\"result\":333,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('e6aa473f-0446-4329-aba8-2b308fe652de','584af9ce212bae3ea7655546f0ba242f7d23bce444c071612fe4a21332759694','{\"request_id\":\"e6aa473f-0446-4329-aba8-2b308fe652de\",\"result\":129,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('e6d24bd2-04b1-479d-a801-7f329db2ed5c','affd872d3c2736b0bdd6ce9aa2c773bf3b067bff2e5f332313d0489699f61bbf','{\"request_id\":\"e6d24bd2-04b1-479d-a801-7f329db2ed5c\",\"result\":318,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('e735dda7-99c8-47c9-bfc2-c84e6557aa9f','2041510a66ef29e5edbac305fab298f7be73e141200373cacc54dfc87af94a8b','{\"request_id\":\"e735dda7-99c8-47c9-bfc2-c84e6557aa9f\",\"result\":78,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('e750a911-249a-47f4-882a-c83bef0a94b1','01d4f051c53ea291fb9e6fc3f1d10facae2470df34cf709e67a9d7e6bcc0c3a7','{\"request_id\":\"e750a911-249a-47f4-882a-c83bef0a94b1\",\"result\":45,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('e7554943-4bbd-4eaa-bc70-0cd959211a54','00658afe4a44106ac94a269951c5b909ec533d16d10871974b40d2cf0c2f6eac','{\"request_id\":\"e7554943-4bbd-4eaa-bc70-0cd959211a54\",\"result\":130,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('e800c1c4-6783-4955-b0b8-27da22b8b914','ec333adab95a46aa1225bce3e9a4c244f8d6ca2bbd145f3c0cf88e4cb2983e4b','{\"request_id\":\"e800c1c4-6783-4955-b0b8-27da22b8b914\",\"result\":40,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('e8ae7880-e445-4f86-aa1b-972bce3b48b6','22687082115d888137b92045ea80b01ec757bf57dc8e2bebc14a9c2718d326d8','{\"request_id\":\"e8ae7880-e445-4f86-aa1b-972bce3b48b6\",\"result\":246,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('ea3a2f2c-8f82-4dda-898c-8f9bc92d04d5','aa8f27268804b4c4eefc7ca276caf79e80c7c5a003141546572024385bf25e20','{\"request_id\":\"ea3a2f2c-8f82-4dda-898c-8f9bc92d04d5\",\"result\":71,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('eb07d548-a248-42d3-9e66-9122d9dc733a','3821bf9730a1d6bc6a3a711b90619a0da1eca59552141b1ccd7f994fcbea23c0','{\"request_id\":\"eb07d548-a248-42d3-9e66-9122d9dc733a\",\"result\":329,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('ec258125-b105-4657-acab-d0c7efbfeb3b','27dce893a0ea188a29256937dd08c2db7de72c5102baf653c8535f395a153221','{\"request_id\":\"ec258125-b105-4657-acab-d0c7efbfeb3b\",\"result\":245,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('ec515651-ceac-4a94-ad6a-1a40bdc0dd23','c62471158c93de727fda92f71c2e556efde5592cd4f51303234bde24c1460fa3','{\"request_id\":\"ec515651-ceac-4a94-ad6a-1a40bdc0dd23\",\"result\":204,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('ed651577-eaa9-4905-ad87-b2d392ca4c19','13005835454afdd3fbd0cde284b82b083060766f5276f0054d904ae89c2eff35','{\"request_id\":\"ed651577-eaa9-4905-ad87-b2d392ca4c19\",\"result\":312,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('ed787d32-dcba-4c1b-95e3-7c47e8382171','e5a9826d45ea53be9ee033f5b9278a5f4de8a524f076eb52b67bd414c5d59c9f','{\"message\":\"操作成功\",\"result\":2,\"request_id\":\"ed787d32-dcba-4c1b-95e3-7c47e8382171\"}',1,'2026-11-11 15:54:31'),('eee2165b-3f8a-4ed6-b9db-8b8be95d392f','204d10bff174a904d24beb386427699055862d2c81d6bd1203e94638405a0742','{\"request_id\":\"eee2165b-3f8a-4ed6-b9db-8b8be95d392f\",\"result\":176,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('ef17e23e-6c85-4680-9050-bfc04d61df35','7cd7c5502114571ff206569dcc4ae990454fae9087aed756eaaad9a4a70501e5','{\"request_id\":\"ef17e23e-6c85-4680-9050-bfc04d61df35\",\"result\":248,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('f10add23-f4a6-43bc-ab6e-da71c6d28fa8','51726efe3f063b027ff16039b54a3f249be4c5e8dbe0391e03e6ab6dad7de43a','{\"request_id\":\"f10add23-f4a6-43bc-ab6e-da71c6d28fa8\",\"result\":30,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('f3852a1d-d57b-4b68-8b1e-5ebdafb387af','3118d7ec8b8c49c32c1a96ff857a58e3a824b550e92093da04df334f0b7f57e0','{\"request_id\":\"f3852a1d-d57b-4b68-8b1e-5ebdafb387af\",\"result\":366,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('f494ea3e-39e3-4c81-a5d8-8095ca45f275','ec032f927fdf10b830941c52d2776191ae99684d5a04077efd3148c34f904af6','{\"request_id\":\"f494ea3e-39e3-4c81-a5d8-8095ca45f275\",\"result\":177,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('f5541f56-4c7b-4a11-83bf-d27a2f496576','b10686c21e86684e8c5c7c192f2177b13a29b539d83329260ccc0844d08dbd25','{\"message\":\"操作成功\",\"result\":4,\"request_id\":\"f5541f56-4c7b-4a11-83bf-d27a2f496576\"}',1,'2026-11-11 15:54:32'),('f60b5ad1-decb-46a6-8c0c-c1f91701545a','ad2eee0328e97649412ba1e8259e258e0ad01886f387688db93bae42b3d6c3fe','{\"request_id\":\"f60b5ad1-decb-46a6-8c0c-c1f91701545a\",\"result\":19,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('f664d7ef-e103-4203-a25b-ef23b0781963','890c408103858e1ac8de85b422c749ccfcc0d5271ad0175fafd6a48ba0177388','{\"request_id\":\"f664d7ef-e103-4203-a25b-ef23b0781963\",\"result\":273,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('f6cc5760-852f-4671-a993-8e06c87ea542','22a1289ef230fe6212bfcd101ef163c1e95c67b5de43d58025738371446b9b22','{\"request_id\":\"f6cc5760-852f-4671-a993-8e06c87ea542\",\"result\":49,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('f7daa27f-b5b5-432f-811d-27243797597c','1c139c1b8438187f1fd37416c2a8ba159c224c380088de4519e1618625b691ec','{\"request_id\":\"f7daa27f-b5b5-432f-811d-27243797597c\",\"result\":291,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('f8183924-a91e-4cbd-9bb9-1228eed74217','77a1c396bcb30c1701649e050cc355f7ccaf50962a59ae518f6314a35bb41ce9','{\"request_id\":\"f8183924-a91e-4cbd-9bb9-1228eed74217\",\"result\":83,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('f85b88a1-d743-4389-b28b-4037a71b01ee','ea25fb76d3fdf5337b29fd83ba92875b454b121f2edbd9ef163c8734ebdade78','{\"message\":\"操作成功\",\"result\":4,\"request_id\":\"f85b88a1-d743-4389-b28b-4037a71b01ee\"}',4,'2026-11-11 15:54:26'),('f8f87887-814e-469d-911d-04d559fa09ee','7495e1bb197483dc5fc65afadd9263320d2eb89094ef282b53451a2ab41f6042','{\"request_id\":\"f8f87887-814e-469d-911d-04d559fa09ee\",\"result\":322,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('fa9c81ab-4eb9-495e-a4be-bd7e67243699','98f4cbd1cbbdaca6aec967c666d107cb8df6fb9c3d707c3ba0de56b67cef9745','{\"request_id\":\"fa9c81ab-4eb9-495e-a4be-bd7e67243699\",\"result\":47,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('fad26155-effe-4c95-bcf2-f3668da63c11','c22bade34b21887344a80f488296668eab6899893a05cc9c1b8eb6c6964b947a','{\"request_id\":\"fad26155-effe-4c95-bcf2-f3668da63c11\",\"result\":302,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('fbca3c09-7725-4c2f-a45c-a89cbf170876','9c55205fb5de6dbb7dcdd9d7300a2098a57cb3e82a9c3c8c2eeb82e2c37a012a','{\"request_id\":\"fbca3c09-7725-4c2f-a45c-a89cbf170876\",\"result\":269,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('fc8d5c2c-8f1d-4a21-a0a2-0fdf83368656','84bc12af1ba384bfebb1a842c44d096798496947a669fe798b7b93f134150020','{\"request_id\":\"fc8d5c2c-8f1d-4a21-a0a2-0fdf83368656\",\"result\":43,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('fc9e665a-cd61-4743-aa42-258927d5b92a','4a3ae1776afe395c62c6e4a4417811a422ce92c7842e97bb7d9501c1409dd952','{\"request_id\":\"fc9e665a-cd61-4743-aa42-258927d5b92a\",\"result\":166,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('fd7a242e-d01c-4d6e-92f0-e2283ba645f2','e726358c9bacf9ae4773e92da0405d3ba2171f82b5bf6b398ce9c67e41d76618','{\"request_id\":\"fd7a242e-d01c-4d6e-92f0-e2283ba645f2\",\"result\":306,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('fdabdb7a-0781-4376-8ac1-b44e18515c5b','8303a8a3a65f94153e4830141efae986c47e6aad3bd1063ad2ceaec8c71c9e3e','{\"request_id\":\"fdabdb7a-0781-4376-8ac1-b44e18515c5b\",\"result\":297,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:32'),('fdfffbcd-0556-418c-bfa7-a84b41a2b54d','37caf7a0ac0416833721e553d52802e663d93e1f285c981efe8f7d30a2f098b7','{\"request_id\":\"fdfffbcd-0556-418c-bfa7-a84b41a2b54d\",\"result\":127,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('fe45b576-5203-4206-8ab7-5897107a6130','d980d0cafba98d7c22cb6681c15cb9eebec845c11b90ba8a2a72084eff6cb86a','{\"request_id\":\"fe45b576-5203-4206-8ab7-5897107a6130\",\"result\":33,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('fe6f3375-6be7-4164-afa9-c1ef5728731c','17df5cc712d628c4f8acb95916cd727198c3dd396fe0013e4daaa4b4eb175b6f','{\"request_id\":\"fe6f3375-6be7-4164-afa9-c1ef5728731c\",\"result\":137,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('fe7cc37f-9d58-456c-a361-1497e3a8cdbf','3c6cc1c5ec52deae2a5fd90da373f7eaad5bb1850a1fe37fc9ec4dc01fbc1bb1','{\"request_id\":\"fe7cc37f-9d58-456c-a361-1497e3a8cdbf\",\"result\":124,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31'),('fe8a8c1b-bd8b-4ea2-8cf2-6506e9bb6107','b06e1c97455589d1d1dc99f0836dc5732a8f10e33132dc448fb8d6e6dd79de48','{\"request_id\":\"fe8a8c1b-bd8b-4ea2-8cf2-6506e9bb6107\",\"result\":187,\"message\":\"操作成功\"}',1,'2026-11-10 22:14:31');
/*!40000 ALTER TABLE `request_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salary_result`
--

DROP TABLE IF EXISTS `salary_result`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `salary_result` (
  `result_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `period_key` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rule_version` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `workload` json NOT NULL,
  `base_pay` decimal(12,2) NOT NULL,
  `bonus` decimal(12,2) NOT NULL,
  `approved_by` int NOT NULL,
  PRIMARY KEY (`result_id`),
  UNIQUE KEY `employee_id` (`employee_id`,`period_key`),
  KEY `approved_by` (`approved_by`),
  CONSTRAINT `salary_result_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `salary_result_ibfk_2` FOREIGN KEY (`approved_by`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salary_result`
--

LOCK TABLES `salary_result` WRITE;
/*!40000 ALTER TABLE `salary_result` DISABLE KEYS */;
/*!40000 ALTER TABLE `salary_result` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `salary_no_update` BEFORE UPDATE ON `salary_result` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Approved salary snapshots are immutable'; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `salary_no_delete` BEFORE DELETE ON `salary_result` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Approved salary snapshots cannot be deleted'; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `shift`
--

DROP TABLE IF EXISTS `shift`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shift` (
  `shift_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `store_id` int NOT NULL,
  `shift_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `shift_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '正常',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`shift_id`),
  UNIQUE KEY `employee_id` (`employee_id`,`shift_date`),
  KEY `store_id` (`store_id`),
  CONSTRAINT `shift_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `shift_ibfk_2` FOREIGN KEY (`store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `shift_chk_1` CHECK (((`start_time` >= _utf8mb4'08:00:00') and (`end_time` <= _utf8mb4'22:00:00') and (`start_time` < `end_time`)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shift`
--

LOCK TABLES `shift` WRITE;
/*!40000 ALTER TABLE `shift` DISABLE KEYS */;
/*!40000 ALTER TABLE `shift` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shift_request`
--

DROP TABLE IF EXISTS `shift_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shift_request` (
  `request_id` int NOT NULL AUTO_INCREMENT,
  `shift_id` int NOT NULL,
  `applicant_id` int NOT NULL,
  `other_shift_id` int DEFAULT NULL,
  `target_employee_id` int DEFAULT NULL,
  `change_spec` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `approver_id` int DEFAULT NULL,
  `decision` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '待审批',
  `decided_at` datetime DEFAULT NULL,
  `decision_note` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`request_id`),
  KEY `shift_id` (`shift_id`),
  KEY `applicant_id` (`applicant_id`),
  KEY `other_shift_id` (`other_shift_id`),
  KEY `target_employee_id` (`target_employee_id`),
  KEY `approver_id` (`approver_id`),
  CONSTRAINT `shift_request_ibfk_1` FOREIGN KEY (`shift_id`) REFERENCES `shift` (`shift_id`),
  CONSTRAINT `shift_request_ibfk_2` FOREIGN KEY (`applicant_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `shift_request_ibfk_3` FOREIGN KEY (`other_shift_id`) REFERENCES `shift` (`shift_id`),
  CONSTRAINT `shift_request_ibfk_4` FOREIGN KEY (`target_employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `shift_request_ibfk_5` FOREIGN KEY (`approver_id`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shift_request`
--

LOCK TABLES `shift_request` WRITE;
/*!40000 ALTER TABLE `shift_request` DISABLE KEYS */;
/*!40000 ALTER TABLE `shift_request` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skill_level`
--

DROP TABLE IF EXISTS `skill_level`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `skill_level` (
  `skill_id` tinyint NOT NULL,
  `skill_name` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`skill_id`),
  UNIQUE KEY `skill_name` (`skill_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skill_level`
--

LOCK TABLES `skill_level` WRITE;
/*!40000 ALTER TABLE `skill_level` DISABLE KEYS */;
INSERT INTO `skill_level` VALUES (1,'初级','初次接触或基础滑行',1),(2,'中级','熟练转弯与控制',2),(3,'高级','复杂雪道',3),(4,'专家+','专业级',4);
/*!40000 ALTER TABLE `skill_level` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stocktake`
--

DROP TABLE IF EXISTS `stocktake`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stocktake` (
  `stocktake_id` int NOT NULL AUTO_INCREMENT,
  `stocktake_no` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_id` int NOT NULL,
  `stocktake_date` date NOT NULL,
  `operator_id` int NOT NULL,
  `equipment_id` int NOT NULL,
  `system_qty` int NOT NULL,
  `actual_qty` int NOT NULL,
  `profit_qty` int NOT NULL,
  `loss_qty` int NOT NULL,
  `handle_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '待处理',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `snapshot_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `snapshot_state` json DEFAULT NULL,
  PRIMARY KEY (`stocktake_id`),
  UNIQUE KEY `stocktake_no` (`stocktake_no`,`equipment_id`),
  KEY `store_id` (`store_id`),
  KEY `operator_id` (`operator_id`),
  KEY `equipment_id` (`equipment_id`),
  CONSTRAINT `stocktake_ibfk_1` FOREIGN KEY (`store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `stocktake_ibfk_2` FOREIGN KEY (`operator_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `stocktake_ibfk_3` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`),
  CONSTRAINT `stocktake_chk_1` CHECK (((`system_qty` in (0,1)) and (`actual_qty` in (0,1))))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stocktake`
--

LOCK TABLES `stocktake` WRITE;
/*!40000 ALTER TABLE `stocktake` DISABLE KEYS */;
/*!40000 ALTER TABLE `stocktake` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `store`
--

DROP TABLE IF EXISTS `store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `store` (
  `store_id` int NOT NULL AUTO_INCREMENT,
  `store_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `resort_area` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_main_store` tinyint NOT NULL DEFAULT '0',
  `peak_staff_base` int NOT NULL DEFAULT '15',
  `offpeak_staff_base` int NOT NULL DEFAULT '2',
  `open_time` time NOT NULL DEFAULT '08:00:00',
  `close_time` time NOT NULL DEFAULT '22:00:00',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '营业中',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`store_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `store`
--

LOCK TABLES `store` WRITE;
/*!40000 ALTER TABLE `store` DISABLE KEYS */;
INSERT INTO `store` VALUES (1,'BSR 东店','度假区东侧服务中心',NULL,'BSR 滑雪度假区',1,15,2,'08:00:00','22:00:00','营业中','2026-11-10 18:35:56',NULL),(2,'BSR 西店','度假区西侧服务中心',NULL,'BSR 滑雪度假区',0,15,2,'08:00:00','22:00:00','营业中','2026-11-10 18:35:56',NULL);
/*!40000 ALTER TABLE `store` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`bsr_migrate`@`localhost`*/ /*!50003 TRIGGER `store_updated_timestamp` BEFORE UPDATE ON `store` FOR EACH ROW BEGIN SET NEW.updated_at=CURRENT_TIMESTAMP; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `supplier`
--

DROP TABLE IF EXISTS `supplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier` (
  `supplier_id` int NOT NULL AUTO_INCREMENT,
  `supplier_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cooperation_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '合作中',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`supplier_id`),
  UNIQUE KEY `supplier_name` (`supplier_name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supplier`
--

LOCK TABLES `supplier` WRITE;
/*!40000 ALTER TABLE `supplier` DISABLE KEYS */;
INSERT INTO `supplier` VALUES (1,'雪山装备供应商','演示供应商',NULL,NULL,NULL,'合作中','2026-11-10 18:35:56');
/*!40000 ALTER TABLE `supplier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transfer`
--

DROP TABLE IF EXISTS `transfer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transfer` (
  `transfer_id` int NOT NULL AUTO_INCREMENT,
  `transfer_no` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `equipment_id` int NOT NULL,
  `from_store_id` int NOT NULL,
  `to_store_id` int NOT NULL,
  `operator_id` int NOT NULL,
  `transfer_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `approve_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '待审批',
  `approved_by` int DEFAULT NULL,
  `received_at` datetime DEFAULT NULL,
  `received_by` int DEFAULT NULL,
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`transfer_id`),
  UNIQUE KEY `transfer_no` (`transfer_no`),
  KEY `equipment_id` (`equipment_id`),
  KEY `from_store_id` (`from_store_id`),
  KEY `to_store_id` (`to_store_id`),
  KEY `operator_id` (`operator_id`),
  KEY `approved_by` (`approved_by`),
  KEY `received_by` (`received_by`),
  CONSTRAINT `transfer_ibfk_1` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`),
  CONSTRAINT `transfer_ibfk_2` FOREIGN KEY (`from_store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `transfer_ibfk_3` FOREIGN KEY (`to_store_id`) REFERENCES `store` (`store_id`),
  CONSTRAINT `transfer_ibfk_4` FOREIGN KEY (`operator_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `transfer_ibfk_5` FOREIGN KEY (`approved_by`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `transfer_ibfk_6` FOREIGN KEY (`received_by`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `transfer_chk_1` CHECK ((`from_store_id` <> `to_store_id`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transfer`
--

LOCK TABLES `transfer` WRITE;
/*!40000 ALTER TABLE `transfer` DISABLE KEYS */;
/*!40000 ALTER TABLE `transfer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'bsr_system'
--

--
-- Dumping routines for database 'bsr_system'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-11 16:10:33


-- BSR rolling booking calendar bootstrap
-- MySQL 8: open the next 90 calendar days in each operating store.
-- Existing time slots, capacities and reservation counts remain unchanged.
SET @bsr_previous_time_zone = @@SESSION.time_zone;
SET SESSION time_zone = '+08:00';
INSERT IGNORE INTO booking_capacity (store_id, start_at, capacity)
WITH RECURSIVE
  bsr_days(n) AS (SELECT 0 UNION ALL SELECT n + 1 FROM bsr_days WHERE n < 89),
  bsr_steps(n) AS (SELECT 0 UNION ALL SELECT n + 1 FROM bsr_steps WHERE n < 47)
SELECT s.store_id,
       TIMESTAMP(DATE_ADD(CURRENT_DATE, INTERVAL d.n DAY), ADDTIME(s.open_time, SEC_TO_TIME(t.n * 1800))),
       5
FROM store s CROSS JOIN bsr_days d CROSS JOIN bsr_steps t
WHERE s.status = '营业中'
  AND ADDTIME(s.open_time, SEC_TO_TIME(t.n * 1800)) < s.close_time
  AND TIMESTAMP(DATE_ADD(CURRENT_DATE, INTERVAL d.n DAY), ADDTIME(s.open_time, SEC_TO_TIME(t.n * 1800))) > CURRENT_TIMESTAMP;
SET SESSION time_zone = @bsr_previous_time_zone;
