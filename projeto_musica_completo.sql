-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: projeto_musica
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `album`
--

DROP TABLE IF EXISTS `album`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `album` (
  `albumID` int(11) NOT NULL AUTO_INCREMENT,
  `nomeAlbum` varchar(100) NOT NULL,
  `nomeArtista` varchar(100) NOT NULL,
  `ano_lancamento` year(4) DEFAULT NULL,
  `artistaID` int(11) DEFAULT NULL,
  PRIMARY KEY (`albumID`),
  KEY `artistaID` (`artistaID`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `album`
--

LOCK TABLES `album` WRITE;
/*!40000 ALTER TABLE `album` DISABLE KEYS */;
INSERT INTO `album` VALUES (1,'Concentrado','GNR',1980,1),(2,'Brothers in Arms',' Dire Straits',1977,2),(3,'Making Movies',' Dire Straits',1977,2),(4,'Reckless 30th Anniversary',' Bryan Adams',1959,3),(5,'Songs About Jane','Maroon 5',2002,4),(6,'Dire Straits','Dire Straits',1978,2),(7,'Communiqué','Dire Straits',1979,2),(8,'Love over Gold','Dire Straits',1982,2),(9,'On Every Street','Dire Straits',1991,2);
/*!40000 ALTER TABLE `album` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `artista`
--

DROP TABLE IF EXISTS `artista`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artista` (
  `artistaID` int(11) NOT NULL AUTO_INCREMENT,
  `nomeArtista` varchar(100) NOT NULL,
  `nacionalidade` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`artistaID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artista`
--

LOCK TABLES `artista` WRITE;
/*!40000 ALTER TABLE `artista` DISABLE KEYS */;
INSERT INTO `artista` VALUES (1,'GNR','Portugal'),(2,'Dire Straits','Reino Unido'),(3,'Bryan Adams','Canadá'),(4,'Maroon 5','EUA');
/*!40000 ALTER TABLE `artista` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `musica`
--

DROP TABLE IF EXISTS `musica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `musica` (
  `musicaID` int(11) NOT NULL AUTO_INCREMENT,
  `nomeMusica` varchar(100) NOT NULL,
  `duracaoMusica` time DEFAULT NULL,
  `albumID` int(11) DEFAULT NULL,
  `artistaID` int(11) DEFAULT NULL,
  `letraMusica` text DEFAULT NULL,
  PRIMARY KEY (`musicaID`),
  KEY `albumID` (`albumID`),
  KEY `artistaID` (`artistaID`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `musica`
--

LOCK TABLES `musica` WRITE;
/*!40000 ALTER TABLE `musica` DISABLE KEYS */;
INSERT INTO `musica` VALUES (1,'Sangue Oculto','00:05:13',1,1,NULL),(2,'Video Maria','00:04:41',1,1,NULL),(3,'Efectivamente','00:04:00',1,1,NULL),(4,'Dunas','00:04:10',1,1,NULL),(5,'Ana Lee','00:04:05',1,1,NULL),(6,'Homens temporariamente sós','00:04:15',1,1,NULL),(7,'Tirana','00:04:00',1,1,NULL),(8,'Saliva','00:03:40',1,1,NULL),(9,'Cais','00:04:25',1,1,NULL),(10,'Morte ao sol','00:03:45',1,1,NULL),(11,'So Far Away','00:05:12',2,2,NULL),(12,'Money for Nothing','00:08:27',2,2,NULL),(13,'Walk of Life','00:04:12',2,2,'Here comes Johnny singing oldies, goldies\\r\\n\\\"Be-Bop-A-Lula,\\\" \\\"Baby What I Say\\\"\\r\\nHere comes Johnny singing, \\\"I Gotta Woman\\\"\\r\\nDown in the tunnels, trying to make it pay\\r\\nHe got the action, he got the motion\\r\\nYeah, the boy can play\\r\\nDedication, devotion\\r\\nTurning all the night time into the day\\r\\nHe do the song about the sweet lovin\\\' woman\\r\\nHe do the song about the knife\\r\\nHe do the walk, do the walk of life\\r\\nYeah, he do the walk of life\\r\\n\\r\\nHere comes Johnny, gonna tell you the story\\r\\nHand me down my walkin\\\' shoes\\r\\nHere comes Johnny with the power and the glory\\r\\nBackbeat the talkin\\\' blues\\r\\nHe got the action, he got the motion\\r\\nYeah, the boy can play\\r\\nDedication, devotion\\r\\nTurning all the night time into the day\\r\\nThe song about the sweet lovin\\\' woman\\r\\nHe do the song about the knife\\r\\nThen he do the walk, he do the walk of life\\r\\nYeah, he do the walk of life\\r\\n\\r\\nHere comes Johnny singing oldies, goldies\\r\\n\\\"Be-Bop-A-Lula,\\\" \\\"Baby What I Say\\\"\\r\\nHere comes Johnny singing, \\\"I Gotta Woman\\\"\\r\\nDown in the tunnels, trying to make it pay\\r\\nHe got the action, he got the motion\\r\\nYeah, the boy can play\\r\\nDedication, devotion\\r\\nTurning all the night time into the day\\r\\nAnd after all the violence and double talk\\r\\nThere\\\'s just a song in all the trouble and the strife\\r\\nYou do the walk, yeah, you do the walk of life\\r\\nHmm, you do the walk of life'),(14,'Your Lateste trick','00:06:35',2,2,NULL),(15,'Why Worry','00:08:32',2,2,NULL),(16,'The mans too strong','00:07:00',2,2,NULL),(17,'One world','00:03:40',2,2,NULL),(18,'Brothers in Arms','00:07:06',2,2,NULL),(19,'Tunnel of Love','00:08:00',3,2,NULL),(20,'Romeo and Juliet','00:06:01',3,2,NULL),(21,'Skateaway','00:06:18',3,2,NULL),(22,'Expresso Love','00:05:54',3,2,NULL),(23,'Hand in Hand','00:04:30',3,2,NULL),(24,'Solid Rock','00:03:07',3,2,NULL),(25,'Les Boys','00:04:50',3,2,NULL),(26,'One Night Love Affair','00:04:00',4,3,NULL),(27,'Shes only happy when shs dancin','00:03:57',4,3,NULL),(28,'Run to you','00:03:54',4,3,NULL),(29,'Jump','00:04:00',4,3,NULL),(30,'Heaven','00:04:02',4,3,NULL),(31,'Kids Wanna Rock','00:03:38',4,3,NULL),(32,'Its only love','00:03:15',4,3,NULL),(33,'Long Gone','00:04:00',4,3,NULL),(34,'Wild Life','00:03:50',4,3,NULL),(35,'The Best of Me','00:03:30',4,3,NULL),(36,'Harder to Breathe','00:02:54',5,4,NULL),(37,'This Love','00:03:27',5,4,NULL),(38,'Shiver','00:03:01',5,4,NULL),(39,'She Will Be Loved','00:04:22',5,4,NULL),(40,'The sun','00:03:36',5,4,NULL),(41,'Sunday Morning','00:04:06',5,4,NULL),(42,'Secret','00:04:16',5,4,NULL);
/*!40000 ALTER TABLE `musica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `musica_participante`
--

DROP TABLE IF EXISTS `musica_participante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `musica_participante` (
  `musicaID` int(11) NOT NULL,
  `albumID` int(11) NOT NULL,
  `artistaID` int(11) NOT NULL,
  `participanteID` int(11) NOT NULL,
  PRIMARY KEY (`musicaID`,`albumID`,`artistaID`),
  KEY `participanteID` (`participanteID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `musica_participante`
--

LOCK TABLES `musica_participante` WRITE;
/*!40000 ALTER TABLE `musica_participante` DISABLE KEYS */;
INSERT INTO `musica_participante` VALUES (1,1,1,1),(2,1,1,1),(3,1,1,1),(4,1,1,1),(5,1,1,1),(6,1,1,1),(7,1,1,1),(8,1,1,1),(9,1,1,1),(10,1,1,1),(11,2,2,2),(12,2,2,2),(13,2,2,2),(14,2,2,2),(15,2,2,2),(16,2,2,2),(17,2,2,2),(18,2,2,2),(19,3,2,2),(20,3,2,2),(21,3,2,2),(22,3,2,2),(23,3,2,2),(24,3,2,2),(25,3,2,2),(26,4,3,3),(27,4,3,3),(28,4,3,3),(29,4,3,3),(30,4,3,3),(31,4,3,3),(32,4,3,3),(33,4,3,3),(34,4,3,3),(35,4,3,3),(36,5,4,4),(37,5,4,4),(38,5,4,4),(39,5,4,4),(40,5,4,4),(41,5,4,4),(42,5,4,4);
/*!40000 ALTER TABLE `musica_participante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `participante`
--

DROP TABLE IF EXISTS `participante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `participante` (
  `participanteID` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `participacao` enum('Produtor','Compositor','Musico') NOT NULL,
  PRIMARY KEY (`participanteID`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `participante`
--

LOCK TABLES `participante` WRITE;
/*!40000 ALTER TABLE `participante` DISABLE KEYS */;
INSERT INTO `participante` VALUES (1,'Rui Reininho','Musico'),(2,'Mark Knopfler','Compositor'),(3,'Jim Vallance','Produtor'),(4,'Adam Levine','Musico');
/*!40000 ALTER TABLE `participante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `view_album`
--

DROP TABLE IF EXISTS `view_album`;
/*!50001 DROP VIEW IF EXISTS `view_album`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_album` AS SELECT 
 1 AS `Album`,
 1 AS `Artista`,
 1 AS `Lançamento`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_artista`
--

DROP TABLE IF EXISTS `view_artista`;
/*!50001 DROP VIEW IF EXISTS `view_artista`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_artista` AS SELECT 
 1 AS `Artista`,
 1 AS `Nacionalidade`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_dire_straits_albuns`
--

DROP TABLE IF EXISTS `view_dire_straits_albuns`;
/*!50001 DROP VIEW IF EXISTS `view_dire_straits_albuns`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_dire_straits_albuns` AS SELECT 
 1 AS `Album`,
 1 AS `Artista`,
 1 AS `Lançamento`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_reckless_songs`
--

DROP TABLE IF EXISTS `view_reckless_songs`;
/*!50001 DROP VIEW IF EXISTS `view_reckless_songs`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_reckless_songs` AS SELECT 
 1 AS `Codigo_Artista`,
 1 AS `Musica`,
 1 AS `Duração`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_walk_of_life_info`
--

DROP TABLE IF EXISTS `view_walk_of_life_info`;
/*!50001 DROP VIEW IF EXISTS `view_walk_of_life_info`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_walk_of_life_info` AS SELECT 
 1 AS `Musica`,
 1 AS `Letra`,
 1 AS `Duracao`,
 1 AS `Album`,
 1 AS `Artista`,
 1 AS `Lançamento`,
 1 AS `Participante`,
 1 AS `Participacao`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `view_album`
--

/*!50001 DROP VIEW IF EXISTS `view_album`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_album` AS select `album`.`nomeAlbum` AS `Album`,`album`.`nomeArtista` AS `Artista`,`album`.`ano_lancamento` AS `Lançamento` from `album` order by `album`.`nomeAlbum` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_artista`
--

/*!50001 DROP VIEW IF EXISTS `view_artista`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_artista` AS select `artista`.`nomeArtista` AS `Artista`,`artista`.`nacionalidade` AS `Nacionalidade` from `artista` order by `artista`.`nomeArtista` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_dire_straits_albuns`
--

/*!50001 DROP VIEW IF EXISTS `view_dire_straits_albuns`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_dire_straits_albuns` AS select `album`.`nomeAlbum` AS `Album`,`album`.`nomeArtista` AS `Artista`,`album`.`ano_lancamento` AS `Lançamento` from `album` where `album`.`nomeArtista` = 'Dire Straits' order by `album`.`ano_lancamento` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_reckless_songs`
--

/*!50001 DROP VIEW IF EXISTS `view_reckless_songs`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_reckless_songs` AS select `musica`.`artistaID` AS `Codigo_Artista`,`musica`.`nomeMusica` AS `Musica`,`musica`.`duracaoMusica` AS `Duração` from `musica` where `musica`.`albumID` = '4' order by `musica`.`nomeMusica` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_walk_of_life_info`
--

/*!50001 DROP VIEW IF EXISTS `view_walk_of_life_info`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_walk_of_life_info` AS select `m`.`nomeMusica` AS `Musica`,`m`.`letraMusica` AS `Letra`,`m`.`duracaoMusica` AS `Duracao`,`a`.`nomeAlbum` AS `Album`,`ar`.`nomeArtista` AS `Artista`,`a`.`ano_lancamento` AS `Lançamento`,`p`.`nome` AS `Participante`,`p`.`participacao` AS `Participacao` from ((((`musica` `m` join `album` `a` on(`m`.`albumID` = `a`.`albumID`)) join `artista` `ar` on(`a`.`artistaID` = `ar`.`artistaID`)) left join `musica_participante` `mp` on(`m`.`musicaID` = `mp`.`musicaID`)) left join `participante` `p` on(`mp`.`participanteID` = `p`.`participanteID`)) where `m`.`nomeMusica` = 'Walk of Life' */;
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

-- Dump completed on 2025-01-11 12:39:33
