CREATE DATABASE  IF NOT EXISTS `test_toys_erika` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `test_toys_erika`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: test_toys_erika
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `area`
--

DROP TABLE IF EXISTS `area`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `area` (
  `regionkey` int NOT NULL,
  `nomearea` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`regionkey`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `area`
--

LOCK TABLES `area` WRITE;
/*!40000 ALTER TABLE `area` DISABLE KEYS */;
INSERT INTO `area` VALUES (1,'Nord Italia'),(2,'Centro Italia'),(3,'Sud Italia'),(4,'Isole');
/*!40000 ALTER TABLE `area` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorie`
--

DROP TABLE IF EXISTS `categorie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorie` (
  `idcategoria` int NOT NULL,
  `nomecategoria` varchar(45) DEFAULT NULL,
  `descrizionecategoria` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idcategoria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorie`
--

LOCK TABLES `categorie` WRITE;
/*!40000 ALTER TABLE `categorie` DISABLE KEYS */;
INSERT INTO `categorie` VALUES (1,'Biciclette','Bici per ragazzi'),(2,'giochi bambino','giochi per bambini 4-12 anni'),(3,'giochi ragazzi','giochi per ragazzi 13-15 anni'),(4,'giochi neonato','giochi 0-3 anni');
/*!40000 ALTER TABLE `categorie` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `info_geografiche`
--

DROP TABLE IF EXISTS `info_geografiche`;
/*!50001 DROP VIEW IF EXISTS `info_geografiche`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `info_geografiche` AS SELECT 
 1 AS `nomearea`,
 1 AS `nomeregione`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `info_utili`
--

DROP TABLE IF EXISTS `info_utili`;
/*!50001 DROP VIEW IF EXISTS `info_utili`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `info_utili` AS SELECT 
 1 AS `idprodotto`,
 1 AS `nomeprodotto`,
 1 AS `nomecategoria`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `prodotti`
--

DROP TABLE IF EXISTS `prodotti`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prodotti` (
  `idprodotto` int NOT NULL,
  `nomeprodotto` varchar(45) NOT NULL,
  `idcategoria` int NOT NULL,
  `descrizioneprodotto` varchar(45) DEFAULT NULL,
  `prezzoprodotto` decimal(5,0) NOT NULL,
  PRIMARY KEY (`idprodotto`),
  KEY `prodotti.categorie_idx` (`idcategoria`),
  CONSTRAINT `prodotti.categorie` FOREIGN KEY (`idcategoria`) REFERENCES `categorie` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prodotti`
--

LOCK TABLES `prodotti` WRITE;
/*!40000 ALTER TABLE `prodotti` DISABLE KEYS */;
INSERT INTO `prodotti` VALUES (1,'Bici Gravel',1,'Bicicletta gravel per ragazzi',300),(2,'Bici da Corsa',1,'Bicicletta da corsa leggera',350),(3,'Bici Città',1,'Bicicletta da città comoda e pratica',200),(4,'Ciuccio',4,'Ciuccio in silicone 0-3 anni',9),(5,'Casa delle Bambole',2,'Casa delle bambole con arredi completi',130);
/*!40000 ALTER TABLE `prodotti` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `regioni`
--

DROP TABLE IF EXISTS `regioni`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `regioni` (
  `regionkey` int NOT NULL,
  `statekey` varchar(45) NOT NULL,
  `nomeregione` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`statekey`),
  KEY `regionkey.regioni.area_idx` (`regionkey`),
  CONSTRAINT `regionkey.regioni.area` FOREIGN KEY (`regionkey`) REFERENCES `area` (`regionkey`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `regioni`
--

LOCK TABLES `regioni` WRITE;
/*!40000 ALTER TABLE `regioni` DISABLE KEYS */;
INSERT INTO `regioni` VALUES (1,'S01','Lombardia'),(1,'S02','Piemonte'),(1,'S03','Veneto'),(2,'S04','Toscana'),(2,'S05','Lazio'),(3,'S06','Campania'),(3,'S07','Puglia'),(4,'S08','Sicilia'),(4,'S09','Sardegna');
/*!40000 ALTER TABLE `regioni` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendite`
--

DROP TABLE IF EXISTS `vendite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendite` (
  `N_ordine` int NOT NULL,
  `dataordine` date DEFAULT NULL,
  `resellerkey` varchar(45) DEFAULT NULL,
  `regionkey` int DEFAULT NULL,
  `idprodotto` int NOT NULL,
  `quantita` int DEFAULT NULL,
  PRIMARY KEY (`N_ordine`),
  KEY `vendite.prodotti_idx` (`idprodotto`),
  KEY `vendite.regioni_idx` (`regionkey`),
  CONSTRAINT `vendite.prodotti` FOREIGN KEY (`idprodotto`) REFERENCES `prodotti` (`idprodotto`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `vendite.regioni` FOREIGN KEY (`regionkey`) REFERENCES `regioni` (`regionkey`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendite`
--

LOCK TABLES `vendite` WRITE;
/*!40000 ALTER TABLE `vendite` DISABLE KEYS */;
INSERT INTO `vendite` VALUES (1001,'2024-01-10','RES001',1,1,2),(1002,'2024-01-15','RES002',2,2,1),(1003,'2024-02-03','RES001',1,3,4),(1004,'2024-02-20','RES003',1,4,10),(1005,'2024-03-05','RES002',2,5,3),(1007,'2026-04-10',NULL,3,5,30),(1008,'2026-01-15','RES001',1,2,15),(1009,'2026-02-20','RES002',2,3,8),(1010,'2026-03-10','RES003',1,4,22),(1011,'2026-04-01','RES001',3,5,12);
/*!40000 ALTER TABLE `vendite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `info_geografiche`
--

/*!50001 DROP VIEW IF EXISTS `info_geografiche`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `info_geografiche` AS select `a`.`nomearea` AS `nomearea`,`r`.`nomeregione` AS `nomeregione` from (`area` `a` join `regioni` `r` on((`a`.`regionkey` = `r`.`regionkey`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `info_utili`
--

/*!50001 DROP VIEW IF EXISTS `info_utili`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `info_utili` AS select `p`.`idprodotto` AS `idprodotto`,`p`.`nomeprodotto` AS `nomeprodotto`,`c`.`nomecategoria` AS `nomecategoria` from (`prodotti` `p` join `categorie` `c` on((`p`.`idcategoria` = `c`.`idcategoria`))) */;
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

-- Dump completed on 2026-04-14 23:13:30
