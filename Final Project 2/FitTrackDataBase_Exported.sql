-- MySQL dump 10.13  Distrib 8.0.42, for macos15 (arm64)
--
-- Host: 127.0.0.1    Database: FitTrack
-- ------------------------------------------------------
-- Server version	8.0.42-0ubuntu0.24.04.1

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
-- Table structure for table `ACHIEVEMENT`
--

DROP TABLE IF EXISTS `ACHIEVEMENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ACHIEVEMENT` (
  `ACHIEVEMENT_ID` int unsigned NOT NULL,
  `ACHIEVEMENT_DESCRIPTION` varchar(200) NOT NULL,
  `ACHIEVEMENT_ACCOMPLISH_DATE_TIME` datetime NOT NULL,
  PRIMARY KEY (`ACHIEVEMENT_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ACHIEVEMENT`
--

LOCK TABLES `ACHIEVEMENT` WRITE;
/*!40000 ALTER TABLE `ACHIEVEMENT` DISABLE KEYS */;
INSERT INTO `ACHIEVEMENT` VALUES (1,'Proin eu mi.','2025-04-12 02:43:57'),(2,'Maecenas tristique, est et tempus semper, est quam pharetra magna, ac consequat metus sapien ut nunc.','2024-08-19 23:53:08'),(3,'Maecenas leo odio, condimentum id, luctus nec, molestie sed, justo. Pellentesque viverra pede ac diam.','2024-11-15 10:50:04'),(4,'Duis aliquam convallis nunc. Proin at turpis a pede posuere nonummy.','2025-05-28 17:59:23'),(5,'Pellentesque eget nunc.','2025-02-08 19:53:07');
/*!40000 ALTER TABLE `ACHIEVEMENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `EQUIPMENT`
--

DROP TABLE IF EXISTS `EQUIPMENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `EQUIPMENT` (
  `EQUIPMENT_ID` int unsigned NOT NULL,
  `EQUIPMENT_NAME` varchar(60) NOT NULL,
  `EQUIPMENT_TYPE` varchar(60) NOT NULL,
  `EQUIPMENT_DESCRIPTION` varchar(300) NOT NULL,
  PRIMARY KEY (`EQUIPMENT_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `EQUIPMENT`
--

LOCK TABLES `EQUIPMENT` WRITE;
/*!40000 ALTER TABLE `EQUIPMENT` DISABLE KEYS */;
INSERT INTO `EQUIPMENT` VALUES (1,'hammer curls','weight','Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Vivamus vestibulum sagittis sapien.'),(2,'tedmill','weight','Sed ante.'),(3,'leg press','cardio','Cras in purus eu magna vulputate luctus. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus.'),(4,'weighted ball','weight','Sed vel enim sit amet nunc viverra dapibus. Nulla suscipit ligula in lacus.'),(5,'barbell','weight','Nunc purus. Phasellus in felis.');
/*!40000 ALTER TABLE `EQUIPMENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `EXERCISE`
--

DROP TABLE IF EXISTS `EXERCISE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `EXERCISE` (
  `EXERCISE_ID` int unsigned NOT NULL,
  `EXERCISE_NAME` varchar(40) NOT NULL,
  `EXERCISE_DESCRIPTION` varchar(200) NOT NULL,
  `EXERCISE_TIME_LENGTH` time NOT NULL,
  PRIMARY KEY (`EXERCISE_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `EXERCISE`
--

LOCK TABLES `EXERCISE` WRITE;
/*!40000 ALTER TABLE `EXERCISE` DISABLE KEYS */;
INSERT INTO `EXERCISE` VALUES (1,'hammer curls','Donec vitae nisi.','11:57:07'),(2,'bench press','Cras mi pede, malesuada in, imperdiet et, commodo vulputate, justo.','19:13:43'),(3,'dumbell flys','Nulla neque libero, convallis eget, eleifend luctus, ultricies eu, nibh. Quisque id justo sit amet sapien dignissim vestibulum.','14:15:21'),(4,'decline chess press','Morbi porttitor lorem id ligula.','06:15:09'),(5,'tricept excentions','Lorem ipsum dolor sit amet, consectetuer adipiscing elit.','05:09:25');
/*!40000 ALTER TABLE `EXERCISE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `EXERCISE_EQUIPMENT`
--

DROP TABLE IF EXISTS `EXERCISE_EQUIPMENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `EXERCISE_EQUIPMENT` (
  `EXERCISE_ID` int unsigned NOT NULL,
  `EQUIPMENT_ID` int unsigned NOT NULL,
  PRIMARY KEY (`EXERCISE_ID`,`EQUIPMENT_ID`),
  KEY `EQUIPMENT_ID` (`EQUIPMENT_ID`),
  CONSTRAINT `EXERCISE_EQUIPMENT_ibfk_1` FOREIGN KEY (`EXERCISE_ID`) REFERENCES `EXERCISE` (`EXERCISE_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `EXERCISE_EQUIPMENT_ibfk_2` FOREIGN KEY (`EQUIPMENT_ID`) REFERENCES `EQUIPMENT` (`EQUIPMENT_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `EXERCISE_EQUIPMENT`
--

LOCK TABLES `EXERCISE_EQUIPMENT` WRITE;
/*!40000 ALTER TABLE `EXERCISE_EQUIPMENT` DISABLE KEYS */;
INSERT INTO `EXERCISE_EQUIPMENT` VALUES (1,1),(2,2),(3,3),(4,4),(5,5);
/*!40000 ALTER TABLE `EXERCISE_EQUIPMENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `EXERCISE_MUSCLE_GROUP`
--

DROP TABLE IF EXISTS `EXERCISE_MUSCLE_GROUP`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `EXERCISE_MUSCLE_GROUP` (
  `EXERCISE_ID` int unsigned NOT NULL,
  `MUSCLE_GROUP_ID` int unsigned NOT NULL,
  PRIMARY KEY (`MUSCLE_GROUP_ID`,`EXERCISE_ID`),
  KEY `EXERCISE_ID` (`EXERCISE_ID`),
  CONSTRAINT `EXERCISE_MUSCLE_GROUP_ibfk_1` FOREIGN KEY (`EXERCISE_ID`) REFERENCES `EXERCISE` (`EXERCISE_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `EXERCISE_MUSCLE_GROUP_ibfk_2` FOREIGN KEY (`MUSCLE_GROUP_ID`) REFERENCES `MUSCLE_GROUP` (`MUSCLE_GROUP_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `EXERCISE_MUSCLE_GROUP`
--

LOCK TABLES `EXERCISE_MUSCLE_GROUP` WRITE;
/*!40000 ALTER TABLE `EXERCISE_MUSCLE_GROUP` DISABLE KEYS */;
INSERT INTO `EXERCISE_MUSCLE_GROUP` VALUES (1,1),(2,2),(3,3),(4,4),(5,5);
/*!40000 ALTER TABLE `EXERCISE_MUSCLE_GROUP` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `GOAL`
--

DROP TABLE IF EXISTS `GOAL`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `GOAL` (
  `GOAL_ID` int unsigned NOT NULL,
  `WORKOUT_PLAN_ID` int unsigned NOT NULL,
  `GOAL_NAME` varchar(40) NOT NULL,
  `GOAL_DESCRIPTION` varchar(200) NOT NULL,
  `GOAL_START_DATE` date NOT NULL,
  `GOAL_END_DATE` date NOT NULL,
  PRIMARY KEY (`GOAL_ID`),
  KEY `WORKOUT_PLAN_ID` (`WORKOUT_PLAN_ID`),
  CONSTRAINT `GOAL_ibfk_1` FOREIGN KEY (`WORKOUT_PLAN_ID`) REFERENCES `WORKOUT_PLAN` (`WORKOUT_PLAN_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `GOAL_chk_1` CHECK ((`GOAL_END_DATE` > `GOAL_START_DATE`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `GOAL`
--

LOCK TABLES `GOAL` WRITE;
/*!40000 ALTER TABLE `GOAL` DISABLE KEYS */;
INSERT INTO `GOAL` VALUES (1,1,'HULK','In hac habitasse platea dictumst.','2024-06-13','2025-06-30'),(2,2,'MONSTER','Morbi porttitor lorem id ligula.','2024-06-18','2025-06-19'),(3,3,'TO THE MOON','Donec semper sapien a libero.','2024-07-09','2025-07-05'),(4,4,'GAIN SPEED','Vivamus vel nulla eget eros elementum pellentesque. Quisque porta volutpat erat.','2024-07-10','2025-06-12'),(5,5,'REACTION WARRIOR','Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Duis faucibus accumsan odio.','2024-06-18','2025-06-14');
/*!40000 ALTER TABLE `GOAL` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `GOAL_ACHIEVEMENT`
--

DROP TABLE IF EXISTS `GOAL_ACHIEVEMENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `GOAL_ACHIEVEMENT` (
  `GOAL_ID` int unsigned NOT NULL,
  `ACHIEVEMENT_ID` int unsigned NOT NULL,
  PRIMARY KEY (`GOAL_ID`,`ACHIEVEMENT_ID`),
  KEY `ACHIEVEMENT_ID` (`ACHIEVEMENT_ID`),
  CONSTRAINT `GOAL_ACHIEVEMENT_ibfk_1` FOREIGN KEY (`GOAL_ID`) REFERENCES `GOAL` (`GOAL_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `GOAL_ACHIEVEMENT_ibfk_2` FOREIGN KEY (`ACHIEVEMENT_ID`) REFERENCES `ACHIEVEMENT` (`ACHIEVEMENT_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `GOAL_ACHIEVEMENT`
--

LOCK TABLES `GOAL_ACHIEVEMENT` WRITE;
/*!40000 ALTER TABLE `GOAL_ACHIEVEMENT` DISABLE KEYS */;
INSERT INTO `GOAL_ACHIEVEMENT` VALUES (1,1),(2,2),(3,3),(4,4),(5,5);
/*!40000 ALTER TABLE `GOAL_ACHIEVEMENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `GOAL_METRIC`
--

DROP TABLE IF EXISTS `GOAL_METRIC`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `GOAL_METRIC` (
  `GOAL_ID` int unsigned NOT NULL,
  `METRIC_ID` int unsigned NOT NULL,
  PRIMARY KEY (`GOAL_ID`,`METRIC_ID`),
  KEY `METRIC_ID` (`METRIC_ID`),
  CONSTRAINT `GOAL_METRIC_ibfk_1` FOREIGN KEY (`GOAL_ID`) REFERENCES `GOAL` (`GOAL_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `GOAL_METRIC_ibfk_2` FOREIGN KEY (`METRIC_ID`) REFERENCES `METRIC` (`METRIC_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `GOAL_METRIC`
--

LOCK TABLES `GOAL_METRIC` WRITE;
/*!40000 ALTER TABLE `GOAL_METRIC` DISABLE KEYS */;
INSERT INTO `GOAL_METRIC` VALUES (1,1),(2,2),(3,3),(4,4),(5,5);
/*!40000 ALTER TABLE `GOAL_METRIC` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `GOAL_NUTRITION`
--

DROP TABLE IF EXISTS `GOAL_NUTRITION`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `GOAL_NUTRITION` (
  `GOAL_ID` int unsigned NOT NULL,
  `NUTRITION_PLAN_ID` int unsigned NOT NULL,
  PRIMARY KEY (`GOAL_ID`,`NUTRITION_PLAN_ID`),
  KEY `NUTRITION_PLAN_ID` (`NUTRITION_PLAN_ID`),
  CONSTRAINT `GOAL_NUTRITION_ibfk_1` FOREIGN KEY (`GOAL_ID`) REFERENCES `GOAL` (`GOAL_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `GOAL_NUTRITION_ibfk_2` FOREIGN KEY (`NUTRITION_PLAN_ID`) REFERENCES `NUTRITION_PLAN` (`NUTRITION_PLAN_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `GOAL_NUTRITION`
--

LOCK TABLES `GOAL_NUTRITION` WRITE;
/*!40000 ALTER TABLE `GOAL_NUTRITION` DISABLE KEYS */;
INSERT INTO `GOAL_NUTRITION` VALUES (1,1),(2,2),(3,3),(4,4),(1,5),(3,5),(5,5);
/*!40000 ALTER TABLE `GOAL_NUTRITION` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `GOAL_USER`
--

DROP TABLE IF EXISTS `GOAL_USER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `GOAL_USER` (
  `USER_ID` int unsigned NOT NULL,
  `GOAL_ID` int unsigned NOT NULL,
  PRIMARY KEY (`USER_ID`,`GOAL_ID`),
  KEY `GOAL_ID` (`GOAL_ID`),
  CONSTRAINT `GOAL_USER_ibfk_1` FOREIGN KEY (`USER_ID`) REFERENCES `USER` (`USER_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `GOAL_USER_ibfk_2` FOREIGN KEY (`GOAL_ID`) REFERENCES `GOAL` (`GOAL_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `GOAL_USER`
--

LOCK TABLES `GOAL_USER` WRITE;
/*!40000 ALTER TABLE `GOAL_USER` DISABLE KEYS */;
INSERT INTO `GOAL_USER` VALUES (1,1),(5,1),(2,2),(1,3),(2,3),(3,3),(4,4),(5,4),(3,5),(5,5);
/*!40000 ALTER TABLE `GOAL_USER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `LONGEST_GOAL_DURATION`
--

DROP TABLE IF EXISTS `LONGEST_GOAL_DURATION`;
/*!50001 DROP VIEW IF EXISTS `LONGEST_GOAL_DURATION`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `LONGEST_GOAL_DURATION` AS SELECT 
 1 AS `LONGEST GOAL DURATION`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `METRIC`
--

DROP TABLE IF EXISTS `METRIC`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `METRIC` (
  `METRIC_ID` int unsigned NOT NULL,
  `METRIC_TYPE` varchar(30) NOT NULL,
  PRIMARY KEY (`METRIC_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `METRIC`
--

LOCK TABLES `METRIC` WRITE;
/*!40000 ALTER TABLE `METRIC` DISABLE KEYS */;
INSERT INTO `METRIC` VALUES (1,'distance'),(2,'heart rate'),(3,'reps'),(4,'resistence'),(5,'mass');
/*!40000 ALTER TABLE `METRIC` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `MOST_CHOSEN_GOAL`
--

DROP TABLE IF EXISTS `MOST_CHOSEN_GOAL`;
/*!50001 DROP VIEW IF EXISTS `MOST_CHOSEN_GOAL`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `MOST_CHOSEN_GOAL` AS SELECT 
 1 AS `GOAL_NAME`,
 1 AS `Most Chosen Goal`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `MOST_USED_METRIC`
--

DROP TABLE IF EXISTS `MOST_USED_METRIC`;
/*!50001 DROP VIEW IF EXISTS `MOST_USED_METRIC`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `MOST_USED_METRIC` AS SELECT 
 1 AS `MOST USED METRIC TO SCALE GOALS`,
 1 AS `METRIC_TYPE`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `MUSCLE_GROUP`
--

DROP TABLE IF EXISTS `MUSCLE_GROUP`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MUSCLE_GROUP` (
  `MUSCLE_GROUP_ID` int unsigned NOT NULL,
  `MUSCLE_GROUP_NAME` varchar(35) NOT NULL,
  PRIMARY KEY (`MUSCLE_GROUP_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MUSCLE_GROUP`
--

LOCK TABLES `MUSCLE_GROUP` WRITE;
/*!40000 ALTER TABLE `MUSCLE_GROUP` DISABLE KEYS */;
INSERT INTO `MUSCLE_GROUP` VALUES (1,'shoulder'),(2,'tricepts'),(3,'quads'),(4,'hamstrings'),(5,'calfs'),(6,'rear delts'),(7,'glutes');
/*!40000 ALTER TABLE `MUSCLE_GROUP` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `NUTRITION_PLAN`
--

DROP TABLE IF EXISTS `NUTRITION_PLAN`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `NUTRITION_PLAN` (
  `NUTRITION_PLAN_ID` int unsigned NOT NULL,
  `NUTRITION_PLAN_FOOD_TYPE` varchar(50) NOT NULL,
  `NUTRITION_PLAN_TOTAL_CALORIES` int unsigned NOT NULL,
  PRIMARY KEY (`NUTRITION_PLAN_ID`),
  CONSTRAINT `NUTRITION_PLAN_chk_1` CHECK ((`NUTRITION_PLAN_TOTAL_CALORIES` < 10000))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `NUTRITION_PLAN`
--

LOCK TABLES `NUTRITION_PLAN` WRITE;
/*!40000 ALTER TABLE `NUTRITION_PLAN` DISABLE KEYS */;
INSERT INTO `NUTRITION_PLAN` VALUES (1,'MUSHROOMS',342),(2,'LETTUCE',257),(3,'LETTUCE',439),(4,'WHITE RICE',515),(5,'ORANGE',716),(6,'ORANGE',789);
/*!40000 ALTER TABLE `NUTRITION_PLAN` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ONLINE_POST`
--

DROP TABLE IF EXISTS `ONLINE_POST`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ONLINE_POST` (
  `ONLINE_POST_ID` int unsigned NOT NULL,
  `USER_ID` int unsigned NOT NULL,
  `ONLINE_POST_PUBLISHED_DATE_TIME` datetime NOT NULL,
  PRIMARY KEY (`ONLINE_POST_ID`),
  KEY `USER_ID` (`USER_ID`),
  CONSTRAINT `ONLINE_POST_ibfk_1` FOREIGN KEY (`USER_ID`) REFERENCES `USER` (`USER_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ONLINE_POST`
--

LOCK TABLES `ONLINE_POST` WRITE;
/*!40000 ALTER TABLE `ONLINE_POST` DISABLE KEYS */;
INSERT INTO `ONLINE_POST` VALUES (1,1,'2025-02-06 22:09:54'),(2,2,'2024-06-20 00:25:18'),(3,3,'2024-07-30 15:25:21'),(4,4,'2025-03-14 16:55:55'),(5,5,'2025-02-20 14:20:55'),(6,6,'2025-02-11 22:43:45'),(7,7,'2025-02-03 01:20:43');
/*!40000 ALTER TABLE `ONLINE_POST` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `SOCIAL_CONNECTION`
--

DROP TABLE IF EXISTS `SOCIAL_CONNECTION`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SOCIAL_CONNECTION` (
  `SOCIAL_CONNECTION_ID` int unsigned NOT NULL,
  `USER_ID_1` int unsigned NOT NULL,
  `USER_ID_2` int unsigned NOT NULL,
  `SOCIAL_CONNECTION_STATUS` varchar(8) NOT NULL,
  `SOCIAL_CONNECTION_DATE_TIME` datetime NOT NULL,
  PRIMARY KEY (`SOCIAL_CONNECTION_ID`),
  KEY `USER_ID_1` (`USER_ID_1`),
  KEY `USER_ID_2` (`USER_ID_2`),
  CONSTRAINT `SOCIAL_CONNECTION_ibfk_1` FOREIGN KEY (`USER_ID_1`) REFERENCES `USER` (`USER_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `SOCIAL_CONNECTION_ibfk_2` FOREIGN KEY (`USER_ID_2`) REFERENCES `USER` (`USER_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `SOCIAL_CONNECTION_chk_1` CHECK ((`SOCIAL_CONNECTION_STATUS` in (_utf8mb4'pending',_utf8mb4'accepted',_utf8mb4'blocked')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `SOCIAL_CONNECTION`
--

LOCK TABLES `SOCIAL_CONNECTION` WRITE;
/*!40000 ALTER TABLE `SOCIAL_CONNECTION` DISABLE KEYS */;
INSERT INTO `SOCIAL_CONNECTION` VALUES (1,1,7,'pending','2024-06-25 21:04:25'),(2,2,6,'accepted','2025-03-26 21:48:54'),(3,3,5,'blocked','2024-06-17 13:24:33'),(4,4,4,'pending','2024-06-24 10:34:03'),(5,5,3,'accepted','2024-11-11 22:44:46'),(6,6,2,'blocked','2025-01-07 23:22:54'),(7,7,1,'pending','2024-12-13 12:51:49');
/*!40000 ALTER TABLE `SOCIAL_CONNECTION` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `USER`
--

DROP TABLE IF EXISTS `USER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `USER` (
  `USER_ID` int unsigned NOT NULL,
  `USER_FNAME` varchar(30) NOT NULL,
  `USER_MNAME` char(1) DEFAULT NULL,
  `USER_LNAME` varchar(30) NOT NULL,
  `USER_EMAIL` varchar(60) NOT NULL,
  `USER_PHONE_NUMBER` varchar(17) NOT NULL,
  `USER_HEIGHT` decimal(5,2) NOT NULL,
  `USER_WEIGHT` decimal(5,2) NOT NULL,
  `USER_GENDER` char(1) NOT NULL,
  `USER_FITNESS_LEVEL` varchar(15) NOT NULL,
  `USER_PROFILE_PICTURE` char(1) NOT NULL DEFAULT 'n',
  PRIMARY KEY (`USER_ID`),
  CONSTRAINT `USER_chk_1` CHECK ((`USER_HEIGHT` > 0)),
  CONSTRAINT `USER_chk_2` CHECK ((`USER_WEIGHT` > 0)),
  CONSTRAINT `USER_chk_3` CHECK ((`USER_GENDER` in (_utf8mb4'M',_utf8mb4'F'))),
  CONSTRAINT `USER_chk_4` CHECK ((`USER_FITNESS_LEVEL` in (_utf8mb4'beginner',_utf8mb4'intermediate',_utf8mb4'advanced'))),
  CONSTRAINT `USER_chk_5` CHECK ((`USER_PROFILE_PICTURE` in (_utf8mb4'y',_utf8mb4'n')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `USER`
--

LOCK TABLES `USER` WRITE;
/*!40000 ALTER TABLE `USER` DISABLE KEYS */;
INSERT INTO `USER` VALUES (1,'Myriam',NULL,'Blaxill','mblaxill0@berkeley.edu','(210) 5002867',128.83,216.89,'F','advanced','n'),(2,'Wallache','E','Maneylaws','wmaneylaws1@dailymail.co.uk','(786) 5588355',76.42,267.45,'M','beginner','y'),(3,'Tremaine',NULL,'Flinders','tflinders2@barnesandnoble.com','(724) 5351520',127.02,171.08,'M','intermediate','y'),(4,'Ronald','V','Van der Spohr','rvanderspohr3@goo.gl','(546) 5870660',65.18,150.24,'M','intermediate','n'),(5,'Corinne','V','Shapter','cshapter4@dion.ne.jp','(333) 1842315',79.17,112.06,'F','intermediate','n'),(6,'Carolyne',NULL,'Plover','cplover5@ted.com','(850) 6873928',46.68,41.61,'F','beginner','y'),(7,'Dorise','J','Shoulders','dshoulders6@hostgator.com','(110) 2441121',187.60,71.12,'F','beginner','n');
/*!40000 ALTER TABLE `USER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `USER_ACHIEVEMENT_COUNT`
--

DROP TABLE IF EXISTS `USER_ACHIEVEMENT_COUNT`;
/*!50001 DROP VIEW IF EXISTS `USER_ACHIEVEMENT_COUNT`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `USER_ACHIEVEMENT_COUNT` AS SELECT 
 1 AS `USER_ID`,
 1 AS `Full Name`,
 1 AS `Total Achievements`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `WORKOUT_PLAN`
--

DROP TABLE IF EXISTS `WORKOUT_PLAN`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WORKOUT_PLAN` (
  `WORKOUT_PLAN_ID` int unsigned NOT NULL,
  `WORKOUT_PLAN_DIFFICULTY_NAME` varchar(15) NOT NULL,
  `WORKOUT_PLAN_NAME` varchar(30) NOT NULL,
  `WORKOUT_PLAN_DESCRIPTION` varchar(200) NOT NULL,
  PRIMARY KEY (`WORKOUT_PLAN_ID`),
  CONSTRAINT `WORKOUT_PLAN_chk_1` CHECK ((`WORKOUT_PLAN_DIFFICULTY_NAME` in (_utf8mb4'beginner',_utf8mb4'intermediate',_utf8mb4'advanced')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `WORKOUT_PLAN`
--

LOCK TABLES `WORKOUT_PLAN` WRITE;
/*!40000 ALTER TABLE `WORKOUT_PLAN` DISABLE KEYS */;
INSERT INTO `WORKOUT_PLAN` VALUES (1,'beginner','BRADY PLAN','Duis mattis egestas metus.'),(2,'intermediate','RUN FOREVER','In quis justo.'),(3,'advanced','RONALDO PLAN','Aliquam erat volutpat.'),(4,'beginner','MESSI PLAN','Donec ut dolor. Morbi vel lectus in quam fringilla rhoncus.'),(5,'intermediate','ALEX PLAN','Vivamus vel nulla eget eros elementum pellentesque. Quisque porta volutpat erat.');
/*!40000 ALTER TABLE `WORKOUT_PLAN` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `WORKOUT_PLAN_EXERCISE`
--

DROP TABLE IF EXISTS `WORKOUT_PLAN_EXERCISE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WORKOUT_PLAN_EXERCISE` (
  `WORKOUT_PLAN_ID` int unsigned NOT NULL,
  `EXERCISE_ID` int unsigned NOT NULL,
  PRIMARY KEY (`WORKOUT_PLAN_ID`,`EXERCISE_ID`),
  KEY `EXERCISE_ID` (`EXERCISE_ID`),
  CONSTRAINT `WORKOUT_PLAN_EXERCISE_ibfk_1` FOREIGN KEY (`WORKOUT_PLAN_ID`) REFERENCES `WORKOUT_PLAN` (`WORKOUT_PLAN_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `WORKOUT_PLAN_EXERCISE_ibfk_2` FOREIGN KEY (`EXERCISE_ID`) REFERENCES `EXERCISE` (`EXERCISE_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `WORKOUT_PLAN_EXERCISE`
--

LOCK TABLES `WORKOUT_PLAN_EXERCISE` WRITE;
/*!40000 ALTER TABLE `WORKOUT_PLAN_EXERCISE` DISABLE KEYS */;
INSERT INTO `WORKOUT_PLAN_EXERCISE` VALUES (1,1),(2,2),(3,3),(4,4),(5,5);
/*!40000 ALTER TABLE `WORKOUT_PLAN_EXERCISE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `LONGEST_GOAL_DURATION`
--

/*!50001 DROP VIEW IF EXISTS `LONGEST_GOAL_DURATION`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`alexx_sawyer`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `LONGEST_GOAL_DURATION` AS select max((to_days(`GOAL`.`GOAL_END_DATE`) - to_days(`GOAL`.`GOAL_START_DATE`))) AS `LONGEST GOAL DURATION` from `GOAL` group by `GOAL`.`GOAL_END_DATE`,`GOAL`.`GOAL_START_DATE` limit 1 */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `MOST_CHOSEN_GOAL`
--

/*!50001 DROP VIEW IF EXISTS `MOST_CHOSEN_GOAL`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`alexx_sawyer`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `MOST_CHOSEN_GOAL` AS select `G`.`GOAL_NAME` AS `GOAL_NAME`,count(0) AS `Most Chosen Goal` from (`GOAL_USER` `GU` join `GOAL` `G` on((`GU`.`GOAL_ID` = `G`.`GOAL_ID`))) group by `G`.`GOAL_NAME` order by count(0) desc limit 1 */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `MOST_USED_METRIC`
--

/*!50001 DROP VIEW IF EXISTS `MOST_USED_METRIC`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`alexx_sawyer`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `MOST_USED_METRIC` AS select count(`GM`.`METRIC_ID`) AS `MOST USED METRIC TO SCALE GOALS`,`M`.`METRIC_TYPE` AS `METRIC_TYPE` from (`GOAL_METRIC` `GM` join `METRIC` `M` on((`GM`.`METRIC_ID` = `M`.`METRIC_ID`))) group by `M`.`METRIC_TYPE` order by count(0) desc limit 1 */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `USER_ACHIEVEMENT_COUNT`
--

/*!50001 DROP VIEW IF EXISTS `USER_ACHIEVEMENT_COUNT`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`alexx_sawyer`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `USER_ACHIEVEMENT_COUNT` AS select `U`.`USER_ID` AS `USER_ID`,concat(`U`.`USER_FNAME`,' ',`U`.`USER_LNAME`) AS `Full Name`,count(`GA`.`ACHIEVEMENT_ID`) AS `Total Achievements` from ((`USER` `U` left join `GOAL_USER` `GU` on((`GU`.`USER_ID` = `U`.`USER_ID`))) left join `GOAL_ACHIEVEMENT` `GA` on((`GA`.`GOAL_ID` = `GU`.`GOAL_ID`))) group by `U`.`USER_ID`,`U`.`USER_FNAME`,`U`.`USER_LNAME` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-06-09 18:08:31
