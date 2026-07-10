CREATE DATABASE  IF NOT EXISTS `taxi_online` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `taxi_online`;
-- MySQL dump 10.13  Distrib 8.0.26, for Win64 (x86_64)
--
-- Host: localhost    Database: taxi_online
-- ------------------------------------------------------
-- Server version	8.0.26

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
-- Table structure for table `auto`
--

DROP TABLE IF EXISTS `auto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auto` (
  `auto_id` int NOT NULL AUTO_INCREMENT,
  `auto_tag` int DEFAULT NULL,
  `auto_model` varchar(45) DEFAULT NULL,
  `auto_color` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`auto_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auto`
--

LOCK TABLES `auto` WRITE;
/*!40000 ALTER TABLE `auto` DISABLE KEYS */;
/*!40000 ALTER TABLE `auto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `driver`
--

DROP TABLE IF EXISTS `driver`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `driver` (
  `driver_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `national_code` varchar(10) NOT NULL,
  `driver_gender` enum('male','female') NOT NULL,
  `driver_birthdate` varchar(45) NOT NULL,
  `phone_number` varchar(14) NOT NULL,
  `driver_balance` int NOT NULL,
  `auto_id` int DEFAULT NULL,
  `driver_status` enum('WAITING','DOING') NOT NULL DEFAULT 'WAITING',
  `latitude` int NOT NULL,
  `longitude` int NOT NULL,
  PRIMARY KEY (`driver_id`),
  UNIQUE KEY `national_code_UNIQUE` (`national_code`),
  KEY `auto_fk_idx` (`auto_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `driver`
--

LOCK TABLES `driver` WRITE;
/*!40000 ALTER TABLE `driver` DISABLE KEYS */;
INSERT INTO `driver` VALUES (1,'mohsen','mahani','123456789','male','1368-4-4','919111111',50,NULL,'WAITING',8056,34567),(2,'helloName','helloFamily','1239857463','male','1348-8-8','09123654826',50,NULL,'WAITING',1000,45656),(4,'ali','mohammadi','1587489653','male','1357-8-9','09123333333',50,NULL,'WAITING',2000,4032),(5,'mahsa','rohani','5478965823','female','1343-5-26','09108888888',80,NULL,'WAITING',5000,3980),(6,'lksjdf','skdfjhk','1548565235','male','1375-10-21','09192222222',50,NULL,'WAITING',59098,4098),(7,'reza','akbari','1234569468','male','1351-06-05','09123171534',45000,NULL,'WAITING',1279,3456),(8,'ali','keshavarz','0481330631','male','1384-01-04','09334560745',25000,NULL,'WAITING',1560,5789),(9,'mahdi','eru','0481330765','male','1345-03-05','09124525654',2418,NULL,'WAITING',950,2);
/*!40000 ALTER TABLE `driver` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `passenger`
--

DROP TABLE IF EXISTS `passenger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `passenger` (
  `passenger_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `national_code` varchar(10) NOT NULL,
  `gender` enum('male','female') NOT NULL,
  `birth_date` varchar(45) NOT NULL,
  `balance` int NOT NULL,
  `phone_number` varchar(14) NOT NULL,
  `passenger_status` enum('ATTEND','NOTATTEND') NOT NULL DEFAULT 'NOTATTEND',
  PRIMARY KEY (`passenger_id`),
  UNIQUE KEY `passenger_id_UNIQUE` (`passenger_id`),
  UNIQUE KEY `national_code_UNIQUE` (`national_code`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passenger`
--

LOCK TABLES `passenger` WRITE;
/*!40000 ALTER TABLE `passenger` DISABLE KEYS */;
INSERT INTO `passenger` VALUES (1,'mahshid','razavi','1487548965','female','1380-05-07',40,'09125558887','NOTATTEND'),(2,'amir','mahmoodi','2589657485','male','1380-05-09',80,'09123332221','NOTATTEND'),(3,'mohammad','mohammadi','8574968234','male','1381-09-01',80,'09192221111','NOTATTEND'),(4,'narges','razi','1234567891','female','1384-04-12',45000,'09191160680','NOTATTEND'),(5,'raha','dibayi','0481330631','female','3265-04-02',3500,'09123171535','NOTATTEND'),(6,'wida','etiy','9876543','male','1367-02-02',35600,'09133171543','NOTATTEND');
/*!40000 ALTER TABLE `passenger` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trip`
--

DROP TABLE IF EXISTS `trip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trip` (
  `trip_id` int NOT NULL AUTO_INCREMENT,
  `latitude_origin` int NOT NULL,
  `longitude_origin` int NOT NULL,
  `latitude_destination` int NOT NULL,
  `longitude_destination` int NOT NULL,
  `Payment_status` enum('CASH','ACCOUNTBALANCE') NOT NULL DEFAULT 'CASH',
  `travel_status` enum('DOING','END','NOT_START') NOT NULL DEFAULT 'NOT_START',
  `passenger_id` int NOT NULL,
  `driver_id` int NOT NULL,
  `travel_cost` int NOT NULL,
  `costPay` enum('YES','NO') NOT NULL DEFAULT 'NO',
  PRIMARY KEY (`trip_id`),
  KEY `passenger_fk_idx` (`passenger_id`),
  KEY `driver_fk_idx` (`driver_id`),
  CONSTRAINT `driver_fk` FOREIGN KEY (`driver_id`) REFERENCES `driver` (`driver_id`),
  CONSTRAINT `passenger_fk` FOREIGN KEY (`passenger_id`) REFERENCES `passenger` (`passenger_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trip`
--

LOCK TABLES `trip` WRITE;
/*!40000 ALTER TABLE `trip` DISABLE KEYS */;
INSERT INTO `trip` VALUES (6,180,450,950,2,'CASH','END',3,9,10,'YES');
/*!40000 ALTER TABLE `trip` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'taxi_online'
--

--
-- Dumping routines for database 'taxi_online'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2021-10-17 15:30:06
