CREATE DATABASE  IF NOT EXISTS `patient_support` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `patient_support`;
-- MySQL dump 10.13  Distrib 8.0.46, for macos15 (arm64)
--
-- Host: localhost    Database: patient_support
-- ------------------------------------------------------
-- Server version	8.4.11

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
-- Table structure for table `comment`
--

DROP TABLE IF EXISTS `comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comment` (
  `comment_id` int NOT NULL AUTO_INCREMENT,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `creation_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_id` int NOT NULL,
  `discussion_id` int NOT NULL,
  `parent_comment_id` int DEFAULT NULL,
  PRIMARY KEY (`comment_id`),
  KEY `fk_comment_user` (`user_id`),
  KEY `fk_comment_discussion` (`discussion_id`),
  KEY `fk_comment_parent` (`parent_comment_id`),
  CONSTRAINT `fk_comment_discussion` FOREIGN KEY (`discussion_id`) REFERENCES `discussion` (`discussion_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_comment_parent` FOREIGN KEY (`parent_comment_id`) REFERENCES `comment` (`comment_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_comment_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_comment_content` CHECK ((char_length(trim(`content`)) > 0))
) ENGINE=InnoDB AUTO_INCREMENT=601 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comment`
--

LOCK TABLES `comment` WRITE;
/*!40000 ALTER TABLE `comment` DISABLE KEYS */;
INSERT INTO `comment` VALUES (1,'Sending you lots of support today.','2026-11-26 16:48:45',64,1,NULL),(2,'Be gentle with yourself on the hard days.','2026-11-27 21:02:50',51,1,NULL),(3,'Which app do you use?','2026-11-28 00:26:54',82,1,1),(4,'Be gentle with yourself on the hard days.','2026-07-18 12:46:40',74,3,NULL),(5,'That is exactly how I feel too.','2026-08-01 06:42:46',6,3,4),(6,'Please talk to your doctor about this, they might adjust your plan.','2026-08-26 06:50:57',25,3,NULL),(7,'Drinking more water and taking short walks helped me a little.','2026-10-26 01:57:15',51,3,NULL),(8,'Could you share a bit more about what helped?','2026-11-12 05:07:13',6,3,6),(9,'My care team suggested a support group and it really helped.','2026-11-30 02:18:54',20,3,NULL),(10,'Be gentle with yourself on the hard days.','2026-08-15 02:12:02',48,4,NULL),(11,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-08-25 22:43:13',54,4,NULL),(12,'Same here! I thought I was the only one.','2026-10-06 08:45:11',7,4,NULL),(13,'Great question. I would like to know the answer too.','2026-10-09 08:58:06',85,4,NULL),(14,'Glad it is working for you.','2026-10-23 20:01:07',100,4,13),(15,'My care team suggested a support group and it really helped.','2026-11-20 10:02:41',9,4,NULL),(16,'I use a tracking app and it makes conversations with my doctor easier.','2026-11-25 05:40:54',92,5,NULL),(17,'Small steps still count. Proud of you for reaching out.','2026-11-25 16:27:01',85,5,NULL),(18,'Thank you for sharing this. You are definitely not alone.','2026-11-27 19:32:21',59,6,NULL),(19,'Which app do you use?','2026-11-28 12:04:56',69,6,18),(20,'Please talk to your doctor about this, they might adjust your plan.','2026-11-30 22:12:28',96,6,NULL),(21,'Small steps still count. Proud of you for reaching out.','2026-09-11 17:59:28',89,7,NULL),(22,'Glad it is working for you.','2026-10-07 00:07:39',12,7,21),(23,'Which app do you use?','2026-10-17 15:23:18',89,7,21),(24,'Could you share a bit more about what helped?','2026-10-23 23:00:41',98,7,23),(25,'Small steps still count. Proud of you for reaching out.','2026-11-22 12:28:43',18,7,NULL),(26,'That is exactly how I feel too.','2026-11-28 04:55:05',71,7,25),(27,'Thank you for sharing this. You are definitely not alone.','2026-10-24 09:20:46',43,8,NULL),(28,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-17 22:34:59',64,8,NULL),(29,'I found that a regular sleep schedule made a big difference for me.','2026-11-20 09:38:04',78,8,NULL),(30,'My care team suggested a support group and it really helped.','2026-11-24 01:12:39',64,8,NULL),(31,'Small steps still count. Proud of you for reaching out.','2026-11-27 11:57:47',51,8,NULL),(32,'Same here! I thought I was the only one.','2026-11-28 21:56:16',91,8,NULL),(33,'Thank you for sharing this. You are definitely not alone.','2026-03-26 10:34:11',81,9,NULL),(34,'Sending you lots of support today.','2026-09-28 01:19:11',18,9,NULL),(35,'I use a tracking app and it makes conversations with my doctor easier.','2026-11-28 21:49:01',55,9,NULL),(36,'Please talk to your doctor about this, they might adjust your plan.','2026-08-11 09:50:16',62,11,NULL),(37,'Glad it is working for you.','2026-10-29 16:37:45',98,11,36),(38,'Small steps still count. Proud of you for reaching out.','2026-11-10 22:13:40',1,12,NULL),(39,'I went through the same thing last year. It does get easier with time.','2026-11-26 03:49:35',19,12,NULL),(40,'Sending you lots of support today.','2026-11-26 15:35:11',49,12,NULL),(41,'I found that a regular sleep schedule made a big difference for me.','2026-11-28 18:35:57',29,12,NULL),(42,'I found that a regular sleep schedule made a big difference for me.','2026-11-13 23:37:05',60,13,NULL),(43,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-27 07:03:50',25,14,NULL),(44,'My family did not understand at first either. Sharing articles with them helped.','2026-09-27 13:22:05',62,15,NULL),(45,'Have you looked into the resources pinned in this community?','2026-11-30 06:53:18',38,15,NULL),(46,'Which app do you use?','2026-11-30 18:25:34',93,15,45),(47,'Drinking more water and taking short walks helped me a little.','2026-09-24 04:09:35',26,16,NULL),(48,'Glad it is working for you.','2026-11-04 16:24:24',19,16,47),(49,'Thanks, this is really useful information.','2026-11-06 04:32:27',84,16,NULL),(50,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-03 10:27:39',31,18,NULL),(51,'Thank you for sharing this. You are definitely not alone.','2026-11-14 19:01:53',89,18,NULL),(52,'Congratulations, that is a real win!','2026-11-16 08:48:47',44,18,NULL),(53,'Has anyone tried this and noticed side effects?','2026-11-17 03:26:09',31,18,NULL),(54,'Thank you for sharing this. You are definitely not alone.','2026-11-23 08:48:44',89,18,NULL),(55,'Thank you for sharing this. You are definitely not alone.','2026-11-16 03:37:31',3,19,NULL),(56,'Has anyone tried this and noticed side effects?','2026-11-18 09:36:02',22,19,NULL),(57,'Please talk to your doctor about this, they might adjust your plan.','2026-11-21 13:07:09',22,19,NULL),(58,'Congratulations, that is a real win!','2026-11-21 22:40:44',5,19,NULL),(59,'My family did not understand at first either. Sharing articles with them helped.','2026-09-10 06:04:35',99,20,NULL),(60,'That is exactly how I feel too.','2026-11-28 18:44:08',32,20,59),(61,'Writing down questions before appointments helps me remember everything.','2026-11-24 07:27:09',46,21,NULL),(62,'Thank you, that really means a lot.','2026-11-26 09:51:36',41,21,61),(63,'I will bring this up at my next appointment.','2026-11-27 05:37:23',62,21,62),(64,'I went through the same thing last year. It does get easier with time.','2026-12-01 04:29:29',64,21,NULL),(65,'Please talk to your doctor about this, they might adjust your plan.','2026-12-01 07:32:07',89,21,NULL),(66,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-12-01 19:26:01',43,21,NULL),(67,'Have you looked into the resources pinned in this community?','2026-05-21 17:35:11',53,22,NULL),(68,'Has anyone tried this and noticed side effects?','2026-08-12 12:55:35',24,22,NULL),(69,'My care team suggested a support group and it really helped.','2026-08-17 14:18:18',2,22,NULL),(70,'I use a tracking app and it makes conversations with my doctor easier.','2026-09-22 23:04:09',12,22,NULL),(71,'Great question. I would like to know the answer too.','2026-10-03 18:49:12',18,22,NULL),(72,'Thank you, that really means a lot.','2026-11-04 08:00:15',67,22,67),(73,'Thanks for the encouragement!','2026-11-21 01:21:04',67,22,67),(74,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-06 11:46:44',44,23,NULL),(75,'Which app do you use?','2026-11-07 12:14:04',22,23,74),(76,'It took me months to find the right treatment, so do not give up.','2026-11-14 16:09:31',56,23,NULL),(77,'Thank you for sharing this. You are definitely not alone.','2026-11-22 15:47:52',26,23,NULL),(78,'Sending you lots of support today.','2026-11-24 05:04:36',25,23,NULL),(79,'Thanks for the encouragement!','2026-11-30 10:59:01',5,23,76),(80,'Congratulations, that is a real win!','2026-11-11 02:18:08',76,24,NULL),(81,'Thanks for the encouragement!','2026-11-14 03:13:31',62,24,80),(82,'Thank you, that really means a lot.','2026-11-19 00:52:50',51,24,80),(83,'Congratulations, that is a real win!','2026-11-29 08:03:56',32,24,NULL),(84,'Sending you lots of support today.','2026-10-19 15:03:57',52,25,NULL),(85,'Drinking more water and taking short walks helped me a little.','2026-11-25 18:06:03',19,25,NULL),(86,'Great question. I would like to know the answer too.','2026-11-29 06:25:21',19,25,NULL),(87,'Has anyone tried this and noticed side effects?','2026-08-19 18:48:00',56,26,NULL),(88,'My care team suggested a support group and it really helped.','2026-09-24 07:22:15',50,26,NULL),(89,'Have you looked into the resources pinned in this community?','2026-09-25 19:30:38',75,26,NULL),(90,'Be gentle with yourself on the hard days.','2026-10-21 21:09:30',26,27,NULL),(91,'I went through the same thing last year. It does get easier with time.','2026-11-01 09:51:44',56,27,NULL),(92,'Small steps still count. Proud of you for reaching out.','2026-11-26 21:57:43',73,28,NULL),(93,'Thank you, that really means a lot.','2026-12-02 01:53:19',76,28,92),(94,'Drinking more water and taking short walks helped me a little.','2026-12-02 05:29:02',13,28,NULL),(95,'My family did not understand at first either. Sharing articles with them helped.','2026-10-11 01:52:53',80,29,NULL),(96,'Which app do you use?','2026-10-19 16:29:32',28,29,95),(97,'Good idea, I will try that this week.','2026-11-05 16:33:25',59,29,95),(98,'Thanks, this is really useful information.','2026-11-10 16:59:13',88,29,NULL),(99,'Glad it is working for you.','2026-11-19 05:04:01',60,29,96),(100,'Thanks, this is really useful information.','2026-06-10 09:32:49',31,30,NULL),(101,'Has anyone tried this and noticed side effects?','2026-11-23 20:03:05',87,30,NULL),(102,'I will bring this up at my next appointment.','2026-12-01 03:38:06',20,30,101),(103,'Writing down questions before appointments helps me remember everything.','2026-11-14 18:18:57',7,31,NULL),(104,'Writing down questions before appointments helps me remember everything.','2026-11-16 23:14:52',79,31,NULL),(105,'Great question. I would like to know the answer too.','2026-11-17 13:57:23',44,31,NULL),(106,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-17 15:55:16',8,31,NULL),(107,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-20 20:36:02',9,31,NULL),(108,'That is exactly how I feel too.','2026-11-22 16:58:12',22,31,107),(109,'My care team suggested a support group and it really helped.','2026-11-24 11:49:32',25,31,NULL),(110,'Great question. I would like to know the answer too.','2026-11-12 23:07:25',41,32,NULL),(111,'Great question. I would like to know the answer too.','2026-11-26 17:57:45',4,32,NULL),(112,'Thank you, that really means a lot.','2026-11-30 08:54:31',86,32,111),(113,'Congratulations, that is a real win!','2026-11-21 21:08:42',99,33,NULL),(114,'Good idea, I will try that this week.','2026-11-23 11:56:03',81,33,113),(115,'I went through the same thing last year. It does get easier with time.','2026-12-01 16:40:53',51,33,NULL),(116,'My care team suggested a support group and it really helped.','2026-11-26 22:09:30',79,34,NULL),(117,'It took me months to find the right treatment, so do not give up.','2026-11-27 03:31:03',41,34,NULL),(118,'Have you looked into the resources pinned in this community?','2026-11-28 05:10:57',78,34,NULL),(119,'Thank you, that really means a lot.','2026-12-01 11:21:06',78,34,116),(120,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-20 11:36:52',6,35,NULL),(121,'I will bring this up at my next appointment.','2026-11-20 18:59:36',31,35,120),(122,'Thanks for the encouragement!','2026-11-22 22:53:10',64,35,121),(123,'Thanks for the encouragement!','2026-11-23 00:13:37',31,35,122),(124,'Thanks, this is really useful information.','2026-11-29 13:26:14',3,35,NULL),(125,'I will bring this up at my next appointment.','2026-11-29 14:05:50',82,35,122),(126,'Writing down questions before appointments helps me remember everything.','2026-12-01 06:28:14',63,35,NULL),(127,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-17 11:03:28',71,36,NULL),(128,'I use a tracking app and it makes conversations with my doctor easier.','2026-11-29 00:02:03',46,36,NULL),(129,'Congratulations, that is a real win!','2026-09-14 04:49:14',40,37,NULL),(130,'Same here! I thought I was the only one.','2026-11-19 04:03:16',87,37,NULL),(131,'Thank you for sharing this. You are definitely not alone.','2026-11-09 20:54:56',89,38,NULL),(132,'Thank you for sharing this. You are definitely not alone.','2026-11-15 23:57:42',9,38,NULL),(133,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-12-01 14:02:16',5,38,NULL),(134,'Thank you for sharing this. You are definitely not alone.','2026-12-02 11:04:47',56,38,NULL),(135,'Great question. I would like to know the answer too.','2026-11-12 05:05:29',41,39,NULL),(136,'Sending you lots of support today.','2026-11-22 18:42:13',24,39,NULL),(137,'Thanks, this is really useful information.','2026-11-23 17:14:43',50,40,NULL),(138,'My care team suggested a support group and it really helped.','2026-10-25 19:30:58',54,41,NULL),(139,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-02 04:00:06',9,41,NULL),(140,'That is exactly how I feel too.','2026-11-02 16:13:12',25,41,139),(141,'My family did not understand at first either. Sharing articles with them helped.','2026-11-11 06:30:57',9,41,NULL),(142,'My family did not understand at first either. Sharing articles with them helped.','2026-11-22 18:21:09',44,41,NULL),(143,'Congratulations, that is a real win!','2026-11-26 00:58:20',8,41,NULL),(144,'Same here! I thought I was the only one.','2026-11-11 00:44:34',70,42,NULL),(145,'I found that a regular sleep schedule made a big difference for me.','2026-09-10 22:36:12',62,43,NULL),(146,'Same here! I thought I was the only one.','2026-09-14 14:13:00',39,43,NULL),(147,'My care team suggested a support group and it really helped.','2026-11-02 06:05:50',44,43,NULL),(148,'Please talk to your doctor about this, they might adjust your plan.','2026-11-25 10:18:18',19,43,NULL),(149,'Congratulations, that is a real win!','2026-11-27 07:33:52',49,43,NULL),(150,'Drinking more water and taking short walks helped me a little.','2026-11-30 20:01:02',84,43,NULL),(151,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-12-01 16:01:07',89,44,NULL),(152,'Sending you lots of support today.','2026-11-06 07:11:30',69,45,NULL),(153,'Thank you for sharing this. You are definitely not alone.','2026-11-12 00:26:48',6,45,NULL),(154,'My care team suggested a support group and it really helped.','2026-11-14 11:45:11',50,45,NULL),(155,'Congratulations, that is a real win!','2026-11-23 21:00:23',86,45,NULL),(156,'Sending you lots of support today.','2026-11-28 09:13:55',6,45,NULL),(157,'I use a tracking app and it makes conversations with my doctor easier.','2026-11-28 11:40:13',80,45,NULL),(158,'I will bring this up at my next appointment.','2026-12-01 05:06:50',85,45,152),(159,'Be gentle with yourself on the hard days.','2026-09-24 09:35:57',29,46,NULL),(160,'Please talk to your doctor about this, they might adjust your plan.','2026-11-04 10:31:33',76,46,NULL),(161,'That is exactly how I feel too.','2026-11-28 03:21:29',42,46,159),(162,'I use a tracking app and it makes conversations with my doctor easier.','2026-11-22 06:14:17',4,47,NULL),(163,'I will bring this up at my next appointment.','2026-11-25 18:35:05',95,47,162),(164,'My care team suggested a support group and it really helped.','2026-11-28 16:29:06',79,47,NULL),(165,'Be gentle with yourself on the hard days.','2026-05-09 16:13:36',65,48,NULL),(166,'Which app do you use?','2026-05-20 05:51:11',81,48,165),(167,'I use a tracking app and it makes conversations with my doctor easier.','2026-09-10 03:17:40',81,48,NULL),(168,'I use a tracking app and it makes conversations with my doctor easier.','2026-09-27 18:00:08',8,48,NULL),(169,'Thanks for the encouragement!','2026-11-10 19:28:33',3,48,167),(170,'Sending you lots of support today.','2026-11-14 04:55:58',48,48,NULL),(171,'Thank you, that really means a lot.','2026-11-16 07:04:58',19,48,168),(172,'Small steps still count. Proud of you for reaching out.','2026-09-12 07:19:11',14,50,NULL),(173,'That is exactly how I feel too.','2026-09-17 19:19:38',14,50,172),(174,'My family did not understand at first either. Sharing articles with them helped.','2026-11-04 18:32:11',62,50,NULL),(175,'Thank you, that really means a lot.','2026-11-14 00:50:00',2,50,172),(176,'Please talk to your doctor about this, they might adjust your plan.','2026-11-14 11:38:24',2,50,NULL),(177,'I found that a regular sleep schedule made a big difference for me.','2026-11-28 18:56:36',19,50,NULL),(178,'Please talk to your doctor about this, they might adjust your plan.','2026-11-18 20:47:45',47,51,NULL),(179,'Drinking more water and taking short walks helped me a little.','2026-11-21 23:58:30',5,51,NULL),(180,'I found that a regular sleep schedule made a big difference for me.','2026-11-28 08:48:02',58,51,NULL),(181,'Have you looked into the resources pinned in this community?','2026-07-02 07:59:50',93,52,NULL),(182,'I found that a regular sleep schedule made a big difference for me.','2026-08-20 21:20:15',93,52,NULL),(183,'Thanks, this is really useful information.','2026-10-02 09:13:41',53,52,NULL),(184,'Could you share a bit more about what helped?','2026-11-11 18:24:13',43,52,181),(185,'Please talk to your doctor about this, they might adjust your plan.','2026-11-06 01:35:21',48,53,NULL),(186,'Thank you, that really means a lot.','2026-11-17 21:26:57',79,53,185),(187,'Which app do you use?','2026-11-24 22:39:35',83,53,186),(188,'Thanks, this is really useful information.','2026-11-13 19:41:39',22,54,NULL),(189,'I use a tracking app and it makes conversations with my doctor easier.','2026-11-20 23:49:21',81,55,NULL),(190,'Great question. I would like to know the answer too.','2026-11-23 10:31:26',12,56,NULL),(191,'Has anyone tried this and noticed side effects?','2026-11-25 01:21:03',60,56,NULL),(192,'I found that a regular sleep schedule made a big difference for me.','2026-11-26 02:54:03',43,56,NULL),(193,'Same here! I thought I was the only one.','2026-11-30 09:37:42',12,56,NULL),(194,'My care team suggested a support group and it really helped.','2026-12-02 08:38:27',93,56,NULL),(195,'Same here! I thought I was the only one.','2026-10-30 19:38:02',81,57,NULL),(196,'Have you looked into the resources pinned in this community?','2026-11-04 14:35:34',7,57,NULL),(197,'Good idea, I will try that this week.','2026-11-12 07:03:34',17,57,195),(198,'I went through the same thing last year. It does get easier with time.','2026-11-08 23:55:55',62,58,NULL),(199,'Small steps still count. Proud of you for reaching out.','2026-11-25 20:42:15',46,58,NULL),(200,'Has anyone tried this and noticed side effects?','2026-11-30 21:43:21',71,60,NULL),(201,'Congratulations, that is a real win!','2026-11-16 00:15:23',91,61,NULL),(202,'Could you share a bit more about what helped?','2026-11-18 21:54:31',46,61,201),(203,'Good idea, I will try that this week.','2026-12-01 18:25:46',62,61,202),(204,'Thanks, this is really useful information.','2026-08-22 19:49:33',100,62,NULL),(205,'Small steps still count. Proud of you for reaching out.','2026-10-15 10:30:17',6,62,NULL),(206,'My care team suggested a support group and it really helped.','2026-08-27 09:06:21',38,63,NULL),(207,'I use a tracking app and it makes conversations with my doctor easier.','2026-11-04 00:54:26',84,63,NULL),(208,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-25 14:35:18',93,63,NULL),(209,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-10-06 14:30:30',84,64,NULL),(210,'Thanks, this is really useful information.','2026-10-17 11:36:48',65,64,NULL),(211,'My care team suggested a support group and it really helped.','2026-10-24 23:18:39',99,64,NULL),(212,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-10-30 17:11:54',84,64,NULL),(213,'I use a tracking app and it makes conversations with my doctor easier.','2026-11-01 23:38:56',93,65,NULL),(214,'Drinking more water and taking short walks helped me a little.','2026-11-21 23:06:35',47,66,NULL),(215,'Thank you, that really means a lot.','2026-11-27 13:03:27',29,66,214),(216,'Please talk to your doctor about this, they might adjust your plan.','2026-11-13 03:37:45',10,68,NULL),(217,'Great question. I would like to know the answer too.','2026-11-29 16:45:02',50,68,NULL),(218,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-30 21:47:43',29,68,NULL),(219,'Be gentle with yourself on the hard days.','2026-11-23 19:37:38',52,69,NULL),(220,'Thanks for the encouragement!','2026-11-27 08:22:07',67,69,219),(221,'Congratulations, that is a real win!','2026-12-02 14:12:16',15,69,NULL),(222,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-08-13 12:09:55',56,70,NULL),(223,'Thanks for the encouragement!','2026-11-11 18:58:45',56,70,222),(224,'Has anyone tried this and noticed side effects?','2026-11-30 11:13:37',56,71,NULL),(225,'Great question. I would like to know the answer too.','2026-12-02 03:08:24',44,71,NULL),(226,'Congratulations, that is a real win!','2026-10-26 21:53:15',89,72,NULL),(227,'Be gentle with yourself on the hard days.','2026-10-28 12:38:04',89,72,NULL),(228,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-25 21:44:45',23,73,NULL),(229,'Has anyone tried this and noticed side effects?','2026-11-26 06:19:18',76,73,NULL),(230,'Good idea, I will try that this week.','2026-11-28 17:28:38',73,73,228),(231,'Great question. I would like to know the answer too.','2026-11-12 20:57:09',55,74,NULL),(232,'Be gentle with yourself on the hard days.','2026-11-04 05:19:48',47,75,NULL),(233,'Drinking more water and taking short walks helped me a little.','2026-11-19 19:52:04',1,75,NULL),(234,'Great question. I would like to know the answer too.','2026-11-28 19:08:56',71,76,NULL),(235,'Small steps still count. Proud of you for reaching out.','2026-01-24 21:19:44',37,77,NULL),(236,'I went through the same thing last year. It does get easier with time.','2026-07-18 00:07:12',36,77,NULL),(237,'Small steps still count. Proud of you for reaching out.','2026-11-17 10:42:05',23,77,NULL),(238,'Thank you for sharing this. You are definitely not alone.','2026-11-25 20:17:52',64,77,NULL),(239,'Great question. I would like to know the answer too.','2026-11-22 07:55:31',80,78,NULL),(240,'Be gentle with yourself on the hard days.','2026-11-25 11:11:13',4,79,NULL),(241,'I will bring this up at my next appointment.','2026-11-30 14:29:09',41,79,240),(242,'I found that a regular sleep schedule made a big difference for me.','2026-11-24 21:07:11',64,80,NULL),(243,'Same here! I thought I was the only one.','2026-11-25 11:00:33',7,80,NULL),(244,'I went through the same thing last year. It does get easier with time.','2026-12-01 17:23:09',4,80,NULL),(245,'I use a tracking app and it makes conversations with my doctor easier.','2026-12-01 19:47:09',51,80,NULL),(246,'Please talk to your doctor about this, they might adjust your plan.','2026-07-16 18:34:32',69,81,NULL),(247,'I found that a regular sleep schedule made a big difference for me.','2026-09-06 00:54:47',38,81,NULL),(248,'Has anyone tried this and noticed side effects?','2026-09-27 03:12:07',93,81,NULL),(249,'Thank you, that really means a lot.','2026-10-19 16:42:00',55,81,246),(250,'Have you looked into the resources pinned in this community?','2026-10-24 05:49:00',38,81,NULL),(251,'Writing down questions before appointments helps me remember everything.','2026-11-12 21:01:53',62,81,NULL),(252,'Great question. I would like to know the answer too.','2026-11-11 06:30:02',23,82,NULL),(253,'Same here! I thought I was the only one.','2026-07-18 11:07:26',65,83,NULL),(254,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-12 02:34:09',59,83,NULL),(255,'My care team suggested a support group and it really helped.','2026-10-04 03:30:21',50,84,NULL),(256,'Small steps still count. Proud of you for reaching out.','2026-10-07 07:22:21',51,84,NULL),(257,'Have you looked into the resources pinned in this community?','2026-11-01 07:39:43',23,84,NULL),(258,'Please talk to your doctor about this, they might adjust your plan.','2026-12-01 09:22:32',6,84,NULL),(259,'I went through the same thing last year. It does get easier with time.','2026-11-22 09:01:07',5,85,NULL),(260,'It took me months to find the right treatment, so do not give up.','2026-11-23 09:20:52',1,85,NULL),(261,'Glad it is working for you.','2026-11-28 11:08:15',39,85,260),(262,'Could you share a bit more about what helped?','2026-12-02 06:27:30',57,85,261),(263,'It took me months to find the right treatment, so do not give up.','2026-10-14 00:22:25',41,86,NULL),(264,'Thank you for sharing this. You are definitely not alone.','2026-11-04 07:38:56',28,87,NULL),(265,'Congratulations, that is a real win!','2026-10-30 17:24:55',62,88,NULL),(266,'Have you looked into the resources pinned in this community?','2026-11-20 15:58:20',79,89,NULL),(267,'Be gentle with yourself on the hard days.','2026-11-07 07:13:35',25,90,NULL),(268,'I went through the same thing last year. It does get easier with time.','2026-11-17 04:42:53',9,90,NULL),(269,'Great question. I would like to know the answer too.','2026-11-18 02:59:49',53,90,NULL),(270,'I will bring this up at my next appointment.','2026-11-19 12:20:46',69,90,269),(271,'Small steps still count. Proud of you for reaching out.','2026-11-19 15:53:04',25,90,NULL),(272,'Congratulations, that is a real win!','2026-11-30 19:01:02',13,90,NULL),(273,'Great question. I would like to know the answer too.','2026-10-11 13:45:12',6,91,NULL),(274,'Good idea, I will try that this week.','2026-11-08 03:04:32',70,91,273),(275,'Thanks, this is really useful information.','2026-11-23 08:05:54',47,91,NULL),(276,'Small steps still count. Proud of you for reaching out.','2026-08-13 00:18:02',75,92,NULL),(277,'Have you looked into the resources pinned in this community?','2026-08-19 05:49:52',56,92,NULL),(278,'Same here! I thought I was the only one.','2026-10-04 23:31:48',37,92,NULL),(279,'Could you share a bit more about what helped?','2026-10-08 05:57:43',76,92,276),(280,'Good idea, I will try that this week.','2026-10-16 10:38:41',39,92,276),(281,'Good idea, I will try that this week.','2026-11-19 00:51:55',65,92,279),(282,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-10-22 19:34:39',3,93,NULL),(283,'I found that a regular sleep schedule made a big difference for me.','2026-11-03 19:33:03',99,93,NULL),(284,'Same here! I thought I was the only one.','2026-11-06 18:20:37',99,93,NULL),(285,'Drinking more water and taking short walks helped me a little.','2026-11-10 02:21:23',92,93,NULL),(286,'Writing down questions before appointments helps me remember everything.','2026-11-13 09:24:04',11,93,NULL),(287,'I went through the same thing last year. It does get easier with time.','2026-10-30 05:49:21',43,94,NULL),(288,'That is exactly how I feel too.','2026-11-13 05:04:56',2,94,287),(289,'Same here! I thought I was the only one.','2026-11-18 02:38:11',12,94,NULL),(290,'I use a tracking app and it makes conversations with my doctor easier.','2026-11-25 10:05:02',67,94,NULL),(291,'Thanks, this is really useful information.','2026-09-08 00:50:36',48,95,NULL),(292,'I use a tracking app and it makes conversations with my doctor easier.','2026-09-26 05:10:19',69,95,NULL),(293,'Be gentle with yourself on the hard days.','2026-09-27 16:54:52',51,95,NULL),(294,'I went through the same thing last year. It does get easier with time.','2026-09-29 06:05:35',62,95,NULL),(295,'I found that a regular sleep schedule made a big difference for me.','2026-10-07 14:45:59',55,95,NULL),(296,'Please talk to your doctor about this, they might adjust your plan.','2026-10-11 10:45:48',31,95,NULL),(297,'Good idea, I will try that this week.','2026-11-30 10:41:10',69,95,294),(298,'I went through the same thing last year. It does get easier with time.','2026-10-13 07:22:05',59,96,NULL),(299,'It took me months to find the right treatment, so do not give up.','2026-10-29 19:48:37',17,97,NULL),(300,'Please talk to your doctor about this, they might adjust your plan.','2026-10-31 02:14:43',20,97,NULL),(301,'I went through the same thing last year. It does get easier with time.','2026-11-16 04:18:36',1,97,NULL),(302,'Has anyone tried this and noticed side effects?','2026-11-22 06:19:27',93,97,NULL),(303,'Great question. I would like to know the answer too.','2026-11-10 11:06:01',26,98,NULL),(304,'That is exactly how I feel too.','2026-11-26 01:33:59',4,98,303),(305,'Great question. I would like to know the answer too.','2026-10-26 05:27:01',99,99,NULL),(306,'Drinking more water and taking short walks helped me a little.','2026-11-12 10:05:25',2,99,NULL),(307,'Same here! I thought I was the only one.','2026-09-21 23:31:09',48,100,NULL),(308,'Have you looked into the resources pinned in this community?','2026-09-22 00:45:05',9,100,NULL),(309,'Sending you lots of support today.','2026-10-14 02:20:56',85,100,NULL),(310,'Writing down questions before appointments helps me remember everything.','2026-11-13 08:25:03',53,100,NULL),(311,'Great question. I would like to know the answer too.','2026-12-01 21:13:41',48,100,NULL),(312,'I went through the same thing last year. It does get easier with time.','2026-08-04 17:09:49',53,101,NULL),(313,'Be gentle with yourself on the hard days.','2026-09-19 09:43:17',43,101,NULL),(314,'My family did not understand at first either. Sharing articles with them helped.','2026-10-08 00:12:39',55,101,NULL),(315,'Thanks, this is really useful information.','2026-10-19 09:52:54',43,101,NULL),(316,'I found that a regular sleep schedule made a big difference for me.','2026-11-21 01:32:44',95,103,NULL),(317,'Thanks, this is really useful information.','2026-11-25 20:32:15',81,103,NULL),(318,'Have you looked into the resources pinned in this community?','2026-10-31 13:28:04',11,104,NULL),(319,'Writing down questions before appointments helps me remember everything.','2026-11-08 14:27:52',32,104,NULL),(320,'Be gentle with yourself on the hard days.','2026-11-12 03:28:10',93,104,NULL),(321,'Good idea, I will try that this week.','2026-11-21 07:21:37',2,104,319),(322,'Have you looked into the resources pinned in this community?','2026-11-29 00:51:29',61,105,NULL),(323,'Could you share a bit more about what helped?','2026-11-30 23:55:49',5,105,322),(324,'Thank you, that really means a lot.','2026-12-01 19:27:55',47,105,323),(325,'Has anyone tried this and noticed side effects?','2026-04-28 12:52:18',73,106,NULL),(326,'Same here! I thought I was the only one.','2026-11-27 02:11:24',64,107,NULL),(327,'It took me months to find the right treatment, so do not give up.','2026-05-27 09:48:48',52,108,NULL),(328,'Same here! I thought I was the only one.','2026-08-17 05:07:52',53,109,NULL),(329,'Congratulations, that is a real win!','2026-09-26 10:03:55',48,109,NULL),(330,'Thanks, this is really useful information.','2026-10-05 04:28:07',77,109,NULL),(331,'Writing down questions before appointments helps me remember everything.','2026-11-08 08:50:40',90,109,NULL),(332,'Great question. I would like to know the answer too.','2026-11-21 17:29:03',72,110,NULL),(333,'My care team suggested a support group and it really helped.','2026-11-25 17:19:00',26,110,NULL),(334,'I will bring this up at my next appointment.','2026-11-29 04:19:10',19,110,333),(335,'Writing down questions before appointments helps me remember everything.','2026-11-30 08:50:52',79,110,NULL),(336,'My family did not understand at first either. Sharing articles with them helped.','2026-10-24 05:19:39',44,111,NULL),(337,'It took me months to find the right treatment, so do not give up.','2026-11-12 17:09:44',44,111,NULL),(338,'Small steps still count. Proud of you for reaching out.','2026-11-30 02:21:12',8,112,NULL),(339,'Congratulations, that is a real win!','2026-10-01 13:44:04',5,113,NULL),(340,'I found that a regular sleep schedule made a big difference for me.','2026-11-29 03:46:20',7,113,NULL),(341,'Sending you lots of support today.','2026-11-25 13:45:16',19,114,NULL),(342,'Have you looked into the resources pinned in this community?','2026-11-27 06:52:21',7,114,NULL),(343,'Thanks for the encouragement!','2026-11-28 03:52:25',89,114,342),(344,'I went through the same thing last year. It does get easier with time.','2026-12-02 16:24:55',98,115,NULL),(345,'It took me months to find the right treatment, so do not give up.','2026-09-18 11:26:48',51,116,NULL),(346,'It took me months to find the right treatment, so do not give up.','2026-10-07 10:23:32',73,116,NULL),(347,'My family did not understand at first either. Sharing articles with them helped.','2026-11-30 14:41:25',6,116,NULL),(348,'Be gentle with yourself on the hard days.','2026-11-30 11:34:00',93,117,NULL),(349,'I went through the same thing last year. It does get easier with time.','2026-10-16 07:02:04',49,118,NULL),(350,'Small steps still count. Proud of you for reaching out.','2026-10-20 11:39:42',29,118,NULL),(351,'Writing down questions before appointments helps me remember everything.','2026-11-11 16:30:58',27,118,NULL),(352,'Has anyone tried this and noticed side effects?','2026-11-17 03:50:23',27,118,NULL),(353,'Be gentle with yourself on the hard days.','2026-06-13 07:51:08',35,119,NULL),(354,'Writing down questions before appointments helps me remember everything.','2026-11-17 19:02:38',87,119,NULL),(355,'Has anyone tried this and noticed side effects?','2026-11-20 17:27:10',87,119,NULL),(356,'I found that a regular sleep schedule made a big difference for me.','2026-11-19 11:03:13',62,120,NULL),(357,'My family did not understand at first either. Sharing articles with them helped.','2026-11-24 21:25:03',64,120,NULL),(358,'Sending you lots of support today.','2026-11-25 21:51:47',7,120,NULL),(359,'Writing down questions before appointments helps me remember everything.','2026-11-30 11:15:51',89,120,NULL),(360,'It took me months to find the right treatment, so do not give up.','2026-11-27 11:27:16',46,121,NULL),(361,'Good idea, I will try that this week.','2026-11-29 12:52:19',55,121,360),(362,'Have you looked into the resources pinned in this community?','2026-11-29 22:01:24',79,121,NULL),(363,'That is exactly how I feel too.','2026-11-30 02:42:15',83,121,361),(364,'Which app do you use?','2026-12-01 20:58:05',100,121,360),(365,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-10-16 04:59:01',89,122,NULL),(366,'Which app do you use?','2026-10-16 06:22:18',93,122,365),(367,'Thanks, this is really useful information.','2026-11-27 16:43:14',24,123,NULL),(368,'Thanks, this is really useful information.','2026-05-21 01:05:14',81,124,NULL),(369,'Has anyone tried this and noticed side effects?','2026-05-05 01:57:36',12,125,NULL),(370,'It took me months to find the right treatment, so do not give up.','2026-11-27 03:24:28',71,125,NULL),(371,'Drinking more water and taking short walks helped me a little.','2026-12-02 02:39:03',71,125,NULL),(372,'Same here! I thought I was the only one.','2026-07-30 13:43:44',89,126,NULL),(373,'It took me months to find the right treatment, so do not give up.','2026-10-30 05:28:20',23,126,NULL),(374,'Drinking more water and taking short walks helped me a little.','2026-11-22 08:13:59',59,127,NULL),(375,'Congratulations, that is a real win!','2026-11-28 05:03:54',13,127,NULL),(376,'Has anyone tried this and noticed side effects?','2026-12-02 07:16:29',51,127,NULL),(377,'My family did not understand at first either. Sharing articles with them helped.','2026-11-15 00:07:27',8,128,NULL),(378,'I went through the same thing last year. It does get easier with time.','2026-11-25 16:17:20',13,128,NULL),(379,'Which app do you use?','2026-11-28 01:28:40',75,128,377),(380,'I found that a regular sleep schedule made a big difference for me.','2026-09-20 23:43:10',78,129,NULL),(381,'Drinking more water and taking short walks helped me a little.','2026-10-26 12:08:02',91,129,NULL),(382,'Have you looked into the resources pinned in this community?','2026-11-29 17:25:19',82,130,NULL),(383,'Thanks for the encouragement!','2026-12-01 12:16:20',37,130,382),(384,'Have you looked into the resources pinned in this community?','2026-12-01 22:28:41',5,130,NULL),(385,'Great question. I would like to know the answer too.','2026-12-02 09:32:15',58,130,NULL),(386,'Thank you for sharing this. You are definitely not alone.','2026-12-02 10:58:07',61,130,NULL),(387,'Small steps still count. Proud of you for reaching out.','2026-12-02 14:13:13',58,130,NULL),(388,'I found that a regular sleep schedule made a big difference for me.','2026-11-10 17:58:47',64,131,NULL),(389,'I went through the same thing last year. It does get easier with time.','2026-11-14 13:00:59',64,131,NULL),(390,'My care team suggested a support group and it really helped.','2026-11-15 18:18:14',7,131,NULL),(391,'My family did not understand at first either. Sharing articles with them helped.','2026-11-19 16:57:54',78,131,NULL),(392,'Be gentle with yourself on the hard days.','2026-11-20 15:04:43',78,131,NULL),(393,'That is exactly how I feel too.','2026-11-21 02:31:06',24,131,388),(394,'I will bring this up at my next appointment.','2026-12-02 00:36:47',91,131,390),(395,'It took me months to find the right treatment, so do not give up.','2026-01-28 12:50:59',84,132,NULL),(396,'Writing down questions before appointments helps me remember everything.','2026-07-05 08:27:13',80,132,NULL),(397,'Great question. I would like to know the answer too.','2026-07-27 10:33:33',39,132,NULL),(398,'Could you share a bit more about what helped?','2026-08-26 03:05:46',96,132,396),(399,'It took me months to find the right treatment, so do not give up.','2026-08-28 19:42:08',29,133,NULL),(400,'Has anyone tried this and noticed side effects?','2026-11-29 23:34:52',82,134,NULL),(401,'Be gentle with yourself on the hard days.','2026-10-16 06:28:51',1,135,NULL),(402,'Thanks for the encouragement!','2026-11-03 09:54:25',55,135,401),(403,'Be gentle with yourself on the hard days.','2026-11-27 01:18:55',1,135,NULL),(404,'Drinking more water and taking short walks helped me a little.','2026-11-29 05:06:50',69,136,NULL),(405,'I found that a regular sleep schedule made a big difference for me.','2026-11-29 07:52:57',100,136,NULL),(406,'I found that a regular sleep schedule made a big difference for me.','2026-11-29 23:51:19',53,137,NULL),(407,'Has anyone tried this and noticed side effects?','2026-11-25 21:45:51',59,138,NULL),(408,'I went through the same thing last year. It does get easier with time.','2026-11-26 03:53:40',21,138,NULL),(409,'Thank you, that really means a lot.','2026-11-30 16:40:21',87,138,407),(410,'I went through the same thing last year. It does get easier with time.','2026-12-01 01:14:21',58,138,NULL),(411,'My care team suggested a support group and it really helped.','2026-12-02 08:05:53',17,138,NULL),(412,'Thank you for sharing this. You are definitely not alone.','2026-11-17 15:27:02',78,139,NULL),(413,'My family did not understand at first either. Sharing articles with them helped.','2026-11-27 02:53:22',46,139,NULL),(414,'Be gentle with yourself on the hard days.','2026-09-30 07:17:28',11,140,NULL),(415,'Same here! I thought I was the only one.','2026-10-23 23:37:05',65,140,NULL),(416,'Has anyone tried this and noticed side effects?','2026-11-20 14:00:42',2,140,NULL),(417,'I went through the same thing last year. It does get easier with time.','2026-11-20 23:51:53',51,140,NULL),(418,'Thank you, that really means a lot.','2026-11-28 05:51:03',89,140,417),(419,'Be gentle with yourself on the hard days.','2026-12-01 13:27:19',29,141,NULL),(420,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-12-01 16:36:22',36,141,NULL),(421,'It took me months to find the right treatment, so do not give up.','2026-10-06 09:39:56',64,142,NULL),(422,'That is exactly how I feel too.','2026-11-27 18:09:07',98,142,421),(423,'I found that a regular sleep schedule made a big difference for me.','2026-09-05 03:40:50',78,143,NULL),(424,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-10-21 19:34:05',7,143,NULL),(425,'My care team suggested a support group and it really helped.','2026-10-31 09:03:06',43,143,NULL),(426,'Sending you lots of support today.','2026-11-24 22:01:06',46,143,NULL),(427,'Drinking more water and taking short walks helped me a little.','2026-11-15 15:45:57',66,144,NULL),(428,'Glad it is working for you.','2026-11-17 15:03:16',83,144,427),(429,'Thank you, that really means a lot.','2026-11-24 18:11:51',100,144,428),(430,'My care team suggested a support group and it really helped.','2026-11-25 11:07:37',82,144,NULL),(431,'Thank you for sharing this. You are definitely not alone.','2026-11-27 16:22:29',24,144,NULL),(432,'Thank you, that really means a lot.','2026-12-01 03:23:41',98,144,427),(433,'I use a tracking app and it makes conversations with my doctor easier.','2026-12-02 05:34:22',82,144,NULL),(434,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-20 03:22:29',62,145,NULL),(435,'Thanks, this is really useful information.','2026-11-25 23:50:22',53,145,NULL),(436,'Thanks, this is really useful information.','2026-11-05 15:24:53',50,146,NULL),(437,'Congratulations, that is a real win!','2026-08-22 21:04:30',86,147,NULL),(438,'I will bring this up at my next appointment.','2026-11-17 09:11:48',6,147,437),(439,'Please talk to your doctor about this, they might adjust your plan.','2026-12-01 17:53:09',6,147,NULL),(440,'Drinking more water and taking short walks helped me a little.','2026-08-14 21:54:05',38,148,NULL),(441,'Have you looked into the resources pinned in this community?','2026-09-08 06:49:08',69,148,NULL),(442,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-04 00:57:10',95,148,NULL),(443,'Thank you for sharing this. You are definitely not alone.','2026-11-23 14:59:34',91,148,NULL),(444,'Could you share a bit more about what helped?','2026-12-01 21:15:02',20,148,442),(445,'Same here! I thought I was the only one.','2026-10-04 18:20:06',9,149,NULL),(446,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-10-29 20:13:06',54,149,NULL),(447,'Please talk to your doctor about this, they might adjust your plan.','2026-11-04 22:18:07',95,149,NULL),(448,'Thank you for sharing this. You are definitely not alone.','2026-12-01 12:11:00',98,150,NULL),(449,'Great question. I would like to know the answer too.','2026-12-02 00:03:48',64,150,NULL),(450,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-10-11 03:46:02',81,151,NULL),(451,'Thank you for sharing this. You are definitely not alone.','2026-11-23 23:08:06',12,151,NULL),(452,'My care team suggested a support group and it really helped.','2026-11-24 13:50:23',68,151,NULL),(453,'Please talk to your doctor about this, they might adjust your plan.','2026-11-25 18:54:01',55,151,NULL),(454,'Good idea, I will try that this week.','2026-11-26 19:53:04',71,151,451),(455,'Writing down questions before appointments helps me remember everything.','2026-11-29 12:31:04',96,151,NULL),(456,'Great question. I would like to know the answer too.','2026-12-01 00:14:44',71,151,NULL),(457,'Has anyone tried this and noticed side effects?','2026-11-01 10:30:16',4,152,NULL),(458,'It took me months to find the right treatment, so do not give up.','2026-11-22 11:38:09',78,153,NULL),(459,'That is exactly how I feel too.','2026-11-28 16:47:34',19,153,458),(460,'My care team suggested a support group and it really helped.','2026-11-10 02:50:38',67,154,NULL),(461,'Writing down questions before appointments helps me remember everything.','2026-11-11 12:26:40',20,154,NULL),(462,'It took me months to find the right treatment, so do not give up.','2026-11-14 04:20:35',27,154,NULL),(463,'Be gentle with yourself on the hard days.','2026-11-25 13:04:20',59,154,NULL),(464,'Great question. I would like to know the answer too.','2026-11-25 15:36:14',59,154,NULL),(465,'Sending you lots of support today.','2026-11-26 10:50:06',41,154,NULL),(466,'Be gentle with yourself on the hard days.','2026-11-30 14:38:45',86,154,NULL),(467,'Small steps still count. Proud of you for reaching out.','2026-10-24 17:11:47',10,155,NULL),(468,'I found that a regular sleep schedule made a big difference for me.','2026-11-30 15:02:53',33,155,NULL),(469,'Has anyone tried this and noticed side effects?','2026-08-09 21:29:34',31,156,NULL),(470,'Great question. I would like to know the answer too.','2026-10-12 08:26:16',49,156,NULL),(471,'I will bring this up at my next appointment.','2026-11-01 05:48:15',67,156,469),(472,'That is exactly how I feel too.','2026-11-11 22:23:21',53,156,470),(473,'I went through the same thing last year. It does get easier with time.','2026-11-13 01:56:36',1,156,NULL),(474,'Have you looked into the resources pinned in this community?','2026-10-31 13:33:24',11,157,NULL),(475,'Please talk to your doctor about this, they might adjust your plan.','2026-11-08 22:11:08',84,157,NULL),(476,'Thank you, that really means a lot.','2026-11-10 18:56:21',92,157,475),(477,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-11 23:02:22',75,157,NULL),(478,'I use a tracking app and it makes conversations with my doctor easier.','2026-11-03 23:41:04',30,158,NULL),(479,'My care team suggested a support group and it really helped.','2026-11-06 01:35:59',36,158,NULL),(480,'Thanks for the encouragement!','2026-11-11 11:56:11',96,158,479),(481,'I found that a regular sleep schedule made a big difference for me.','2026-11-14 10:54:58',31,158,NULL),(482,'I will bring this up at my next appointment.','2026-11-15 17:12:26',4,158,478),(483,'Drinking more water and taking short walks helped me a little.','2026-11-22 15:10:25',15,158,NULL),(484,'Have you looked into the resources pinned in this community?','2026-10-25 02:24:14',69,159,NULL),(485,'Thanks, this is really useful information.','2026-11-21 01:13:09',11,159,NULL),(486,'Writing down questions before appointments helps me remember everything.','2026-11-26 17:24:12',32,159,NULL),(487,'I will bring this up at my next appointment.','2026-11-30 12:44:40',19,159,484),(488,'Thanks, this is really useful information.','2026-11-28 11:06:03',54,160,NULL),(489,'Sending you lots of support today.','2026-11-28 22:32:30',7,160,NULL),(490,'My family did not understand at first either. Sharing articles with them helped.','2026-12-01 09:52:13',61,160,NULL),(491,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-12-01 15:24:46',16,160,NULL),(492,'My family did not understand at first either. Sharing articles with them helped.','2026-11-09 20:34:16',59,161,NULL),(493,'Be gentle with yourself on the hard days.','2026-11-20 02:02:46',59,161,NULL),(494,'I use a tracking app and it makes conversations with my doctor easier.','2026-11-04 06:04:45',78,162,NULL),(495,'Which app do you use?','2026-11-26 23:35:17',91,162,494),(496,'It took me months to find the right treatment, so do not give up.','2026-11-16 21:25:13',72,163,NULL),(497,'That is exactly how I feel too.','2026-11-26 00:25:38',8,163,496),(498,'Have you looked into the resources pinned in this community?','2026-07-23 19:01:01',51,165,NULL),(499,'Has anyone tried this and noticed side effects?','2026-11-01 04:17:21',69,165,NULL),(500,'Small steps still count. Proud of you for reaching out.','2026-11-19 22:44:20',81,165,NULL),(501,'Please talk to your doctor about this, they might adjust your plan.','2026-11-24 01:50:59',95,166,NULL),(502,'It took me months to find the right treatment, so do not give up.','2026-11-24 03:24:03',46,166,NULL),(503,'Good idea, I will try that this week.','2026-11-24 14:17:23',7,166,501),(504,'Thank you, that really means a lot.','2026-11-24 22:04:18',89,166,502),(505,'Thank you for sharing this. You are definitely not alone.','2026-11-26 18:14:18',71,166,NULL),(506,'Please talk to your doctor about this, they might adjust your plan.','2026-11-27 01:15:12',4,166,NULL),(507,'Thank you, that really means a lot.','2026-12-02 00:06:54',7,166,501),(508,'Congratulations, that is a real win!','2026-11-27 22:20:59',6,167,NULL),(509,'I use a tracking app and it makes conversations with my doctor easier.','2026-07-22 10:48:02',58,168,NULL),(510,'My care team suggested a support group and it really helped.','2026-11-11 17:48:21',59,168,NULL),(511,'Glad it is working for you.','2026-11-20 07:55:52',7,168,509),(512,'Congratulations, that is a real win!','2026-11-25 18:12:30',72,169,NULL),(513,'Great question. I would like to know the answer too.','2026-11-29 22:55:57',8,170,NULL),(514,'Be gentle with yourself on the hard days.','2026-11-03 07:10:53',20,171,NULL),(515,'Has anyone tried this and noticed side effects?','2026-10-12 02:57:16',3,172,NULL),(516,'Drinking more water and taking short walks helped me a little.','2026-11-02 08:39:23',14,172,NULL),(517,'I will bring this up at my next appointment.','2026-11-16 13:25:54',80,172,516),(518,'Thanks, this is really useful information.','2026-07-26 10:45:13',86,173,NULL),(519,'Which app do you use?','2026-11-16 14:30:19',42,173,518),(520,'Small steps still count. Proud of you for reaching out.','2026-09-13 07:48:26',12,174,NULL),(521,'I will bring this up at my next appointment.','2026-10-26 20:49:50',2,174,520),(522,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-29 21:50:46',12,175,NULL),(523,'Congratulations, that is a real win!','2026-11-30 00:20:10',2,175,NULL),(524,'I found that a regular sleep schedule made a big difference for me.','2026-11-30 02:24:42',18,175,NULL),(525,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-11-30 17:36:59',96,175,NULL),(526,'Be gentle with yourself on the hard days.','2026-12-01 08:10:35',53,175,NULL),(527,'Good idea, I will try that this week.','2026-12-01 21:26:17',18,175,524),(528,'Has anyone tried this and noticed side effects?','2026-12-02 04:39:45',98,175,NULL),(529,'Be gentle with yourself on the hard days.','2026-10-21 03:28:59',4,176,NULL),(530,'Small steps still count. Proud of you for reaching out.','2026-12-01 01:06:20',27,177,NULL),(531,'Thank you for sharing this. You are definitely not alone.','2026-12-01 14:54:32',53,177,NULL),(532,'I use a tracking app and it makes conversations with my doctor easier.','2026-12-01 18:44:03',53,177,NULL),(533,'Sending you lots of support today.','2026-12-02 01:43:43',17,177,NULL),(534,'My family did not understand at first either. Sharing articles with them helped.','2026-12-02 03:37:59',77,177,NULL),(535,'It took me months to find the right treatment, so do not give up.','2026-11-27 07:42:01',14,178,NULL),(536,'My care team suggested a support group and it really helped.','2026-11-29 04:57:56',92,178,NULL),(537,'Writing down questions before appointments helps me remember everything.','2026-11-30 09:48:43',65,178,NULL),(538,'Great question. I would like to know the answer too.','2026-11-30 10:24:02',14,178,NULL),(539,'My family did not understand at first either. Sharing articles with them helped.','2026-10-29 03:44:19',81,179,NULL),(540,'Sending you lots of support today.','2026-11-26 01:09:35',87,179,NULL),(541,'Small steps still count. Proud of you for reaching out.','2026-10-23 04:34:50',92,180,NULL),(542,'Sending you lots of support today.','2026-11-26 06:29:07',9,181,NULL),(543,'My family did not understand at first either. Sharing articles with them helped.','2026-11-28 04:18:58',27,181,NULL),(544,'Thank you for sharing this. You are definitely not alone.','2026-11-29 12:08:03',31,181,NULL),(545,'Drinking more water and taking short walks helped me a little.','2026-10-21 01:29:03',98,182,NULL),(546,'Sending you lots of support today.','2026-11-04 17:41:21',64,182,NULL),(547,'Thank you for sharing this. You are definitely not alone.','2026-11-08 16:41:00',78,182,NULL),(548,'Drinking more water and taking short walks helped me a little.','2026-11-09 06:21:42',66,182,NULL),(549,'My care team suggested a support group and it really helped.','2026-11-18 19:21:57',55,183,NULL),(550,'Good idea, I will try that this week.','2026-11-20 00:37:52',91,183,549),(551,'Which app do you use?','2026-11-21 22:32:16',41,183,549),(552,'Thank you for sharing this. You are definitely not alone.','2026-09-24 14:30:48',92,184,NULL),(553,'Glad it is working for you.','2026-10-07 10:07:25',92,184,552),(554,'That is exactly how I feel too.','2026-10-15 23:48:07',17,184,553),(555,'Please talk to your doctor about this, they might adjust your plan.','2026-09-15 12:47:07',23,185,NULL),(556,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-10-27 22:29:55',13,185,NULL),(557,'Thanks for the encouragement!','2026-11-02 07:57:59',72,185,555),(558,'I use a tracking app and it makes conversations with my doctor easier.','2026-11-25 04:24:23',72,185,NULL),(559,'Please talk to your doctor about this, they might adjust your plan.','2026-11-23 01:26:54',25,186,NULL),(560,'Have you looked into the resources pinned in this community?','2026-11-26 19:30:57',93,186,NULL),(561,'I found that a regular sleep schedule made a big difference for me.','2026-09-07 01:57:38',65,187,NULL),(562,'Could you share a bit more about what helped?','2026-10-05 15:48:04',100,187,561),(563,'I use a tracking app and it makes conversations with my doctor easier.','2026-10-30 05:39:37',14,188,NULL),(564,'Sending you lots of support today.','2026-11-12 07:29:24',89,188,NULL),(565,'That is exactly how I feel too.','2026-11-18 07:58:37',89,188,563),(566,'That is exactly how I feel too.','2026-11-24 01:30:05',97,188,564),(567,'Sending you lots of support today.','2026-11-26 20:31:55',49,189,NULL),(568,'Thanks for the encouragement!','2026-11-28 09:33:59',41,189,567),(569,'Sending you lots of support today.','2026-12-01 20:44:23',50,189,NULL),(570,'My family did not understand at first either. Sharing articles with them helped.','2026-08-28 22:31:37',1,190,NULL),(571,'Thanks, this is really useful information.','2026-09-04 08:44:59',87,190,NULL),(572,'Same here! I thought I was the only one.','2026-08-28 19:27:11',96,191,NULL),(573,'Thanks for the encouragement!','2026-10-22 21:46:41',56,191,572),(574,'I use a tracking app and it makes conversations with my doctor easier.','2026-11-21 10:02:02',56,191,NULL),(575,'Thanks, this is really useful information.','2026-11-29 15:57:35',67,191,NULL),(576,'Congratulations, that is a real win!','2026-10-11 07:04:53',69,193,NULL),(577,'That is exactly how I feel too.','2026-11-11 10:27:35',100,193,576),(578,'Same here! I thought I was the only one.','2026-11-13 15:56:49',54,193,NULL),(579,'That is exactly how I feel too.','2026-11-13 21:07:12',54,193,576),(580,'Same here! I thought I was the only one.','2026-11-15 20:33:19',9,193,NULL),(581,'Have you looked into the resources pinned in this community?','2026-11-17 11:53:51',10,193,NULL),(582,'I went through the same thing last year. It does get easier with time.','2026-11-28 17:02:46',35,193,NULL),(583,'Sending you lots of support today.','2026-12-02 07:14:02',7,194,NULL),(584,'My care team suggested a support group and it really helped.','2026-11-28 00:52:18',24,195,NULL),(585,'I went through the same thing last year. It does get easier with time.','2026-11-28 02:14:45',71,195,NULL),(586,'My care team suggested a support group and it really helped.','2026-11-29 02:45:18',98,195,NULL),(587,'My care team suggested a support group and it really helped.','2026-11-29 12:00:19',24,195,NULL),(588,'Please talk to your doctor about this, they might adjust your plan.','2026-11-25 01:01:58',76,196,NULL),(589,'Thank you for sharing this. You are definitely not alone.','2026-11-28 02:14:55',51,196,NULL),(590,'Same here! I thought I was the only one.','2026-12-02 02:10:58',33,196,NULL),(591,'I found that a regular sleep schedule made a big difference for me.','2026-11-21 21:55:35',8,197,NULL),(592,'My care team suggested a support group and it really helped.','2026-11-30 03:03:34',87,197,NULL),(593,'Have you looked into the resources pinned in this community?','2026-12-02 10:06:02',87,197,NULL),(594,'I went through the same thing last year. It does get easier with time.','2026-11-30 16:25:37',73,198,NULL),(595,'I went through the same thing last year. It does get easier with time.','2026-12-01 19:08:07',37,198,NULL),(596,'Same here! I thought I was the only one.','2026-10-03 20:48:49',41,199,NULL),(597,'Keeping a daily journal helped me notice patterns in my symptoms.','2026-10-05 22:44:56',51,199,NULL),(598,'Glad it is working for you.','2026-11-27 14:24:43',7,199,597),(599,'Same here! I thought I was the only one.','2026-11-28 23:37:26',82,199,NULL),(600,'I use a tracking app and it makes conversations with my doctor easier.','2026-09-27 16:52:26',89,200,NULL);
/*!40000 ALTER TABLE `comment` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_comment_before_insert` BEFORE INSERT ON `comment` FOR EACH ROW BEGIN
  DECLARE v_status       VARCHAR(10);
  DECLARE v_community_id INT;
  DECLARE v_parent_disc  INT;

  SELECT status, community_id INTO v_status, v_community_id
  FROM discussion WHERE discussion_id = NEW.discussion_id;

  IF v_status = 'closed' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Comments can only be added to open discussions.';
  END IF;
  IF NOT fn_is_member(NEW.user_id, v_community_id) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Only community members can comment.';
  END IF;
  IF NEW.parent_comment_id IS NOT NULL THEN
    SELECT discussion_id INTO v_parent_disc
    FROM comment WHERE comment_id = NEW.parent_comment_id;
    IF v_parent_disc IS NULL OR v_parent_disc <> NEW.discussion_id THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'A reply must belong to the same discussion as its parent comment.';
    END IF;
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `community`
--

DROP TABLE IF EXISTS `community`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community` (
  `community_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `creation_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('active','archived') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `topic_id` int NOT NULL,
  PRIMARY KEY (`community_id`),
  UNIQUE KEY `name` (`name`),
  KEY `fk_community_topic` (`topic_id`),
  CONSTRAINT `fk_community_topic` FOREIGN KEY (`topic_id`) REFERENCES `health_topic` (`topic_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community`
--

LOCK TABLES `community` WRITE;
/*!40000 ALTER TABLE `community` DISABLE KEYS */;
INSERT INTO `community` VALUES (1,'Type 1 Diabetes Warriors','A place for people living with type 1 diabetes to share tips and encouragement.','2024-08-28 14:06:15','active',1),(2,'Type 2 Diabetes Lifestyle','Food, exercise, and medication experiences for managing type 2 diabetes.','2024-10-08 15:21:10','active',1),(3,'Heart Surgery Recovery','Support for patients and families before and after heart surgery.','2024-09-04 04:12:42','active',2),(4,'Anxiety and Depression Support','A judgment-free space to talk about anxiety, depression, and coping.','2024-10-25 21:48:15','active',3),(5,'Breast Cancer Survivors','Survivors and patients sharing their journeys through treatment and beyond.','2024-07-02 14:06:56','active',4),(6,'Asthma Parents Circle','Parents of children with asthma helping each other.','2024-09-22 12:05:16','archived',5),(7,'Migraine Relief Group','Triggers, treatments, and everyday life with migraines.','2024-08-29 12:48:23','active',6),(8,'Fibromyalgia Friends','Living well with fibromyalgia and chronic fatigue.','2024-09-21 23:06:59','active',6),(9,'Living with Lupus','Support and information for people living with lupus.','2024-07-20 16:11:49','active',7),(10,'Rheumatoid Arthritis Support','Managing joint pain, flares, and treatment for rheumatoid arthritis.','2024-08-20 05:36:50','active',7),(11,'Insomnia Help Desk','Sharing what helps with sleepless nights.','2024-09-09 02:54:01','archived',8),(12,'New Moms Support','New mothers supporting each other through the first year.','2024-08-16 21:39:51','active',9),(13,'IBS and Crohn\'s Community','Diet, flares, and daily life with digestive conditions.','2024-10-07 10:11:08','active',10),(14,'Long COVID Recovery','People recovering from lasting COVID-19 symptoms.','2024-09-14 15:09:44','active',11),(15,'Caregivers Corner','Support for people caring for a loved one with a health condition.','2024-10-28 01:45:22','active',12);
/*!40000 ALTER TABLE `community` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_community_before_update` BEFORE UPDATE ON `community` FOR EACH ROW BEGIN
  IF CHAR_LENGTH(TRIM(NEW.name)) = 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Community name cannot be empty.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `content_exception`
--

DROP TABLE IF EXISTS `content_exception`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `content_exception` (
  `exception_id` int NOT NULL AUTO_INCREMENT,
  `reason` enum('spam','misinformation','harassment','inappropriate','other') COLLATE utf8mb4_unicode_ci NOT NULL,
  `details` text COLLATE utf8mb4_unicode_ci,
  `report_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('pending','resolved','dismissed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `resolution_date` datetime DEFAULT NULL,
  `reporter_id` int NOT NULL,
  `reviewer_id` int DEFAULT NULL,
  `discussion_id` int DEFAULT NULL,
  `comment_id` int DEFAULT NULL,
  `resource_id` int DEFAULT NULL,
  PRIMARY KEY (`exception_id`),
  KEY `fk_exception_reporter` (`reporter_id`),
  KEY `fk_exception_reviewer` (`reviewer_id`),
  KEY `fk_exception_discussion` (`discussion_id`),
  KEY `fk_exception_comment` (`comment_id`),
  KEY `fk_exception_resource` (`resource_id`),
  CONSTRAINT `fk_exception_comment` FOREIGN KEY (`comment_id`) REFERENCES `comment` (`comment_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_exception_discussion` FOREIGN KEY (`discussion_id`) REFERENCES `discussion` (`discussion_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_exception_reporter` FOREIGN KEY (`reporter_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_exception_resource` FOREIGN KEY (`resource_id`) REFERENCES `resource` (`resource_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_exception_reviewer` FOREIGN KEY (`reviewer_id`) REFERENCES `user` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `chk_exception_dates` CHECK (((`resolution_date` is null) or (`resolution_date` >= `report_date`))),
  CONSTRAINT `chk_exception_resolution` CHECK ((((`status` = _utf8mb4'pending') and (`resolution_date` is null)) or ((`status` <> _utf8mb4'pending') and (`resolution_date` is not null))))
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `content_exception`
--

LOCK TABLES `content_exception` WRITE;
/*!40000 ALTER TABLE `content_exception` DISABLE KEYS */;
INSERT INTO `content_exception` VALUES (1,'misinformation','This claims a cure that is not supported by evidence.','2026-11-21 23:40:02','pending',NULL,45,NULL,NULL,289,NULL),(2,'harassment','Personal attack in the replies.','2026-12-01 16:42:25','resolved','2026-12-02 09:36:23',22,9,NULL,321,NULL),(3,'misinformation','The medical advice here could be dangerous.','2026-12-01 02:12:07','dismissed','2026-12-01 07:37:41',82,4,NULL,412,NULL),(4,'other',NULL,'2026-12-02 01:50:47','pending',NULL,100,NULL,NULL,505,NULL),(5,'other','The link in this post does not work.','2026-11-28 12:27:58','resolved','2026-12-02 02:59:58',48,9,NULL,NULL,106),(6,'harassment','This comment is rude toward another member.','2026-11-26 14:26:08','resolved','2026-12-02 02:29:12',24,2,170,NULL,NULL),(7,'spam','This looks like an advertisement.','2026-11-05 05:53:40','pending',NULL,61,NULL,54,NULL,NULL),(8,'harassment','This comment is rude toward another member.','2026-10-18 02:24:08','pending',NULL,51,NULL,NULL,NULL,59),(9,'inappropriate','Off-topic content for this community.','2026-11-05 17:02:41','dismissed','2026-11-26 00:39:46',17,3,2,NULL,NULL),(10,'other','The link in this post does not work.','2026-11-21 23:44:32','pending',NULL,17,NULL,NULL,321,NULL),(11,'other','The link in this post does not work.','2026-11-10 08:17:57','pending',NULL,6,NULL,NULL,280,NULL),(12,'harassment','Personal attack in the replies.','2026-11-17 22:56:06','resolved','2026-11-30 20:44:23',24,9,154,NULL,NULL),(13,'inappropriate','Contains personal medical details of another person.','2026-11-30 21:13:21','pending',NULL,60,NULL,NULL,79,NULL),(14,'inappropriate','Off-topic content for this community.','2026-11-29 08:38:10','pending',NULL,87,NULL,NULL,30,NULL),(15,'harassment','Personal attack in the replies.','2026-11-26 16:09:28','dismissed','2026-12-01 17:18:01',42,6,NULL,471,NULL),(16,'misinformation','This claims a cure that is not supported by evidence.','2026-12-02 11:13:58','resolved','2026-12-02 14:23:16',66,6,NULL,384,NULL),(17,'harassment','This comment is rude toward another member.','2026-09-07 22:59:24','pending',NULL,76,NULL,NULL,NULL,30),(18,'spam','Repeated promotional links.','2026-09-18 04:04:45','pending',NULL,17,NULL,NULL,NULL,30),(19,'inappropriate','Contains personal medical details of another person.','2026-11-19 07:31:09','dismissed','2026-11-23 01:16:03',72,6,NULL,421,NULL),(20,'other','The link in this post does not work.','2026-09-10 13:14:29','dismissed','2026-11-04 21:14:10',54,8,81,NULL,NULL),(21,'inappropriate','Contains personal medical details of another person.','2026-12-02 05:24:05','dismissed','2026-12-02 09:39:54',13,6,NULL,154,NULL),(22,'harassment','Personal attack in the replies.','2026-10-06 07:07:00','dismissed','2026-11-21 12:33:02',79,7,NULL,552,NULL),(23,'inappropriate','Off-topic content for this community.','2026-12-02 15:54:52','resolved','2026-12-02 16:19:04',29,9,NULL,376,NULL),(24,'misinformation','The medical advice here could be dangerous.','2026-11-28 16:35:50','pending',NULL,86,NULL,NULL,275,NULL),(25,'spam','Repeated promotional links.','2026-10-27 11:21:10','pending',NULL,61,NULL,NULL,205,NULL),(26,'misinformation','This claims a cure that is not supported by evidence.','2026-10-12 18:37:10','pending',NULL,41,NULL,NULL,295,NULL),(27,'harassment','This comment is rude toward another member.','2026-11-26 01:32:30','pending',NULL,66,NULL,NULL,NULL,102),(28,'harassment','Personal attack in the replies.','2026-10-06 06:15:45','pending',NULL,4,NULL,179,NULL,NULL),(29,'other','The link in this post does not work.','2026-12-02 03:19:02','resolved','2026-12-02 11:02:11',63,2,NULL,65,NULL),(30,'misinformation','The medical advice here could be dangerous.','2026-09-08 12:54:04','resolved','2026-11-13 02:56:12',67,8,NULL,253,NULL),(31,'other',NULL,'2026-10-28 08:37:33','pending',NULL,47,NULL,NULL,NULL,99),(32,'misinformation','This claims a cure that is not supported by evidence.','2026-12-01 20:37:31','resolved','2026-12-02 09:59:50',71,5,138,NULL,NULL),(33,'misinformation','This claims a cure that is not supported by evidence.','2026-12-01 04:18:40','resolved','2026-12-01 23:59:11',69,9,NULL,456,NULL),(34,'misinformation','This claims a cure that is not supported by evidence.','2026-11-30 23:44:45','resolved','2026-12-01 18:37:23',80,4,NULL,NULL,26),(35,'inappropriate','Contains personal medical details of another person.','2026-08-28 12:57:50','resolved','2026-11-12 19:00:50',95,3,122,NULL,NULL),(36,'other',NULL,'2026-11-27 11:12:27','dismissed','2026-11-27 21:30:47',59,3,NULL,381,NULL),(37,'harassment','This comment is rude toward another member.','2026-12-02 11:28:53','pending',NULL,94,NULL,NULL,214,NULL),(38,'other','The link in this post does not work.','2026-10-27 16:37:17','dismissed','2026-11-19 05:54:49',52,6,NULL,305,NULL),(39,'misinformation','The medical advice here could be dangerous.','2026-10-10 07:35:26','resolved','2026-11-19 02:08:52',68,7,NULL,12,NULL),(40,'inappropriate','Off-topic content for this community.','2026-09-30 17:12:57','pending',NULL,51,NULL,NULL,292,NULL);
/*!40000 ALTER TABLE `content_exception` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_exception_before_insert` BEFORE INSERT ON `content_exception` FOR EACH ROW BEGIN
  IF (NEW.discussion_id IS NOT NULL) + (NEW.comment_id IS NOT NULL)
     + (NEW.resource_id IS NOT NULL) <> 1 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'An exception must refer to exactly one discussion, comment, or resource.';
  END IF;
  IF NEW.reviewer_id IS NOT NULL AND NOT fn_is_moderator(NEW.reviewer_id) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Only a moderator can review an exception.';
  END IF;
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_exception_before_update` BEFORE UPDATE ON `content_exception` FOR EACH ROW BEGIN
  IF (NEW.discussion_id IS NOT NULL) + (NEW.comment_id IS NOT NULL)
     + (NEW.resource_id IS NOT NULL) <> 1 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'An exception must refer to exactly one discussion, comment, or resource.';
  END IF;
  IF NEW.reviewer_id IS NOT NULL AND NOT fn_is_moderator(NEW.reviewer_id) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Only a moderator can review an exception.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `discussion`
--

DROP TABLE IF EXISTS `discussion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discussion` (
  `discussion_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `creation_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('open','closed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `user_id` int NOT NULL,
  `community_id` int NOT NULL,
  PRIMARY KEY (`discussion_id`),
  KEY `fk_discussion_user` (`user_id`),
  KEY `fk_discussion_community` (`community_id`),
  CONSTRAINT `fk_discussion_community` FOREIGN KEY (`community_id`) REFERENCES `community` (`community_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_discussion_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_discussion_content` CHECK ((char_length(trim(`content`)) > 0)),
  CONSTRAINT `chk_discussion_title` CHECK ((char_length(trim(`title`)) > 0))
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussion`
--

LOCK TABLES `discussion` WRITE;
/*!40000 ALTER TABLE `discussion` DISABLE KEYS */;
INSERT INTO `discussion` VALUES (1,'Best apps or trackers for lupus?','I am new here and still learning how to live with lupus. Some days are easier than others, and I am trying to find a routine that works. Any advice would really help.','2026-11-13 16:34:45','open',95,9),(2,'Travel tips when living with postpartum recovery','My doctor recently brought up postpartum recovery and I am still trying to understand it. I keep reading different advice online and it is hard to know what to trust. Any advice would really help.','2026-10-05 15:58:24','open',18,12),(3,'Medication side effects, share your experience','I am new here and still learning how to live with anxiety and depression. Some days are easier than others, and I am trying to find a routine that works. Did anyone else go through something similar?','2026-03-07 01:55:19','open',31,4),(4,'Insurance and costs for caregiving care','This community has helped me a lot, so I wanted to ask something. My family is supportive, but they do not always understand what it feels like. What questions should I ask my doctor?','2026-08-04 00:26:13','closed',16,15),(5,'Small win today, wanted to share','I am new here and still learning how to live with caregiving. I keep reading different advice online and it is hard to know what to trust. Any advice would really help.','2026-11-23 12:44:24','open',80,15),(6,'Best apps or trackers for long COVID?','My doctor recently brought up long COVID and I am still trying to understand it. My family is supportive, but they do not always understand what it feels like. What has worked for you?','2026-11-24 12:19:11','open',83,14),(7,'Has anyone tried therapy for postpartum recovery?','My doctor recently brought up postpartum recovery and I am still trying to understand it. Work has been stressful, and I think it affects how I feel. What has worked for you?','2026-08-28 14:35:01','open',24,12),(8,'Medication side effects, share your experience','This community has helped me a lot, so I wanted to ask something. I have an appointment coming up and want to be better prepared this time. Any advice would really help.','2026-10-24 04:14:26','open',83,9),(9,'Exercise routines that work with postpartum recovery','This community has helped me a lot, so I wanted to ask something. Some days are easier than others, and I am trying to find a routine that works. Did anyone else go through something similar?','2026-03-16 09:22:15','closed',53,12),(10,'How do you explain postpartum recovery to family and friends?','My doctor recently brought up postpartum recovery and I am still trying to understand it. I tried a few changes to my daily habits and saw small improvements. Did anyone else go through something similar?','2026-01-24 18:52:11','open',2,12),(11,'What helped you most in your first year with rheumatoid arthritis?','Things have been up and down with rheumatoid arthritis this month. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2026-07-20 11:13:08','open',62,10),(12,'Medication side effects, share your experience','This community has helped me a lot, so I wanted to ask something. I tried a few changes to my daily habits and saw small improvements. What questions should I ask my doctor?','2026-10-18 21:40:29','open',67,7),(13,'Questions about new treatment options for postpartum recovery','Things have been up and down with postpartum recovery this month. I tried a few changes to my daily habits and saw small improvements. Any advice would really help.','2026-05-30 01:39:58','open',81,12),(14,'Support for partners and family members','My doctor recently brought up anxiety and depression and I am still trying to understand it. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2026-10-25 06:54:35','open',10,4),(15,'Exercise routines that work with type 1 diabetes','I am new here and still learning how to live with type 1 diabetes. Some days are easier than others, and I am trying to find a routine that works. Thank you for reading, and I would love to hear your stories.','2026-07-19 18:00:41','open',7,1),(16,'Best apps or trackers for breast cancer?','I am new here and still learning how to live with breast cancer. My family is supportive, but they do not always understand what it feels like. What has worked for you?','2026-03-19 15:12:40','open',73,5),(17,'Insurance and costs for heart surgery recovery care','I have been dealing with heart surgery recovery for a while now and wanted to hear from others. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2025-12-22 12:08:31','open',73,3),(18,'Travel tips when living with childhood asthma','Things have been up and down with childhood asthma this month. Work has been stressful, and I think it affects how I feel. What has worked for you?','2026-09-18 22:32:36','open',56,6),(19,'Just diagnosed with childhood asthma, where do I start?','Things have been up and down with childhood asthma this month. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2026-11-05 12:23:47','closed',7,6),(20,'Exercise routines that work with type 1 diabetes','I am new here and still learning how to live with type 1 diabetes. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2026-06-15 19:45:07','open',51,1),(21,'How do you manage lupus on bad days?','Things have been up and down with lupus this month. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2026-11-24 03:11:35','open',82,9),(22,'How do you explain postpartum recovery to family and friends?','I am new here and still learning how to live with postpartum recovery. I tried a few changes to my daily habits and saw small improvements. Thank you for reading, and I would love to hear your stories.','2025-10-26 19:06:09','open',89,12),(23,'Looking for diet advice for childhood asthma','Things have been up and down with childhood asthma this month. My family is supportive, but they do not always understand what it feels like. Any advice would really help.','2026-11-02 17:53:32','closed',26,6),(24,'How do you manage long COVID on bad days?','I have been dealing with long COVID for a while now and wanted to hear from others. I have an appointment coming up and want to be better prepared this time. What has worked for you?','2026-10-31 14:28:35','open',9,14),(25,'Working full time with migraines','My doctor recently brought up migraines and I am still trying to understand it. I have an appointment coming up and want to be better prepared this time. What has worked for you?','2026-09-22 16:39:59','closed',86,7),(26,'Small win today, wanted to share','I am new here and still learning how to live with fibromyalgia. I have an appointment coming up and want to be better prepared this time. What questions should I ask my doctor?','2026-02-15 03:25:34','open',96,8),(27,'What helped you most in your first year with childhood asthma?','I have been dealing with childhood asthma for a while now and wanted to hear from others. I have an appointment coming up and want to be better prepared this time. Any advice would really help.','2026-10-19 18:03:31','open',44,6),(28,'Questions about new treatment options for heart surgery recovery','This community has helped me a lot, so I wanted to ask something. I have an appointment coming up and want to be better prepared this time. What questions should I ask my doctor?','2026-11-21 03:54:30','open',98,3),(29,'Insurance and costs for long COVID care','I am new here and still learning how to live with long COVID. I keep reading different advice online and it is hard to know what to trust. Any advice would really help.','2026-10-09 16:01:28','open',13,14),(30,'Best apps or trackers for anxiety and depression?','Things have been up and down with anxiety and depression this month. I keep reading different advice online and it is hard to know what to trust. Thank you for reading, and I would love to hear your stories.','2026-04-07 06:02:17','open',51,4),(31,'Small win today, wanted to share','I am new here and still learning how to live with childhood asthma. I tried a few changes to my daily habits and saw small improvements. What has worked for you?','2026-10-28 11:41:14','open',22,6),(32,'Looking for diet advice for fibromyalgia','I am new here and still learning how to live with fibromyalgia. Work has been stressful, and I think it affects how I feel. What has worked for you?','2026-11-03 00:35:06','closed',56,8),(33,'Looking for diet advice for type 1 diabetes','I have been dealing with type 1 diabetes for a while now and wanted to hear from others. My family is supportive, but they do not always understand what it feels like. What has worked for you?','2026-11-08 20:52:52','open',32,1),(34,'What helped you most in your first year with lupus?','I am new here and still learning how to live with lupus. Some days are easier than others, and I am trying to find a routine that works. Thank you for reading, and I would love to hear your stories.','2026-11-25 13:13:37','open',82,9),(35,'Medication side effects, share your experience','My doctor recently brought up IBS and Crohn\'s disease and I am still trying to understand it. My family is supportive, but they do not always understand what it feels like. Did anyone else go through something similar?','2026-11-18 02:55:36','open',20,13),(36,'Best apps or trackers for lupus?','My doctor recently brought up lupus and I am still trying to understand it. Work has been stressful, and I think it affects how I feel. Any advice would really help.','2026-02-02 18:27:12','open',78,9),(37,'Small win today, wanted to share','My doctor recently brought up insomnia and I am still trying to understand it. I tried a few changes to my daily habits and saw small improvements. Did anyone else go through something similar?','2026-08-28 00:20:45','open',69,11),(38,'Tips for talking to your doctor about childhood asthma','I have been dealing with childhood asthma for a while now and wanted to hear from others. My family is supportive, but they do not always understand what it feels like. What questions should I ask my doctor?','2026-10-30 16:22:41','open',9,6),(39,'Working full time with rheumatoid arthritis','Things have been up and down with rheumatoid arthritis this month. My family is supportive, but they do not always understand what it feels like. Any advice would really help.','2026-11-07 09:09:01','closed',28,10),(40,'Has anyone tried therapy for caregiving?','This community has helped me a lot, so I wanted to ask something. Some days are easier than others, and I am trying to find a routine that works. What questions should I ask my doctor?','2026-10-17 20:10:06','open',60,15),(41,'Working full time with long COVID','I am new here and still learning how to live with long COVID. I have an appointment coming up and want to be better prepared this time. Did anyone else go through something similar?','2026-10-19 08:03:36','open',29,14),(42,'Has anyone tried therapy for insomnia?','This community has helped me a lot, so I wanted to ask something. I keep reading different advice online and it is hard to know what to trust. What has worked for you?','2026-11-08 05:54:08','open',69,11),(43,'Small win today, wanted to share','My doctor recently brought up breast cancer and I am still trying to understand it. My family is supportive, but they do not always understand what it feels like. What has worked for you?','2026-07-18 16:21:12','open',75,5),(44,'Travel tips when living with type 1 diabetes','This community has helped me a lot, so I wanted to ask something. I tried a few changes to my daily habits and saw small improvements. Any advice would really help.','2026-11-29 06:44:22','open',93,1),(45,'Medication side effects, share your experience','I am new here and still learning how to live with caregiving. Some days are easier than others, and I am trying to find a routine that works. Thank you for reading, and I would love to hear your stories.','2026-11-05 04:00:56','open',100,15),(46,'Best apps or trackers for heart surgery recovery?','Things have been up and down with heart surgery recovery this month. I have an appointment coming up and want to be better prepared this time. Any advice would really help.','2026-09-21 14:11:22','open',50,3),(47,'How do you explain lupus to family and friends?','I have been dealing with lupus for a while now and wanted to hear from others. I have an appointment coming up and want to be better prepared this time. What has worked for you?','2026-11-10 08:37:17','closed',46,9),(48,'How do you explain type 2 diabetes to family and friends?','My doctor recently brought up type 2 diabetes and I am still trying to understand it. My family is supportive, but they do not always understand what it feels like. What has worked for you?','2026-02-28 08:44:10','open',65,2),(49,'Feeling alone with postpartum recovery lately','I have been dealing with postpartum recovery for a while now and wanted to hear from others. My family is supportive, but they do not always understand what it feels like. What questions should I ask my doctor?','2026-09-23 09:58:18','open',68,12),(50,'Medication side effects, share your experience','Things have been up and down with type 1 diabetes this month. My family is supportive, but they do not always understand what it feels like. What questions should I ask my doctor?','2026-08-02 17:06:02','open',14,1),(51,'How do you explain insomnia to family and friends?','This community has helped me a lot, so I wanted to ask something. Some days are easier than others, and I am trying to find a routine that works. Did anyone else go through something similar?','2026-11-18 02:59:50','open',17,11),(52,'How do you manage postpartum recovery on bad days?','I am new here and still learning how to live with postpartum recovery. I tried a few changes to my daily habits and saw small improvements. Thank you for reading, and I would love to hear your stories.','2026-06-02 17:20:41','open',93,12),(53,'How do you explain IBS and Crohn\'s disease to family and friends?','My doctor recently brought up IBS and Crohn\'s disease and I am still trying to understand it. My family is supportive, but they do not always understand what it feels like. Any advice would really help.','2026-10-25 08:48:05','closed',95,13),(54,'Support for partners and family members','I am new here and still learning how to live with childhood asthma. Some days are easier than others, and I am trying to find a routine that works. Thank you for reading, and I would love to hear your stories.','2026-10-18 19:55:06','open',26,6),(55,'Medication side effects, share your experience','I am new here and still learning how to live with type 2 diabetes. My family is supportive, but they do not always understand what it feels like. Any advice would really help.','2026-11-20 22:29:15','open',19,2),(56,'Tips for talking to your doctor about postpartum recovery','I have been dealing with postpartum recovery for a while now and wanted to hear from others. Work has been stressful, and I think it affects how I feel. Thank you for reading, and I would love to hear your stories.','2026-11-22 12:42:18','open',18,12),(57,'Best apps or trackers for long COVID?','My doctor recently brought up long COVID and I am still trying to understand it. I tried a few changes to my daily habits and saw small improvements. Any advice would really help.','2026-09-24 15:42:44','open',76,14),(58,'Just diagnosed with lupus, where do I start?','I am new here and still learning how to live with lupus. Work has been stressful, and I think it affects how I feel. What questions should I ask my doctor?','2026-09-24 08:52:23','open',51,9),(59,'Travel tips when living with rheumatoid arthritis','I have been dealing with rheumatoid arthritis for a while now and wanted to hear from others. My family is supportive, but they do not always understand what it feels like. Thank you for reading, and I would love to hear your stories.','2026-11-27 05:44:20','closed',98,10),(60,'How do you explain lupus to family and friends?','My doctor recently brought up lupus and I am still trying to understand it. I tried a few changes to my daily habits and saw small improvements. Did anyone else go through something similar?','2026-11-30 15:54:22','closed',4,9),(61,'Has anyone tried therapy for rheumatoid arthritis?','I have been dealing with rheumatoid arthritis for a while now and wanted to hear from others. I tried a few changes to my daily habits and saw small improvements. Any advice would really help.','2026-11-15 19:47:02','closed',91,10),(62,'Medication side effects, share your experience','I have been dealing with caregiving for a while now and wanted to hear from others. My family is supportive, but they do not always understand what it feels like. What questions should I ask my doctor?','2026-07-29 16:18:03','open',48,15),(63,'Looking for diet advice for type 1 diabetes','I am new here and still learning how to live with type 1 diabetes. I keep reading different advice online and it is hard to know what to trust. Thank you for reading, and I would love to hear your stories.','2026-05-28 01:07:59','open',51,1),(64,'Medication side effects, share your experience','My doctor recently brought up type 2 diabetes and I am still trying to understand it. Work has been stressful, and I think it affects how I feel. What questions should I ask my doctor?','2026-10-02 20:22:23','open',65,2),(65,'Exercise routines that work with long COVID','My doctor recently brought up long COVID and I am still trying to understand it. Some days are easier than others, and I am trying to find a routine that works. Thank you for reading, and I would love to hear your stories.','2026-08-06 08:08:57','open',29,14),(66,'Questions about new treatment options for IBS and Crohn\'s disease','This community has helped me a lot, so I wanted to ask something. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2026-11-12 13:43:53','open',17,13),(67,'Exercise routines that work with childhood asthma','This community has helped me a lot, so I wanted to ask something. I keep reading different advice online and it is hard to know what to trust. Did anyone else go through something similar?','2026-11-20 03:23:27','open',31,6),(68,'Medication side effects, share your experience','My doctor recently brought up heart surgery recovery and I am still trying to understand it. I have an appointment coming up and want to be better prepared this time. Did anyone else go through something similar?','2026-11-11 12:37:26','closed',64,3),(69,'What helped you most in your first year with fibromyalgia?','I have been dealing with fibromyalgia for a while now and wanted to hear from others. Work has been stressful, and I think it affects how I feel. What questions should I ask my doctor?','2026-11-22 16:39:04','open',4,8),(70,'How do you manage childhood asthma on bad days?','I am new here and still learning how to live with childhood asthma. I keep reading different advice online and it is hard to know what to trust. What has worked for you?','2026-04-21 08:49:15','open',3,6),(71,'Working full time with childhood asthma','This community has helped me a lot, so I wanted to ask something. I keep reading different advice online and it is hard to know what to trust. Thank you for reading, and I would love to hear your stories.','2026-11-29 00:29:00','open',7,6),(72,'How do you explain postpartum recovery to family and friends?','My doctor recently brought up postpartum recovery and I am still trying to understand it. Some days are easier than others, and I am trying to find a routine that works. What questions should I ask my doctor?','2026-10-15 22:16:01','open',8,12),(73,'Looking for diet advice for heart surgery recovery','This community has helped me a lot, so I wanted to ask something. Some days are easier than others, and I am trying to find a routine that works. Thank you for reading, and I would love to hear your stories.','2026-11-23 04:50:41','open',33,3),(74,'How do you deal with sleep problems and breast cancer?','Things have been up and down with breast cancer this month. I keep reading different advice online and it is hard to know what to trust. What has worked for you?','2026-10-02 02:09:14','open',34,5),(75,'Best apps or trackers for IBS and Crohn\'s disease?','I am new here and still learning how to live with IBS and Crohn\'s disease. Some days are easier than others, and I am trying to find a routine that works. Did anyone else go through something similar?','2026-10-05 13:50:24','open',57,13),(76,'Just diagnosed with lupus, where do I start?','I am new here and still learning how to live with lupus. Some days are easier than others, and I am trying to find a routine that works. What has worked for you?','2026-11-26 00:53:49','open',91,9),(77,'Travel tips when living with heart surgery recovery','I have been dealing with heart surgery recovery for a while now and wanted to hear from others. I tried a few changes to my daily habits and saw small improvements. What questions should I ask my doctor?','2026-01-16 14:48:41','open',76,3),(78,'Best apps or trackers for caregiving?','My doctor recently brought up caregiving and I am still trying to understand it. I have an appointment coming up and want to be better prepared this time. What has worked for you?','2026-06-24 22:55:38','open',16,15),(79,'Travel tips when living with lupus','I am new here and still learning how to live with lupus. I have an appointment coming up and want to be better prepared this time. Any advice would really help.','2026-11-21 10:25:50','open',41,9),(80,'Tips for talking to your doctor about lupus','I am new here and still learning how to live with lupus. Some days are easier than others, and I am trying to find a routine that works. What has worked for you?','2026-11-22 00:55:20','open',91,9),(81,'Insurance and costs for type 1 diabetes care','This community has helped me a lot, so I wanted to ask something. Work has been stressful, and I think it affects how I feel. What has worked for you?','2026-06-29 21:20:13','open',84,1),(82,'Tips for talking to your doctor about postpartum recovery','I have been dealing with postpartum recovery for a while now and wanted to hear from others. Some days are easier than others, and I am trying to find a routine that works. What has worked for you?','2026-03-22 11:53:04','open',5,12),(83,'How do you explain insomnia to family and friends?','My doctor recently brought up insomnia and I am still trying to understand it. My family is supportive, but they do not always understand what it feels like. Any advice would really help.','2026-05-18 12:57:12','open',37,11),(84,'Small win today, wanted to share','My doctor recently brought up heart surgery recovery and I am still trying to understand it. Work has been stressful, and I think it affects how I feel. Did anyone else go through something similar?','2026-09-18 20:18:07','open',76,3),(85,'Best apps or trackers for IBS and Crohn\'s disease?','Things have been up and down with IBS and Crohn\'s disease this month. I keep reading different advice online and it is hard to know what to trust. Thank you for reading, and I would love to hear your stories.','2026-11-22 06:09:17','open',1,13),(86,'Exercise routines that work with anxiety and depression','This community has helped me a lot, so I wanted to ask something. Some days are easier than others, and I am trying to find a routine that works. What questions should I ask my doctor?','2026-08-30 11:05:44','open',54,4),(87,'Questions about new treatment options for rheumatoid arthritis','My doctor recently brought up rheumatoid arthritis and I am still trying to understand it. I tried a few changes to my daily habits and saw small improvements. Did anyone else go through something similar?','2026-09-04 02:32:17','open',66,10),(88,'Medication side effects, share your experience','I am new here and still learning how to live with long COVID. Some days are easier than others, and I am trying to find a routine that works. What questions should I ask my doctor?','2026-10-12 13:21:04','open',59,14),(89,'Just diagnosed with childhood asthma, where do I start?','Things have been up and down with childhood asthma this month. Some days are easier than others, and I am trying to find a routine that works. What has worked for you?','2026-11-05 13:57:06','closed',7,6),(90,'Small win today, wanted to share','I have been dealing with long COVID for a while now and wanted to hear from others. I tried a few changes to my daily habits and saw small improvements. What questions should I ask my doctor?','2026-11-04 12:55:12','open',13,14),(91,'Insurance and costs for insomnia care','I am new here and still learning how to live with insomnia. My family is supportive, but they do not always understand what it feels like. Any advice would really help.','2026-09-24 01:35:03','open',59,11),(92,'Support for partners and family members','Things have been up and down with breast cancer this month. Some days are easier than others, and I am trying to find a routine that works. What has worked for you?','2026-01-06 14:04:14','open',52,5),(93,'Insurance and costs for type 2 diabetes care','I am new here and still learning how to live with type 2 diabetes. I tried a few changes to my daily habits and saw small improvements. What has worked for you?','2026-10-17 10:54:32','closed',48,2),(94,'Just diagnosed with postpartum recovery, where do I start?','This community has helped me a lot, so I wanted to ask something. I tried a few changes to my daily habits and saw small improvements. Did anyone else go through something similar?','2026-10-21 02:15:44','open',43,12),(95,'Tips for talking to your doctor about type 1 diabetes','This community has helped me a lot, so I wanted to ask something. My family is supportive, but they do not always understand what it feels like. What questions should I ask my doctor?','2026-08-18 15:54:38','open',75,1),(96,'How do you manage migraines on bad days?','This community has helped me a lot, so I wanted to ask something. I have an appointment coming up and want to be better prepared this time. Any advice would really help.','2026-07-05 18:56:02','open',8,7),(97,'Medication side effects, share your experience','I am new here and still learning how to live with IBS and Crohn\'s disease. I have an appointment coming up and want to be better prepared this time. What has worked for you?','2026-10-09 05:34:20','open',17,13),(98,'How do you explain breast cancer to family and friends?','I am new here and still learning how to live with breast cancer. Some days are easier than others, and I am trying to find a routine that works. What questions should I ask my doctor?','2026-11-02 21:45:10','open',19,5),(99,'Working full time with type 1 diabetes','I have been dealing with type 1 diabetes for a while now and wanted to hear from others. I keep reading different advice online and it is hard to know what to trust. Thank you for reading, and I would love to hear your stories.','2026-08-27 11:08:59','closed',84,1),(100,'Working full time with caregiving','My doctor recently brought up caregiving and I am still trying to understand it. I keep reading different advice online and it is hard to know what to trust. Did anyone else go through something similar?','2026-09-14 00:24:15','open',50,15),(101,'Best apps or trackers for postpartum recovery?','I am new here and still learning how to live with postpartum recovery. I tried a few changes to my daily habits and saw small improvements. Did anyone else go through something similar?','2026-06-18 23:50:41','open',2,12),(102,'How do you manage IBS and Crohn\'s disease on bad days?','This community has helped me a lot, so I wanted to ask something. I have an appointment coming up and want to be better prepared this time. Did anyone else go through something similar?','2026-05-28 12:38:42','open',29,13),(103,'Feeling alone with anxiety and depression lately','My doctor recently brought up anxiety and depression and I am still trying to understand it. I tried a few changes to my daily habits and saw small improvements. What has worked for you?','2026-10-14 10:37:39','open',38,4),(104,'Looking for diet advice for type 1 diabetes','I have been dealing with type 1 diabetes for a while now and wanted to hear from others. I keep reading different advice online and it is hard to know what to trust. Any advice would really help.','2026-10-23 15:24:57','open',81,1),(105,'Exercise routines that work with insomnia','I am new here and still learning how to live with insomnia. My family is supportive, but they do not always understand what it feels like. Did anyone else go through something similar?','2026-11-26 00:17:24','open',21,11),(106,'How do you deal with sleep problems and breast cancer?','This community has helped me a lot, so I wanted to ask something. Some days are easier than others, and I am trying to find a routine that works. What has worked for you?','2026-03-22 22:44:56','open',52,5),(107,'Has anyone tried therapy for heart surgery recovery?','I am new here and still learning how to live with heart surgery recovery. I keep reading different advice online and it is hard to know what to trust. Any advice would really help.','2026-11-25 04:41:35','open',13,3),(108,'Looking for diet advice for fibromyalgia','I am new here and still learning how to live with fibromyalgia. Some days are easier than others, and I am trying to find a routine that works. Any advice would really help.','2026-05-15 10:14:26','open',30,8),(109,'Small win today, wanted to share','I am new here and still learning how to live with caregiving. I have an appointment coming up and want to be better prepared this time. Any advice would really help.','2026-06-18 07:29:43','open',53,15),(110,'Tips for talking to your doctor about breast cancer','This community has helped me a lot, so I wanted to ask something. I tried a few changes to my daily habits and saw small improvements. What has worked for you?','2026-11-19 17:29:11','open',55,5),(111,'Exercise routines that work with childhood asthma','I am new here and still learning how to live with childhood asthma. Some days are easier than others, and I am trying to find a routine that works. Did anyone else go through something similar?','2026-09-28 23:38:31','closed',8,6),(112,'Has anyone tried therapy for breast cancer?','I am new here and still learning how to live with breast cancer. I keep reading different advice online and it is hard to know what to trust. Thank you for reading, and I would love to hear your stories.','2026-07-04 10:55:47','closed',86,5),(113,'Travel tips when living with insomnia','I am new here and still learning how to live with insomnia. I have an appointment coming up and want to be better prepared this time. Any advice would really help.','2026-05-25 11:10:15','open',40,11),(114,'Feeling alone with rheumatoid arthritis lately','I have been dealing with rheumatoid arthritis for a while now and wanted to hear from others. Work has been stressful, and I think it affects how I feel. What has worked for you?','2026-11-24 08:16:00','open',91,10),(115,'Questions about new treatment options for rheumatoid arthritis','My doctor recently brought up rheumatoid arthritis and I am still trying to understand it. My family is supportive, but they do not always understand what it feels like. What questions should I ask my doctor?','2026-11-30 01:54:04','open',64,10),(116,'Travel tips when living with heart surgery recovery','I am new here and still learning how to live with heart surgery recovery. Work has been stressful, and I think it affects how I feel. What questions should I ask my doctor?','2025-08-13 05:55:03','closed',29,3),(117,'Looking for diet advice for IBS and Crohn\'s disease','Things have been up and down with IBS and Crohn\'s disease this month. I keep reading different advice online and it is hard to know what to trust. What questions should I ask my doctor?','2026-10-11 12:45:22','open',78,13),(118,'How do you explain fibromyalgia to family and friends?','This community has helped me a lot, so I wanted to ask something. Work has been stressful, and I think it affects how I feel. What has worked for you?','2026-10-04 00:00:34','open',96,8),(119,'Exercise routines that work with anxiety and depression','I am new here and still learning how to live with anxiety and depression. My family is supportive, but they do not always understand what it feels like. Any advice would really help.','2025-11-03 06:44:49','open',54,4),(120,'Small win today, wanted to share','I am new here and still learning how to live with rheumatoid arthritis. I have an appointment coming up and want to be better prepared this time. What has worked for you?','2026-11-13 17:56:41','closed',98,10),(121,'Medication side effects, share your experience','Things have been up and down with rheumatoid arthritis this month. My family is supportive, but they do not always understand what it feels like. Any advice would really help.','2026-11-25 15:32:46','open',66,10),(122,'How do you explain type 1 diabetes to family and friends?','Things have been up and down with type 1 diabetes this month. I tried a few changes to my daily habits and saw small improvements. What questions should I ask my doctor?','2026-08-24 06:36:38','open',14,1),(123,'How do you explain rheumatoid arthritis to family and friends?','Things have been up and down with rheumatoid arthritis this month. I have an appointment coming up and want to be better prepared this time. Did anyone else go through something similar?','2026-09-30 18:02:40','open',83,10),(124,'Tips for talking to your doctor about postpartum recovery','I am new here and still learning how to live with postpartum recovery. Work has been stressful, and I think it affects how I feel. What has worked for you?','2026-03-15 07:52:55','open',96,12),(125,'Has anyone tried therapy for postpartum recovery?','Things have been up and down with postpartum recovery this month. I have an appointment coming up and want to be better prepared this time. Any advice would really help.','2026-03-11 01:28:53','open',2,12),(126,'How do you manage postpartum recovery on bad days?','I have been dealing with postpartum recovery for a while now and wanted to hear from others. I tried a few changes to my daily habits and saw small improvements. Thank you for reading, and I would love to hear your stories.','2026-07-27 07:12:26','closed',5,12),(127,'Has anyone tried therapy for long COVID?','This community has helped me a lot, so I wanted to ask something. I have an appointment coming up and want to be better prepared this time. Did anyone else go through something similar?','2026-11-22 02:30:50','open',25,14),(128,'How do you explain type 2 diabetes to family and friends?','I am new here and still learning how to live with type 2 diabetes. I tried a few changes to my daily habits and saw small improvements. Any advice would really help.','2026-11-13 01:13:52','open',75,2),(129,'Just diagnosed with rheumatoid arthritis, where do I start?','This community has helped me a lot, so I wanted to ask something. Some days are easier than others, and I am trying to find a routine that works. What has worked for you?','2026-09-11 21:32:18','open',89,10),(130,'Support for partners and family members','This community has helped me a lot, so I wanted to ask something. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2026-11-29 04:18:21','closed',7,11),(131,'Just diagnosed with rheumatoid arthritis, where do I start?','I am new here and still learning how to live with rheumatoid arthritis. I have an appointment coming up and want to be better prepared this time. What questions should I ask my doctor?','2026-11-10 08:49:27','open',83,10),(132,'How do you manage breast cancer on bad days?','I have been dealing with breast cancer for a while now and wanted to hear from others. I tried a few changes to my daily habits and saw small improvements. Any advice would really help.','2025-12-28 16:30:20','open',76,5),(133,'Working full time with migraines','I have been dealing with migraines for a while now and wanted to hear from others. Work has been stressful, and I think it affects how I feel. What questions should I ask my doctor?','2026-05-14 21:55:48','open',96,7),(134,'Working full time with lupus','Things have been up and down with lupus this month. I keep reading different advice online and it is hard to know what to trust. Thank you for reading, and I would love to hear your stories.','2026-11-08 23:42:57','open',62,9),(135,'Insurance and costs for postpartum recovery care','Things have been up and down with postpartum recovery this month. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2026-02-25 13:53:36','open',96,12),(136,'Questions about new treatment options for caregiving','Things have been up and down with caregiving this month. I have an appointment coming up and want to be better prepared this time. Any advice would really help.','2026-11-22 12:06:12','open',80,15),(137,'Feeling alone with migraines lately','My doctor recently brought up migraines and I am still trying to understand it. Work has been stressful, and I think it affects how I feel. Any advice would really help.','2026-05-07 10:26:20','open',96,7),(138,'Working full time with insomnia','I have been dealing with insomnia for a while now and wanted to hear from others. I tried a few changes to my daily habits and saw small improvements. Did anyone else go through something similar?','2026-11-23 18:31:57','closed',61,11),(139,'Tips for talking to your doctor about lupus','This community has helped me a lot, so I wanted to ask something. Some days are easier than others, and I am trying to find a routine that works. Thank you for reading, and I would love to hear your stories.','2026-11-12 00:09:33','closed',46,9),(140,'How do you deal with sleep problems and type 1 diabetes?','My doctor recently brought up type 1 diabetes and I am still trying to understand it. I tried a few changes to my daily habits and saw small improvements. What questions should I ask my doctor?','2026-09-16 10:46:38','open',81,1),(141,'Tips for talking to your doctor about heart surgery recovery','This community has helped me a lot, so I wanted to ask something. Work has been stressful, and I think it affects how I feel. What questions should I ask my doctor?','2026-11-30 15:07:05','open',42,3),(142,'How do you deal with sleep problems and rheumatoid arthritis?','I am new here and still learning how to live with rheumatoid arthritis. I tried a few changes to my daily habits and saw small improvements. Did anyone else go through something similar?','2026-09-17 02:10:04','open',24,10),(143,'Medication side effects, share your experience','My doctor recently brought up lupus and I am still trying to understand it. I keep reading different advice online and it is hard to know what to trust. Any advice would really help.','2026-09-01 04:01:24','open',64,9),(144,'Has anyone tried therapy for rheumatoid arthritis?','I have been dealing with rheumatoid arthritis for a while now and wanted to hear from others. I tried a few changes to my daily habits and saw small improvements. What questions should I ask my doctor?','2026-11-10 22:55:08','open',91,10),(145,'Has anyone tried therapy for long COVID?','Things have been up and down with long COVID this month. My family is supportive, but they do not always understand what it feels like. What has worked for you?','2026-10-28 00:15:53','open',17,14),(146,'What helped you most in your first year with fibromyalgia?','This community has helped me a lot, so I wanted to ask something. I tried a few changes to my daily habits and saw small improvements. Any advice would really help.','2026-06-11 19:59:26','closed',31,8),(147,'Insurance and costs for heart surgery recovery care','My doctor recently brought up heart surgery recovery and I am still trying to understand it. My family is supportive, but they do not always understand what it feels like. Thank you for reading, and I would love to hear your stories.','2026-07-14 06:00:09','closed',37,3),(148,'Working full time with anxiety and depression','This community has helped me a lot, so I wanted to ask something. I tried a few changes to my daily habits and saw small improvements. What questions should I ask my doctor?','2026-05-24 05:37:31','open',51,4),(149,'How do you deal with sleep problems and anxiety and depression?','Things have been up and down with anxiety and depression this month. My family is supportive, but they do not always understand what it feels like. Did anyone else go through something similar?','2026-09-29 15:54:14','open',41,4),(150,'Just diagnosed with heart surgery recovery, where do I start?','My doctor recently brought up heart surgery recovery and I am still trying to understand it. I keep reading different advice online and it is hard to know what to trust. Thank you for reading, and I would love to hear your stories.','2026-05-06 10:38:58','open',73,3),(151,'How do you manage postpartum recovery on bad days?','I am new here and still learning how to live with postpartum recovery. I keep reading different advice online and it is hard to know what to trust. Did anyone else go through something similar?','2026-10-10 10:00:42','open',91,12),(152,'Medication side effects, share your experience','My doctor recently brought up IBS and Crohn\'s disease and I am still trying to understand it. I have an appointment coming up and want to be better prepared this time. Did anyone else go through something similar?','2026-10-10 10:42:26','closed',28,13),(153,'Small win today, wanted to share','I am new here and still learning how to live with rheumatoid arthritis. Work has been stressful, and I think it affects how I feel. Did anyone else go through something similar?','2026-11-20 23:12:20','open',46,10),(154,'How do you explain fibromyalgia to family and friends?','I have been dealing with fibromyalgia for a while now and wanted to hear from others. Some days are easier than others, and I am trying to find a routine that works. Any advice would really help.','2026-11-09 07:15:35','open',41,8),(155,'Has anyone tried therapy for heart surgery recovery?','I have been dealing with heart surgery recovery for a while now and wanted to hear from others. I tried a few changes to my daily habits and saw small improvements. Did anyone else go through something similar?','2026-09-03 09:07:24','closed',86,3),(156,'How do you manage migraines on bad days?','My doctor recently brought up migraines and I am still trying to understand it. I have an appointment coming up and want to be better prepared this time. What has worked for you?','2026-02-08 08:15:29','open',10,7),(157,'Working full time with type 2 diabetes','I am new here and still learning how to live with type 2 diabetes. Work has been stressful, and I think it affects how I feel. What has worked for you?','2026-10-27 09:48:19','open',75,2),(158,'Questions about new treatment options for fibromyalgia','Things have been up and down with fibromyalgia this month. My family is supportive, but they do not always understand what it feels like. Any advice would really help.','2026-11-02 00:27:19','open',96,8),(159,'Questions about new treatment options for type 1 diabetes','I have been dealing with type 1 diabetes for a while now and wanted to hear from others. I have an appointment coming up and want to be better prepared this time. Did anyone else go through something similar?','2026-10-04 20:17:43','open',81,1),(160,'Questions about new treatment options for caregiving','I have been dealing with caregiving for a while now and wanted to hear from others. I tried a few changes to my daily habits and saw small improvements. What questions should I ask my doctor?','2026-11-28 06:14:13','open',80,15),(161,'How do you manage insomnia on bad days?','My doctor recently brought up insomnia and I am still trying to understand it. I have an appointment coming up and want to be better prepared this time. What has worked for you?','2026-10-27 16:16:31','open',6,11),(162,'Insurance and costs for lupus care','I have been dealing with lupus for a while now and wanted to hear from others. I tried a few changes to my daily habits and saw small improvements. Thank you for reading, and I would love to hear your stories.','2026-09-30 08:46:05','open',7,9),(163,'Looking for diet advice for type 2 diabetes','Things have been up and down with type 2 diabetes this month. I have an appointment coming up and want to be better prepared this time. Any advice would really help.','2026-11-09 01:51:17','open',14,2),(164,'Exercise routines that work with lupus','I have been dealing with lupus for a while now and wanted to hear from others. My family is supportive, but they do not always understand what it feels like. What questions should I ask my doctor?','2026-11-01 22:00:06','open',64,9),(165,'Support for partners and family members','I have been dealing with type 1 diabetes for a while now and wanted to hear from others. I keep reading different advice online and it is hard to know what to trust. What has worked for you?','2025-10-09 22:42:02','open',65,1),(166,'How do you manage lupus on bad days?','This community has helped me a lot, so I wanted to ask something. Some days are easier than others, and I am trying to find a routine that works. Any advice would really help.','2026-11-24 00:17:58','open',62,9),(167,'Questions about new treatment options for heart surgery recovery','Things have been up and down with heart surgery recovery this month. I tried a few changes to my daily habits and saw small improvements. Did anyone else go through something similar?','2026-11-20 12:33:59','open',42,3),(168,'Best apps or trackers for insomnia?','I have been dealing with insomnia for a while now and wanted to hear from others. My family is supportive, but they do not always understand what it feels like. Did anyone else go through something similar?','2026-06-16 05:18:19','open',40,11),(169,'Working full time with type 2 diabetes','My doctor recently brought up type 2 diabetes and I am still trying to understand it. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2026-11-25 11:43:02','closed',87,2),(170,'Medication side effects, share your experience','This community has helped me a lot, so I wanted to ask something. Some days are easier than others, and I am trying to find a routine that works. What has worked for you?','2026-11-25 20:50:05','open',91,12),(171,'Support for partners and family members','Things have been up and down with migraines this month. I tried a few changes to my daily habits and saw small improvements. What has worked for you?','2026-05-15 10:21:23','open',36,7),(172,'Travel tips when living with breast cancer','Things have been up and down with breast cancer this month. Some days are easier than others, and I am trying to find a routine that works. Thank you for reading, and I would love to hear your stories.','2026-09-11 17:53:04','open',37,5),(173,'Insurance and costs for caregiving care','This community has helped me a lot, so I wanted to ask something. Some days are easier than others, and I am trying to find a routine that works. Did anyone else go through something similar?','2026-02-20 22:33:03','open',78,15),(174,'Travel tips when living with postpartum recovery','I have been dealing with postpartum recovery for a while now and wanted to hear from others. Work has been stressful, and I think it affects how I feel. Any advice would really help.','2026-07-02 03:28:10','open',81,12),(175,'How do you manage postpartum recovery on bad days?','I am new here and still learning how to live with postpartum recovery. Work has been stressful, and I think it affects how I feel. Any advice would really help.','2026-11-29 14:54:51','open',71,12),(176,'Just diagnosed with IBS and Crohn\'s disease, where do I start?','This community has helped me a lot, so I wanted to ask something. My family is supportive, but they do not always understand what it feels like. Did anyone else go through something similar?','2026-03-05 18:45:37','open',5,13),(177,'Questions about new treatment options for caregiving','I am new here and still learning how to live with caregiving. I tried a few changes to my daily habits and saw small improvements. What has worked for you?','2026-11-30 16:21:24','open',53,15),(178,'Feeling alone with type 2 diabetes lately','This community has helped me a lot, so I wanted to ask something. My family is supportive, but they do not always understand what it feels like. Did anyone else go through something similar?','2026-11-27 03:33:15','open',87,2),(179,'Medication side effects, share your experience','I have been dealing with type 2 diabetes for a while now and wanted to hear from others. I keep reading different advice online and it is hard to know what to trust. What has worked for you?','2026-10-02 02:39:19','open',81,2),(180,'Looking for diet advice for type 2 diabetes','Things have been up and down with type 2 diabetes this month. My family is supportive, but they do not always understand what it feels like. Did anyone else go through something similar?','2025-11-28 10:06:58','open',84,2),(181,'Looking for diet advice for migraines','I have been dealing with migraines for a while now and wanted to hear from others. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2026-11-26 01:29:22','open',56,7),(182,'Questions about new treatment options for rheumatoid arthritis','Things have been up and down with rheumatoid arthritis this month. I tried a few changes to my daily habits and saw small improvements. Thank you for reading, and I would love to hear your stories.','2026-09-21 18:22:23','open',7,10),(183,'Working full time with rheumatoid arthritis','I have been dealing with rheumatoid arthritis for a while now and wanted to hear from others. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2026-11-15 14:51:38','open',98,10),(184,'Has anyone tried therapy for IBS and Crohn\'s disease?','Things have been up and down with IBS and Crohn\'s disease this month. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2026-05-22 00:37:39','open',6,13),(185,'Medication side effects, share your experience','I am new here and still learning how to live with heart surgery recovery. I have an appointment coming up and want to be better prepared this time. What questions should I ask my doctor?','2026-05-09 16:46:04','open',36,3),(186,'Has anyone tried therapy for long COVID?','I am new here and still learning how to live with long COVID. My family is supportive, but they do not always understand what it feels like. Thank you for reading, and I would love to hear your stories.','2026-11-21 18:39:42','open',33,14),(187,'Best apps or trackers for insomnia?','I am new here and still learning how to live with insomnia. Work has been stressful, and I think it affects how I feel. Any advice would really help.','2026-06-23 05:04:05','open',71,11),(188,'Questions about new treatment options for type 1 diabetes','My doctor recently brought up type 1 diabetes and I am still trying to understand it. I keep reading different advice online and it is hard to know what to trust. What has worked for you?','2026-10-19 17:18:48','open',11,1),(189,'How do you manage fibromyalgia on bad days?','Things have been up and down with fibromyalgia this month. I keep reading different advice online and it is hard to know what to trust. What questions should I ask my doctor?','2026-11-25 18:52:54','open',41,8),(190,'Insurance and costs for migraines care','I have been dealing with migraines for a while now and wanted to hear from others. Some days are easier than others, and I am trying to find a routine that works. Any advice would really help.','2026-03-13 16:16:36','open',36,7),(191,'Has anyone tried therapy for migraines?','This community has helped me a lot, so I wanted to ask something. Work has been stressful, and I think it affects how I feel. What has worked for you?','2026-08-17 14:07:01','open',12,7),(192,'Support for partners and family members','I have been dealing with heart surgery recovery for a while now and wanted to hear from others. My family is supportive, but they do not always understand what it feels like. Thank you for reading, and I would love to hear your stories.','2026-11-25 15:52:15','open',98,3),(193,'What helped you most in your first year with anxiety and depression?','I am new here and still learning how to live with anxiety and depression. I tried a few changes to my daily habits and saw small improvements. Thank you for reading, and I would love to hear your stories.','2026-10-05 08:25:44','open',54,4),(194,'How do you deal with sleep problems and long COVID?','Things have been up and down with long COVID this month. I keep reading different advice online and it is hard to know what to trust. What questions should I ask my doctor?','2026-11-30 16:26:03','open',33,14),(195,'Questions about new treatment options for postpartum recovery','I am new here and still learning how to live with postpartum recovery. My family is supportive, but they do not always understand what it feels like. What questions should I ask my doctor?','2026-11-27 01:43:56','open',23,12),(196,'Travel tips when living with heart surgery recovery','Things have been up and down with heart surgery recovery this month. I have an appointment coming up and want to be better prepared this time. Did anyone else go through something similar?','2026-11-24 15:42:23','open',98,3),(197,'Medication side effects, share your experience','Things have been up and down with type 2 diabetes this month. I have an appointment coming up and want to be better prepared this time. What questions should I ask my doctor?','2026-11-12 23:53:38','open',92,2),(198,'Working full time with heart surgery recovery','Things have been up and down with heart surgery recovery this month. Some days are easier than others, and I am trying to find a routine that works. What has worked for you?','2026-11-30 12:05:21','open',13,3),(199,'Travel tips when living with lupus','I have been dealing with lupus for a while now and wanted to hear from others. I tried a few changes to my daily habits and saw small improvements. Did anyone else go through something similar?','2026-09-03 17:05:14','open',41,9),(200,'Has anyone tried therapy for rheumatoid arthritis?','Things have been up and down with rheumatoid arthritis this month. I have an appointment coming up and want to be better prepared this time. Thank you for reading, and I would love to hear your stories.','2026-09-22 01:42:02','closed',24,10);
/*!40000 ALTER TABLE `discussion` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_discussion_before_insert` BEFORE INSERT ON `discussion` FOR EACH ROW BEGIN
  IF (SELECT status FROM community WHERE community_id = NEW.community_id) = 'archived' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Cannot create a discussion in an archived community.';
  END IF;
  IF NOT fn_is_member(NEW.user_id, NEW.community_id) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Only community members can create discussions.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `discussion_tag`
--

DROP TABLE IF EXISTS `discussion_tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discussion_tag` (
  `discussion_id` int NOT NULL,
  `tag_id` int NOT NULL,
  PRIMARY KEY (`discussion_id`,`tag_id`),
  KEY `fk_dtag_tag` (`tag_id`),
  CONSTRAINT `fk_dtag_discussion` FOREIGN KEY (`discussion_id`) REFERENCES `discussion` (`discussion_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_dtag_tag` FOREIGN KEY (`tag_id`) REFERENCES `tag` (`tag_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussion_tag`
--

LOCK TABLES `discussion_tag` WRITE;
/*!40000 ALTER TABLE `discussion_tag` DISABLE KEYS */;
INSERT INTO `discussion_tag` VALUES (21,1),(36,1),(37,1),(64,1),(85,1),(95,1),(100,1),(124,1),(191,1),(193,1),(198,1),(199,1),(200,1),(7,2),(9,2),(36,2),(40,2),(45,2),(57,2),(61,2),(63,2),(93,2),(112,2),(149,2),(152,2),(156,2),(162,2),(178,2),(190,2),(191,2),(198,2),(10,3),(28,3),(42,3),(51,3),(61,3),(96,3),(114,3),(116,3),(125,3),(150,3),(155,3),(167,3),(171,3),(187,3),(194,3),(195,3),(12,4),(22,4),(28,4),(35,4),(47,4),(51,4),(56,4),(81,4),(83,4),(98,4),(142,4),(152,4),(158,4),(163,4),(167,4),(179,4),(13,5),(15,5),(44,5),(68,5),(72,5),(73,5),(75,5),(79,5),(80,5),(99,5),(106,5),(108,5),(136,5),(151,5),(157,5),(163,5),(185,5),(190,5),(191,5),(3,6),(28,6),(55,6),(66,6),(88,6),(98,6),(107,6),(150,6),(157,6),(171,6),(172,6),(189,6),(3,7),(23,7),(29,7),(66,7),(72,7),(73,7),(75,7),(79,7),(81,7),(96,7),(125,7),(152,7),(157,7),(160,7),(185,7),(196,7),(197,7),(18,8),(23,8),(42,8),(48,8),(58,8),(60,8),(94,8),(100,8),(118,8),(120,8),(121,8),(127,8),(129,8),(131,8),(150,8),(175,8),(178,8),(193,8),(3,9),(6,9),(13,9),(14,9),(16,9),(36,9),(40,9),(48,9),(49,9),(51,9),(72,9),(97,9),(99,9),(102,9),(117,9),(124,9),(130,9),(137,9),(145,9),(156,9),(4,10),(13,10),(25,10),(34,10),(50,10),(79,10),(82,10),(85,10),(99,10),(109,10),(120,10),(128,10),(137,10),(140,10),(158,10),(167,10),(198,10),(199,10),(9,11),(48,11),(61,11),(72,11),(85,11),(87,11),(113,11),(120,11),(127,11),(154,11),(157,11),(181,11),(189,11),(190,11),(5,12),(57,12),(63,12),(66,12),(69,12),(73,12),(83,12),(91,12),(95,12),(108,12),(113,12),(147,12),(163,12),(1,13),(3,13),(13,13),(15,13),(16,13),(26,13),(28,13),(40,13),(43,13),(44,13),(49,13),(55,13),(57,13),(60,13),(67,13),(100,13),(114,13),(131,13),(150,13),(156,13),(183,13),(192,13),(198,13),(200,13),(9,14),(21,14),(25,14),(34,14),(93,14),(99,14),(103,14),(121,14),(128,14),(162,14),(171,14),(196,14),(198,14),(5,15),(42,15),(44,15),(52,15),(87,15),(106,15),(144,15),(182,15),(190,15),(191,15),(3,16),(18,16),(21,16),(23,16),(34,16),(47,16),(55,16),(66,16),(68,16),(81,16),(95,16),(98,16),(106,16),(114,16),(124,16),(125,16),(130,16),(140,16),(157,16),(158,16),(161,16),(163,16),(167,16),(180,16),(185,16),(10,17),(14,17),(25,17),(29,17),(31,17),(37,17),(62,17),(66,17),(67,17),(99,17),(104,17),(125,17),(135,17),(139,17),(144,17),(149,17),(178,17),(180,17),(192,17),(22,18),(26,18),(28,18),(31,18),(58,18),(64,18),(68,18),(82,18),(95,18),(107,18),(136,18),(164,18),(167,18),(176,18),(178,18),(5,19),(15,19),(23,19),(26,19),(45,19),(46,19),(52,19),(65,19),(103,19),(104,19),(138,19),(152,19),(170,19),(180,19),(189,19),(199,19),(6,20),(25,20),(49,20),(70,20),(75,20),(89,20),(95,20),(97,20),(114,20),(126,20),(144,20),(179,20),(183,20),(185,20),(192,20),(197,20),(200,20),(16,21),(49,21),(50,21),(62,21),(79,21),(85,21),(100,21),(101,21),(128,21),(130,21),(135,21),(142,21),(14,22),(18,22),(19,22),(39,22),(45,22),(53,22),(62,22),(69,22),(98,22),(104,22),(113,22),(120,22),(121,22),(129,22),(147,22),(168,22),(174,22),(186,22),(64,23),(67,23),(101,23),(104,23),(110,23),(128,23),(151,23),(158,23),(160,23),(195,23),(14,24),(15,24),(22,24),(38,24),(44,24),(75,24),(81,24),(100,24),(125,24),(131,24),(138,24),(139,24),(169,24),(172,24),(174,24),(175,24),(193,24),(195,24),(200,24),(10,25),(21,25),(22,25),(25,25),(29,25),(35,25),(40,25),(72,25),(86,25),(87,25),(89,25),(113,25),(142,25),(166,25),(171,25),(172,25),(173,25),(175,25),(191,25),(192,25),(27,26),(34,26),(48,26),(69,26),(109,26),(137,26),(165,26),(17,27),(42,27),(44,27),(51,27),(53,27),(62,27),(69,27),(82,27),(87,27),(101,27),(107,27),(112,27),(120,27),(126,27),(135,27),(144,27),(145,27),(150,27),(152,27),(158,27),(171,27),(178,27),(183,27),(197,27),(16,28),(21,28),(23,28),(27,28),(31,28),(34,28),(45,28),(59,28),(69,28),(79,28),(88,28),(108,28),(136,28),(139,28),(149,28),(164,28),(189,28),(194,28),(195,28),(14,29),(31,29),(40,29),(57,29),(59,29),(98,29),(106,29),(109,29),(112,29),(133,29),(136,29),(138,29),(139,29),(145,29),(193,29),(7,30),(10,30),(11,30),(63,30),(67,30),(73,30),(76,30),(77,30),(107,30),(114,30),(142,30),(170,30),(172,30),(200,30);
/*!40000 ALTER TABLE `discussion_tag` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_discussion_tag_before_insert` BEFORE INSERT ON `discussion_tag` FOR EACH ROW BEGIN
  IF (SELECT COUNT(*) FROM discussion_tag WHERE discussion_id = NEW.discussion_id) >= 5 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'A discussion can have at most 5 tags.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `health_topic`
--

DROP TABLE IF EXISTS `health_topic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `health_topic` (
  `topic_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`topic_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `health_topic`
--

LOCK TABLES `health_topic` WRITE;
/*!40000 ALTER TABLE `health_topic` DISABLE KEYS */;
INSERT INTO `health_topic` VALUES (1,'Diabetes','Type 1 and type 2 diabetes, blood sugar control, and daily management.'),(2,'Heart Health','Heart disease, blood pressure, cholesterol, and recovery after cardiac events.'),(3,'Mental Health','Anxiety, depression, stress, and emotional wellbeing.'),(4,'Cancer Support','Diagnosis, treatment, survivorship, and support for families.'),(5,'Asthma and Allergies','Breathing conditions, triggers, inhalers, and allergy management.'),(6,'Chronic Pain','Long-term pain conditions such as fibromyalgia and migraine.'),(7,'Autoimmune Conditions','Lupus, rheumatoid arthritis, and other autoimmune diseases.'),(8,'Sleep Disorders','Insomnia, sleep apnea, and healthy sleep habits.'),(9,'Pregnancy and Postpartum','Pregnancy, birth, recovery, and the first months with a baby.'),(10,'Digestive Health','IBS, Crohn\'s disease, and other digestive conditions.'),(11,'Long COVID','Lasting symptoms after COVID-19 and the road to recovery.'),(12,'Caregiving','Support for people caring for a family member or friend.');
/*!40000 ALTER TABLE `health_topic` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `membership`
--

DROP TABLE IF EXISTS `membership`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `membership` (
  `user_id` int NOT NULL,
  `community_id` int NOT NULL,
  `join_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`,`community_id`),
  KEY `fk_membership_community` (`community_id`),
  CONSTRAINT `fk_membership_community` FOREIGN KEY (`community_id`) REFERENCES `community` (`community_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_membership_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `membership`
--

LOCK TABLES `membership` WRITE;
/*!40000 ALTER TABLE `membership` DISABLE KEYS */;
INSERT INTO `membership` VALUES (1,7,'2026-08-19 21:50:56'),(1,12,'2026-10-05 20:19:44'),(1,13,'2026-11-11 04:00:28'),(2,1,'2026-11-07 18:19:22'),(2,4,'2025-08-24 00:48:22'),(2,12,'2025-03-26 20:02:04'),(2,14,'2025-03-11 13:16:54'),(3,2,'2026-08-01 22:54:25'),(3,5,'2026-02-24 11:58:58'),(3,6,'2025-09-15 05:43:24'),(3,13,'2025-07-31 23:39:17'),(4,5,'2026-11-22 20:24:13'),(4,8,'2026-11-13 21:57:16'),(4,9,'2026-11-21 05:38:01'),(4,13,'2026-10-20 09:04:48'),(5,6,'2026-09-14 20:34:51'),(5,11,'2026-07-13 05:11:41'),(5,12,'2025-12-04 23:26:01'),(5,13,'2025-12-02 17:13:37'),(6,3,'2026-11-10 10:28:22'),(6,4,'2026-03-06 10:45:27'),(6,11,'2026-05-23 18:54:13'),(6,13,'2026-04-19 04:38:05'),(6,15,'2026-10-04 08:56:53'),(7,1,'2026-07-17 22:01:46'),(7,6,'2026-10-08 05:26:40'),(7,9,'2026-09-27 05:00:17'),(7,10,'2026-09-09 17:43:19'),(7,11,'2026-11-19 05:54:05'),(7,14,'2026-06-14 06:57:34'),(7,15,'2026-09-11 18:08:00'),(8,2,'2026-07-13 15:19:24'),(8,5,'2025-11-18 05:40:30'),(8,6,'2026-07-01 17:35:59'),(8,7,'2026-05-09 14:07:14'),(8,12,'2025-11-06 05:01:08'),(8,13,'2025-07-25 01:29:56'),(8,14,'2025-08-18 07:59:20'),(9,4,'2026-02-26 14:47:28'),(9,5,'2025-08-13 14:16:25'),(9,6,'2026-08-30 09:14:53'),(9,7,'2026-03-12 11:09:31'),(9,14,'2026-09-21 05:30:44'),(9,15,'2025-08-12 17:38:11'),(10,3,'2025-11-28 19:13:39'),(10,4,'2026-08-03 17:45:23'),(10,7,'2026-02-02 11:37:39'),(11,1,'2026-03-17 09:06:14'),(11,2,'2026-09-20 00:43:00'),(11,5,'2026-01-22 20:34:41'),(11,15,'2026-08-11 05:55:09'),(12,7,'2026-06-23 16:15:39'),(12,12,'2026-04-27 16:58:00'),(12,14,'2026-09-08 18:50:37'),(13,2,'2026-08-10 11:30:07'),(13,3,'2026-09-20 20:41:31'),(13,5,'2026-11-09 17:02:48'),(13,14,'2026-09-14 16:16:48'),(14,1,'2026-07-10 20:19:44'),(14,2,'2026-08-17 22:14:06'),(14,5,'2026-07-08 19:39:35'),(14,7,'2026-09-20 14:01:45'),(15,5,'2025-03-20 00:41:41'),(15,8,'2026-07-07 16:10:03'),(16,15,'2026-06-05 22:30:12'),(17,11,'2026-11-08 09:33:53'),(17,13,'2026-09-30 23:30:33'),(17,14,'2026-10-27 01:35:59'),(17,15,'2026-10-20 18:55:23'),(18,9,'2026-04-04 10:39:06'),(18,12,'2026-09-19 06:24:21'),(19,1,'2026-11-17 18:46:28'),(19,2,'2026-11-08 00:57:50'),(19,5,'2026-09-15 09:41:16'),(19,7,'2026-11-21 03:51:52'),(19,10,'2026-10-09 13:23:00'),(20,4,'2026-11-24 17:07:10'),(20,7,'2026-11-03 04:00:22'),(20,8,'2026-10-08 11:36:30'),(20,13,'2026-09-21 19:04:21'),(21,11,'2026-09-14 12:46:48'),(22,5,'2026-05-18 11:05:17'),(22,6,'2026-09-04 04:05:03'),(23,3,'2026-08-18 11:29:09'),(23,12,'2026-10-08 04:38:39'),(24,5,'2026-07-03 18:09:41'),(24,10,'2026-08-12 20:29:14'),(24,12,'2026-07-14 14:04:56'),(25,4,'2026-06-11 04:27:37'),(25,6,'2026-03-10 15:34:35'),(25,14,'2026-05-12 22:42:30'),(26,5,'2026-08-30 09:07:58'),(26,6,'2026-10-02 06:44:26'),(27,7,'2026-10-13 00:59:14'),(27,8,'2026-11-09 06:13:52'),(27,15,'2026-07-24 10:02:20'),(28,10,'2026-05-10 08:06:37'),(28,13,'2026-10-02 06:19:46'),(28,14,'2026-07-20 10:31:28'),(29,3,'2025-07-26 06:44:10'),(29,7,'2025-07-21 18:08:04'),(29,8,'2025-07-31 14:40:50'),(29,13,'2026-03-23 01:42:45'),(29,14,'2026-07-06 22:09:34'),(30,8,'2026-03-07 23:20:54'),(31,1,'2025-09-18 17:40:21'),(31,4,'2025-11-21 17:41:37'),(31,6,'2026-11-02 23:27:56'),(31,7,'2025-07-21 06:58:11'),(31,8,'2025-08-30 07:50:08'),(31,13,'2025-08-03 14:21:14'),(32,1,'2026-11-03 18:45:49'),(32,13,'2026-10-12 06:02:12'),(32,14,'2026-11-17 12:37:38'),(33,3,'2026-11-18 00:40:45'),(33,14,'2026-11-14 21:35:03'),(34,5,'2026-06-20 12:18:41'),(35,4,'2026-04-25 08:57:17'),(36,3,'2025-07-09 10:48:07'),(36,7,'2026-03-13 14:05:05'),(36,8,'2025-09-07 05:14:20'),(37,3,'2025-11-26 08:15:27'),(37,5,'2026-05-20 10:55:22'),(37,11,'2025-08-25 10:23:12'),(38,1,'2026-06-06 07:36:02'),(38,2,'2026-07-07 08:18:33'),(38,4,'2026-07-21 09:31:34'),(39,2,'2026-07-30 15:51:55'),(39,5,'2026-07-14 21:35:58'),(39,13,'2026-08-23 16:58:04'),(40,11,'2026-02-11 12:07:01'),(41,4,'2026-09-02 16:11:33'),(41,8,'2026-07-25 06:35:00'),(41,9,'2026-06-29 20:55:51'),(41,10,'2026-04-12 14:14:11'),(42,3,'2026-10-30 01:58:23'),(42,13,'2026-11-18 00:42:20'),(42,15,'2026-04-30 23:58:54'),(43,9,'2025-11-23 13:54:34'),(43,12,'2026-08-11 11:10:20'),(44,5,'2026-10-18 01:51:32'),(44,6,'2026-09-28 07:38:38'),(44,14,'2026-10-08 02:01:20'),(45,14,'2025-11-07 13:21:36'),(46,9,'2026-10-27 20:28:53'),(46,10,'2026-11-06 04:04:45'),(47,11,'2026-10-08 06:58:04'),(47,13,'2026-10-11 06:28:43'),(48,1,'2026-04-09 03:35:15'),(48,2,'2026-09-08 09:22:43'),(48,13,'2026-09-10 21:09:16'),(48,15,'2026-01-20 20:43:00'),(49,5,'2026-01-03 07:13:37'),(49,7,'2025-12-19 21:11:08'),(49,8,'2026-02-26 09:16:56'),(49,13,'2026-04-03 03:27:58'),(50,3,'2026-09-10 03:40:18'),(50,8,'2026-09-08 20:59:09'),(50,15,'2026-09-04 21:24:27'),(51,1,'2026-05-23 22:21:38'),(51,3,'2026-06-21 22:22:02'),(51,4,'2026-03-27 17:38:14'),(51,9,'2026-06-26 07:42:02'),(51,14,'2026-09-14 20:09:19'),(52,5,'2025-08-18 20:02:06'),(52,7,'2025-08-28 00:14:54'),(52,8,'2025-12-06 21:24:24'),(53,7,'2026-05-26 18:44:57'),(53,12,'2026-01-24 10:04:12'),(53,14,'2026-07-19 17:09:40'),(53,15,'2025-12-30 20:01:07'),(54,4,'2025-09-19 22:22:36'),(54,14,'2026-07-22 23:39:52'),(54,15,'2026-03-07 10:10:48'),(55,1,'2026-09-13 18:31:39'),(55,5,'2026-06-24 18:42:36'),(55,10,'2026-02-25 00:02:46'),(55,12,'2026-08-06 07:31:22'),(56,5,'2026-07-25 11:16:34'),(56,6,'2026-07-24 21:58:28'),(56,7,'2026-09-22 11:45:47'),(56,8,'2026-07-18 09:54:34'),(57,5,'2026-06-28 15:00:44'),(57,13,'2026-08-31 03:52:19'),(57,15,'2025-10-08 03:06:40'),(58,5,'2026-04-05 15:39:55'),(58,6,'2025-06-18 22:01:32'),(58,11,'2025-05-16 02:45:05'),(59,7,'2026-08-19 11:02:17'),(59,8,'2026-09-22 05:42:30'),(59,11,'2026-08-04 17:19:05'),(59,14,'2026-09-10 19:27:46'),(60,12,'2026-09-18 09:10:22'),(60,14,'2026-10-08 15:53:13'),(60,15,'2026-09-20 01:58:43'),(61,4,'2026-07-18 17:02:03'),(61,11,'2026-10-29 17:12:11'),(61,15,'2026-06-07 06:32:17'),(62,1,'2026-08-03 03:45:59'),(62,5,'2026-08-23 10:24:56'),(62,9,'2026-10-14 01:41:51'),(62,10,'2026-07-03 07:36:27'),(62,14,'2026-07-13 11:58:57'),(63,13,'2026-04-09 19:38:00'),(64,3,'2026-11-08 22:33:45'),(64,5,'2026-07-06 04:06:22'),(64,9,'2026-05-17 17:50:24'),(64,10,'2026-06-05 11:32:17'),(64,13,'2026-08-22 12:58:52'),(65,1,'2025-01-31 11:33:49'),(65,2,'2025-04-17 06:06:19'),(65,5,'2026-09-24 19:40:08'),(65,11,'2026-04-12 00:25:57'),(65,15,'2025-06-14 07:42:12'),(66,10,'2025-10-17 23:58:05'),(67,7,'2026-10-17 00:50:53'),(67,8,'2025-05-02 01:16:09'),(67,12,'2026-11-01 13:31:20'),(68,12,'2026-04-18 17:02:01'),(69,1,'2026-07-01 22:59:43'),(69,4,'2026-03-31 13:07:11'),(69,11,'2025-09-30 04:46:07'),(69,14,'2025-10-01 11:12:17'),(69,15,'2026-02-13 03:28:43'),(70,11,'2026-03-23 23:43:19'),(71,9,'2026-11-06 19:14:10'),(71,11,'2026-06-02 11:43:57'),(71,12,'2026-11-24 23:54:16'),(71,13,'2026-09-27 20:32:25'),(72,2,'2026-03-19 12:27:21'),(72,3,'2026-07-16 10:29:50'),(72,5,'2026-08-19 22:48:40'),(73,3,'2025-10-25 02:19:29'),(73,5,'2025-12-03 11:08:36'),(73,14,'2026-03-13 14:37:12'),(74,4,'2026-07-14 03:05:19'),(75,1,'2026-05-08 20:59:54'),(75,2,'2026-09-08 07:17:03'),(75,5,'2026-04-26 04:19:35'),(75,8,'2026-08-03 20:24:30'),(76,3,'2025-09-15 16:35:47'),(76,5,'2025-12-06 12:55:55'),(76,14,'2025-10-14 16:38:16'),(77,15,'2026-09-27 23:55:28'),(78,9,'2025-12-09 09:45:38'),(78,10,'2026-02-20 20:50:31'),(78,13,'2026-08-03 07:43:55'),(78,15,'2025-09-13 11:31:23'),(79,5,'2026-11-13 00:19:01'),(79,6,'2026-10-09 15:53:02'),(79,9,'2026-10-13 11:53:55'),(79,10,'2026-11-06 01:45:51'),(79,13,'2026-10-14 21:36:43'),(80,5,'2026-04-27 15:44:01'),(80,14,'2026-04-01 11:04:08'),(80,15,'2026-11-20 00:11:13'),(81,1,'2026-09-12 23:45:30'),(81,2,'2026-05-17 09:26:33'),(81,4,'2026-05-08 01:39:12'),(81,12,'2025-12-18 02:27:05'),(81,14,'2026-10-23 23:25:16'),(82,9,'2026-11-23 17:13:19'),(82,10,'2026-07-19 00:17:35'),(82,11,'2026-06-15 06:42:04'),(82,13,'2026-06-09 19:33:41'),(83,9,'2026-10-17 07:44:51'),(83,10,'2026-09-03 06:37:31'),(83,13,'2026-10-29 18:34:43'),(83,14,'2026-11-18 16:03:46'),(84,1,'2026-06-03 12:02:54'),(84,2,'2025-09-19 02:43:44'),(84,4,'2026-06-06 20:08:07'),(84,5,'2025-09-02 03:13:04'),(85,15,'2026-10-03 07:45:03'),(86,3,'2026-05-24 23:34:49'),(86,5,'2026-06-01 07:47:31'),(86,7,'2026-06-18 21:59:23'),(86,8,'2026-01-11 05:22:23'),(86,15,'2026-04-08 01:08:37'),(87,2,'2026-11-24 06:13:17'),(87,4,'2026-11-09 10:07:13'),(87,5,'2026-07-18 10:43:35'),(87,7,'2026-08-05 16:28:59'),(87,11,'2026-09-07 19:11:38'),(88,14,'2026-03-25 16:33:36'),(89,1,'2025-10-16 09:53:33'),(89,6,'2026-02-08 04:49:15'),(89,9,'2026-05-24 01:05:41'),(89,10,'2026-06-04 15:54:27'),(89,12,'2025-01-13 03:29:42'),(90,15,'2026-10-17 14:18:53'),(91,4,'2026-10-04 21:36:55'),(91,9,'2026-11-21 01:13:14'),(91,10,'2026-10-11 01:14:19'),(91,12,'2026-10-02 07:06:12'),(91,15,'2026-09-06 02:34:22'),(92,2,'2026-10-07 17:34:10'),(92,13,'2026-09-03 03:59:36'),(92,15,'2026-09-14 23:05:38'),(93,1,'2026-09-10 12:47:59'),(93,12,'2026-01-02 01:06:36'),(93,13,'2026-10-27 15:51:49'),(93,14,'2025-09-14 17:39:52'),(94,14,'2026-08-29 07:38:09'),(95,4,'2026-10-20 11:13:42'),(95,9,'2026-10-26 08:33:22'),(95,13,'2026-10-22 01:51:53'),(96,5,'2026-06-20 15:02:23'),(96,7,'2025-09-29 20:09:16'),(96,8,'2025-09-19 03:23:33'),(96,12,'2025-09-16 11:24:10'),(96,14,'2026-05-09 13:08:51'),(97,1,'2026-09-03 17:51:32'),(98,3,'2026-11-19 04:28:04'),(98,10,'2026-10-20 18:55:16'),(98,12,'2026-10-07 21:22:54'),(99,1,'2026-01-04 14:05:31'),(99,2,'2026-04-08 09:08:56'),(100,4,'2026-02-12 03:22:22'),(100,10,'2026-07-10 16:37:31'),(100,11,'2026-05-19 07:53:47'),(100,15,'2026-08-09 11:24:36');
/*!40000 ALTER TABLE `membership` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resource`
--

DROP TABLE IF EXISTS `resource`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resource` (
  `resource_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `creation_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('active','removed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `user_id` int NOT NULL,
  `community_id` int NOT NULL,
  `category_id` int NOT NULL,
  PRIMARY KEY (`resource_id`),
  KEY `fk_resource_user` (`user_id`),
  KEY `fk_resource_community` (`community_id`),
  KEY `fk_resource_category` (`category_id`),
  CONSTRAINT `fk_resource_category` FOREIGN KEY (`category_id`) REFERENCES `resource_category` (`category_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_resource_community` FOREIGN KEY (`community_id`) REFERENCES `community` (`community_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_resource_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_resource_content` CHECK ((char_length(trim(`content`)) > 0)),
  CONSTRAINT `chk_resource_title` CHECK ((char_length(trim(`title`)) > 0)),
  CONSTRAINT `chk_resource_url` CHECK (((`url` like _utf8mb4'http://%') or (`url` like _utf8mb4'https://%')))
) ENGINE=InnoDB AUTO_INCREMENT=121 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resource`
--

LOCK TABLES `resource` WRITE;
/*!40000 ALTER TABLE `resource` DISABLE KEYS */;
INSERT INTO `resource` VALUES (1,'Beginner\'s guide to insomnia','https://www.mayoclinic.org/search/search-results?q=insomnia','Good information for family members who want to understand insomnia.','2026-08-19 22:43:12','active',37,11,1),(2,'Beginner\'s guide to lupus','https://www.mayoclinic.org/search/search-results?q=lupus','I found this helpful when I was first learning about lupus.','2026-11-27 07:40:52','active',4,9,1),(3,'Podcast episode on living with fibromyalgia','https://podcasts.apple.com/search?term=fibromyalgia','My doctor recommended this, so I wanted to pass it on.','2026-08-20 15:15:21','active',75,8,3),(4,'Recent research on childhood asthma','https://pubmed.ncbi.nlm.nih.gov/?term=childhood+asthma','Sharing this because several people asked about it in discussions.','2026-02-09 13:21:22','active',58,6,5),(5,'Video: a day in the life with insomnia','https://www.youtube.com/results?search_query=insomnia','A clear and easy to read overview of insomnia.','2026-06-27 18:13:02','active',71,11,2),(6,'Recent research on fibromyalgia','https://pubmed.ncbi.nlm.nih.gov/?term=fibromyalgia','I found this helpful when I was first learning about fibromyalgia.','2026-10-31 12:52:02','active',20,8,5),(7,'Symptom tracker app for childhood asthma','https://www.google.com/search?q=childhood+asthma+symptom+tracker+app','I found this helpful when I was first learning about childhood asthma.','2026-09-09 08:39:24','active',9,6,6),(8,'Podcast episode on living with migraines','https://podcasts.apple.com/search?term=migraines','A clear and easy to read overview of migraines.','2026-06-18 17:11:23','active',8,7,3),(9,'Beginner\'s guide to childhood asthma','https://www.mayoclinic.org/search/search-results?q=childhood+asthma','I found this helpful when I was first learning about childhood asthma.','2026-11-21 11:19:58','active',8,6,1),(10,'Clinical trials for fibromyalgia','https://clinicaltrials.gov/search?cond=fibromyalgia','Sharing this because several people asked about it in discussions.','2026-01-17 01:14:27','active',86,8,5),(11,'Symptom tracker app for rheumatoid arthritis','https://www.google.com/search?q=rheumatoid+arthritis+symptom+tracker+app','A clear and easy to read overview of rheumatoid arthritis.','2026-11-19 06:37:04','active',24,10,6),(12,'Symptom tracker app for fibromyalgia','https://www.google.com/search?q=fibromyalgia+symptom+tracker+app','I found this helpful when I was first learning about fibromyalgia.','2026-11-30 04:26:33','active',15,8,6),(13,'Video: a day in the life with postpartum recovery','https://www.youtube.com/results?search_query=postpartum+recovery','A clear and easy to read overview of postpartum recovery.','2026-10-15 14:58:11','active',91,12,2),(14,'Beginner\'s guide to IBS and Crohn\'s disease','https://www.mayoclinic.org/search/search-results?q=IBS+and+Crohns+disease','My doctor recommended this, so I wanted to pass it on.','2026-10-18 05:14:50','active',48,13,1),(15,'Childhood asthma: questions to ask your doctor','https://medlineplus.gov/search.html?q=childhood+asthma','My doctor recommended this, so I wanted to pass it on.','2026-11-18 23:34:16','active',31,6,1),(16,'National support organizations for rheumatoid arthritis','https://www.google.com/search?q=rheumatoid+arthritis+support+organization','Sharing this because several people asked about it in discussions.','2026-11-28 09:31:48','removed',79,10,4),(17,'Beginner\'s guide to insomnia','https://www.mayoclinic.org/search/search-results?q=insomnia','My doctor recommended this, so I wanted to pass it on.','2026-09-16 02:17:01','active',87,11,1),(18,'Video: exercises that are safe with caregiving','https://www.youtube.com/results?search_query=caregiving+exercise','Good information for family members who want to understand caregiving.','2026-11-23 05:44:01','active',11,15,2),(19,'Video: a day in the life with IBS and Crohn\'s disease','https://www.youtube.com/results?search_query=IBS+and+Crohns+disease','Good information for family members who want to understand IBS and Crohn\'s disease.','2026-11-27 20:22:04','active',28,13,2),(20,'Podcast episode on living with migraines','https://podcasts.apple.com/search?term=migraines','Good information for family members who want to understand migraines.','2026-06-02 06:00:45','active',8,7,3),(21,'Video: exercises that are safe with childhood asthma','https://www.youtube.com/results?search_query=childhood+asthma+exercise','Sharing this because several people asked about it in discussions.','2026-11-25 16:38:15','active',31,6,2),(22,'Podcast episode on living with insomnia','https://podcasts.apple.com/search?term=insomnia','Good information for family members who want to understand insomnia.','2026-11-12 14:59:22','active',59,11,3),(23,'Clinical trials for IBS and Crohn\'s disease','https://clinicaltrials.gov/search?cond=IBS+and+Crohns+disease','A clear and easy to read overview of IBS and Crohn\'s disease.','2026-10-02 06:56:52','active',20,13,5),(24,'Clinical trials for caregiving','https://clinicaltrials.gov/search?cond=caregiving','A clear and easy to read overview of caregiving.','2026-03-16 08:39:59','removed',9,15,5),(25,'Video: exercises that are safe with postpartum recovery','https://www.youtube.com/results?search_query=postpartum+recovery+exercise','Sharing this because several people asked about it in discussions.','2026-11-04 03:15:49','active',91,12,2),(26,'Lupus: questions to ask your doctor','https://medlineplus.gov/search.html?q=lupus','A clear and easy to read overview of lupus.','2026-11-27 00:56:30','active',71,9,1),(27,'Recent research on fibromyalgia','https://pubmed.ncbi.nlm.nih.gov/?term=fibromyalgia','A clear and easy to read overview of fibromyalgia.','2026-03-20 09:33:35','removed',36,8,5),(28,'Video: a day in the life with breast cancer','https://www.youtube.com/results?search_query=breast+cancer','I found this helpful when I was first learning about breast cancer.','2026-06-16 13:15:59','active',22,5,2),(29,'National support organizations for anxiety and depression','https://www.google.com/search?q=anxiety+and+depression+support+organization','Sharing this because several people asked about it in discussions.','2026-07-28 20:51:47','removed',54,4,4),(30,'National support organizations for type 1 diabetes','https://www.google.com/search?q=type+1+diabetes+support+organization','A clear and easy to read overview of type 1 diabetes.','2026-06-27 09:42:46','active',11,1,4),(31,'National support organizations for childhood asthma','https://www.google.com/search?q=childhood+asthma+support+organization','Good information for family members who want to understand childhood asthma.','2026-08-09 02:26:06','active',25,6,4),(32,'Clinical trials for heart surgery recovery','https://clinicaltrials.gov/search?cond=heart+surgery+recovery','A clear and easy to read overview of heart surgery recovery.','2026-11-15 06:19:21','active',51,3,5),(33,'Postpartum recovery: questions to ask your doctor','https://medlineplus.gov/search.html?q=postpartum+recovery','My doctor recommended this, so I wanted to pass it on.','2026-11-26 10:03:39','active',67,12,1),(34,'Clinical trials for type 1 diabetes','https://clinicaltrials.gov/search?cond=type+1+diabetes','Good information for family members who want to understand type 1 diabetes.','2026-10-19 16:10:13','active',62,1,5),(35,'National support organizations for insomnia','https://www.google.com/search?q=insomnia+support+organization','Sharing this because several people asked about it in discussions.','2026-04-29 14:21:07','active',40,11,4),(36,'Video: a day in the life with type 2 diabetes','https://www.youtube.com/results?search_query=type+2+diabetes','A clear and easy to read overview of type 2 diabetes.','2025-10-22 06:35:59','active',84,2,2),(37,'National support organizations for long COVID','https://www.google.com/search?q=long+COVID+support+organization','I found this helpful when I was first learning about long COVID.','2026-08-02 17:29:17','active',88,14,4),(38,'Podcast episode on living with long COVID','https://podcasts.apple.com/search?term=long+COVID','I found this helpful when I was first learning about long COVID.','2026-11-01 14:33:05','active',96,14,3),(39,'Recent research on heart surgery recovery','https://pubmed.ncbi.nlm.nih.gov/?term=heart+surgery+recovery','Sharing this because several people asked about it in discussions.','2026-11-13 21:26:49','active',64,3,5),(40,'Recent research on rheumatoid arthritis','https://pubmed.ncbi.nlm.nih.gov/?term=rheumatoid+arthritis','My doctor recommended this, so I wanted to pass it on.','2026-06-11 17:00:46','active',64,10,5),(41,'Beginner\'s guide to migraines','https://www.mayoclinic.org/search/search-results?q=migraines','A clear and easy to read overview of migraines.','2026-03-30 22:20:24','active',36,7,1),(42,'National support organizations for fibromyalgia','https://www.google.com/search?q=fibromyalgia+support+organization','A clear and easy to read overview of fibromyalgia.','2026-11-29 17:02:24','active',27,8,4),(43,'Podcast episode on living with long COVID','https://podcasts.apple.com/search?term=long+COVID','A clear and easy to read overview of long COVID.','2026-04-18 13:17:14','removed',45,14,3),(44,'National support organizations for caregiving','https://www.google.com/search?q=caregiving+support+organization','My doctor recommended this, so I wanted to pass it on.','2026-06-27 12:23:26','active',86,15,4),(45,'Clinical trials for heart surgery recovery','https://clinicaltrials.gov/search?cond=heart+surgery+recovery','I found this helpful when I was first learning about heart surgery recovery.','2026-06-21 11:48:07','active',29,3,5),(46,'Podcast episode on living with lupus','https://podcasts.apple.com/search?term=lupus','Good information for family members who want to understand lupus.','2025-12-04 17:16:01','active',43,9,3),(47,'Migraines: questions to ask your doctor','https://medlineplus.gov/search.html?q=migraines','My doctor recommended this, so I wanted to pass it on.','2026-03-06 12:35:28','removed',10,7,1),(48,'Caregiving: questions to ask your doctor','https://medlineplus.gov/search.html?q=caregiving','My doctor recommended this, so I wanted to pass it on.','2026-07-24 21:59:40','active',57,15,1),(49,'Beginner\'s guide to caregiving','https://www.mayoclinic.org/search/search-results?q=caregiving','My doctor recommended this, so I wanted to pass it on.','2026-08-12 05:07:16','active',16,15,1),(50,'National support organizations for insomnia','https://www.google.com/search?q=insomnia+support+organization','A clear and easy to read overview of insomnia.','2025-07-29 07:08:04','active',58,11,4),(51,'Video: exercises that are safe with fibromyalgia','https://www.youtube.com/results?search_query=fibromyalgia+exercise','Good information for family members who want to understand fibromyalgia.','2026-11-12 14:33:39','active',50,8,2),(52,'Clinical trials for type 2 diabetes','https://clinicaltrials.gov/search?cond=type+2+diabetes','A clear and easy to read overview of type 2 diabetes.','2026-07-17 20:57:16','removed',99,2,5),(53,'Clinical trials for IBS and Crohn\'s disease','https://clinicaltrials.gov/search?cond=IBS+and+Crohns+disease','I found this helpful when I was first learning about IBS and Crohn\'s disease.','2026-10-21 02:48:09','active',78,13,5),(54,'National support organizations for type 1 diabetes','https://www.google.com/search?q=type+1+diabetes+support+organization','Sharing this because several people asked about it in discussions.','2026-03-05 09:24:42','active',89,1,4),(55,'Video: a day in the life with long COVID','https://www.youtube.com/results?search_query=long+COVID','I found this helpful when I was first learning about long COVID.','2026-11-03 12:05:17','active',9,14,2),(56,'Symptom tracker app for type 1 diabetes','https://www.google.com/search?q=type+1+diabetes+symptom+tracker+app','My doctor recommended this, so I wanted to pass it on.','2026-09-20 00:49:36','active',62,1,6),(57,'Recent research on caregiving','https://pubmed.ncbi.nlm.nih.gov/?term=caregiving','I found this helpful when I was first learning about caregiving.','2026-03-05 20:36:05','active',57,15,5),(58,'Video: a day in the life with migraines','https://www.youtube.com/results?search_query=migraines','Good information for family members who want to understand migraines.','2025-09-11 19:51:34','active',31,7,2),(59,'Video: exercises that are safe with migraines','https://www.youtube.com/results?search_query=migraines+exercise','My doctor recommended this, so I wanted to pass it on.','2026-09-17 18:36:18','active',86,7,2),(60,'Video: exercises that are safe with migraines','https://www.youtube.com/results?search_query=migraines+exercise','I found this helpful when I was first learning about migraines.','2026-07-08 05:37:25','active',9,7,2),(61,'Beginner\'s guide to IBS and Crohn\'s disease','https://www.mayoclinic.org/search/search-results?q=IBS+and+Crohns+disease','Sharing this because several people asked about it in discussions.','2026-06-16 19:45:44','active',49,13,1),(62,'Clinical trials for type 2 diabetes','https://clinicaltrials.gov/search?cond=type+2+diabetes','Sharing this because several people asked about it in discussions.','2026-11-14 09:42:41','active',19,2,5),(63,'Migraines: questions to ask your doctor','https://medlineplus.gov/search.html?q=migraines','I found this helpful when I was first learning about migraines.','2026-10-29 21:54:20','active',1,7,1),(64,'Clinical trials for fibromyalgia','https://clinicaltrials.gov/search?cond=fibromyalgia','A clear and easy to read overview of fibromyalgia.','2026-10-24 14:47:17','active',20,8,5),(65,'Video: a day in the life with breast cancer','https://www.youtube.com/results?search_query=breast+cancer','My doctor recommended this, so I wanted to pass it on.','2026-09-10 16:29:12','active',24,5,2),(66,'Beginner\'s guide to postpartum recovery','https://www.mayoclinic.org/search/search-results?q=postpartum+recovery','A clear and easy to read overview of postpartum recovery.','2026-11-12 11:54:58','active',43,12,1),(67,'Podcast episode on living with anxiety and depression','https://podcasts.apple.com/search?term=anxiety+and+depression','Good information for family members who want to understand anxiety and depression.','2026-09-19 19:09:03','active',41,4,3),(68,'Migraines: questions to ask your doctor','https://medlineplus.gov/search.html?q=migraines','A clear and easy to read overview of migraines.','2026-10-29 10:10:38','active',87,7,1),(69,'National support organizations for heart surgery recovery','https://www.google.com/search?q=heart+surgery+recovery+support+organization','My doctor recommended this, so I wanted to pass it on.','2026-10-19 09:44:54','active',36,3,4),(70,'Clinical trials for breast cancer','https://clinicaltrials.gov/search?cond=breast+cancer','I found this helpful when I was first learning about breast cancer.','2026-09-13 07:43:08','active',84,5,5),(71,'National support organizations for insomnia','https://www.google.com/search?q=insomnia+support+organization','Good information for family members who want to understand insomnia.','2026-07-09 06:02:24','active',71,11,4),(72,'Symptom tracker app for heart surgery recovery','https://www.google.com/search?q=heart+surgery+recovery+symptom+tracker+app','A clear and easy to read overview of heart surgery recovery.','2026-10-07 12:27:30','active',50,3,6),(73,'Clinical trials for postpartum recovery','https://clinicaltrials.gov/search?cond=postpartum+recovery','Sharing this because several people asked about it in discussions.','2026-10-16 20:56:26','active',98,12,5),(74,'Podcast episode on living with long COVID','https://podcasts.apple.com/search?term=long+COVID','Good information for family members who want to understand long COVID.','2026-11-03 08:15:00','active',60,14,3),(75,'National support organizations for migraines','https://www.google.com/search?q=migraines+support+organization','Sharing this because several people asked about it in discussions.','2026-08-28 13:48:07','removed',36,7,4),(76,'Video: a day in the life with type 1 diabetes','https://www.youtube.com/results?search_query=type+1+diabetes','Sharing this because several people asked about it in discussions.','2026-11-17 04:02:54','active',2,1,2),(77,'Caregiving: questions to ask your doctor','https://medlineplus.gov/search.html?q=caregiving','A clear and easy to read overview of caregiving.','2026-06-19 10:55:39','active',48,15,1),(78,'Video: exercises that are safe with postpartum recovery','https://www.youtube.com/results?search_query=postpartum+recovery+exercise','My doctor recommended this, so I wanted to pass it on.','2026-10-11 01:49:36','active',23,12,2),(79,'Clinical trials for migraines','https://clinicaltrials.gov/search?cond=migraines','A clear and easy to read overview of migraines.','2026-06-14 11:23:18','active',29,7,5),(80,'National support organizations for childhood asthma','https://www.google.com/search?q=childhood+asthma+support+organization','A clear and easy to read overview of childhood asthma.','2025-06-30 14:40:05','active',58,6,4),(81,'Podcast episode on living with rheumatoid arthritis','https://podcasts.apple.com/search?term=rheumatoid+arthritis','Good information for family members who want to understand rheumatoid arthritis.','2026-11-21 06:15:47','active',19,10,3),(82,'Beginner\'s guide to breast cancer','https://www.mayoclinic.org/search/search-results?q=breast+cancer','Good information for family members who want to understand breast cancer.','2026-10-19 02:49:26','active',75,5,1),(83,'Postpartum recovery: questions to ask your doctor','https://medlineplus.gov/search.html?q=postpartum+recovery','A clear and easy to read overview of postpartum recovery.','2026-09-30 17:28:39','active',53,12,1),(84,'Video: exercises that are safe with IBS and Crohn\'s disease','https://www.youtube.com/results?search_query=IBS+and+Crohns+disease+exercise','A clear and easy to read overview of IBS and Crohn\'s disease.','2026-10-27 02:49:00','active',4,13,2),(85,'Video: exercises that are safe with anxiety and depression','https://www.youtube.com/results?search_query=anxiety+and+depression+exercise','I found this helpful when I was first learning about anxiety and depression.','2026-09-24 11:59:27','active',25,4,2),(86,'National support organizations for lupus','https://www.google.com/search?q=lupus+support+organization','A clear and easy to read overview of lupus.','2026-11-13 09:53:29','active',46,9,4),(87,'Symptom tracker app for lupus','https://www.google.com/search?q=lupus+symptom+tracker+app','My doctor recommended this, so I wanted to pass it on.','2026-11-19 04:32:51','active',62,9,6),(88,'Podcast episode on living with migraines','https://podcasts.apple.com/search?term=migraines','Good information for family members who want to understand migraines.','2026-10-13 02:44:23','removed',9,7,3),(89,'Video: exercises that are safe with caregiving','https://www.youtube.com/results?search_query=caregiving+exercise','A clear and easy to read overview of caregiving.','2026-09-24 01:34:21','active',11,15,2),(90,'Video: exercises that are safe with caregiving','https://www.youtube.com/results?search_query=caregiving+exercise','My doctor recommended this, so I wanted to pass it on.','2026-11-21 19:59:39','active',92,15,2),(91,'Podcast episode on living with long COVID','https://podcasts.apple.com/search?term=long+COVID','My doctor recommended this, so I wanted to pass it on.','2026-11-26 08:22:24','active',83,14,3),(92,'Lupus: questions to ask your doctor','https://medlineplus.gov/search.html?q=lupus','Sharing this because several people asked about it in discussions.','2026-11-14 00:55:58','active',46,9,1),(93,'Heart surgery recovery: questions to ask your doctor','https://medlineplus.gov/search.html?q=heart+surgery+recovery','A clear and easy to read overview of heart surgery recovery.','2026-09-19 12:37:37','active',72,3,1),(94,'Symptom tracker app for breast cancer','https://www.google.com/search?q=breast+cancer+symptom+tracker+app','I found this helpful when I was first learning about breast cancer.','2026-11-26 02:44:47','active',64,5,6),(95,'National support organizations for postpartum recovery','https://www.google.com/search?q=postpartum+recovery+support+organization','Good information for family members who want to understand postpartum recovery.','2026-05-31 14:04:08','active',53,12,4),(96,'Recent research on type 2 diabetes','https://pubmed.ncbi.nlm.nih.gov/?term=type+2+diabetes','Good information for family members who want to understand type 2 diabetes.','2026-11-27 05:02:12','removed',19,2,5),(97,'Clinical trials for postpartum recovery','https://clinicaltrials.gov/search?cond=postpartum+recovery','Good information for family members who want to understand postpartum recovery.','2026-10-09 14:35:11','active',60,12,5),(98,'Symptom tracker app for childhood asthma','https://www.google.com/search?q=childhood+asthma+symptom+tracker+app','Sharing this because several people asked about it in discussions.','2026-07-14 06:39:36','active',8,6,6),(99,'Podcast episode on living with childhood asthma','https://podcasts.apple.com/search?term=childhood+asthma','A clear and easy to read overview of childhood asthma.','2026-10-07 07:14:33','active',5,6,3),(100,'Podcast episode on living with IBS and Crohn\'s disease','https://podcasts.apple.com/search?term=IBS+and+Crohns+disease','My doctor recommended this, so I wanted to pass it on.','2026-05-21 07:35:07','active',63,13,3),(101,'Video: exercises that are safe with rheumatoid arthritis','https://www.youtube.com/results?search_query=rheumatoid+arthritis+exercise','I found this helpful when I was first learning about rheumatoid arthritis.','2026-09-16 17:31:07','active',100,10,2),(102,'Symptom tracker app for migraines','https://www.google.com/search?q=migraines+symptom+tracker+app','Good information for family members who want to understand migraines.','2026-11-23 00:09:00','active',19,7,6),(103,'Recent research on lupus','https://pubmed.ncbi.nlm.nih.gov/?term=lupus','I found this helpful when I was first learning about lupus.','2026-10-02 13:23:15','active',7,9,5),(104,'Recent research on migraines','https://pubmed.ncbi.nlm.nih.gov/?term=migraines','A clear and easy to read overview of migraines.','2026-06-07 22:49:47','active',49,7,5),(105,'National support organizations for rheumatoid arthritis','https://www.google.com/search?q=rheumatoid+arthritis+support+organization','A clear and easy to read overview of rheumatoid arthritis.','2026-11-24 02:25:22','active',24,10,4),(106,'National support organizations for IBS and Crohn\'s disease','https://www.google.com/search?q=IBS+and+Crohns+disease+support+organization','A clear and easy to read overview of IBS and Crohn\'s disease.','2026-10-31 02:53:09','removed',71,13,4),(107,'Podcast episode on living with lupus','https://podcasts.apple.com/search?term=lupus','Good information for family members who want to understand lupus.','2026-01-24 13:13:31','active',78,9,3),(108,'Podcast episode on living with fibromyalgia','https://podcasts.apple.com/search?term=fibromyalgia','My doctor recommended this, so I wanted to pass it on.','2026-11-26 18:40:43','active',67,8,3),(109,'Video: a day in the life with anxiety and depression','https://www.youtube.com/results?search_query=anxiety+and+depression','My doctor recommended this, so I wanted to pass it on.','2026-07-31 21:48:42','active',84,4,2),(110,'Recent research on childhood asthma','https://pubmed.ncbi.nlm.nih.gov/?term=childhood+asthma','I found this helpful when I was first learning about childhood asthma.','2026-08-25 05:18:10','active',89,6,5),(111,'Anxiety and depression: questions to ask your doctor','https://medlineplus.gov/search.html?q=anxiety+and+depression','I found this helpful when I was first learning about anxiety and depression.','2026-11-13 13:48:55','active',95,4,1),(112,'Long COVID: questions to ask your doctor','https://medlineplus.gov/search.html?q=long+COVID','My doctor recommended this, so I wanted to pass it on.','2026-10-25 22:26:53','active',12,14,1),(113,'Video: a day in the life with fibromyalgia','https://www.youtube.com/results?search_query=fibromyalgia','I found this helpful when I was first learning about fibromyalgia.','2026-11-14 01:24:58','active',41,8,2),(114,'Rheumatoid arthritis: questions to ask your doctor','https://medlineplus.gov/search.html?q=rheumatoid+arthritis','My doctor recommended this, so I wanted to pass it on.','2026-10-11 14:30:32','removed',19,10,1),(115,'National support organizations for type 2 diabetes','https://www.google.com/search?q=type+2+diabetes+support+organization','Good information for family members who want to understand type 2 diabetes.','2026-08-13 07:17:38','removed',39,2,4),(116,'Beginner\'s guide to postpartum recovery','https://www.mayoclinic.org/search/search-results?q=postpartum+recovery','Good information for family members who want to understand postpartum recovery.','2026-05-03 09:13:17','active',68,12,1),(117,'Beginner\'s guide to childhood asthma','https://www.mayoclinic.org/search/search-results?q=childhood+asthma','A clear and easy to read overview of childhood asthma.','2026-11-09 10:21:50','active',79,6,1),(118,'Symptom tracker app for postpartum recovery','https://www.google.com/search?q=postpartum+recovery+symptom+tracker+app','Sharing this because several people asked about it in discussions.','2026-07-23 04:46:49','active',24,12,6),(119,'Clinical trials for migraines','https://clinicaltrials.gov/search?cond=migraines','My doctor recommended this, so I wanted to pass it on.','2026-04-27 23:02:25','active',96,7,5),(120,'Anxiety and depression: questions to ask your doctor','https://medlineplus.gov/search.html?q=anxiety+and+depression','A clear and easy to read overview of anxiety and depression.','2026-09-24 19:57:59','active',51,4,1);
/*!40000 ALTER TABLE `resource` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_resource_before_insert` BEFORE INSERT ON `resource` FOR EACH ROW BEGIN
  IF (SELECT status FROM community WHERE community_id = NEW.community_id) = 'archived' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Cannot share a resource in an archived community.';
  END IF;
  IF NOT fn_is_member(NEW.user_id, NEW.community_id) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Only community members can share resources.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `resource_category`
--

DROP TABLE IF EXISTS `resource_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resource_category` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resource_category`
--

LOCK TABLES `resource_category` WRITE;
/*!40000 ALTER TABLE `resource_category` DISABLE KEYS */;
INSERT INTO `resource_category` VALUES (1,'Article','Written guides and educational articles.'),(2,'Video','Educational or personal experience videos.'),(3,'Podcast','Audio episodes and interviews.'),(4,'Support Organization','Charities, foundations, and local support groups.'),(5,'Research','Scientific studies and research summaries.'),(6,'Tool or App','Trackers, calculators, and mobile apps.');
/*!40000 ALTER TABLE `resource_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tag`
--

DROP TABLE IF EXISTS `tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tag` (
  `tag_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`tag_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tag`
--

LOCK TABLES `tag` WRITE;
/*!40000 ALTER TABLE `tag` DISABLE KEYS */;
INSERT INTO `tag` VALUES (18,'bad day'),(28,'caregiver'),(4,'diet'),(11,'doctor visit'),(5,'exercise'),(8,'family'),(24,'fatigue'),(10,'insurance'),(2,'medication'),(7,'mental health'),(30,'motivation'),(1,'newly diagnosed'),(25,'nutrition'),(23,'pain'),(27,'parenting'),(16,'question'),(14,'recovery'),(29,'relationships'),(19,'research'),(3,'side effects'),(6,'sleep'),(22,'stress'),(17,'success story'),(20,'support'),(12,'symptoms'),(26,'therapy'),(15,'tips'),(21,'travel'),(13,'treatment'),(9,'work');
/*!40000 ALTER TABLE `tag` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `registration_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `role` enum('member','moderator') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'member',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `chk_user_email_format` CHECK ((`email` like _utf8mb4'%_@_%._%')),
  CONSTRAINT `chk_user_username_length` CHECK ((char_length(`username`) >= 3))
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'demo_member','demo.member@example.com',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Demo Member','2026-03-31 09:51:21','member'),(2,'demo_moderator','demo.moderator@example.com',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Demo Moderator','2024-12-24 23:03:25','moderator'),(3,'wjohnson','samuelmarks@example.org',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','David Gaines','2025-06-11 13:26:21','moderator'),(4,'tylerking','honeill@example.net','290-111-5846','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','David Pierce','2026-10-11 20:07:18','moderator'),(5,'igould','myerswilliam@example.com','397-500-2329','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Paula Fuller','2025-09-23 07:16:35','moderator'),(6,'ngarner','esmith@example.com','333-258-2970','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Michael Jones','2026-01-29 11:17:08','moderator'),(7,'sabrinaparrish','timnichols@example.net',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Stanley Walker','2026-03-03 21:53:56','moderator'),(8,'watkinsvincent','feliciawilliams@example.org','567-199-6181','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Jeremy Bradley','2025-05-05 23:02:09','moderator'),(9,'nsanchez','sarah23@example.org','560-874-0550','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Ryan Mullen','2025-06-18 01:48:56','moderator'),(10,'kimberly74','nicholsonjuan@example.net','139-096-2641','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Jose Morales','2025-11-12 15:07:53','member'),(11,'matthew78','tray@example.com',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Mark Owens','2026-01-08 20:11:13','member'),(12,'umiles','christine54@example.net','448-299-6369','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Michael Acosta','2026-04-14 03:47:40','member'),(13,'woodjeremy','michaelvaughn@example.net','914-982-4738','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Michael Ryan','2026-02-02 19:38:29','member'),(14,'coxmarcia','william04@example.com','681-061-2860','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Rebecca Gray','2026-05-04 02:05:12','member'),(15,'guzmanjudith','joanna76@example.com',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Justin Carlson MD','2025-03-17 16:31:54','member'),(16,'tuckeradam','tinariley@example.org','201-283-5647','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Michelle Long DVM','2026-04-19 12:16:27','member'),(17,'zgreen','smithsusan@example.net','645-902-3891','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Jeremy Walters','2026-09-10 05:52:08','member'),(18,'smitheric','itaylor@example.com',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Nicholas Williams','2025-11-24 15:33:28','member'),(19,'lopezandrea','lpratt@example.com',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Karen Payne','2026-07-30 07:50:52','member'),(20,'wbryant','rodriguezantonio@example.com',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Paul Nguyen','2026-09-16 12:02:22','member'),(21,'jonesheather','virginiamcdonald@example.net',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Melissa Wilson','2025-11-03 17:19:41','member'),(22,'haleyfields','kelsey50@example.org',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Cheryl Nguyen DDS','2026-03-30 10:17:30','member'),(23,'fitzgeraldsean','charvey@example.org','866-510-8965','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Jessica Hess','2026-07-26 12:53:53','member'),(24,'philip60','lawrence23@example.com','720-315-1355','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Ryan Torres','2026-06-25 17:18:12','member'),(25,'alejandraallen','campbelljulie@example.net','829-193-7148','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Miss Samantha Lutz','2025-11-27 06:07:24','member'),(26,'jeffrey33','megan99@example.com','363-591-6168','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Michael Carpenter','2026-03-06 05:38:38','member'),(27,'orozcokari','kbaker@example.com','850-114-9481','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Maria Clayton','2026-04-07 19:09:05','member'),(28,'claytonsoto','charlespark@example.com',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Gerald Lewis','2026-02-21 01:44:12','member'),(29,'xhogan','pughsusan@example.org',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Faith Walker MD','2025-05-14 22:15:23','member'),(30,'wmurphy','roger99@example.org','742-805-5158','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Michael Powell','2026-01-22 12:46:25','member'),(31,'leebrianna','cindywilliams@example.net',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Anthony Flores','2025-05-29 14:22:48','member'),(32,'cherylreeves','raymond26@example.net','292-669-7146','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Howard Lee','2026-06-30 20:27:02','member'),(33,'jerome28','owilliams@example.net','304-489-1751','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Neil Bowman','2026-07-26 20:00:01','member'),(34,'staceylyons','christinemorgan@example.com','578-757-0272','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Tami Mosley','2025-08-12 10:07:59','member'),(35,'wmorse','michael84@example.com','957-880-3360','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Gabriel Lee','2025-04-12 23:42:45','member'),(36,'burketravis','annehayes@example.org','546-060-3104','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Mr. Kirk Gilbert','2025-01-11 14:09:00','member'),(37,'villapatricia','amberdunn@example.net','266-163-6887','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Mr. Charles Boyle','2025-03-26 01:22:03','member'),(38,'alexanderstefanie','nreilly@example.net','921-464-9249','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Denise Fernandez','2026-03-17 10:57:34','member'),(39,'gouldjohn','francissheila@example.org','818-782-9555','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Carol Orozco DDS','2026-04-23 09:04:49','member'),(40,'pittsmelissa','scott31@example.net',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Roberto Ortiz','2025-06-11 18:33:23','member'),(41,'tamara69','emily35@example.net','233-205-3581','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Margaret Massey','2026-03-25 12:07:42','member'),(42,'rachael69','ladams@example.com','017-204-0226','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Randall Johnson','2025-08-28 16:14:16','member'),(43,'benjamingraves','michaelpowell@example.com',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','David Walters','2025-04-06 16:13:15','member'),(44,'pmcgrath','figueroarobert@example.org',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Sherri Herrera','2026-09-21 22:44:06','member'),(45,'kimadrian','coloncurtis@example.net',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Randall Harmon','2025-05-28 01:20:59','member'),(46,'nancy35','patricia00@example.com','576-319-9537','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Trevor Patel','2026-09-18 03:22:23','member'),(47,'barneskimberly','ljames@example.com','942-551-5215','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Katrina Jacobson','2026-09-21 13:54:38','member'),(48,'matthewgonzales','schoi@example.net',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Sara Cunningham','2025-07-03 23:25:18','member'),(49,'kdaniels','kristen31@example.org',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Sarah Brown','2025-11-30 08:30:59','member'),(50,'desiree81','kochcorey@example.com','542-527-0362','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Evelyn Hernandez','2026-09-01 13:45:54','member'),(51,'rodriguezjeremy','danielsmichelle@example.org','498-236-4851','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','William Kim','2026-02-17 17:17:32','member'),(52,'johnvelazquez','vflynn@example.org','338-835-2505','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Brandon Mccann','2025-03-03 11:27:30','member'),(53,'ebrennan','figueroajames@example.com','774-064-6000','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Daniel Fuentes','2025-10-09 23:07:42','member'),(54,'mharding','danielledavis@example.net','407-056-8780','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Jessica Finley','2025-09-03 20:41:52','member'),(55,'qdelgado','jmccoy@example.org','959-740-4285','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Jake Kennedy','2025-11-08 00:02:38','member'),(56,'stuartronald','julie18@example.net',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Terry Montoya','2026-05-16 07:44:08','member'),(57,'thomasfrazier','woodsanne@example.com','593-061-2523','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Debra Jones','2025-05-28 15:55:07','member'),(58,'benjaminvargas','mark80@example.net','516-245-5643','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Blake Frazier','2025-03-05 17:29:29','member'),(59,'christopherthompson','david08@example.com',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Julie Villanueva','2026-06-17 13:22:00','member'),(60,'irwinjoshua','umcdonald@example.com','128-866-9033','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','David Vargas','2026-09-02 11:38:22','member'),(61,'currymonica','khayes@example.net',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Alexander Stein','2026-05-31 11:00:48','member'),(62,'samantha87','rebecca79@example.net','622-723-3133','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Eugene Jackson','2026-06-22 16:02:23','member'),(63,'emilysmith','ypruitt@example.org','458-076-7432','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Angela Hudson','2026-03-28 01:44:56','member'),(64,'nelsonchelsea','rlewis@example.com','245-559-2494','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Jason Ruiz','2026-05-01 03:20:01','member'),(65,'matthewmiller','mackmichael@example.net','482-269-9577','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Teresa Stone','2024-12-27 13:40:23','member'),(66,'eric56','melissaflores@example.org','634-059-4338','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Paul Hines','2024-12-04 21:29:29','member'),(67,'susanwright','dawnbrown@example.net',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Sarah Hanson','2025-01-30 23:04:30','member'),(68,'michaelcochran','antonio22@example.net','314-086-2557','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Andrew Mosley','2025-05-27 22:41:54','member'),(69,'maynicolas','rebeccamann@example.org','314-224-0770','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Natasha Campbell DVM','2025-09-01 22:44:00','member'),(70,'jamescalderon','pfranklin@example.net',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Laura Gonzalez','2025-11-27 06:35:28','member'),(71,'iwolfe','sandra04@example.com','065-064-3878','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Dr. Frank Irwin','2025-08-08 05:18:41','member'),(72,'reynoldsautumn','kcruz@example.net','189-319-1664','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Barbara Harris','2026-01-25 15:06:34','member'),(73,'jimmydavis','ymiller@example.org','368-054-8821','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Jennifer Brown','2025-09-09 20:44:17','member'),(74,'stephanie83','elliottandrea@example.org',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Heather Thomas','2026-04-25 15:15:49','member'),(75,'nancymoore','carlos91@example.com','763-692-9446','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Christine Lloyd','2026-04-03 05:32:14','member'),(76,'hendersonamanda','jenniferbutler@example.com','231-682-6484','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Crystal Chapman','2025-06-18 04:50:11','member'),(77,'selenaroberts','richard77@example.net',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Pam Hall','2026-08-13 19:35:39','member'),(78,'veronica96','stephanie09@example.org',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Jennifer Davidson','2025-06-21 14:14:47','member'),(79,'edwardsleslie','buchananjeremy@example.com','000-290-4996','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Taylor Cooper','2026-10-09 04:05:35','member'),(80,'smithmark','kingwilliam@example.net',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Beth Krueger','2025-07-23 01:27:14','member'),(81,'taylortony','hunter67@example.com',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Kerry Wright','2025-12-15 17:59:40','member'),(82,'davilatara','cynthia73@example.net','246-468-5094','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Kenneth Trujillo','2025-12-16 21:51:20','member'),(83,'joel14','perezcynthia@example.org',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Victor Adams','2026-02-06 03:08:03','member'),(84,'aaron22','kjones@example.com','626-195-0743','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Shelly Contreras','2025-08-06 03:03:48','member'),(85,'gdiaz','andrewlopez@example.net','547-717-3752','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Mary Moore','2026-07-14 05:43:31','member'),(86,'melaniecollins','anthony89@example.com','406-653-0412','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Ernest Tyler','2025-12-14 22:00:59','member'),(87,'heatherfleming','jimenezteresa@example.org','975-189-6007','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Cristina Lopez','2026-05-07 02:37:16','member'),(88,'harrischristopher','ewilliams@example.com','657-068-5489','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Michael Clarke','2025-07-07 03:19:23','member'),(89,'colleen93','sanchezrhonda@example.com','488-157-5265','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Robert Potter','2024-12-26 18:51:37','member'),(90,'rhonda77','iburton@example.com',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Mark Perez','2026-06-04 18:57:30','member'),(91,'michaelmitchell','julie28@example.com','337-391-6007','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Ryan Webster','2026-08-01 07:34:21','member'),(92,'pmcclain','bcox@example.net',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Kathleen Perry','2026-08-08 11:41:18','member'),(93,'melissa76','jamessalinas@example.com','006-976-2604','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Leah Yates','2025-06-23 19:35:02','member'),(94,'christina34','michaelsanchez@example.org','698-798-3486','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Beth Nguyen','2025-01-01 10:25:35','member'),(95,'joshua48','ltate@example.com','868-695-9310','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Kimberly Murphy','2026-09-19 18:57:53','member'),(96,'reneeanderson','patrickdavis@example.com',NULL,'scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Mary Jimenez','2025-08-20 09:12:23','member'),(97,'wrightcarolyn','qyates@example.com','624-282-3568','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Kathryn Watson','2026-04-28 16:14:53','member'),(98,'howardcampos','franklinjohn@example.net','681-212-4582','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Amanda Bradley','2026-09-29 07:28:07','member'),(99,'elizabethbates','louis09@example.com','263-835-0673','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Anthony Moses','2025-11-15 06:05:29','member'),(100,'nsmith','brendanrobinson@example.org','515-584-9809','scrypt:32768:8:1$KnRShiSZG2LS9iig$f908ada29bb1b37d3790f54821dbd887d96f17cd81f65ad871664f00aa01decf350071f355c1e0cb41b7d22ce52c1101ae49d820cfcf2d53a4bd8300bff2c0e5','Angela Daugherty','2025-09-20 16:25:23','member');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_interest`
--

DROP TABLE IF EXISTS `user_interest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_interest` (
  `user_id` int NOT NULL,
  `topic_id` int NOT NULL,
  PRIMARY KEY (`user_id`,`topic_id`),
  KEY `fk_interest_topic` (`topic_id`),
  CONSTRAINT `fk_interest_topic` FOREIGN KEY (`topic_id`) REFERENCES `health_topic` (`topic_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_interest_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_interest`
--

LOCK TABLES `user_interest` WRITE;
/*!40000 ALTER TABLE `user_interest` DISABLE KEYS */;
INSERT INTO `user_interest` VALUES (11,1),(14,1),(19,1),(31,1),(38,1),(39,1),(48,1),(51,1),(55,1),(65,1),(75,1),(81,1),(84,1),(87,1),(92,1),(93,1),(97,1),(99,1),(6,2),(10,2),(12,2),(13,2),(23,2),(29,2),(33,2),(36,2),(38,2),(42,2),(50,2),(51,2),(64,2),(72,2),(73,2),(76,2),(86,2),(93,2),(98,2),(20,3),(31,3),(35,3),(41,3),(51,3),(54,3),(61,3),(68,3),(69,3),(74,3),(84,3),(87,3),(91,3),(95,3),(3,4),(4,4),(9,4),(11,4),(13,4),(15,4),(22,4),(26,4),(34,4),(37,4),(39,4),(44,4),(49,4),(52,4),(55,4),(56,4),(57,4),(58,4),(62,4),(64,4),(65,4),(72,4),(73,4),(75,4),(76,4),(79,4),(80,4),(84,4),(86,4),(87,4),(96,4),(98,4),(5,5),(9,5),(14,5),(21,5),(22,5),(25,5),(26,5),(31,5),(56,5),(58,5),(89,5),(1,6),(9,6),(14,6),(15,6),(20,6),(27,6),(29,6),(31,6),(36,6),(41,6),(49,6),(50,6),(52,6),(53,6),(56,6),(59,6),(67,6),(75,6),(86,6),(96,6),(18,7),(19,7),(24,7),(41,7),(43,7),(46,7),(51,7),(55,7),(62,7),(64,7),(71,7),(78,7),(79,7),(82,7),(83,7),(89,7),(91,7),(98,7),(100,7),(5,8),(6,8),(7,8),(17,8),(21,8),(25,8),(30,8),(37,8),(40,8),(57,8),(58,8),(59,8),(61,8),(65,8),(69,8),(70,8),(71,8),(76,8),(82,8),(87,8),(95,8),(100,8),(1,9),(2,9),(5,9),(12,9),(14,9),(18,9),(23,9),(24,9),(36,9),(43,9),(45,9),(53,9),(55,9),(60,9),(68,9),(71,9),(72,9),(81,9),(89,9),(91,9),(93,9),(98,9),(5,10),(6,10),(11,10),(12,10),(17,10),(20,10),(28,10),(29,10),(32,10),(39,10),(42,10),(45,10),(46,10),(47,10),(49,10),(57,10),(59,10),(63,10),(64,10),(66,10),(71,10),(79,10),(82,10),(83,10),(92,10),(93,10),(95,10),(100,10),(8,11),(12,11),(17,11),(24,11),(25,11),(28,11),(29,11),(32,11),(33,11),(38,11),(45,11),(54,11),(59,11),(60,11),(62,11),(69,11),(73,11),(80,11),(81,11),(83,11),(88,11),(94,11),(96,11),(6,12),(9,12),(11,12),(16,12),(17,12),(19,12),(27,12),(42,12),(48,12),(50,12),(56,12),(57,12),(60,12),(61,12),(65,12),(69,12),(77,12),(78,12),(80,12),(85,12),(86,12),(90,12),(91,12),(92,12),(100,12);
/*!40000 ALTER TABLE `user_interest` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_comment_thread`
--

DROP TABLE IF EXISTS `v_comment_thread`;
/*!50001 DROP VIEW IF EXISTS `v_comment_thread`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_comment_thread` AS SELECT 
 1 AS `comment_id`,
 1 AS `content`,
 1 AS `creation_date`,
 1 AS `user_id`,
 1 AS `discussion_id`,
 1 AS `parent_comment_id`,
 1 AS `author_name`,
 1 AS `author_role`,
 1 AS `discussion_title`,
 1 AS `community_id`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_community_members`
--

DROP TABLE IF EXISTS `v_community_members`;
/*!50001 DROP VIEW IF EXISTS `v_community_members`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_community_members` AS SELECT 
 1 AS `community_id`,
 1 AS `user_id`,
 1 AS `join_date`,
 1 AS `display_name`,
 1 AS `role`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_community_overview`
--

DROP TABLE IF EXISTS `v_community_overview`;
/*!50001 DROP VIEW IF EXISTS `v_community_overview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_community_overview` AS SELECT 
 1 AS `community_id`,
 1 AS `name`,
 1 AS `description`,
 1 AS `status`,
 1 AS `creation_date`,
 1 AS `topic_name`,
 1 AS `member_count`,
 1 AS `discussion_count`,
 1 AS `resource_count`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_discussion_detail`
--

DROP TABLE IF EXISTS `v_discussion_detail`;
/*!50001 DROP VIEW IF EXISTS `v_discussion_detail`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_discussion_detail` AS SELECT 
 1 AS `discussion_id`,
 1 AS `title`,
 1 AS `content`,
 1 AS `creation_date`,
 1 AS `status`,
 1 AS `user_id`,
 1 AS `community_id`,
 1 AS `author_name`,
 1 AS `author_role`,
 1 AS `community_name`,
 1 AS `community_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_discussion_summary`
--

DROP TABLE IF EXISTS `v_discussion_summary`;
/*!50001 DROP VIEW IF EXISTS `v_discussion_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_discussion_summary` AS SELECT 
 1 AS `discussion_id`,
 1 AS `title`,
 1 AS `status`,
 1 AS `creation_date`,
 1 AS `community_id`,
 1 AS `community_name`,
 1 AS `author_id`,
 1 AS `author_username`,
 1 AS `comment_count`,
 1 AS `tags`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_discussion_tags`
--

DROP TABLE IF EXISTS `v_discussion_tags`;
/*!50001 DROP VIEW IF EXISTS `v_discussion_tags`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_discussion_tags` AS SELECT 
 1 AS `discussion_id`,
 1 AS `community_id`,
 1 AS `tag_id`,
 1 AS `tag_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_pending_exceptions`
--

DROP TABLE IF EXISTS `v_pending_exceptions`;
/*!50001 DROP VIEW IF EXISTS `v_pending_exceptions`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_pending_exceptions` AS SELECT 
 1 AS `exception_id`,
 1 AS `reason`,
 1 AS `details`,
 1 AS `report_date`,
 1 AS `reporter_username`,
 1 AS `content_type`,
 1 AS `content_id`,
 1 AS `content_preview`,
 1 AS `community_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_report_list`
--

DROP TABLE IF EXISTS `v_report_list`;
/*!50001 DROP VIEW IF EXISTS `v_report_list`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_report_list` AS SELECT 
 1 AS `exception_id`,
 1 AS `reason`,
 1 AS `details`,
 1 AS `report_date`,
 1 AS `status`,
 1 AS `resolution_date`,
 1 AS `reporter_id`,
 1 AS `reviewer_id`,
 1 AS `reporter`,
 1 AS `reviewer`,
 1 AS `content_type`,
 1 AS `content_id`,
 1 AS `content_preview`,
 1 AS `discussion_id`,
 1 AS `community_id`,
 1 AS `community_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_resource_list`
--

DROP TABLE IF EXISTS `v_resource_list`;
/*!50001 DROP VIEW IF EXISTS `v_resource_list`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_resource_list` AS SELECT 
 1 AS `resource_id`,
 1 AS `title`,
 1 AS `url`,
 1 AS `content`,
 1 AS `creation_date`,
 1 AS `status`,
 1 AS `user_id`,
 1 AS `community_id`,
 1 AS `category_id`,
 1 AS `category`,
 1 AS `community_name`,
 1 AS `topic_name`,
 1 AS `author`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_user_activity`
--

DROP TABLE IF EXISTS `v_user_activity`;
/*!50001 DROP VIEW IF EXISTS `v_user_activity`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_user_activity` AS SELECT 
 1 AS `user_id`,
 1 AS `communities`,
 1 AS `discussions`,
 1 AS `comments`,
 1 AS `resources`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_user_memberships`
--

DROP TABLE IF EXISTS `v_user_memberships`;
/*!50001 DROP VIEW IF EXISTS `v_user_memberships`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_user_memberships` AS SELECT 
 1 AS `user_id`,
 1 AS `community_id`,
 1 AS `join_date`,
 1 AS `community_name`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_user_topics`
--

DROP TABLE IF EXISTS `v_user_topics`;
/*!50001 DROP VIEW IF EXISTS `v_user_topics`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_user_topics` AS SELECT 
 1 AS `user_id`,
 1 AS `topic_id`,
 1 AS `topic_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'patient_support'
--

--
-- Dumping routines for database 'patient_support'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_comment_count` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  FUNCTION `fn_comment_count`(p_discussion_id INT) RETURNS int
    READS SQL DATA
BEGIN
  RETURN (SELECT COUNT(*) FROM comment WHERE discussion_id = p_discussion_id);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_is_member` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  FUNCTION `fn_is_member`(p_user_id INT, p_community_id INT) RETURNS tinyint(1)
    READS SQL DATA
BEGIN
  RETURN EXISTS (
    SELECT 1 FROM membership
    WHERE user_id = p_user_id AND community_id = p_community_id
  );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_is_moderator` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  FUNCTION `fn_is_moderator`(p_user_id INT) RETURNS tinyint(1)
    READS SQL DATA
BEGIN
  RETURN EXISTS (
    SELECT 1 FROM user
    WHERE user_id = p_user_id AND role = 'moderator'
  );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_member_count` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  FUNCTION `fn_member_count`(p_community_id INT) RETURNS int
    READS SQL DATA
BEGIN
  RETURN (SELECT COUNT(*) FROM membership WHERE community_id = p_community_id);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_add_comment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_add_comment`(
  IN  p_user_id INT, IN p_discussion_id INT, IN p_parent_comment_id INT,
  IN  p_content TEXT, OUT p_comment_id INT)
BEGIN
  INSERT INTO comment (content, user_id, discussion_id, parent_comment_id)
  VALUES (TRIM(p_content), p_user_id, p_discussion_id, p_parent_comment_id);
  SET p_comment_id = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_discussion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_create_discussion`(
  IN  p_user_id       INT,
  IN  p_community_id  INT,
  IN  p_title         VARCHAR(200),
  IN  p_content       TEXT,
  IN  p_tags          VARCHAR(500),
  OUT p_discussion_id INT)
BEGIN
  DECLARE v_rest     VARCHAR(500);
  DECLARE v_tag_name VARCHAR(50);
  DECLARE v_tag_id   INT;

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

  INSERT INTO discussion (title, content, user_id, community_id)
  VALUES (TRIM(p_title), TRIM(p_content), p_user_id, p_community_id);
  SET p_discussion_id = LAST_INSERT_ID();

  SET v_rest = TRIM(IFNULL(p_tags, ''));
  WHILE CHAR_LENGTH(v_rest) > 0 DO
    SET v_tag_name = LEFT(LOWER(TRIM(SUBSTRING_INDEX(v_rest, ',', 1))), 50);
    IF LOCATE(',', v_rest) > 0 THEN
      SET v_rest = TRIM(SUBSTRING(v_rest, LOCATE(',', v_rest) + 1));
    ELSE
      SET v_rest = '';
    END IF;

    IF CHAR_LENGTH(v_tag_name) > 0 THEN
      IF NOT EXISTS (SELECT 1 FROM tag WHERE name = v_tag_name) THEN
        INSERT INTO tag (name) VALUES (v_tag_name);
      END IF;
      SELECT tag_id INTO v_tag_id FROM tag WHERE name = v_tag_name;
      IF NOT EXISTS (SELECT 1 FROM discussion_tag
                     WHERE discussion_id = p_discussion_id AND tag_id = v_tag_id) THEN
        INSERT INTO discussion_tag (discussion_id, tag_id)
        VALUES (p_discussion_id, v_tag_id);
      END IF;
    END IF;
  END WHILE;

  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_comment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_delete_comment`(IN p_user_id INT, IN p_comment_id INT)
BEGIN
  DECLARE v_author_id INT;

  SELECT user_id INTO v_author_id FROM comment WHERE comment_id = p_comment_id;

  IF v_author_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Comment not found.';
  END IF;
  IF v_author_id <> p_user_id AND NOT fn_is_moderator(p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can only delete your own comments.';
  END IF;

  DELETE FROM comment WHERE comment_id = p_comment_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_discussion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_delete_discussion`(IN p_user_id INT, IN p_discussion_id INT)
BEGIN
  DECLARE v_author_id INT;

  SELECT user_id INTO v_author_id FROM discussion WHERE discussion_id = p_discussion_id;

  IF v_author_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Discussion not found.';
  END IF;
  IF v_author_id <> p_user_id AND NOT fn_is_moderator(p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can only delete your own discussions.';
  END IF;

  DELETE FROM discussion WHERE discussion_id = p_discussion_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_join_community` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_join_community`(IN p_user_id INT, IN p_community_id INT)
BEGIN
  DECLARE v_status VARCHAR(10);

  SELECT status INTO v_status FROM community WHERE community_id = p_community_id;

  IF v_status IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Community not found.';
  END IF;
  IF v_status = 'archived' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot join an archived community.';
  END IF;
  IF fn_is_member(p_user_id, p_community_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You are already a member of this community.';
  END IF;

  INSERT INTO membership (user_id, community_id) VALUES (p_user_id, p_community_id);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_leave_community` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_leave_community`(IN p_user_id INT, IN p_community_id INT)
BEGIN
  DELETE FROM membership
  WHERE user_id = p_user_id AND community_id = p_community_id;

  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You are not a member of this community.';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_remove_resource` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_remove_resource`(IN p_user_id INT, IN p_resource_id INT)
BEGIN
  DECLARE v_author_id INT;
  DECLARE v_status    VARCHAR(10);

  SELECT user_id, status INTO v_author_id, v_status
  FROM resource WHERE resource_id = p_resource_id;

  IF v_author_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Resource not found.';
  END IF;
  IF v_status = 'removed' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This resource is already removed.';
  END IF;
  IF v_author_id <> p_user_id AND NOT fn_is_moderator(p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can only remove your own resources.';
  END IF;

  UPDATE resource SET status = 'removed' WHERE resource_id = p_resource_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_review_exception` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_review_exception`(
  IN p_moderator_id INT, IN p_exception_id INT, IN p_new_status VARCHAR(10))
BEGIN
  DECLARE v_status VARCHAR(10);

  IF NOT fn_is_moderator(p_moderator_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Only moderators can review exceptions.';
  END IF;
  IF p_new_status NOT IN ('resolved', 'dismissed') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'New status must be resolved or dismissed.';
  END IF;

  SELECT status INTO v_status FROM content_exception WHERE exception_id = p_exception_id;

  IF v_status IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Exception not found.';
  END IF;
  IF v_status <> 'pending' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This exception has already been reviewed.';
  END IF;

  UPDATE content_exception
  SET status = p_new_status, reviewer_id = p_moderator_id, resolution_date = NOW()
  WHERE exception_id = p_exception_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_set_community_status` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_set_community_status`(
  IN p_moderator_id INT, IN p_community_id INT, IN p_status VARCHAR(10))
BEGIN
  IF NOT fn_is_moderator(p_moderator_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Only moderators can change community status.';
  END IF;
  IF p_status NOT IN ('active', 'archived') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Status must be active or archived.';
  END IF;

  UPDATE community SET status = p_status WHERE community_id = p_community_id;

  IF ROW_COUNT() = 0 AND NOT EXISTS (
       SELECT 1 FROM community WHERE community_id = p_community_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Community not found.';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_set_user_interests` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_set_user_interests`(IN p_user_id INT, IN p_topic_ids VARCHAR(500))
BEGIN
  DECLARE v_rest    VARCHAR(500);
  DECLARE v_id_text VARCHAR(20);

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  IF NOT EXISTS (SELECT 1 FROM user WHERE user_id = p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'User not found.';
  END IF;

  START TRANSACTION;

  DELETE FROM user_interest WHERE user_id = p_user_id;

  SET v_rest = TRIM(IFNULL(p_topic_ids, ''));
  WHILE CHAR_LENGTH(v_rest) > 0 DO
    SET v_id_text = TRIM(SUBSTRING_INDEX(v_rest, ',', 1));
    IF LOCATE(',', v_rest) > 0 THEN
      SET v_rest = TRIM(SUBSTRING(v_rest, LOCATE(',', v_rest) + 1));
    ELSE
      SET v_rest = '';
    END IF;

    IF v_id_text REGEXP '^[0-9]+$' THEN
      IF NOT EXISTS (SELECT 1 FROM health_topic WHERE topic_id = CAST(v_id_text AS UNSIGNED)) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'One of the selected health topics does not exist.';
      END IF;
      IF NOT EXISTS (SELECT 1 FROM user_interest
                     WHERE user_id = p_user_id AND topic_id = CAST(v_id_text AS UNSIGNED)) THEN
        INSERT INTO user_interest (user_id, topic_id)
        VALUES (p_user_id, CAST(v_id_text AS UNSIGNED));
      END IF;
    END IF;
  END WHILE;

  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_share_resource` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_share_resource`(
  IN  p_user_id INT, IN p_community_id INT, IN p_category_id INT,
  IN  p_title VARCHAR(200), IN p_url VARCHAR(500), IN p_content TEXT,
  OUT p_resource_id INT)
BEGIN
  INSERT INTO resource (title, url, content, user_id, community_id, category_id)
  VALUES (TRIM(p_title), TRIM(p_url), TRIM(p_content), p_user_id, p_community_id, p_category_id);
  SET p_resource_id = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_submit_exception` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_submit_exception`(
  IN  p_reporter_id INT, IN p_content_type VARCHAR(20), IN p_content_id INT,
  IN  p_reason VARCHAR(20), IN p_details TEXT, OUT p_exception_id INT)
BEGIN
  DECLARE v_discussion_id INT DEFAULT NULL;
  DECLARE v_comment_id    INT DEFAULT NULL;
  DECLARE v_resource_id   INT DEFAULT NULL;

  CASE p_content_type
    WHEN 'discussion' THEN
      IF NOT EXISTS (SELECT 1 FROM discussion WHERE discussion_id = p_content_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Discussion not found.';
      END IF;
      SET v_discussion_id = p_content_id;
    WHEN 'comment' THEN
      IF NOT EXISTS (SELECT 1 FROM comment WHERE comment_id = p_content_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Comment not found.';
      END IF;
      SET v_comment_id = p_content_id;
    WHEN 'resource' THEN
      IF NOT EXISTS (SELECT 1 FROM resource WHERE resource_id = p_content_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Resource not found.';
      END IF;
      SET v_resource_id = p_content_id;
    ELSE
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Content type must be discussion, comment, or resource.';
  END CASE;

  IF EXISTS (
    SELECT 1 FROM content_exception
    WHERE reporter_id = p_reporter_id AND status = 'pending'
      AND (discussion_id <=> v_discussion_id)
      AND (comment_id    <=> v_comment_id)
      AND (resource_id   <=> v_resource_id)) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'You already have a pending report about this content.';
  END IF;

  INSERT INTO content_exception
    (reason, details, reporter_id, discussion_id, comment_id, resource_id)
  VALUES
    (p_reason, NULLIF(TRIM(p_details), ''), p_reporter_id,
     v_discussion_id, v_comment_id, v_resource_id);
  SET p_exception_id = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_comment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_update_comment`(IN p_user_id INT, IN p_comment_id INT, IN p_content TEXT)
BEGIN
  DECLARE v_author_id INT;

  SELECT user_id INTO v_author_id FROM comment WHERE comment_id = p_comment_id;

  IF v_author_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Comment not found.';
  END IF;
  IF v_author_id <> p_user_id AND NOT fn_is_moderator(p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can only edit your own comments.';
  END IF;

  UPDATE comment SET content = TRIM(p_content) WHERE comment_id = p_comment_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_discussion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_update_discussion`(
  IN p_user_id INT, IN p_discussion_id INT,
  IN p_title VARCHAR(200), IN p_content TEXT, IN p_status VARCHAR(10))
BEGIN
  DECLARE v_author_id INT;

  SELECT user_id INTO v_author_id FROM discussion WHERE discussion_id = p_discussion_id;

  IF v_author_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Discussion not found.';
  END IF;
  IF v_author_id <> p_user_id AND NOT fn_is_moderator(p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can only edit your own discussions.';
  END IF;
  IF p_status NOT IN ('open', 'closed') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Status must be open or closed.';
  END IF;

  UPDATE discussion
  SET title = TRIM(p_title), content = TRIM(p_content), status = p_status
  WHERE discussion_id = p_discussion_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_resource` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE  PROCEDURE `sp_update_resource`(
  IN p_user_id INT, IN p_resource_id INT, IN p_category_id INT,
  IN p_title VARCHAR(200), IN p_url VARCHAR(500), IN p_content TEXT)
BEGIN
  DECLARE v_author_id INT;
  DECLARE v_status    VARCHAR(10);

  SELECT user_id, status INTO v_author_id, v_status
  FROM resource WHERE resource_id = p_resource_id;

  IF v_author_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Resource not found.';
  END IF;
  IF v_status = 'removed' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A removed resource cannot be edited.';
  END IF;
  IF v_author_id <> p_user_id AND NOT fn_is_moderator(p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can only edit your own resources.';
  END IF;

  UPDATE resource
  SET title = TRIM(p_title), url = TRIM(p_url), content = TRIM(p_content),
      category_id = p_category_id
  WHERE resource_id = p_resource_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_comment_thread`
--

/*!50001 DROP VIEW IF EXISTS `v_comment_thread`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `v_comment_thread` AS select `cm`.`comment_id` AS `comment_id`,`cm`.`content` AS `content`,`cm`.`creation_date` AS `creation_date`,`cm`.`user_id` AS `user_id`,`cm`.`discussion_id` AS `discussion_id`,`cm`.`parent_comment_id` AS `parent_comment_id`,`u`.`display_name` AS `author_name`,`u`.`role` AS `author_role`,`d`.`title` AS `discussion_title`,`d`.`community_id` AS `community_id` from ((`comment` `cm` join `user` `u` on((`u`.`user_id` = `cm`.`user_id`))) join `discussion` `d` on((`d`.`discussion_id` = `cm`.`discussion_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_community_members`
--

/*!50001 DROP VIEW IF EXISTS `v_community_members`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `v_community_members` AS select `m`.`community_id` AS `community_id`,`m`.`user_id` AS `user_id`,`m`.`join_date` AS `join_date`,`u`.`display_name` AS `display_name`,`u`.`role` AS `role` from (`membership` `m` join `user` `u` on((`u`.`user_id` = `m`.`user_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_community_overview`
--

/*!50001 DROP VIEW IF EXISTS `v_community_overview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `v_community_overview` AS select `c`.`community_id` AS `community_id`,`c`.`name` AS `name`,`c`.`description` AS `description`,`c`.`status` AS `status`,`c`.`creation_date` AS `creation_date`,`ht`.`name` AS `topic_name`,`fn_member_count`(`c`.`community_id`) AS `member_count`,(select count(0) from `discussion` `d` where (`d`.`community_id` = `c`.`community_id`)) AS `discussion_count`,(select count(0) from `resource` `r` where ((`r`.`community_id` = `c`.`community_id`) and (`r`.`status` = 'active'))) AS `resource_count` from (`community` `c` join `health_topic` `ht` on((`ht`.`topic_id` = `c`.`topic_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_discussion_detail`
--

/*!50001 DROP VIEW IF EXISTS `v_discussion_detail`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `v_discussion_detail` AS select `d`.`discussion_id` AS `discussion_id`,`d`.`title` AS `title`,`d`.`content` AS `content`,`d`.`creation_date` AS `creation_date`,`d`.`status` AS `status`,`d`.`user_id` AS `user_id`,`d`.`community_id` AS `community_id`,`u`.`display_name` AS `author_name`,`u`.`role` AS `author_role`,`c`.`name` AS `community_name`,`c`.`status` AS `community_status` from ((`discussion` `d` join `user` `u` on((`u`.`user_id` = `d`.`user_id`))) join `community` `c` on((`c`.`community_id` = `d`.`community_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_discussion_summary`
--

/*!50001 DROP VIEW IF EXISTS `v_discussion_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `v_discussion_summary` AS select `d`.`discussion_id` AS `discussion_id`,`d`.`title` AS `title`,`d`.`status` AS `status`,`d`.`creation_date` AS `creation_date`,`c`.`community_id` AS `community_id`,`c`.`name` AS `community_name`,`u`.`user_id` AS `author_id`,`u`.`username` AS `author_username`,`fn_comment_count`(`d`.`discussion_id`) AS `comment_count`,(select group_concat(`t`.`name` order by `t`.`name` ASC separator ', ') from (`discussion_tag` `dt` join `tag` `t` on((`t`.`tag_id` = `dt`.`tag_id`))) where (`dt`.`discussion_id` = `d`.`discussion_id`)) AS `tags` from ((`discussion` `d` join `community` `c` on((`c`.`community_id` = `d`.`community_id`))) join `user` `u` on((`u`.`user_id` = `d`.`user_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_discussion_tags`
--

/*!50001 DROP VIEW IF EXISTS `v_discussion_tags`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `v_discussion_tags` AS select `dt`.`discussion_id` AS `discussion_id`,`d`.`community_id` AS `community_id`,`t`.`tag_id` AS `tag_id`,`t`.`name` AS `tag_name` from ((`discussion_tag` `dt` join `tag` `t` on((`t`.`tag_id` = `dt`.`tag_id`))) join `discussion` `d` on((`d`.`discussion_id` = `dt`.`discussion_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_pending_exceptions`
--

/*!50001 DROP VIEW IF EXISTS `v_pending_exceptions`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `v_pending_exceptions` AS select `e`.`exception_id` AS `exception_id`,`e`.`reason` AS `reason`,`e`.`details` AS `details`,`e`.`report_date` AS `report_date`,`rep`.`username` AS `reporter_username`,(case when (`e`.`discussion_id` is not null) then 'discussion' when (`e`.`comment_id` is not null) then 'comment' else 'resource' end) AS `content_type`,coalesce(`e`.`discussion_id`,`e`.`comment_id`,`e`.`resource_id`) AS `content_id`,left(coalesce(`d`.`title`,`cm`.`content`,`r`.`title`),80) AS `content_preview`,`com`.`name` AS `community_name` from ((((((`content_exception` `e` join `user` `rep` on((`rep`.`user_id` = `e`.`reporter_id`))) left join `discussion` `d` on((`d`.`discussion_id` = `e`.`discussion_id`))) left join `comment` `cm` on((`cm`.`comment_id` = `e`.`comment_id`))) left join `discussion` `cmd` on((`cmd`.`discussion_id` = `cm`.`discussion_id`))) left join `resource` `r` on((`r`.`resource_id` = `e`.`resource_id`))) left join `community` `com` on((`com`.`community_id` = coalesce(`d`.`community_id`,`cmd`.`community_id`,`r`.`community_id`)))) where (`e`.`status` = 'pending') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_report_list`
--

/*!50001 DROP VIEW IF EXISTS `v_report_list`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `v_report_list` AS select `e`.`exception_id` AS `exception_id`,`e`.`reason` AS `reason`,`e`.`details` AS `details`,`e`.`report_date` AS `report_date`,`e`.`status` AS `status`,`e`.`resolution_date` AS `resolution_date`,`e`.`reporter_id` AS `reporter_id`,`e`.`reviewer_id` AS `reviewer_id`,`rep`.`display_name` AS `reporter`,`rev`.`display_name` AS `reviewer`,(case when (`e`.`discussion_id` is not null) then 'discussion' when (`e`.`comment_id` is not null) then 'comment' else 'resource' end) AS `content_type`,coalesce(`e`.`discussion_id`,`e`.`comment_id`,`e`.`resource_id`) AS `content_id`,left(coalesce(`d`.`title`,`cm`.`content`,`r`.`title`),120) AS `content_preview`,coalesce(`d`.`discussion_id`,`cm`.`discussion_id`) AS `discussion_id`,`com`.`community_id` AS `community_id`,`com`.`name` AS `community_name` from (((((((`content_exception` `e` join `user` `rep` on((`rep`.`user_id` = `e`.`reporter_id`))) left join `user` `rev` on((`rev`.`user_id` = `e`.`reviewer_id`))) left join `discussion` `d` on((`d`.`discussion_id` = `e`.`discussion_id`))) left join `comment` `cm` on((`cm`.`comment_id` = `e`.`comment_id`))) left join `discussion` `cmd` on((`cmd`.`discussion_id` = `cm`.`discussion_id`))) left join `resource` `r` on((`r`.`resource_id` = `e`.`resource_id`))) left join `community` `com` on((`com`.`community_id` = coalesce(`d`.`community_id`,`cmd`.`community_id`,`r`.`community_id`)))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_resource_list`
--

/*!50001 DROP VIEW IF EXISTS `v_resource_list`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `v_resource_list` AS select `r`.`resource_id` AS `resource_id`,`r`.`title` AS `title`,`r`.`url` AS `url`,`r`.`content` AS `content`,`r`.`creation_date` AS `creation_date`,`r`.`status` AS `status`,`r`.`user_id` AS `user_id`,`r`.`community_id` AS `community_id`,`r`.`category_id` AS `category_id`,`rc`.`name` AS `category`,`c`.`name` AS `community_name`,`ht`.`name` AS `topic_name`,`u`.`display_name` AS `author` from ((((`resource` `r` join `resource_category` `rc` on((`rc`.`category_id` = `r`.`category_id`))) join `community` `c` on((`c`.`community_id` = `r`.`community_id`))) join `health_topic` `ht` on((`ht`.`topic_id` = `c`.`topic_id`))) join `user` `u` on((`u`.`user_id` = `r`.`user_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_user_activity`
--

/*!50001 DROP VIEW IF EXISTS `v_user_activity`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `v_user_activity` AS select `u`.`user_id` AS `user_id`,(select count(0) from `membership` `m` where (`m`.`user_id` = `u`.`user_id`)) AS `communities`,(select count(0) from `discussion` `d` where (`d`.`user_id` = `u`.`user_id`)) AS `discussions`,(select count(0) from `comment` `cm` where (`cm`.`user_id` = `u`.`user_id`)) AS `comments`,(select count(0) from `resource` `r` where ((`r`.`user_id` = `u`.`user_id`) and (`r`.`status` = 'active'))) AS `resources` from `user` `u` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_user_memberships`
--

/*!50001 DROP VIEW IF EXISTS `v_user_memberships`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `v_user_memberships` AS select `m`.`user_id` AS `user_id`,`m`.`community_id` AS `community_id`,`m`.`join_date` AS `join_date`,`c`.`name` AS `community_name`,`c`.`status` AS `status` from (`membership` `m` join `community` `c` on((`c`.`community_id` = `m`.`community_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_user_topics`
--

/*!50001 DROP VIEW IF EXISTS `v_user_topics`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `v_user_topics` AS select `ui`.`user_id` AS `user_id`,`ui`.`topic_id` AS `topic_id`,`ht`.`name` AS `topic_name` from (`user_interest` `ui` join `health_topic` `ht` on((`ht`.`topic_id` = `ui`.`topic_id`))) */;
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

-- Dump completed on 2026-12-02 18:53:59
