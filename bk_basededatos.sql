-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         8.4.3 - MySQL Community Server - GPL
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para saas_clinica
CREATE DATABASE IF NOT EXISTS `saas_clinica` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `saas_clinica`;

-- Volcando estructura para tabla saas_clinica.auditorias
CREATE TABLE IF NOT EXISTS `auditorias` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinica_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `user_nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `accion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `modelo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `modelo_id` bigint unsigned DEFAULT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `auditorias_clinica_id_index` (`clinica_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.auditorias: ~0 rows (aproximadamente)
DELETE FROM `auditorias`;

-- Volcando estructura para tabla saas_clinica.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.cache: ~1 rows (aproximadamente)
DELETE FROM `cache`;
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
	('saas_clinica_cache_config_1', 'a:8:{s:14:"clinica_ciudad";s:6:"La Paz";s:17:"clinica_direccion";s:14:"Av. Salud #123";s:13:"clinica_email";s:21:"contacto@central.test";s:11:"clinica_nit";s:7:"1234567";s:14:"clinica_nombre";s:15:"Clinica Central";s:16:"clinica_telefono";s:14:"+591 2 1234567";s:11:"mensaje_pie";s:27:"Gracias por su preferencia.";s:6:"moneda";s:2:"S/";}', 2096890896);

-- Volcando estructura para tabla saas_clinica.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.cache_locks: ~0 rows (aproximadamente)
DELETE FROM `cache_locks`;

-- Volcando estructura para tabla saas_clinica.citas
CREATE TABLE IF NOT EXISTS `citas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinica_id` bigint unsigned DEFAULT NULL,
  `paciente_id` bigint unsigned NOT NULL,
  `medico_id` bigint unsigned NOT NULL,
  `especialidad_id` bigint unsigned DEFAULT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `motivo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` enum('programada','confirmada','en_espera','atendida','cancelada') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'programada',
  `recordatorio_enviado` tinyint(1) NOT NULL DEFAULT '0',
  `recordatorio_at` timestamp NULL DEFAULT NULL,
  `notas` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `citas_paciente_id_foreign` (`paciente_id`),
  KEY `citas_medico_id_foreign` (`medico_id`),
  KEY `citas_especialidad_id_foreign` (`especialidad_id`),
  KEY `citas_clinica_id_foreign` (`clinica_id`),
  CONSTRAINT `citas_clinica_id_foreign` FOREIGN KEY (`clinica_id`) REFERENCES `clinicas` (`id`) ON DELETE SET NULL,
  CONSTRAINT `citas_especialidad_id_foreign` FOREIGN KEY (`especialidad_id`) REFERENCES `especialidades` (`id`) ON DELETE SET NULL,
  CONSTRAINT `citas_medico_id_foreign` FOREIGN KEY (`medico_id`) REFERENCES `medicos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `citas_paciente_id_foreign` FOREIGN KEY (`paciente_id`) REFERENCES `pacientes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.citas: ~5 rows (aproximadamente)
DELETE FROM `citas`;
INSERT INTO `citas` (`id`, `clinica_id`, `paciente_id`, `medico_id`, `especialidad_id`, `fecha`, `hora`, `motivo`, `estado`, `recordatorio_enviado`, `recordatorio_at`, `notas`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 1, 1, 3, '2026-06-15', '08:30:00', 'Control cardiologico', 'confirmada', 0, NULL, NULL, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(2, 1, 2, 2, 2, '2026-06-15', '09:15:00', 'Consulta pediatrica', 'en_espera', 0, NULL, NULL, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(3, 1, 3, 4, 1, '2026-06-15', '10:00:00', 'Chequeo general', 'atendida', 0, NULL, NULL, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(4, 1, 4, 3, 5, '2026-06-15', '11:30:00', 'Revision de piel', 'cancelada', 0, NULL, NULL, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(5, 1, 5, 1, 3, '2026-06-15', '12:00:00', 'Electrocardiograma', 'programada', 0, NULL, NULL, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL);

-- Volcando estructura para tabla saas_clinica.clinicas
CREATE TABLE IF NOT EXISTS `clinicas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nit` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ciudad` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#7c44ff',
  `plan_id` bigint unsigned DEFAULT NULL,
  `estado` enum('prueba','activa','suspendida','cancelada') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'prueba',
  `fecha_inicio` date DEFAULT NULL,
  `trial_ends_at` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `clinicas_slug_unique` (`slug`),
  KEY `clinicas_plan_id_foreign` (`plan_id`),
  CONSTRAINT `clinicas_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `planes` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.clinicas: ~4 rows (aproximadamente)
DELETE FROM `clinicas`;
INSERT INTO `clinicas` (`id`, `nombre`, `slug`, `nit`, `email`, `telefono`, `direccion`, `ciudad`, `color`, `plan_id`, `estado`, `fecha_inicio`, `trial_ends_at`, `created_at`, `updated_at`) VALUES
	(1, 'Clinica Central', 'clinica-central', '1234567', 'contacto@central.test', '+591 2 1234567', 'Av. Salud #123', 'La Paz', '#7c44ff', 2, 'activa', '2026-02-15', NULL, '2026-06-15 06:22:20', '2026-06-15 06:22:20'),
	(2, 'Clinica San Rafael', 'clinica-san-rafael', NULL, 'admin@sanrafael.test', NULL, NULL, 'Cochabamba', '#0891b2', 1, 'activa', '2026-03-15', NULL, '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(3, 'Centro Medico Vida', 'centro-medico-vida', NULL, 'admin@vida.test', NULL, NULL, 'Santa Cruz', '#16a34a', 3, 'prueba', '2026-04-15', NULL, '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(4, 'Policlinico Norte', 'policlinico-norte', NULL, 'admin@norte.test', NULL, NULL, 'El Alto', '#db2777', 1, 'suspendida', '2026-04-15', NULL, '2026-06-15 06:22:21', '2026-06-15 06:22:21');

-- Volcando estructura para tabla saas_clinica.configuraciones
CREATE TABLE IF NOT EXISTS `configuraciones` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinica_id` bigint unsigned DEFAULT NULL,
  `clave` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `configuraciones_clinica_id_clave_unique` (`clinica_id`,`clave`),
  CONSTRAINT `configuraciones_clinica_id_foreign` FOREIGN KEY (`clinica_id`) REFERENCES `clinicas` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.configuraciones: ~8 rows (aproximadamente)
DELETE FROM `configuraciones`;
INSERT INTO `configuraciones` (`id`, `clinica_id`, `clave`, `valor`, `created_at`, `updated_at`) VALUES
	(1, 1, 'clinica_nombre', 'Clinica Central', '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(2, 1, 'clinica_nit', '1234567', '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(3, 1, 'clinica_ciudad', 'La Paz', '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(4, 1, 'clinica_direccion', 'Av. Salud #123', '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(5, 1, 'clinica_telefono', '+591 2 1234567', '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(6, 1, 'clinica_email', 'contacto@central.test', '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(7, 1, 'moneda', 'S/', '2026-06-15 06:22:21', '2026-06-15 14:34:17'),
	(8, 1, 'mensaje_pie', 'Gracias por su preferencia.', '2026-06-15 06:22:21', '2026-06-15 06:22:21');

-- Volcando estructura para tabla saas_clinica.especialidades
CREATE TABLE IF NOT EXISTS `especialidades` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinica_id` bigint unsigned DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `tarifa` decimal(10,2) NOT NULL DEFAULT '0.00',
  `color` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#7c44ff',
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `especialidades_clinica_id_foreign` (`clinica_id`),
  CONSTRAINT `especialidades_clinica_id_foreign` FOREIGN KEY (`clinica_id`) REFERENCES `clinicas` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.especialidades: ~5 rows (aproximadamente)
DELETE FROM `especialidades`;
INSERT INTO `especialidades` (`id`, `clinica_id`, `nombre`, `descripcion`, `tarifa`, `color`, `activo`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 'Medicina General', NULL, 150.00, '#7c44ff', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(2, 1, 'Pediatria', NULL, 180.00, '#38bdf8', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(3, 1, 'Cardiologia', NULL, 350.00, '#34d399', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(4, 1, 'Odontologia', NULL, 200.00, '#fbbf24', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(5, 1, 'Dermatologia', NULL, 250.00, '#fb7185', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL);

-- Volcando estructura para tabla saas_clinica.facturas
CREATE TABLE IF NOT EXISTS `facturas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinica_id` bigint unsigned DEFAULT NULL,
  `numero` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `paciente_id` bigint unsigned NOT NULL,
  `cita_id` bigint unsigned DEFAULT NULL,
  `fecha` date NOT NULL,
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `descuento` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `estado` enum('pendiente','pagada','anulada') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pendiente',
  `metodo_pago` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notas` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `facturas_numero_unique` (`numero`),
  KEY `facturas_paciente_id_foreign` (`paciente_id`),
  KEY `facturas_cita_id_foreign` (`cita_id`),
  KEY `facturas_clinica_id_foreign` (`clinica_id`),
  CONSTRAINT `facturas_cita_id_foreign` FOREIGN KEY (`cita_id`) REFERENCES `citas` (`id`) ON DELETE SET NULL,
  CONSTRAINT `facturas_clinica_id_foreign` FOREIGN KEY (`clinica_id`) REFERENCES `clinicas` (`id`) ON DELETE SET NULL,
  CONSTRAINT `facturas_paciente_id_foreign` FOREIGN KEY (`paciente_id`) REFERENCES `pacientes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.facturas: ~1 rows (aproximadamente)
DELETE FROM `facturas`;
INSERT INTO `facturas` (`id`, `clinica_id`, `numero`, `paciente_id`, `cita_id`, `fecha`, `subtotal`, `descuento`, `total`, `estado`, `metodo_pago`, `notas`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 'FAC-00001', 1, NULL, '2026-06-15', 350.00, 0.00, 350.00, 'pagada', 'efectivo', NULL, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL);

-- Volcando estructura para tabla saas_clinica.factura_items
CREATE TABLE IF NOT EXISTS `factura_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `factura_id` bigint unsigned NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` decimal(8,2) NOT NULL DEFAULT '1.00',
  `precio_unitario` decimal(10,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `factura_items_factura_id_foreign` (`factura_id`),
  CONSTRAINT `factura_items_factura_id_foreign` FOREIGN KEY (`factura_id`) REFERENCES `facturas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.factura_items: ~0 rows (aproximadamente)
DELETE FROM `factura_items`;
INSERT INTO `factura_items` (`id`, `factura_id`, `descripcion`, `cantidad`, `precio_unitario`, `subtotal`, `created_at`, `updated_at`) VALUES
	(1, 1, 'Consulta Cardiologia', 1.00, 350.00, 350.00, '2026-06-15 06:22:21', '2026-06-15 06:22:21');

-- Volcando estructura para tabla saas_clinica.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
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

-- Volcando datos para la tabla saas_clinica.failed_jobs: ~0 rows (aproximadamente)
DELETE FROM `failed_jobs`;

-- Volcando estructura para tabla saas_clinica.historias_clinicas
CREATE TABLE IF NOT EXISTS `historias_clinicas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinica_id` bigint unsigned DEFAULT NULL,
  `paciente_id` bigint unsigned NOT NULL,
  `medico_id` bigint unsigned DEFAULT NULL,
  `fecha` date NOT NULL,
  `motivo_consulta` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sintomas` text COLLATE utf8mb4_unicode_ci,
  `diagnostico` text COLLATE utf8mb4_unicode_ci,
  `tratamiento` text COLLATE utf8mb4_unicode_ci,
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `peso` decimal(5,2) DEFAULT NULL,
  `talla` decimal(5,2) DEFAULT NULL,
  `presion_arterial` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `temperatura` decimal(4,1) DEFAULT NULL,
  `frecuencia_cardiaca` smallint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `historias_clinicas_paciente_id_foreign` (`paciente_id`),
  KEY `historias_clinicas_medico_id_foreign` (`medico_id`),
  KEY `historias_clinicas_clinica_id_foreign` (`clinica_id`),
  CONSTRAINT `historias_clinicas_clinica_id_foreign` FOREIGN KEY (`clinica_id`) REFERENCES `clinicas` (`id`) ON DELETE SET NULL,
  CONSTRAINT `historias_clinicas_medico_id_foreign` FOREIGN KEY (`medico_id`) REFERENCES `medicos` (`id`) ON DELETE SET NULL,
  CONSTRAINT `historias_clinicas_paciente_id_foreign` FOREIGN KEY (`paciente_id`) REFERENCES `pacientes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.historias_clinicas: ~1 rows (aproximadamente)
DELETE FROM `historias_clinicas`;
INSERT INTO `historias_clinicas` (`id`, `clinica_id`, `paciente_id`, `medico_id`, `fecha`, `motivo_consulta`, `sintomas`, `diagnostico`, `tratamiento`, `observaciones`, `peso`, `talla`, `presion_arterial`, `temperatura`, `frecuencia_cardiaca`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 1, 1, '2026-06-12', 'Dolor toracico leve', 'Molestia al esfuerzo', 'Hipertension controlada', 'Continuar medicacion', NULL, 78.50, 172.00, '130/85', 36.6, 78, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL);

-- Volcando estructura para tabla saas_clinica.historia_archivos
CREATE TABLE IF NOT EXISTS `historia_archivos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `historia_clinica_id` bigint unsigned NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ruta` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tamano` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `historia_archivos_historia_clinica_id_foreign` (`historia_clinica_id`),
  CONSTRAINT `historia_archivos_historia_clinica_id_foreign` FOREIGN KEY (`historia_clinica_id`) REFERENCES `historias_clinicas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.historia_archivos: ~0 rows (aproximadamente)
DELETE FROM `historia_archivos`;

-- Volcando estructura para tabla saas_clinica.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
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

-- Volcando datos para la tabla saas_clinica.jobs: ~0 rows (aproximadamente)
DELETE FROM `jobs`;

-- Volcando estructura para tabla saas_clinica.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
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

-- Volcando datos para la tabla saas_clinica.job_batches: ~0 rows (aproximadamente)
DELETE FROM `job_batches`;

-- Volcando estructura para tabla saas_clinica.laboratorio_items
CREATE TABLE IF NOT EXISTS `laboratorio_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `orden_id` bigint unsigned NOT NULL,
  `examen` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `resultado` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unidad` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `valor_referencia` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `laboratorio_items_orden_id_foreign` (`orden_id`),
  CONSTRAINT `laboratorio_items_orden_id_foreign` FOREIGN KEY (`orden_id`) REFERENCES `ordenes_laboratorio` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.laboratorio_items: ~2 rows (aproximadamente)
DELETE FROM `laboratorio_items`;
INSERT INTO `laboratorio_items` (`id`, `orden_id`, `examen`, `resultado`, `unidad`, `valor_referencia`, `created_at`, `updated_at`) VALUES
	(1, 1, 'Hemograma completo', 'Normal', '', '', '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(2, 1, 'Glucosa', '92', 'mg/dL', '70-100', '2026-06-15 06:22:21', '2026-06-15 06:22:21');

-- Volcando estructura para tabla saas_clinica.medicos
CREATE TABLE IF NOT EXISTS `medicos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinica_id` bigint unsigned DEFAULT NULL,
  `nombres` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `especialidad_id` bigint unsigned DEFAULT NULL,
  `matricula` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hora_inicio` time DEFAULT NULL,
  `hora_fin` time DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `medicos_especialidad_id_foreign` (`especialidad_id`),
  KEY `medicos_clinica_id_foreign` (`clinica_id`),
  CONSTRAINT `medicos_clinica_id_foreign` FOREIGN KEY (`clinica_id`) REFERENCES `clinicas` (`id`) ON DELETE SET NULL,
  CONSTRAINT `medicos_especialidad_id_foreign` FOREIGN KEY (`especialidad_id`) REFERENCES `especialidades` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.medicos: ~4 rows (aproximadamente)
DELETE FROM `medicos`;
INSERT INTO `medicos` (`id`, `clinica_id`, `nombres`, `apellidos`, `especialidad_id`, `matricula`, `email`, `telefono`, `hora_inicio`, `hora_fin`, `activo`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 'Mariana', 'Lopez', 3, 'MED-1001', 'mlopez@clinica.test', '+591 71111111', '08:00:00', '16:00:00', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(2, 1, 'Luis', 'Vargas', 2, 'MED-1002', 'lvargas@clinica.test', '+591 71111112', '08:00:00', '16:00:00', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(3, 1, 'Pablo', 'Soto', 5, 'MED-1003', 'psoto@clinica.test', '+591 71111113', '08:00:00', '16:00:00', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(4, 1, 'Carla', 'Mendez', 1, 'MED-1004', 'cmendez@clinica.test', '+591 71111114', '08:00:00', '16:00:00', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL);

-- Volcando estructura para tabla saas_clinica.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.migrations: ~0 rows (aproximadamente)
DELETE FROM `migrations`;
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2026_06_14_100000_create_especialidades_table', 1),
	(5, '2026_06_14_100100_create_medicos_table', 1),
	(6, '2026_06_14_100200_create_pacientes_table', 1),
	(7, '2026_06_14_100300_create_citas_table', 1),
	(8, '2026_06_14_100400_create_historias_clinicas_table', 1),
	(9, '2026_06_14_100500_create_recetas_table', 1),
	(10, '2026_06_14_100600_create_facturas_table', 1),
	(11, '2026_06_14_100700_create_ordenes_laboratorio_table', 1),
	(12, '2026_06_14_100800_create_productos_table', 1),
	(13, '2026_06_14_100900_create_configuraciones_table', 1),
	(14, '2026_06_14_101000_create_planes_table', 1),
	(15, '2026_06_14_101001_create_clinicas_table', 1),
	(16, '2026_06_14_101002_create_suscripciones_table', 1),
	(17, '2026_06_14_101003_add_clinica_id_to_tables', 1),
	(18, '2026_06_14_101100_add_soft_deletes_to_tables', 2),
	(19, '2026_06_14_101101_create_auditorias_table', 2),
	(20, '2026_06_14_101102_create_historia_archivos_table', 2),
	(21, '2026_06_14_101103_add_recordatorio_to_citas', 2);

-- Volcando estructura para tabla saas_clinica.movimientos_inventario
CREATE TABLE IF NOT EXISTS `movimientos_inventario` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `producto_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `tipo` enum('entrada','salida') COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` int NOT NULL,
  `motivo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `movimientos_inventario_producto_id_foreign` (`producto_id`),
  KEY `movimientos_inventario_user_id_foreign` (`user_id`),
  CONSTRAINT `movimientos_inventario_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `movimientos_inventario_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.movimientos_inventario: ~0 rows (aproximadamente)
DELETE FROM `movimientos_inventario`;

-- Volcando estructura para tabla saas_clinica.ordenes_laboratorio
CREATE TABLE IF NOT EXISTS `ordenes_laboratorio` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinica_id` bigint unsigned DEFAULT NULL,
  `numero` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `paciente_id` bigint unsigned NOT NULL,
  `medico_id` bigint unsigned DEFAULT NULL,
  `fecha` date NOT NULL,
  `estado` enum('solicitada','en_proceso','completada','entregada') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'solicitada',
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ordenes_laboratorio_numero_unique` (`numero`),
  KEY `ordenes_laboratorio_paciente_id_foreign` (`paciente_id`),
  KEY `ordenes_laboratorio_medico_id_foreign` (`medico_id`),
  KEY `ordenes_laboratorio_clinica_id_foreign` (`clinica_id`),
  CONSTRAINT `ordenes_laboratorio_clinica_id_foreign` FOREIGN KEY (`clinica_id`) REFERENCES `clinicas` (`id`) ON DELETE SET NULL,
  CONSTRAINT `ordenes_laboratorio_medico_id_foreign` FOREIGN KEY (`medico_id`) REFERENCES `medicos` (`id`) ON DELETE SET NULL,
  CONSTRAINT `ordenes_laboratorio_paciente_id_foreign` FOREIGN KEY (`paciente_id`) REFERENCES `pacientes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.ordenes_laboratorio: ~1 rows (aproximadamente)
DELETE FROM `ordenes_laboratorio`;
INSERT INTO `ordenes_laboratorio` (`id`, `clinica_id`, `numero`, `paciente_id`, `medico_id`, `fecha`, `estado`, `observaciones`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 'LAB-00001', 2, 2, '2026-06-15', 'completada', 'Ayuno de 8 horas.', '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL);

-- Volcando estructura para tabla saas_clinica.pacientes
CREATE TABLE IF NOT EXISTS `pacientes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinica_id` bigint unsigned DEFAULT NULL,
  `nombres` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ci` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Documento de identidad',
  `fecha_nacimiento` date DEFAULT NULL,
  `sexo` enum('M','F','O') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grupo_sanguineo` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alergias` text COLLATE utf8mb4_unicode_ci,
  `seguro` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pacientes_clinica_id_foreign` (`clinica_id`),
  CONSTRAINT `pacientes_clinica_id_foreign` FOREIGN KEY (`clinica_id`) REFERENCES `clinicas` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.pacientes: ~5 rows (aproximadamente)
DELETE FROM `pacientes`;
INSERT INTO `pacientes` (`id`, `clinica_id`, `nombres`, `apellidos`, `ci`, `fecha_nacimiento`, `sexo`, `telefono`, `email`, `direccion`, `grupo_sanguineo`, `alergias`, `seguro`, `activo`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 'Juan', 'Perez', '8451236', '1988-04-12', 'M', '+591 70011111', NULL, NULL, 'O+', NULL, 'Particular', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(2, 1, 'Ana', 'Torres', '7745120', '1995-09-03', 'F', '+591 70022222', NULL, NULL, 'A+', NULL, 'Particular', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(3, 1, 'Carlos', 'Ruiz', '9123450', '1979-12-21', 'M', '+591 70033333', NULL, NULL, 'B+', NULL, 'Particular', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(4, 1, 'Lucia', 'Mamani', '6634578', '2001-06-30', 'F', '+591 70044444', NULL, NULL, 'O-', NULL, 'Particular', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(5, 1, 'Pedro', 'Gomez', '5523419', '1990-01-15', 'M', '+591 70055555', NULL, NULL, 'AB+', NULL, 'Particular', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL);

-- Volcando estructura para tabla saas_clinica.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.password_reset_tokens: ~0 rows (aproximadamente)
DELETE FROM `password_reset_tokens`;

-- Volcando estructura para tabla saas_clinica.planes
CREATE TABLE IF NOT EXISTS `planes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `precio_mensual` decimal(10,2) NOT NULL DEFAULT '0.00',
  `max_usuarios` int NOT NULL DEFAULT '5',
  `max_pacientes` int NOT NULL DEFAULT '500',
  `caracteristicas` text COLLATE utf8mb4_unicode_ci,
  `destacado` tinyint(1) NOT NULL DEFAULT '0',
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.planes: ~2 rows (aproximadamente)
DELETE FROM `planes`;
INSERT INTO `planes` (`id`, `nombre`, `descripcion`, `precio_mensual`, `max_usuarios`, `max_pacientes`, `caracteristicas`, `destacado`, `activo`, `created_at`, `updated_at`) VALUES
	(1, 'Basico', 'Para clinicas pequenas', 199.00, 5, 500, 'Agenda y pacientes\nFacturacion basica\nSoporte por email', 0, 1, '2026-06-15 06:22:19', '2026-06-15 06:22:19'),
	(2, 'Profesional', 'El mas elegido', 399.00, 20, 5000, 'Todo lo de Basico\nHistorias clinicas\nLaboratorio y recetas\nReportes avanzados', 1, 1, '2026-06-15 06:22:19', '2026-06-15 06:22:19'),
	(3, 'Premium', 'Para redes de clinicas', 799.00, 100, 50000, 'Todo lo de Profesional\nMultiples sedes\nSoporte prioritario 24/7\nRespaldos diarios', 0, 1, '2026-06-15 06:22:19', '2026-06-15 06:22:19');

-- Volcando estructura para tabla saas_clinica.productos
CREATE TABLE IF NOT EXISTS `productos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinica_id` bigint unsigned DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `categoria` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `unidad` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unidad',
  `stock` int NOT NULL DEFAULT '0',
  `stock_minimo` int NOT NULL DEFAULT '0',
  `precio_compra` decimal(10,2) NOT NULL DEFAULT '0.00',
  `precio_venta` decimal(10,2) NOT NULL DEFAULT '0.00',
  `vencimiento` date DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `productos_clinica_id_foreign` (`clinica_id`),
  CONSTRAINT `productos_clinica_id_foreign` FOREIGN KEY (`clinica_id`) REFERENCES `clinicas` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.productos: ~4 rows (aproximadamente)
DELETE FROM `productos`;
INSERT INTO `productos` (`id`, `clinica_id`, `nombre`, `codigo`, `categoria`, `descripcion`, `unidad`, `stock`, `stock_minimo`, `precio_compra`, `precio_venta`, `vencimiento`, `activo`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 'Paracetamol 500mg', 'MED-001', 'Analgesico', NULL, 'caja', 120, 20, 8.00, 15.00, '2027-06-15', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(2, 1, 'Amoxicilina 500mg', 'MED-002', 'Antibiotico', NULL, 'caja', 15, 20, 20.00, 35.00, '2027-06-15', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(3, 1, 'Guantes de latex', 'INS-001', 'Insumo', NULL, 'caja', 60, 10, 25.00, 40.00, '2027-06-15', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL),
	(4, 1, 'Jeringa 5ml', 'INS-002', 'Insumo', NULL, 'unidad', 400, 50, 1.20, 2.50, '2027-06-15', 1, '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL);

-- Volcando estructura para tabla saas_clinica.recetas
CREATE TABLE IF NOT EXISTS `recetas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinica_id` bigint unsigned DEFAULT NULL,
  `paciente_id` bigint unsigned NOT NULL,
  `medico_id` bigint unsigned DEFAULT NULL,
  `fecha` date NOT NULL,
  `diagnostico` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notas` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recetas_paciente_id_foreign` (`paciente_id`),
  KEY `recetas_medico_id_foreign` (`medico_id`),
  KEY `recetas_clinica_id_foreign` (`clinica_id`),
  CONSTRAINT `recetas_clinica_id_foreign` FOREIGN KEY (`clinica_id`) REFERENCES `clinicas` (`id`) ON DELETE SET NULL,
  CONSTRAINT `recetas_medico_id_foreign` FOREIGN KEY (`medico_id`) REFERENCES `medicos` (`id`) ON DELETE SET NULL,
  CONSTRAINT `recetas_paciente_id_foreign` FOREIGN KEY (`paciente_id`) REFERENCES `pacientes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.recetas: ~1 rows (aproximadamente)
DELETE FROM `recetas`;
INSERT INTO `recetas` (`id`, `clinica_id`, `paciente_id`, `medico_id`, `fecha`, `diagnostico`, `notas`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 1, 1, '2026-06-15', 'Hipertension arterial', 'Control en 30 dias. Dieta baja en sal.', '2026-06-15 06:22:21', '2026-06-15 06:22:21', NULL);

-- Volcando estructura para tabla saas_clinica.receta_items
CREATE TABLE IF NOT EXISTS `receta_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `receta_id` bigint unsigned NOT NULL,
  `medicamento` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dosis` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `frecuencia` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `duracion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `indicaciones` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `receta_items_receta_id_foreign` (`receta_id`),
  CONSTRAINT `receta_items_receta_id_foreign` FOREIGN KEY (`receta_id`) REFERENCES `recetas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.receta_items: ~2 rows (aproximadamente)
DELETE FROM `receta_items`;
INSERT INTO `receta_items` (`id`, `receta_id`, `medicamento`, `dosis`, `frecuencia`, `duracion`, `indicaciones`, `created_at`, `updated_at`) VALUES
	(1, 1, 'Enalapril 10mg', '1 tableta', 'Cada 12h', '30 dias', 'Via oral', '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(2, 1, 'Aspirina 100mg', '1 tableta', 'Cada 24h', '30 dias', 'Despues del desayuno', '2026-06-15 06:22:21', '2026-06-15 06:22:21');

-- Volcando estructura para tabla saas_clinica.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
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

-- Volcando datos para la tabla saas_clinica.sessions: ~2 rows (aproximadamente)
DELETE FROM `sessions`;
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('5S2PLO4M2EDIMFsMNuHeHT19clVYnviDrrNuKzLo', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiWUxmUlVlcTZKQzFPMHc4SUx2VW9tOW9IWEJFY24wRlJzdmZ3UmVaViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODA4OC9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6OToiZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czozOiJ1cmwiO2E6MDp7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjI7fQ==', 1781501779),
	('rwBhK2Usqoouksp72WGulcR3wzuRayHcmvZHBcB7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoibFJhYmFSd004T3FlT3BCQ1JlRVZwWjlkWlozUnhsWHhoQXBiWmRCcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODA4OC9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6OToiZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mjt9', 1781532939);

-- Volcando estructura para tabla saas_clinica.suscripciones
CREATE TABLE IF NOT EXISTS `suscripciones` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinica_id` bigint unsigned NOT NULL,
  `plan_id` bigint unsigned DEFAULT NULL,
  `estado` enum('activa','vencida','cancelada') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'activa',
  `monto` decimal(10,2) NOT NULL DEFAULT '0.00',
  `ciclo` enum('mensual','anual') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'mensual',
  `inicio` date NOT NULL,
  `fin` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `suscripciones_clinica_id_foreign` (`clinica_id`),
  KEY `suscripciones_plan_id_foreign` (`plan_id`),
  CONSTRAINT `suscripciones_clinica_id_foreign` FOREIGN KEY (`clinica_id`) REFERENCES `clinicas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `suscripciones_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `planes` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.suscripciones: ~4 rows (aproximadamente)
DELETE FROM `suscripciones`;
INSERT INTO `suscripciones` (`id`, `clinica_id`, `plan_id`, `estado`, `monto`, `ciclo`, `inicio`, `fin`, `created_at`, `updated_at`) VALUES
	(1, 1, 2, 'activa', 399.00, 'mensual', '2026-02-15', '2026-07-15', '2026-06-15 06:22:20', '2026-06-15 06:22:20'),
	(2, 2, 1, 'activa', 199.00, 'mensual', '2026-04-15', '2026-07-15', '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(3, 3, 3, 'activa', 799.00, 'mensual', '2026-04-15', '2026-07-15', '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(4, 4, 1, 'vencida', 199.00, 'mensual', '2026-04-15', '2026-07-15', '2026-06-15 06:22:22', '2026-06-15 06:22:22');

-- Volcando estructura para tabla saas_clinica.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinica_id` bigint unsigned DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'recepcion',
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_clinica_id_foreign` (`clinica_id`),
  CONSTRAINT `users_clinica_id_foreign` FOREIGN KEY (`clinica_id`) REFERENCES `clinicas` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla saas_clinica.users: ~7 rows (aproximadamente)
DELETE FROM `users`;
INSERT INTO `users` (`id`, `clinica_id`, `name`, `email`, `email_verified_at`, `password`, `role`, `phone`, `avatar`, `is_active`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, NULL, 'Super Administrador', 'superadmin@saas.test', '2026-06-15 06:22:20', '$2y$12$yDTPrwOV3/7fmodkTIxiNOwTKA/qk1.VytUv2hW2EMwpkvtPCroQa', 'super_admin', NULL, NULL, 1, NULL, '2026-06-15 06:22:20', '2026-06-15 06:22:20'),
	(2, 1, 'Administrador General', 'admin@clinica.test', '2026-06-15 06:22:20', '$2y$12$iqnvwHB4FtIP6GPyYRrKvusvCi9SKaNZNhPF.KJ0bRNN9MXpG6yeO', 'admin', '+591 70000000', NULL, 1, NULL, '2026-06-15 06:22:20', '2026-06-15 06:22:20'),
	(3, 1, 'Dra. Mariana Lopez', 'medico@clinica.test', '2026-06-15 06:22:20', '$2y$12$jAm1Dbe.kbxOjQoUwMTdNe3eMPZ4yROW8UNuJAu/X.ZjdRrxOQmHC', 'medico', '+591 71111111', NULL, 1, NULL, '2026-06-15 06:22:20', '2026-06-15 06:22:20'),
	(4, 1, 'Recepcion Clinica', 'recepcion@clinica.test', '2026-06-15 06:22:21', '$2y$12$nARhxm1xErp.vviFV.bHMOlg5dUQCKxysfXfPpuQkKwc6ijpWLBmK', 'recepcion', '+591 72222222', NULL, 1, NULL, '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(5, 2, 'Admin Clinica San Rafael', 'admin@sanrafael.test', '2026-06-15 06:22:21', '$2y$12$Hy8xDTLAF9oAnxBQDBZ3dOMjL/qmGa5i64HHu8zxmJqlkpHbe3jJK', 'admin', NULL, NULL, 1, NULL, '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(6, 3, 'Admin Centro Medico Vida', 'admin@vida.test', '2026-06-15 06:22:21', '$2y$12$AJcawgePgVBTUP58S12sZu1VNfrKiy21SGHYCyCpUsFnl2PSnT9jO', 'admin', NULL, NULL, 1, NULL, '2026-06-15 06:22:21', '2026-06-15 06:22:21'),
	(7, 4, 'Admin Policlinico Norte', 'admin@norte.test', '2026-06-15 06:22:22', '$2y$12$lgbIUiFMTYWt62ooJaA2yek97pvUkS5uhoz/dI27OcCCvLjPax6KK', 'admin', NULL, NULL, 1, NULL, '2026-06-15 06:22:22', '2026-06-15 06:22:22');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
