CREATE DATABASE  IF NOT EXISTS `gestao_eventos` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `gestao_eventos`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: gestao_eventos
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `bairro`
--

DROP TABLE IF EXISTS `bairro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bairro` (
  `idBairro` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  PRIMARY KEY (`idBairro`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bairro`
--

LOCK TABLES `bairro` WRITE;
/*!40000 ALTER TABLE `bairro` DISABLE KEYS */;
INSERT INTO `bairro` VALUES (1,'Bancários'),(2,'Mangabeira'),(3,'Cristo Redentor'),(4,'Geisel'),(5,'Valentina'),(6,'Cruz das Armas'),(7,'Jaguaribe'),(8,'Centro'),(9,'Torre'),(10,'Estados'),(11,'Manaíra'),(12,'Tambaú'),(13,'Bessa'),(14,'Altiplano'),(15,'Expedicionários'),(16,'José Américo'),(17,'Funcionários'),(18,'Ernesto Geisel'),(19,'Grotão'),(20,'Rangel'),(21,'Varadouro'),(22,'Mandacaru'),(23,'Treze de Maio'),(24,'Brisamar'),(25,'Jardim Oceania');
/*!40000 ALTER TABLE `bairro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evento`
--

DROP TABLE IF EXISTS `evento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento` (
  `idEvento` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) NOT NULL,
  `data_evento` date NOT NULL,
  `qtd_vagas` int NOT NULL,
  `fk_idOrganizacao` int NOT NULL,
  `fk_idBairro` int NOT NULL,
  PRIMARY KEY (`idEvento`),
  KEY `fk_idOrganizacao` (`fk_idOrganizacao`),
  KEY `fk_idBairro` (`fk_idBairro`),
  CONSTRAINT `evento_ibfk_1` FOREIGN KEY (`fk_idOrganizacao`) REFERENCES `organizacao` (`idOrganizacao`),
  CONSTRAINT `evento_ibfk_2` FOREIGN KEY (`fk_idBairro`) REFERENCES `bairro` (`idBairro`),
  CONSTRAINT `evento_chk_1` CHECK ((`qtd_vagas` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento`
--

LOCK TABLES `evento` WRITE;
/*!40000 ALTER TABLE `evento` DISABLE KEYS */;
INSERT INTO `evento` VALUES (1,'Aulão de Forró','2026-05-10',50,1,2),(2,'Copa Elite JP','2026-05-12',40,2,13),(3,'Oficina de Artesanato Regional','2026-05-15',30,3,1),(4,'Curso Básico de Informática','2026-05-18',25,4,4),(5,'Torneio de Vôlei de Praia','2026-05-20',20,5,3),(6,'Campeonato de Futebol Amador','2026-05-22',60,6,5),(7,'Feira Cultural Nordestina','2026-05-25',70,7,8),(8,'Ação Saúde da Família','2026-05-28',35,8,6),(9,'Workshop de Currículo','2026-06-01',30,9,7),(10,'Cinema ao Ar Livre','2026-06-03',80,10,11),(11,'Oficina de Dança','2026-06-05',40,11,12),(12,'Treinamento para Jovens Líderes','2026-06-07',30,12,14),(13,'Curso de Finanças Pessoais','2026-06-10',25,13,15),(14,'Festival de Música Local','2026-06-12',90,14,9),(15,'Mutirão de Saúde Preventiva','2026-06-15',60,15,10),(16,'Oficina de Teatro Comunitário','2026-06-18',30,16,20),(17,'Aula Aberta de Capoeira','2026-06-20',50,17,21),(18,'Palestra Motivacional','2026-06-22',45,18,16),(19,'Encontro de Empreendedores','2026-06-25',35,1,17),(20,'Festival Gastronômico Paraibano','2026-06-28',70,2,24);
/*!40000 ALTER TABLE `evento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inscricao`
--

DROP TABLE IF EXISTS `inscricao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscricao` (
  `idInscricao` int NOT NULL AUTO_INCREMENT,
  `data_hora` datetime NOT NULL,
  `fk_idMorador` int NOT NULL,
  `fk_idEvento` int NOT NULL,
  PRIMARY KEY (`idInscricao`),
  UNIQUE KEY `fk_idMorador` (`fk_idMorador`,`fk_idEvento`),
  KEY `fk_idEvento` (`fk_idEvento`),
  CONSTRAINT `inscricao_ibfk_1` FOREIGN KEY (`fk_idMorador`) REFERENCES `morador` (`idMorador`),
  CONSTRAINT `inscricao_ibfk_2` FOREIGN KEY (`fk_idEvento`) REFERENCES `evento` (`idEvento`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscricao`
--

LOCK TABLES `inscricao` WRITE;
/*!40000 ALTER TABLE `inscricao` DISABLE KEYS */;
INSERT INTO `inscricao` VALUES (1,'2026-03-02 23:01:30',1,1),(2,'2026-03-02 23:01:30',2,2),(3,'2026-03-02 23:01:30',3,3),(4,'2026-03-02 23:01:30',4,4),(5,'2026-03-02 23:01:30',5,5),(6,'2026-03-02 23:01:30',6,6),(7,'2026-03-02 23:01:30',7,7),(8,'2026-03-02 23:01:30',8,8),(9,'2026-03-02 23:01:30',9,9),(10,'2026-03-02 23:01:30',10,10),(11,'2026-03-02 23:01:30',11,11),(12,'2026-03-02 23:01:30',12,12),(13,'2026-03-02 23:01:30',13,13),(14,'2026-03-02 23:01:30',14,14),(15,'2026-03-02 23:01:30',15,15),(16,'2026-03-02 23:01:30',16,16),(17,'2026-03-02 23:01:30',17,17),(18,'2026-03-02 23:01:30',18,18),(19,'2026-03-02 23:01:30',19,19),(20,'2026-03-02 23:01:30',20,20);
/*!40000 ALTER TABLE `inscricao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `morador`
--

DROP TABLE IF EXISTS `morador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `morador` (
  `idMorador` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `fk_idBairro` int NOT NULL,
  PRIMARY KEY (`idMorador`),
  UNIQUE KEY `cpf` (`cpf`),
  KEY `fk_idBairro` (`fk_idBairro`),
  CONSTRAINT `morador_ibfk_1` FOREIGN KEY (`fk_idBairro`) REFERENCES `bairro` (`idBairro`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `morador`
--

LOCK TABLES `morador` WRITE;
/*!40000 ALTER TABLE `morador` DISABLE KEYS */;
INSERT INTO `morador` VALUES (1,'Ademir Arruda','22222222201',1),(2,'Maria Clara Lima','22222222202',2),(3,'Carlos Henrique Alves','22222222203',3),(4,'Ana Beatriz Santos','22222222204',4),(5,'Pedro Lucas Ferreira','22222222205',5),(6,'Juliana Rodrigues','22222222206',6),(7,'Lucas Gabriel Costa','22222222207',7),(8,'Fernanda Oliveira','22222222208',8),(9,'Rafael Barbosa','22222222209',9),(10,'Camila Duarte','22222222210',10),(11,'Bruno Martins','22222222211',11),(12,'Patrícia Gomes','22222222212',12),(13,'Daniel Araújo','22222222213',13),(14,'Larissa Nunes','22222222214',14),(15,'Gustavo Pereira','22222222215',15),(16,'Renata Medeiros','22222222216',16),(17,'Felipe Rocha','22222222217',17),(18,'Aline Carvalho','22222222218',18),(19,'Thiago Fernandes','22222222219',19),(20,'Vanessa Lima','22222222220',20),(21,'Ricardo Cavalcante','22222222221',21),(22,'Amanda Barbosa','22222222222',22),(23,'Marcos Vinícius','22222222223',23),(24,'Tatiane Souza','22222222224',24),(25,'André Lopes','22222222225',25),(26,'Bianca Silva','22222222226',1),(27,'Leandro Santos','22222222227',2);
/*!40000 ALTER TABLE `morador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `organizacao`
--

DROP TABLE IF EXISTS `organizacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organizacao` (
  `idOrganizacao` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  PRIMARY KEY (`idOrganizacao`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `organizacao`
--

LOCK TABLES `organizacao` WRITE;
/*!40000 ALTER TABLE `organizacao` DISABLE KEYS */;
INSERT INTO `organizacao` VALUES (1,'Associação dos Moradores de Mangabeira','83990000001'),(2,'Copa Elite','83990000002'),(3,'Projeto Social Bancários','83990000003'),(4,'Instituto Cultural Paraíba','83990000004'),(5,'Associação Cristo Vive','83990000005'),(6,'ONG Esporte é Vida JP','83990000006'),(7,'Projeto Educação Cidadã','83990000007'),(8,'Instituto Comunitário Geisel','83990000008'),(9,'Movimento Cultural Jaguaribe','83990000009'),(10,'Associação Amigos do Bessa','83990000010'),(11,'Projeto Saúde nos Bairros','83990000011'),(12,'ONG Mulheres do Altiplano','83990000012'),(13,'Instituto Social Valentina','83990000013'),(14,'Projeto Arte na Torre','83990000014'),(15,'Associação Unidos do Rangel','83990000015'),(16,'ONG Futuro Melhor JP','83990000016'),(17,'Projeto Juventude do Cristo','83990000017'),(18,'Instituto Comunidade Viva','83990000018');
/*!40000 ALTER TABLE `organizacao` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-02 23:43:23
