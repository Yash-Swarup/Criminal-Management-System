-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: localhost    Database: criminal_management
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Table structure for table `case_details`
--

DROP TABLE IF EXISTS `case_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `case_details` (
  `Case_ID` int NOT NULL,
  `Case_Description` text,
  `Case_Status` varchar(50) DEFAULT NULL,
  `Date_Open` date DEFAULT NULL,
  `Date_Close` date DEFAULT NULL,
  PRIMARY KEY (`Case_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `case_details`
--

LOCK TABLES `case_details` WRITE;
/*!40000 ALTER TABLE `case_details` DISABLE KEYS */;
INSERT INTO `case_details` VALUES (1,'Robbery involving armed criminals at a local store','Open','2023-03-16',NULL),(2,'Investigation of fraudulent transactions involving bank accounts','Closed','2023-05-21','2023-07-01'),(5,'Murder','Open','2024-11-11','2024-11-13'),(104,'Murder','Open','2024-11-10','2024-11-12'),(1002,'Robbery','Open','2024-11-14','2024-11-14');
/*!40000 ALTER TABLE `case_details` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `before_insert_case_details` BEFORE INSERT ON `case_details` FOR EACH ROW BEGIN
    DECLARE case_exists INT;
    SET case_exists = (SELECT COUNT(*) FROM case_details WHERE Case_ID = NEW.Case_ID);
    
    IF case_exists > 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Case ID already exists';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `court_hearing`
--

DROP TABLE IF EXISTS `court_hearing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `court_hearing` (
  `Hearing_ID` int NOT NULL,
  `Case_ID` int DEFAULT NULL,
  `Hearing_Date` date DEFAULT NULL,
  `Verdict` text,
  PRIMARY KEY (`Hearing_ID`),
  KEY `Case_ID` (`Case_ID`),
  CONSTRAINT `court_hearing_ibfk_1` FOREIGN KEY (`Case_ID`) REFERENCES `case_details` (`Case_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `court_hearing`
--

LOCK TABLES `court_hearing` WRITE;
/*!40000 ALTER TABLE `court_hearing` DISABLE KEYS */;
INSERT INTO `court_hearing` VALUES (1,1,'2024-01-15','Pending'),(2,2,'2023-07-10','Guilty');
/*!40000 ALTER TABLE `court_hearing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `crime`
--

DROP TABLE IF EXISTS `crime`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crime` (
  `crime_id` int NOT NULL AUTO_INCREMENT,
  `criminal_id` int DEFAULT NULL,
  `crime_type` varchar(255) DEFAULT NULL,
  `crime_date` date DEFAULT NULL,
  PRIMARY KEY (`crime_id`),
  KEY `criminal_id` (`criminal_id`),
  CONSTRAINT `crime_ibfk_1` FOREIGN KEY (`criminal_id`) REFERENCES `criminal` (`Case_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crime`
--

LOCK TABLES `crime` WRITE;
/*!40000 ALTER TABLE `crime` DISABLE KEYS */;
INSERT INTO `crime` VALUES (1,1,'Robbery','2023-01-15'),(2,2,'Fraud','2022-10-25'),(3,3,'Assault','2023-04-18'),(4,4,'Theft','2021-06-10'),(5,5,'Human Trafficking','2024-11-09');
/*!40000 ALTER TABLE `crime` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `criminal`
--

DROP TABLE IF EXISTS `criminal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `criminal` (
  `Case_id` int NOT NULL AUTO_INCREMENT,
  `Criminal_no` int DEFAULT NULL,
  `Criminal_name` varchar(255) DEFAULT NULL,
  `Nick_name` varchar(255) DEFAULT NULL,
  `arrest_date` varchar(50) DEFAULT NULL,
  `dateOfcrime` varchar(50) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `occupation` varchar(255) DEFAULT NULL,
  `BirthMark` varchar(255) DEFAULT NULL,
  `crimetype` varchar(255) DEFAULT NULL,
  `fatherName` varchar(255) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `wanted` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`Case_id`)
) ENGINE=InnoDB AUTO_INCREMENT=111 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `criminal`
--

LOCK TABLES `criminal` WRITE;
/*!40000 ALTER TABLE `criminal` DISABLE KEYS */;
INSERT INTO `criminal` VALUES (1,101,'John Doe','Johnny','2023-02-10','2023-01-15','123 Maple Street',38,'Unemployed','Scar on left cheek','Robbery','Richard Doe','Male','No'),(2,102,'Jane Smith','Janie','2022-11-30','2022-10-25','456 Oak Avenue',33,'Cashier','Mole on neck','Fraud','Robert Smith','Female','Yes'),(3,103,'Michael Brown','Mike','2023-05-14','2023-04-18','789 Pine Road',42,'Carpenter','Tattoo on arm','Assault','Henry Brown','Male','No'),(4,104,'Sarah Johnson','Sally','2021-07-23','2021-06-10','321 Cedar Lane',29,'Nurse','Birthmark on wrist','Theft','Edward Johnson','Female','Yes'),(5,105,'Kunal Raj','Kullu','2024-11-10','2024-11-9','2nd stage, Jaynagar',27,'employee','mole on shoulder','Human Trafficking','Kartik Raj','Male','Yes'),(101,1,'John Doe',NULL,NULL,NULL,NULL,35,NULL,NULL,NULL,NULL,'M',NULL),(103,1006,'Sunil','Sunil','2024-11-10','2024-11-14','Electronic city',24,'Manager','Mole on shoulder','Murder','Pankaj','Male','Yes'),(104,1003,'Sunil','Sunil','2024-11-10','2024-11-14','Electronic city',24,'Manager','Mole on shoulder','Murder','Pankaj','Male','Yes'),(105,1,'srthsr','dh','2024-11-14','2024-11-14','ete',2,'teehe','ddggett','ethet','eg','Male','Yes'),(106,101,'srthsr','dh','2024-11-14','2024-11-14','ete',2,'teehe','ddggett','ethet','eg','Male','Yes'),(107,1006,'Sunil','Sunil','2024-11-10','2024-11-14','Electronic City',24,'Manager','Mole on shoulder','Murder','Pankaj','Male','Yes'),(110,10,'aman','kumar','2024-11-14','2024-11-14','pesu',20,'student','mole on right hand','knife hunter','fjnjf','Male','Yes');
/*!40000 ALTER TABLE `criminal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `criminal_family`
--

DROP TABLE IF EXISTS `criminal_family`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `criminal_family` (
  `family_id` int NOT NULL AUTO_INCREMENT,
  `criminal_id` int DEFAULT NULL,
  `family_member_name` varchar(255) DEFAULT NULL,
  `relationship` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`family_id`),
  KEY `criminal_id` (`criminal_id`),
  CONSTRAINT `criminal_family_ibfk_1` FOREIGN KEY (`criminal_id`) REFERENCES `criminal` (`Case_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `criminal_family`
--

LOCK TABLES `criminal_family` WRITE;
/*!40000 ALTER TABLE `criminal_family` DISABLE KEYS */;
INSERT INTO `criminal_family` VALUES (1,1,'John Doe','Father'),(2,2,'Jane Doe','Mother'),(3,1,'Alice Smith','Sister'),(4,2,'Bob Johnson','Brother'),(5,3,'Charlie Brown','Son'),(7,104,'Raj','brother');
/*!40000 ALTER TABLE `criminal_family` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evidence`
--

DROP TABLE IF EXISTS `evidence`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evidence` (
  `evidence_id` int NOT NULL AUTO_INCREMENT,
  `crime_id` int DEFAULT NULL,
  `evidence_type` varchar(100) DEFAULT NULL,
  `description` text,
  `date_collected` date DEFAULT NULL,
  `location_found` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`evidence_id`),
  KEY `crime_id` (`crime_id`),
  CONSTRAINT `evidence_ibfk_1` FOREIGN KEY (`crime_id`) REFERENCES `crime` (`crime_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evidence`
--

LOCK TABLES `evidence` WRITE;
/*!40000 ALTER TABLE `evidence` DISABLE KEYS */;
INSERT INTO `evidence` VALUES (1,1,'Fingerprint','Fingerprint found on the store counter','2023-01-16','123 Elm Street'),(2,2,'DNA Sample','DNA found on the wallet used in the fraud','2022-10-26','456 Oak Avenue'),(3,3,'CCTV Footage','Surveillance footage showing the assault','2023-04-19','789 Pine Road'),(4,4,'Photograph','Photograph of the stolen item','2021-06-11','321 Cedar Lane');
/*!40000 ALTER TABLE `evidence` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lawyer`
--

DROP TABLE IF EXISTS `lawyer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lawyer` (
  `lawyer_id` int NOT NULL AUTO_INCREMENT,
  `criminal_id` int DEFAULT NULL,
  `lawyer_name` varchar(255) DEFAULT NULL,
  `specialization` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`lawyer_id`),
  KEY `criminal_id` (`criminal_id`),
  CONSTRAINT `lawyer_ibfk_1` FOREIGN KEY (`criminal_id`) REFERENCES `criminal` (`Case_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lawyer`
--

LOCK TABLES `lawyer` WRITE;
/*!40000 ALTER TABLE `lawyer` DISABLE KEYS */;
INSERT INTO `lawyer` VALUES (1,1,'Emily Davis','Criminal Defense'),(2,2,'Frank Miller','Prosecution'),(3,3,'Grace Adams','Family Law'),(4,4,'Henry Baker','Civil Litigation');
/*!40000 ALTER TABLE `lawyer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','operator') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'','','admin'),(2,'yashswarup','yash','admin'),(5,'yash','yash','admin'),(6,'trisha','trisha','operator'),(7,'aaryan','aaryan','admin'),(9,'aman','aman','operator');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `victim`
--

DROP TABLE IF EXISTS `victim`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `victim` (
  `Victim_ID` int NOT NULL,
  `Name` varchar(100) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `Contact_Info` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Victim_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `victim`
--

LOCK TABLES `victim` WRITE;
/*!40000 ALTER TABLE `victim` DISABLE KEYS */;
INSERT INTO `victim` VALUES (1,'Emily Johnson','789 Pine Road','456-789-0123'),(2,'Michael Brown','321 Cedar Lane','654-987-1234');
/*!40000 ALTER TABLE `victim` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `witness`
--

DROP TABLE IF EXISTS `witness`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `witness` (
  `Witness_ID` int NOT NULL,
  `Name` varchar(100) DEFAULT NULL,
  `Contact_Info` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Witness_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `witness`
--

LOCK TABLES `witness` WRITE;
/*!40000 ALTER TABLE `witness` DISABLE KEYS */;
INSERT INTO `witness` VALUES (1,'Sarah Miller','321-987-6543'),(2,'David Lee','789-123-4567');
/*!40000 ALTER TABLE `witness` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'criminal_management'
--

--
-- Dumping routines for database 'criminal_management'
--
/*!50003 DROP FUNCTION IF EXISTS `get_total_criminal_cases` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `get_total_criminal_cases`(criminal_id INT) RETURNS int
    DETERMINISTIC
BEGIN
    DECLARE total_cases INT;
    SELECT COUNT(*) INTO total_cases 
    FROM case_details 
    WHERE Criminal_ID = criminal_id;
    RETURN total_cases;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `add_crime` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `add_crime`(
    IN p_crime_type VARCHAR(255),
    IN p_crime_date DATE,
    IN p_criminal_id INT
)
BEGIN
    INSERT INTO crime (crime_type, crime_date, criminal_id) 
    VALUES (p_crime_type, p_crime_date, p_criminal_id);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_criminal_info` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `update_criminal_info`(
    IN p_criminal_id INT,
    IN p_name VARCHAR(255),
    IN p_address VARCHAR(255),
    IN p_age INT
)
BEGIN
    UPDATE criminal 
    SET Name = p_name, Address = p_address, Age = p_age 
    WHERE Criminal_ID = p_criminal_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-11-14 21:31:17
