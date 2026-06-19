CREATE DATABASE  IF NOT EXISTS `escolabb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `escolabb`;
-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: escolabb
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `alunos`
--

DROP TABLE IF EXISTS `alunos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alunos` (
  `id_aluno` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_aluno`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alunos`
--

LOCK TABLES `alunos` WRITE;
/*!40000 ALTER TABLE `alunos` DISABLE KEYS */;
INSERT INTO `alunos` VALUES (1,'Ana Maria Souza','ana.souza@bitbyte.com\r'),(2,'Carlos Eduardo Silva','carlos.silva@bitbyte.com\r'),(3,'Fernanda Lima','fernanda.lima@bitbyte.com\r'),(4,'Mariana Oliveira','mariana.oliveira@bitbyte.com\r'),(5,'Ricardo Almeida','ricardo.almeida@bitbyte.com\r'),(6,'Camila Pereira','camila.pereira@bitbyte.com\r'),(7,'Thiago Andrade','thiago.andrade@bitbyte.com\r'),(8,'Patricia Fernandes','patricia.fernandes@bitbyte.com\r'),(9,'Eduardo Costa','eduardo.costa@bitbyte.com\r'),(10,'Juliana Ramos','juliana.ramos@bitbyte.com\r'),(11,'Marcelo Xavier','marcelo.xavier@bitbyte.com\r'),(12,'Beatriz Lima','beatriz.lima@bitbyte.com\r'),(13,'Renato Cardoso','renato.cardoso@bitbyte.com\r'),(14,'Sofia Rocha','sofia.rocha@bitbyte.com');
/*!40000 ALTER TABLE `alunos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cursos`
--

DROP TABLE IF EXISTS `cursos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cursos` (
  `id_curso` int NOT NULL AUTO_INCREMENT,
  `nome_curso` varchar(100) DEFAULT NULL,
  `tipo_curso` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_curso`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cursos`
--

LOCK TABLES `cursos` WRITE;
/*!40000 ALTER TABLE `cursos` DISABLE KEYS */;
INSERT INTO `cursos` VALUES (1,'Banco de Dados com MySQL','Banco de dados'),(2,'Desenvolvimento Web com HTML e CSS','Programação'),(3,'Inteligência Artificial com GEMINI','IA'),(4,'Introdução à Programação','Programação'),(5,'Machine Learning Aplicado','IA'),(6,'Programação em Python','Programação');
/*!40000 ALTER TABLE `cursos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exercicios`
--

DROP TABLE IF EXISTS `exercicios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exercicios` (
  `id_exercicio` int NOT NULL AUTO_INCREMENT,
  `id_secao` int DEFAULT NULL,
  `pergunta` text,
  `resposta_inicial` text,
  PRIMARY KEY (`id_exercicio`),
  KEY `id_secao` (`id_secao`),
  CONSTRAINT `exercicios_ibfk_1` FOREIGN KEY (`id_secao`) REFERENCES `secoes` (`id_secao`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exercicios`
--

LOCK TABLES `exercicios` WRITE;
/*!40000 ALTER TABLE `exercicios` DISABLE KEYS */;
INSERT INTO `exercicios` VALUES (1,4,'Qual é a função da tag <html>?','Definir o início e o fim de um documento HTML'),(2,4,'Para que serve a tag <body>?','Contém o conteúdo visível de uma página web'),(3,5,'O que é CSS?','Cascading Style Sheets, uma linguagem de estilo para HTML'),(4,5,'Como aplicar uma cor de fundo em CSS?','Usando a propriedade background-color'),(5,6,'Como ajustar o layout para telas menores?','Usando media queries no CSS'),(6,6,'O que é design responsivo?','Técnica que adapta o layout de acordo com o dispositivo'),(7,7,'Quais são os tipos de IA?','IA fraca, IA forte, e superinteligência'),(8,7,'O que é Inteligência Artificial?','Simulação da inteligência humana em máquinas'),(9,8,'O que é aprendizado supervisionado?','Método de treino com dados rotulados'),(10,8,'Dê um exemplo de aprendizado supervisionado.','Classificação de imagens com rótulos'),(11,9,'Como a IA pode ajudar na automação?','Automatizando tarefas repetitivas'),(12,9,'Quais as vantagens de usar IA na automação?','Aumentar a eficiência e reduzir erros humanos'),(13,10,'O que é lógica computacional?','Conjunto de regras para resolver problemas'),(14,10,'Explique a importância da lógica em programação.','A lógica é essencial para estruturar o raciocínio no desenvolvimento de software'),(15,11,'O que é um algoritmo?','Sequência de passos para resolver um problema'),(16,11,'Qual a função de um algoritmo?','Facilitar a resolução de problemas de forma organizada'),(17,12,'O que é uma estrutura de controle?','Mecanismo que controla o fluxo de execução do programa'),(18,12,'Para que serve uma estrutura condicional?','Permitir a execução de comandos baseados em condições'),(19,13,'Para que serve o Machine Learning?','Identificar padrões e fazer previsões com dados'),(20,13,'O que é Machine Learning?','Método de análise de dados que automatiza a criação de modelos analíticos'),(21,14,'Por que é importante preparar dados?','Para garantir a qualidade e consistência dos dados para modelos'),(22,14,'Quais técnicas são usadas na preparação de dados?','Limpeza de dados, normalização, e transformação'),(23,15,'Quais são os tipos de modelos de ML?','Modelos supervisionados, não supervisionados, e de reforço'),(24,15,'Como avaliar a performance de um modelo?','Usando métricas como acurácia, precisão, e recall'),(25,1,'O que é MySQL?','Sistema de gerenciamento de banco de dados relacional'),(26,1,'Para que serve o MySQL?','Armazenar, organizar e acessar dados de forma estruturada'),(27,2,'Qual é o objetivo da modelagem de dados?','Facilitar a organização e recuperação de dados'),(28,2,'O que é modelagem de dados?','Processo de definir a estrutura de dados para armazenar informações'),(29,16,'Como definir uma variável em Python?','Usando nome = valor'),(30,16,'Para que serve uma variável?','Armazenar dados temporários durante a execução do programa'),(31,17,'O que é uma lista em Python?','Estrutura que armazena múltiplos valores em uma única variável'),(32,17,'Como acessar o primeiro item de uma lista?','Usando o índice 0'),(33,18,'O que é uma função em Python?','Bloco de código reutilizável'),(34,18,'Como definir uma função em Python?','Usando a palavra-chave def');
/*!40000 ALTER TABLE `exercicios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `matriculas`
--

DROP TABLE IF EXISTS `matriculas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `matriculas` (
  `id_matricula` int NOT NULL AUTO_INCREMENT,
  `id_aluno` int DEFAULT NULL,
  `id_curso` int DEFAULT NULL,
  `data_matricula` date DEFAULT NULL,
  `tipo_matricula` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_matricula`),
  KEY `id_aluno` (`id_aluno`),
  KEY `id_curso` (`id_curso`),
  CONSTRAINT `matriculas_ibfk_1` FOREIGN KEY (`id_aluno`) REFERENCES `alunos` (`id_aluno`),
  CONSTRAINT `matriculas_ibfk_2` FOREIGN KEY (`id_curso`) REFERENCES `cursos` (`id_curso`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `matriculas`
--

LOCK TABLES `matriculas` WRITE;
/*!40000 ALTER TABLE `matriculas` DISABLE KEYS */;
INSERT INTO `matriculas` VALUES (1,1,1,'2023-01-01','Especial'),(2,1,4,'2023-01-01','Regular'),(3,12,3,'2023-01-01','Regular'),(4,6,1,'2023-01-01','Regular'),(5,6,5,'2023-01-01','Regular'),(6,6,6,'2023-01-01','Especial'),(7,2,2,'2023-01-01','Regular'),(8,2,3,'2023-01-01','Regular'),(9,2,6,'2023-01-01','Especial'),(10,9,4,'2023-01-01','Regular'),(11,9,6,'2023-01-01','Especial'),(12,3,2,'2023-01-01','Regular'),(13,3,4,'2023-01-01','Especial'),(14,3,5,'2023-01-01','Especial'),(15,10,1,'2023-01-01','Regular'),(16,10,2,'2023-01-01','Especial'),(17,10,4,'2023-01-01','Regular'),(18,10,6,'2023-01-01','Especial'),(19,11,2,'2023-01-01','Regular'),(20,11,5,'2023-01-01','Regular'),(21,11,6,'2023-01-01','Especial'),(22,4,4,'2023-01-01','Especial'),(23,4,5,'2023-01-01','Especial'),(24,4,6,'2023-01-01','Regular'),(25,8,2,'2023-01-01','Regular'),(26,8,5,'2023-01-01','Regular'),(27,8,6,'2023-01-01','Especial'),(28,13,6,'2023-01-01','Especial'),(29,5,2,'2023-01-01','Regular'),(30,5,3,'2023-01-01','Especial'),(31,14,2,'2023-01-01','Regular'),(32,14,3,'2023-01-01','Regular'),(33,14,4,'2023-01-01','Especial'),(34,14,5,'2023-01-01','Regular'),(35,14,6,'2023-01-01','Especial'),(36,7,1,'2023-01-01','Regular'),(37,7,3,'2023-01-01','Especial'),(38,7,4,'2023-01-01','Especial');
/*!40000 ALTER TABLE `matriculas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notas`
--

DROP TABLE IF EXISTS `notas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notas` (
  `id_nota` int NOT NULL AUTO_INCREMENT,
  `id_resposta` int DEFAULT NULL,
  `valor_nota` decimal(3,2) DEFAULT NULL,
  PRIMARY KEY (`id_nota`),
  KEY `id_resposta` (`id_resposta`),
  CONSTRAINT `notas_ibfk_1` FOREIGN KEY (`id_resposta`) REFERENCES `respostas` (`id_resposta`)
) ENGINE=InnoDB AUTO_INCREMENT=221 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notas`
--

LOCK TABLES `notas` WRITE;
/*!40000 ALTER TABLE `notas` DISABLE KEYS */;
INSERT INTO `notas` VALUES (1,1,9.90),(2,2,7.50),(3,3,9.50),(4,4,7.00),(5,5,9.00),(6,6,3.00),(7,7,9.50),(8,8,6.50),(9,9,9.90),(10,10,8.00),(11,11,9.90),(12,12,7.50),(13,13,3.00),(14,14,9.50),(15,15,7.00),(16,16,6.50),(17,17,9.00),(18,18,8.00),(19,19,9.90),(20,20,9.50),(21,21,7.00),(22,22,9.00),(23,23,9.90),(24,24,6.50),(25,25,8.00),(26,26,9.50),(27,27,7.50),(28,28,9.90),(29,29,9.90),(30,30,7.50),(31,31,9.00),(32,32,6.50),(33,33,9.50),(34,34,9.90),(35,35,8.00),(36,36,3.00),(37,37,7.00),(38,38,9.00),(39,39,9.90),(40,40,9.50),(41,41,6.50),(42,42,9.00),(43,43,4.50),(44,44,9.90),(45,45,7.50),(46,46,9.50),(47,47,9.50),(48,48,7.00),(49,49,9.00),(50,50,4.00),(51,51,6.50),(52,52,9.90),(53,53,7.50),(54,54,9.00),(55,55,8.00),(56,56,3.50),(57,57,9.50),(58,58,9.90),(59,59,6.50),(60,60,9.00),(61,61,2.50),(62,62,9.50),(63,63,7.00),(64,64,9.90),(65,65,7.00),(66,66,6.50),(67,67,9.50),(68,68,3.00),(69,69,8.00),(70,70,9.90),(71,71,7.50),(72,72,2.50),(73,73,9.00),(74,74,9.50),(75,75,6.50),(76,76,4.00),(77,77,7.00),(78,78,9.50),(79,79,9.90),(80,80,6.50),(81,81,9.00),(82,82,7.50),(83,83,9.00),(84,84,3.00),(85,85,9.50),(86,86,2.50),(87,87,8.00),(88,88,9.90),(89,89,7.00),(90,90,9.00),(91,91,6.50),(92,92,4.00),(93,93,9.20),(94,94,8.50),(95,95,9.00),(96,96,7.50),(97,97,8.90),(98,98,9.10),(99,99,9.80),(100,100,8.30),(101,101,7.80),(102,102,9.40),(103,103,9.00),(104,104,9.20),(105,105,8.60),(106,106,8.00),(107,107,8.70),(108,108,9.10),(109,109,9.50),(110,110,9.60),(111,111,9.50),(112,112,8.20),(113,113,9.30),(114,114,7.80),(115,115,9.00),(116,116,9.10),(117,117,9.70),(118,118,8.50),(119,119,7.00),(120,120,9.80),(121,121,6.20),(122,122,9.90),(123,123,9.50),(124,124,8.00),(125,125,9.30),(126,126,6.50),(127,127,9.00),(128,128,9.20),(129,129,9.70),(130,130,8.30),(131,131,4.00),(132,132,9.80),(133,133,6.00),(134,134,5.00),(135,135,9.90),(136,136,8.70),(137,137,9.20),(138,138,9.40),(139,139,9.00),(140,140,8.00),(141,141,7.00),(142,142,9.80),(143,143,6.50),(144,144,9.90),(145,145,9.50),(146,146,9.40),(147,147,7.30),(148,148,4.50),(149,149,6.50),(150,150,9.60),(151,151,9.30),(152,152,9.20),(153,153,6.80),(154,154,9.50),(155,155,6.70),(156,156,3.00),(157,157,7.50),(158,158,9.10),(159,159,9.40),(160,160,9.60),(161,161,7.00),(162,162,9.30),(163,163,9.70),(164,164,7.30),(165,165,9.50),(166,166,7.00),(167,167,9.30),(168,168,7.50),(169,169,9.50),(170,170,9.30),(171,171,7.20),(172,172,9.40),(173,173,6.80),(174,174,3.50),(175,175,9.50),(176,176,7.00),(177,177,9.20),(178,178,9.00),(179,179,4.50),(180,180,9.40),(181,181,9.30),(182,182,6.50),(183,183,9.70),(184,184,3.80),(185,185,7.40),(186,186,9.20),(187,187,9.60),(188,188,7.20),(189,189,6.80),(190,190,9.30),(191,191,9.50),(192,192,3.90),(193,193,9.70),(194,194,9.40),(195,195,9.30),(196,196,9.60),(197,197,9.80),(198,198,9.50),(199,199,6.90),(200,200,7.20),(201,201,9.20),(202,202,7.10),(203,203,6.80),(204,204,9.40),(205,205,9.50),(206,206,7.00),(207,207,9.00),(208,208,6.50),(209,209,6.00),(210,210,9.20),(211,211,7.50),(212,212,6.80),(213,213,9.40),(214,214,9.10),(215,215,9.80),(216,216,9.60),(217,217,7.20),(218,218,8.00),(219,219,6.50),(220,220,9.90);
/*!40000 ALTER TABLE `notas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `respostas`
--

DROP TABLE IF EXISTS `respostas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `respostas` (
  `id_resposta` int NOT NULL AUTO_INCREMENT,
  `id_aluno` int DEFAULT NULL,
  `id_exercicio` int DEFAULT NULL,
  `resposta_aluno` text,
  PRIMARY KEY (`id_resposta`),
  KEY `id_aluno` (`id_aluno`),
  KEY `id_exercicio` (`id_exercicio`),
  CONSTRAINT `respostas_ibfk_1` FOREIGN KEY (`id_aluno`) REFERENCES `alunos` (`id_aluno`),
  CONSTRAINT `respostas_ibfk_2` FOREIGN KEY (`id_exercicio`) REFERENCES `exercicios` (`id_exercicio`)
) ENGINE=InnoDB AUTO_INCREMENT=221 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `respostas`
--

LOCK TABLES `respostas` WRITE;
/*!40000 ALTER TABLE `respostas` DISABLE KEYS */;
INSERT INTO `respostas` VALUES (1,1,13,'Conjunto de regras para resolver problemas .'),(2,1,14,'A lógica estrutura o raciocínio no desenvolvimento de software .'),(3,1,15,'Conjunto de passos para resolver problemas .'),(4,1,16,'Resolver problemas organizando etapas .'),(5,1,17,'Controle do fluxo de execução no programa .'),(6,1,18,'Permite execução baseada em condições .'),(7,1,25,'Sistema de gerenciamento de banco de dados relacional .'),(8,1,26,'Serve para armazenar e organizar dados .'),(9,1,28,'Definir estrutura para armazenamento de informações .'),(10,1,27,'Facilita acesso aos dados .'),(11,2,1,'Define o começo e o fim de um documento HTML .'),(12,2,2,'Contém o conteúdo exibido em uma página .'),(13,2,3,'Estilo em HTML para aparência .'),(14,2,4,'Usando background-color para definir a cor de fundo .'),(15,2,6,'Layout que adapta-se ao dispositivo .'),(16,2,5,'Aplicando media queries .'),(17,2,29,'Atribuindo um valor com nome = valor .'),(18,2,30,'Guardar dados durante execução .'),(19,2,31,'Estrutura que guarda múltiplos valores .'),(20,2,32,'Acessa com o índice 0 .'),(21,2,33,'Bloco de código que se pode reutilizar .'),(22,2,34,'Usa def para definir uma função .'),(23,2,8,'Simulação de inteligência humana em máquinas .'),(24,2,7,'IA fraca, IA forte e IA super .'),(25,2,9,'Método para treino com dados .'),(26,2,10,'Identificação de imagem com rótulos .'),(27,2,11,'Executa tarefas repetitivas com eficiência .'),(28,2,12,'Ajuda a diminuir erros e aumentar eficiência .'),(29,3,13,'Conjunto de regras para solucionar problemas .'),(30,3,14,'A lógica organiza o raciocínio na programação .'),(31,3,15,'Passos ordenados para resolver problemas .'),(32,3,16,'Método para resolver problemas de forma estruturada .'),(33,3,17,'Controle do fluxo do programa .'),(34,3,18,'Executa comandos baseados em condições .'),(35,3,1,'Indica o início e o final de uma página HTML .'),(36,3,2,'Parte visível do conteúdo na web .'),(37,3,3,'CSS estiliza documentos HTML .'),(38,3,4,'Define cor de fundo usando background-color .'),(39,3,6,'Layout adaptável ao dispositivo .'),(40,3,5,'Aplicar media queries para telas pequenas .'),(41,3,20,'Análise de dados automatizada para criar modelos .'),(42,3,19,'Para análise de padrões e previsões .'),(43,3,21,'Preparação melhora a precisão dos modelos .'),(44,3,22,'Limpeza, normalização e transformação .'),(45,3,23,'Modelos com aprendizado supervisionado e reforço .'),(46,3,24,'Usando precisão, recall e acurácia .'),(47,4,13,'Conjunto de regras para resolver problemas .'),(48,4,14,'Ajuda a estruturar o raciocínio lógico em programação .'),(49,4,15,'Uma sequência de instruções para resolver problemas .'),(50,4,16,'Usado para organizar tarefas .'),(51,4,17,'Controle o fluxo do programa .'),(52,4,18,'Executa comandos conforme a condição .'),(53,4,29,'Atribuição de um valor com nome = valor .'),(54,4,30,'Salva dados temporários durante o programa .'),(55,4,31,'Uma estrutura para armazenar vários valores .'),(56,4,32,'Primeiro item com índice 1 .'),(57,4,33,'Função reutilizável para blocos de código .'),(58,4,34,'Definida com a palavra-chave def .'),(59,4,20,'Método que constrói modelos para análise de dados .'),(60,4,19,'Detectar padrões e prever com dados .'),(61,4,21,'Essencial para melhorar a precisão dos modelos .'),(62,4,22,'Usa limpeza e transformação de dados .'),(63,4,23,'Modelos que aprendem com supervisão ou sem .'),(64,4,24,'Usa acurácia, precisão e recall para avaliar .'),(65,5,1,'Define o início e o fim de uma página HTML .'),(66,5,2,'Mostra o conteúdo visível na página .'),(67,5,3,'Cascading Style Sheets, usado para estilizar HTML .'),(68,5,4,'A propriedade de cor de fundo se chama background .'),(69,5,6,'Design que adapta a visualização para diferentes dispositivos .'),(70,5,5,'Utiliza media queries para ajustar o layout .'),(71,5,8,'Simula a inteligência humana em sistemas .'),(72,5,7,'IA fraca, IA forte e superinteligente .'),(73,5,9,'Treina com dados rotulados para fazer previsões .'),(74,5,10,'Exemplo é classificação de imagens com rótulos .'),(75,5,11,'Automatização de processos rotineiros .'),(76,5,12,'Ajuda a tornar as tarefas mais eficientes .'),(77,6,25,'Sistema de banco de dados para organizar informações .'),(78,6,26,'Usado para gerenciar e armazenar dados .'),(79,6,28,'Processo para planejar e definir a estrutura de dados .'),(80,6,27,'Organizar e facilitar o acesso aos dados armazenados .'),(81,6,29,'Definir uma variável é atribuir um valor a um nome .'),(82,6,30,'Serve para guardar valores temporariamente .'),(83,6,31,'Lista é uma estrutura que organiza valores .'),(84,6,32,'Primeiro item acessado com índice 1 .'),(85,6,33,'Uma função é um bloco de código reutilizável .'),(86,6,34,'Função começa com a palavra define .'),(87,6,20,'Análise de dados que automatiza previsões .'),(88,6,19,'ML serve para identificar padrões em dados .'),(89,6,21,'Garantir a qualidade e precisão dos dados .'),(90,6,22,'Limpar, normalizar e transformar dados .'),(91,6,23,'Tipos de ML'),(92,6,24,'Métricas'),(93,8,1,'Define o início e o fim de uma página HTML .'),(94,8,2,'Exibe o conteúdo da página para o usuário .'),(95,8,3,'Folhas de Estilo em Cascata para HTML .'),(96,8,4,'Propriedade CSS background-color define o fundo .'),(97,8,6,'Adapta o layout para dispositivos diferentes .'),(98,8,5,'Media queries ajustam o layout para pequenas telas .'),(99,8,29,'Usando nome = valor .'),(100,8,30,'Guarda informações temporárias durante o código .'),(101,8,31,'Lista para armazenar vários valores juntos .'),(102,8,32,'Utilizando índice 0 para acessar o primeiro item .'),(103,8,33,'Função é um bloco de código reutilizável .'),(104,8,34,'Definido pela palavra-chave def em Python .'),(105,8,20,'Método para analisar dados e criar modelos .'),(106,8,19,'Identificar padrões em dados e prever resultados .'),(107,8,21,'Assegura qualidade e consistência nos dados .'),(108,8,22,'Limpeza, normalização e transformação de dados .'),(109,8,23,'Modelos supervisionados, não supervisionados, reforço .'),(110,8,24,'Usando métricas como precisão e recall .'),(111,9,13,'Conjunto de regras para resolver problemas .'),(112,9,14,'Essencial para estruturar o raciocínio na programação .'),(113,9,15,'Passos para solucionar problemas de forma lógica .'),(114,9,16,'Organiza a resolução de problemas em etapas .'),(115,9,17,'Controla o fluxo de execução de um programa .'),(116,9,18,'Permite executar comandos se uma condição for verdadeira .'),(117,9,29,'nome = valor define uma variável em Python .'),(118,9,30,'Para armazenar informações temporárias no código .'),(119,9,31,'Uma lista guarda vários valores juntos .'),(120,9,32,'Usa índice zero para acessar o primeiro elemento .'),(121,9,33,'Bloco de código para uso repetido .'),(122,9,34,'Define-se com a palavra-chave def no Python .'),(123,10,13,'Conjunto de regras para resolver problemas .'),(124,10,14,'Essencial para o raciocínio na programação .'),(125,10,15,'Passos organizados para resolver um problema .'),(126,10,16,'Auxilia na resolução de problemas de forma estruturada .'),(127,10,17,'Mecanismo que gerencia o fluxo do programa .'),(128,10,18,'Comando que executa conforme uma condição .'),(129,10,1,'Delimita o início e o fim de um documento HTML .'),(130,10,2,'Exibe o conteúdo principal da página web .'),(131,10,3,'Estilos em cascata para HTML .'),(132,10,4,'Define a cor de fundo com background-color .'),(133,10,6,'Adapta o layout ao dispositivo .'),(134,10,5,'Ajusta o layout com media queries para telas menores .'),(135,10,25,'Gerenciador de banco de dados relacional .'),(136,10,26,'Para organizar e acessar dados de forma estruturada .'),(137,10,28,'Define a estrutura dos dados para armazenamento .'),(138,10,27,'Facilita a recuperação e organização de dados .'),(139,10,29,'nome = valor .'),(140,10,30,'Armazena informações temporárias .'),(141,10,31,'Lista que guarda múltiplos valores .'),(142,10,32,'Acessa o primeiro item com índice 0 .'),(143,10,33,'Bloco de código reutilizável .'),(144,10,34,'Definido com a palavra-chave def no Python .'),(145,11,1,'Marca o início e o fim de um documento HTML .'),(146,11,2,'Contém todo o conteúdo visível da página .'),(147,11,3,'Folhas de Estilo em Cascata para páginas HTML .'),(148,11,4,'Usando o atributo background-color no CSS .'),(149,11,6,'Adaptar o layout para o dispositivo .'),(150,11,5,'Aplicando media queries no CSS .'),(151,11,29,'Definindo uma variável com nome = valor .'),(152,11,30,'Armazenar dados temporários em uma variável .'),(153,11,31,'Uma lista guarda múltiplos valores em uma variável .'),(154,11,32,'Primeiro item acessado com índice 0 .'),(155,11,33,'Código que pode ser reutilizado .'),(156,11,34,'Usando a função def para definir .'),(157,11,20,'Processo que usa dados para construir modelos .'),(158,11,19,'Identificar padrões nos dados e prever .'),(159,11,21,'Garantir a qualidade e a consistência dos dados .'),(160,11,22,'Limpeza, normalização, e transformação de dados .'),(161,11,23,'Modelos que podem ser supervisionados ou não .'),(162,11,24,'Utilizar métricas como precisão e recall .'),(163,12,8,'Simulação da inteligência humana em máquinas .'),(164,12,7,'Inteligência artificial pode ser fraca ou forte .'),(165,12,9,'Aprendizado com base em dados previamente classificados .'),(166,12,10,'Reconhecimento de imagens usando rótulos .'),(167,12,11,'IA pode automatizar tarefas manuais .'),(168,12,12,'Reduzindo a carga de trabalho e melhorando a precisão .'),(169,13,29,'Definir com nome = valor .'),(170,13,30,'Guardar dados temporários durante o programa .'),(171,13,31,'Lista que contém vários valores .'),(172,13,32,'Usando índice 0 para acessar o primeiro item .'),(173,13,33,'Código que pode ser reutilizado .'),(174,13,34,'Função definida com def .'),(175,14,13,'Conjunto de regras para resolver problemas .'),(176,14,14,'Importante para estruturar o pensamento lógico em programação .'),(177,14,15,'Passos para resolver problemas específicos .'),(178,14,16,'Ajuda a resolver problemas de forma organizada .'),(179,14,17,'Controle o fluxo do programa .'),(180,14,18,'Executa comandos de acordo com condições .'),(181,14,1,'Marca o início e o fim de um documento HTML .'),(182,14,2,'Armazena o conteúdo visível de uma página .'),(183,14,3,'Folhas de estilo em cascata para HTML .'),(184,14,4,'Atributo background-color define a cor .'),(185,14,6,'Adapta o layout ao dispositivo usado .'),(186,14,5,'Usando media queries para ajustar .'),(187,14,29,'Definir uma variável com nome = valor .'),(188,14,30,'Guardar dados temporários .'),(189,14,31,'Lista de múltiplos valores .'),(190,14,32,'Primeiro item acessado com índice 0 .'),(191,14,33,'Código que pode ser reutilizado .'),(192,14,34,'Função definida com def .'),(193,14,8,'Simulação da inteligência humana .'),(194,14,7,'IA fraca, IA forte e superinteligência .'),(195,14,9,'Treinamento com dados rotulados .'),(196,14,10,'Classificação de imagens rotuladas .'),(197,14,11,'Automação de tarefas repetitivas .'),(198,14,12,'Aumenta a eficiência e reduz erros .'),(199,14,20,'Criação de modelos analíticos .'),(200,14,19,'Para encontrar padrões nos dados .'),(201,14,21,'Garantir qualidade e consistência .'),(202,14,22,'Limpeza e transformação de dados .'),(203,14,23,'Modelos supervisionados e não supervisionados .'),(204,14,24,'Acurácia e recall .'),(205,7,13,'Conjunto de regras para resolver problemas .'),(206,7,14,'Estrutura o raciocínio em programação .'),(207,7,15,'Sequência de etapas para solucionar problemas .'),(208,7,16,'Ajuda a resolver problemas organizando as etapas .'),(209,7,17,'Controla a execução do programa .'),(210,7,18,'Permite executar comandos dependendo das condições .'),(211,7,25,'Sistema de banco de dados relacional .'),(212,7,26,'Organiza e acessa dados estruturados .'),(213,7,28,'Definir estrutura para armazenar dados .'),(214,7,27,'Facilita a recuperação e organização dos dados .'),(215,7,8,'Simulação da inteligência humana em computadores .'),(216,7,7,'Inteligência artificial fraca, forte e superinteligente .'),(217,7,9,'Treinamento com dados já rotulados .'),(218,7,10,'Classificação de fotos com etiquetas .'),(219,7,11,'Automatização de tarefas repetitivas para eficiência .'),(220,7,12,'Reduz os erros e melhora a eficiência humana .');
/*!40000 ALTER TABLE `respostas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secoes`
--

DROP TABLE IF EXISTS `secoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secoes` (
  `id_secao` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(100) DEFAULT NULL,
  `descricao` text,
  `numero_secao` int DEFAULT NULL,
  `id_curso` int DEFAULT NULL,
  PRIMARY KEY (`id_secao`),
  KEY `id_curso` (`id_curso`),
  CONSTRAINT `secoes_ibfk_1` FOREIGN KEY (`id_curso`) REFERENCES `cursos` (`id_curso`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secoes`
--

LOCK TABLES `secoes` WRITE;
/*!40000 ALTER TABLE `secoes` DISABLE KEYS */;
INSERT INTO `secoes` VALUES (1,'Introdução ao MySQL','Conceitos básicos e instalação do MySQL.',201,1),(2,'Modelagem de Dados','Introdução à modelagem de dados relacionais.',202,1),(3,'Consultas SQL','Criação e execução de consultas SQL.',203,1),(4,'Estrutura HTML','Fundamentos da estrutura HTML.',204,2),(5,'Estilos com CSS','Estilização de elementos HTML com CSS.',205,2),(6,'Layouts Responsivos','Criação de layouts responsivos com CSS.',206,2),(7,'Fundamentos de IA','Introdução aos conceitos de inteligência artificial.',207,3),(8,'Aprendizado Supervisionado','Conceitos e aplicação do aprendizado supervisionado.',208,3),(9,'Automação com GEMINI','Uso da IA GEMINI para automação de tarefas.',209,3),(10,'Fundamentos de Lógica','Conceitos básicos de lógica e raciocínio computacional.',210,4),(11,'Algoritmos Básicos','Introdução a algoritmos e resolução de problemas.',211,4),(12,'Estruturas de Controle','Controle de fluxo em programação.',212,4),(13,'Introdução ao Machine Learning','Conceitos básicos de machine learning.',213,5),(14,'Preparação de Dados','Técnicas de coleta e preparação de dados.',214,5),(15,'Modelos de Machine Learning','Tipos e criação de modelos de machine learning.',215,5),(16,'Sintaxe Python','Estrutura e sintaxe básica do Python.',216,6),(17,'Estruturas de Dados','Introdução a listas, dicionários e outras estruturas.',217,6),(18,'Funções em Python','Definição e uso de funções.',218,6);
/*!40000 ALTER TABLE `secoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'escolabb'
--
/*!50003 DROP PROCEDURE IF EXISTS `desnormalizar_fichas` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `desnormalizar_fichas`()
BEGIN
    DECLARE finished INTEGER DEFAULT 0;
    DECLARE nome_aluno VARCHAR(255);
    DECLARE pergunta TEXT;
    DECLARE resposta TEXT;
    DECLARE nota DECIMAL(5,2);
    DECLARE linha_atual TEXT;
    DECLARE cursor_fichas CURSOR FOR SELECT linha FROM temporaria_fichas_alunos;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET finished = 1;
   
    OPEN cursor_fichas;
    read_loop: LOOP
        FETCH cursor_fichas INTO linha_atual;

        IF finished = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Verificar se a linha contém o nome do aluno
        IF linha_atual LIKE 'Exercícios para o aluno: %' THEN
            SET nome_aluno = SUBSTRING_INDEX(linha_atual, ': ', -1);
        -- Verificar se a linha contém pergunta, resposta e nota
        ELSEIF linha_atual REGEXP '^[0-9]+: .+: .+ Nota: [0-9]+\\.[0-9]+' THEN
            SET pergunta = SUBSTRING_INDEX(SUBSTRING_INDEX(linha_atual, ': ', 2), ': ', -1);
            SET resposta = SUBSTRING_INDEX(SUBSTRING_INDEX(linha_atual, ': ', 3), ': ', -1);
            SET nota = SUBSTRING_INDEX(linha_atual, 'Nota: ', -1);

            INSERT INTO temporaria_fichas_alunos_desnormalizada (nome_aluno, pergunta, resposta, nota)
            VALUES (nome_aluno, pergunta, resposta, nota);
        END IF;
    END LOOP;
    CLOSE cursor_fichas;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `processar_alunos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `processar_alunos`()
BEGIN
    DECLARE finished INTEGER DEFAULT 0;
    DECLARE v_nome VARCHAR(100);
    DECLARE v_email VARCHAR(100);

    DECLARE cur CURSOR FOR SELECT nome, email FROM temp_alunos;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET finished = 1;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_nome, v_email;
        IF finished = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Verifica se o aluno já existe
        IF EXISTS (SELECT 1 FROM Alunos WHERE nome = v_nome) THEN
            -- Atualiza os dados do aluno (se necessário)
            UPDATE Alunos
            SET email = v_email
            WHERE nome = v_nome;
        ELSE
            -- Insere um novo aluno
            INSERT INTO Alunos (nome, email)
            VALUES (v_nome, v_email);
        END IF;
    END LOOP;

    CLOSE cur;

    -- Exclui a tabela temporária
    DROP TABLE temp_alunos;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `processar_cursos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `processar_cursos`()
BEGIN
    DECLARE finished INTEGER DEFAULT 0;
    DECLARE v_curso VARCHAR(100);
    DECLARE v_categoria VARCHAR(100);

    DECLARE cur CURSOR FOR SELECT DISTINCT Cursos, Categorias FROM temp_cursos;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET finished = 1;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_curso, v_categoria;
        IF finished = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Verifica se o curso já existe
        IF EXISTS (SELECT 1 FROM Cursos WHERE nome_curso = v_curso) THEN
            -- Atualiza o curso
            UPDATE Cursos
            SET tipo_curso = v_categoria
            WHERE nome_curso = v_curso;
        ELSE
            -- Insere um novo curso
            INSERT INTO Cursos (nome_curso, tipo_curso)
            VALUES (v_curso, v_categoria);
        END IF;
    END LOOP;

    CLOSE cur;

    -- Exclui a tabela temporária
    -- DROP TABLE temp_cursos;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `processar_notas` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `processar_notas`()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_id_resposta INT;
    DECLARE v_valor_nota DOUBLE;

    DECLARE cur CURSOR FOR
        SELECT
            r.id_resposta,
            td.nota
        FROM
            -- Sua consulta original aqui
            temporaria_fichas_alunos_desnormalizada td
            LEFT JOIN alunos a ON TRIM(REPLACE(REPLACE(td.nome_aluno, CHAR(13), ''), CHAR(10), '')) = TRIM(a.nome)
            LEFT JOIN exercicios e ON TRIM(td.pergunta) = TRIM(e.pergunta)
            LEFT JOIN respostas r ON a.id_aluno = r.id_aluno AND e.id_exercicio = r.id_exercicio;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_id_resposta, v_valor_nota;
        IF done THEN
            LEAVE read_loop;
        END IF;

        -- Verifica se o registro já existe
        IF EXISTS (
            SELECT 1
            FROM notas
            WHERE id_resposta = v_id_resposta
        ) THEN
            -- Atualiza o valor da nota
            UPDATE notas
            SET valor_nota = v_valor_nota
            WHERE id_resposta = v_id_resposta;
        ELSE
            -- Insere um novo registro
            INSERT INTO notas (id_resposta, valor_nota)
            VALUES (v_id_resposta, v_valor_nota);
        END IF;
    END LOOP;

    CLOSE cur;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `processar_respostas` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `processar_respostas`()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_id_aluno INT;
    DECLARE v_id_exercicio INT;
    DECLARE v_resposta VARCHAR(255); -- Ajuste o tamanho do VARCHAR conforme necessário

    DECLARE cur CURSOR FOR
        SELECT
            a.id_aluno,
            e.id_exercicio,
            REPLACE(td.resposta, ' Nota', '') AS resposta
        FROM
            temporaria_fichas_alunos_desnormalizada td
        LEFT JOIN alunos a ON TRIM(REPLACE(REPLACE(td.nome_aluno, CHAR(13), ''), CHAR(10), '')) = TRIM(a.nome)
        LEFT JOIN exercicios e ON TRIM(td.pergunta) = TRIM(e.pergunta);

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_id_aluno, v_id_exercicio, v_resposta;
        IF done THEN
            LEAVE read_loop;
        END IF;

        -- Verifica se a combinação id_aluno e id_exercicio já existe
        IF EXISTS (
            SELECT 1
            FROM respostas
            WHERE id_aluno = v_id_aluno AND id_exercicio = v_id_exercicio
        ) THEN
            -- Atualiza o campo resposta_aluno
            UPDATE respostas
            SET resposta_aluno = v_resposta
            WHERE id_aluno = v_id_aluno AND id_exercicio = v_id_exercicio;
        ELSE
            -- Insere um novo registro
            INSERT INTO respostas (id_aluno, id_exercicio, resposta_aluno)
            VALUES (v_id_aluno, v_id_exercicio, v_resposta);
        END IF;
    END LOOP;

    CLOSE cur;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `processar_secoes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `processar_secoes`()
BEGIN
    DECLARE finished INTEGER DEFAULT 0;
    DECLARE v_curso VARCHAR(100);
    DECLARE v_nome VARCHAR(100);
    DECLARE v_descricao TEXT;
    DECLARE v_numero INT;
    DECLARE v_id_curso INT;

    DECLARE cur CURSOR FOR SELECT Cursos, Nome, Descricao, Numero FROM temp_cursos;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET finished = 1;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_curso, v_nome, v_descricao, v_numero;
        IF finished = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Obter o id_curso baseado no nome do curso
        SELECT id_curso INTO v_id_curso FROM Cursos WHERE nome_curso = v_curso;

        -- Verificar se a seção já existe com o mesmo título
        IF EXISTS (SELECT 1 FROM Secoes WHERE titulo = v_nome) THEN
            -- Atualizar a seção existente
            UPDATE Secoes
            SET descricao = v_descricao, numero_secao = v_numero
            WHERE id_curso = v_id_curso;
        ELSE
            -- Inserir uma nova seção
            INSERT INTO Secoes (id_curso, titulo, descricao, numero_secao)
            VALUES (v_id_curso, v_nome, v_descricao, v_numero);
        END IF;
    END LOOP;

    CLOSE cur;

    -- Exclui a tabela temporária
    -- DROP TABLE temp_cursos;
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

-- Dump completed on 2024-11-23 11:55:21
