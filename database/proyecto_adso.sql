-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: localhost    Database: proyecto_adso
-- ------------------------------------------------------
-- Server version	8.0.34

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
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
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
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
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
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categorias_nombre_unique` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'Tortas','Productos de repostería: tortas.',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(2,'Cupcakes','Productos de repostería: cupcakes.',1,'2026-12-04 05:05:53','2026-12-04 05:05:53');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_facturas`
--

DROP TABLE IF EXISTS `detalle_facturas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_facturas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `factura_id` bigint unsigned NOT NULL,
  `producto_id` bigint unsigned NOT NULL,
  `cantidad` int unsigned NOT NULL,
  `valor_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `detalle_facturas_factura_id_foreign` (`factura_id`),
  KEY `detalle_facturas_producto_id_foreign` (`producto_id`),
  CONSTRAINT `detalle_facturas_factura_id_foreign` FOREIGN KEY (`factura_id`) REFERENCES `facturas` (`id`),
  CONSTRAINT `detalle_facturas_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_facturas`
--

LOCK TABLES `detalle_facturas` WRITE;
/*!40000 ALTER TABLE `detalle_facturas` DISABLE KEYS */;
INSERT INTO `detalle_facturas` VALUES (1,1,1,2,15000.00,30000.00,'2026-12-04 05:44:55','2026-12-04 05:44:55'),(2,1,4,1,15000.00,15000.00,'2026-12-04 05:44:55','2026-12-04 05:44:55'),(3,2,34,1,3500.00,3500.00,'2026-12-04 05:47:38','2026-12-04 05:47:38');
/*!40000 ALTER TABLE `detalle_facturas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `facturas`
--

DROP TABLE IF EXISTS `facturas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facturas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `numero_factura` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha` date NOT NULL,
  `nombre_cliente` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_cliente` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono_cliente` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `correo_cliente` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metodo_pago` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('Pendiente','Pagada','Anulada') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pagada',
  `subtotal` decimal(10,2) NOT NULL,
  `porcentaje_iva` decimal(5,2) NOT NULL DEFAULT '19.00',
  `valor_iva` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `facturas_numero_factura_unique` (`numero_factura`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facturas`
--

LOCK TABLES `facturas` WRITE;
/*!40000 ALTER TABLE `facturas` DISABLE KEYS */;
INSERT INTO `facturas` VALUES (1,'FAC-261204004455WEYO','2026-12-04','estamos en pruebas','1111111111111','001122334455','montes@hotmail.com','Efectivo','Pagada',45000.00,19.00,8550.00,53550.00,'2026-12-04 05:44:55','2026-12-04 05:44:55'),(2,'FAC-261204004738QKP3','2026-12-04','Ana Soto','99999999999999','11111111111111','aaaaaacorreo@hotmail.com','Efectivo','Pagada',3500.00,19.00,665.00,4165.00,'2026-12-04 05:47:38','2026-12-04 05:47:38');
/*!40000 ALTER TABLE `facturas` ENABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_12_03_235723_create_categorias_table',2),(5,'2026_12_03_235724_create_facturas_table',2),(6,'2026_12_03_235724_create_productos_table',2),(7,'2026_12_03_235725_create_detalle_facturas_table',2);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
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
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `presentacion` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoria_id` bigint unsigned NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `precio` decimal(10,2) NOT NULL,
  `imagen` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `productos_categoria_id_foreign` (`categoria_id`),
  CONSTRAINT `productos_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,'Torta Combinada','Pequeña',1,'Torta Combinada - Pequeña',15000.00,'uploads/productos/bf25373034c19104370de9e1162ec848.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(2,'Torta Combinada','Mediana',1,'Torta Combinada - Mediana',28000.00,'uploads/productos/bf25373034c19104370de9e1162ec848.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(3,'Torta Combinada','Grande',1,'Torta Combinada - Grande',45000.00,'uploads/productos/bf25373034c19104370de9e1162ec848.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(4,'Torta De Banano','Pequeña',1,'Torta De Banano - Pequeña',15000.00,'uploads/productos/6739e02130b1d9383bc71187a11cf0f3.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(5,'Torta De Banano','Mediana',1,'Torta De Banano - Mediana',28000.00,'uploads/productos/6739e02130b1d9383bc71187a11cf0f3.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(6,'Torta De Banano','Grande',1,'Torta De Banano - Grande',45000.00,'uploads/productos/6739e02130b1d9383bc71187a11cf0f3.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(7,'Torta De Brownie','Pequeña',1,'Torta De Brownie - Pequeña',15000.00,'uploads/productos/4b0fb5fb59182b9f9e16032e7d92cd2c.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(8,'Torta De Brownie','Mediana',1,'Torta De Brownie - Mediana',28000.00,'uploads/productos/4b0fb5fb59182b9f9e16032e7d92cd2c.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(9,'Torta De Brownie','Grande',1,'Torta De Brownie - Grande',45000.00,'uploads/productos/4b0fb5fb59182b9f9e16032e7d92cd2c.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(10,'Torta De Chocolate','Pequeña',1,'Torta De Chocolate - Pequeña',15000.00,'uploads/productos/e366dc4053b0142b26979ba9f0fafd91.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(11,'Torta De Chocolate','Mediana',1,'Torta De Chocolate - Mediana',28000.00,'uploads/productos/e366dc4053b0142b26979ba9f0fafd91.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(12,'Torta De Chocolate','Grande',1,'Torta De Chocolate - Grande',45000.00,'uploads/productos/e366dc4053b0142b26979ba9f0fafd91.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(13,'Torta De Chocolate (Blanco)','Pequeña',1,'Torta De Chocolate (Blanco) - Pequeña',15000.00,'uploads/productos/c6c6a744d24cb05e72bf8cd0d0ee267d.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(14,'Torta De Chocolate (Blanco)','Mediana',1,'Torta De Chocolate (Blanco) - Mediana',28000.00,'uploads/productos/c6c6a744d24cb05e72bf8cd0d0ee267d.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(15,'Torta De Chocolate (Blanco)','Grande',1,'Torta De Chocolate (Blanco) - Grande',45000.00,'uploads/productos/c6c6a744d24cb05e72bf8cd0d0ee267d.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(16,'Torta De Naranja','Pequeña',1,'Torta De Naranja - Pequeña',15000.00,'uploads/productos/6733fc2a64988b40c8233282ea1cac95.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(17,'Torta De Naranja','Mediana',1,'Torta De Naranja - Mediana',28000.00,'uploads/productos/6733fc2a64988b40c8233282ea1cac95.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(18,'Torta De Naranja','Grande',1,'Torta De Naranja - Grande',45000.00,'uploads/productos/6733fc2a64988b40c8233282ea1cac95.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(19,'Torta De Vainilla','Pequeña',1,'Torta De Vainilla - Pequeña',15000.00,'uploads/productos/8353145e9d34c9d5de8159ba1c1caa09.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(20,'Torta De Vainilla','Mediana',1,'Torta De Vainilla - Mediana',28000.00,'uploads/productos/8353145e9d34c9d5de8159ba1c1caa09.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(21,'Torta De Vainilla','Grande',1,'Torta De Vainilla - Grande',45000.00,'uploads/productos/8353145e9d34c9d5de8159ba1c1caa09.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(22,'Torta De Zanahoria','Pequeña',1,'Torta De Zanahoria - Pequeña',15000.00,'uploads/productos/3d1efd79320b70dd59bdda0cdae8ce99.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(23,'Torta De Zanahoria','Mediana',1,'Torta De Zanahoria - Mediana',28000.00,'uploads/productos/3d1efd79320b70dd59bdda0cdae8ce99.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(24,'Torta De Zanahoria','Grande',1,'Torta De Zanahoria - Grande',45000.00,'uploads/productos/3d1efd79320b70dd59bdda0cdae8ce99.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(25,'Torta Maria Luisa','Pequeña',1,'Torta Maria Luisa - Pequeña',15000.00,'uploads/productos/80e5077d870768cca2743532cf1da031.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(26,'Torta Maria Luisa','Mediana',1,'Torta Maria Luisa - Mediana',28000.00,'uploads/productos/80e5077d870768cca2743532cf1da031.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(27,'Torta Maria Luisa','Grande',1,'Torta Maria Luisa - Grande',45000.00,'uploads/productos/80e5077d870768cca2743532cf1da031.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(28,'Cupcakes De Arequipe','Pequeña',2,'Cupcakes De Arequipe - Pequeña',3500.00,'uploads/productos/8a11cd43f9b03115013d7a36a89556cf.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(29,'Cupcakes De Arequipe','Mediana',2,'Cupcakes De Arequipe - Mediana',6000.00,'uploads/productos/8a11cd43f9b03115013d7a36a89556cf.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(30,'Cupcakes De Chocolate','Pequeña',2,'Cupcakes De Chocolate - Pequeña',3500.00,'uploads/productos/676777fcf27a6708508fdef6a1e295f5.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(31,'Cupcakes De Chocolate','Mediana',2,'Cupcakes De Chocolate - Mediana',6000.00,'uploads/productos/676777fcf27a6708508fdef6a1e295f5.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(32,'Cupcakes De Vainilla','Pequeña',2,'Cupcakes De Vainilla - Pequeña',3500.00,'uploads/productos/24c0ded9f45429d16ee80bfc5e185162.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(33,'Cupcakes De Vainilla','Mediana',2,'Cupcakes De Vainilla - Mediana',6000.00,'uploads/productos/24c0ded9f45429d16ee80bfc5e185162.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(34,'Cupcakes De Zanahoria','Pequeña',2,'Cupcakes De Zanahoria - Pequeña',3500.00,'uploads/productos/75af80d5ee1dcafdc99af5717ba85397.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53'),(35,'Cupcakes De Zanahoria','Mediana',2,'Cupcakes De Zanahoria - Mediana',6000.00,'uploads/productos/75af80d5ee1dcafdc99af5717ba85397.png',1,'2026-12-04 05:05:53','2026-12-04 05:05:53');
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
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
INSERT INTO `sessions` VALUES ('PulSuncVIGa5xc6tZxQjFDS2nkmOGWPGRwBKwDeN',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiejlBVGdGWm5HQnR3UnNOTDdVUEhEUEF3T1pwQ2Q5MWl0bGtVelhSZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9mYWN0dXJhci12ZW50YS1kaXJlY3RhIjtzOjU6InJvdXRlIjtzOjIyOiJmYWN0dXJhci12ZW50YS1kaXJlY3RhIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1796346032);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 20:11:56
