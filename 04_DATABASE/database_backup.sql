-- ============================================================================
-- VICE SIX HOTEL - Hotel Reservation and Room Management System
-- IT Elective 1 Final Project (Group 6) - MySQL database backup
-- Generated : 2026-12-04
-- Database  : hotel_db   (MySQL 8.x / MariaDB 10.4+, utf8mb4)
--
-- Contents  : full schema (matches the 15 Laravel migrations) + demo data.
-- Restore   : mysql -u root -p < database_backup.sql
--             (add -P 3307 if your MySQL runs on port 3307; or import this
--             file in phpMyAdmin)
-- Then      : php artisan storage:link
-- NOTE      : the migrations table is included, so 'php artisan migrate'
--             will report "Nothing to migrate" after importing.
--
-- Demo logins (password for all three: password) - change or delete them
-- before the system is made public:
--     admin@hotel.test   (administrator)
--     staff@hotel.test   (front-desk staff)
--     guest@hotel.test   (guest)
-- ============================================================================

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

CREATE DATABASE IF NOT EXISTS `hotel_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `hotel_db`;


-- ---------------------------------------------------------------------------
-- 1. TABLE STRUCTURE
-- ---------------------------------------------------------------------------

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'guest',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text,
  `payload` longtext NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `room_types`;
CREATE TABLE `room_types` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text,
  `base_price` decimal(10,2) NOT NULL,
  `capacity` tinyint unsigned NOT NULL DEFAULT '2',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `rooms`;
CREATE TABLE `rooms` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `room_number` varchar(255) NOT NULL,
  `room_type_id` bigint unsigned NOT NULL,
  `floor` tinyint unsigned NOT NULL DEFAULT '1',
  `status` varchar(255) NOT NULL DEFAULT 'available',
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rooms_room_number_unique` (`room_number`),
  KEY `rooms_room_type_id_foreign` (`room_type_id`),
  CONSTRAINT `rooms_room_type_id_foreign` FOREIGN KEY (`room_type_id`) REFERENCES `room_types` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `guests`;
CREATE TABLE `guests` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `id_type` varchar(255) DEFAULT NULL,
  `id_number` varchar(255) DEFAULT NULL,
  `id_file` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `guests_user_id_foreign` (`user_id`),
  CONSTRAINT `guests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `reservations`;
CREATE TABLE `reservations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(255) NOT NULL,
  `guest_id` bigint unsigned NOT NULL,
  `room_id` bigint unsigned NOT NULL,
  `check_in_date` date NOT NULL,
  `check_out_date` date NOT NULL,
  `adults` tinyint unsigned NOT NULL DEFAULT '1',
  `children` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `total_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `created_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reservations_reference_no_unique` (`reference_no`),
  KEY `reservations_guest_id_foreign` (`guest_id`),
  KEY `reservations_room_id_foreign` (`room_id`),
  KEY `reservations_created_by_foreign` (`created_by`),
  CONSTRAINT `reservations_guest_id_foreign` FOREIGN KEY (`guest_id`) REFERENCES `guests` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `reservations_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `reservations_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `check_ins`;
CREATE TABLE `check_ins` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reservation_id` bigint unsigned NOT NULL,
  `checked_in_at` datetime DEFAULT NULL,
  `checked_out_at` datetime DEFAULT NULL,
  `processed_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `check_ins_reservation_id_unique` (`reservation_id`),
  KEY `check_ins_processed_by_foreign` (`processed_by`),
  CONSTRAINT `check_ins_reservation_id_foreign` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `check_ins_processed_by_foreign` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `invoices`;
CREATE TABLE `invoices` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reservation_id` bigint unsigned NOT NULL,
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `tax` decimal(10,2) NOT NULL DEFAULT '0.00',
  `discount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `status` varchar(255) NOT NULL DEFAULT 'unpaid',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `invoices_reservation_id_unique` (`reservation_id`),
  CONSTRAINT `invoices_reservation_id_foreign` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `invoice_items`;
CREATE TABLE `invoice_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` bigint unsigned NOT NULL,
  `description` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `invoice_items_invoice_id_foreign` (`invoice_id`),
  CONSTRAINT `invoice_items_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `payments`;
CREATE TABLE `payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` bigint unsigned NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `method` varchar(255) NOT NULL DEFAULT 'cash',
  `paid_at` datetime NOT NULL,
  `received_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `payments_invoice_id_foreign` (`invoice_id`),
  KEY `payments_received_by_foreign` (`received_by`),
  CONSTRAINT `payments_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE,
  CONSTRAINT `payments_received_by_foreign` FOREIGN KEY (`received_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `notifications`;
CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint unsigned NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `settings`;
CREATE TABLE `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(255) NOT NULL,
  `value` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------------
-- 2. DATA
-- ---------------------------------------------------------------------------

-- Data for `migrations`
LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_29_125118_create_room_types_table', 1),
(5, '2026_11_29_125122_create_rooms_table', 1),
(6, '2026_11_29_125125_create_guests_table', 1),
(7, '2026_11_29_125128_create_reservations_table', 1),
(8, '2026_11_29_125130_create_check_ins_table', 1),
(9, '2026_11_29_125133_create_invoices_table', 1),
(10, '2026_11_29_125136_create_invoice_items_table', 1),
(11, '2026_11_29_125139_create_payments_table', 1),
(12, '2026_11_29_125142_add_role_to_users_table', 1),
(13, '2026_11_29_145337_create_notifications_table', 1),
(14, '2026_11_29_191747_add_first_last_name_to_users_table', 1),
(15, '2026_11_29_194548_create_settings_table', 1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

-- Data for `users`
LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` (`id`, `name`, `first_name`, `last_name`, `email`, `role`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin User', 'Admin', 'User', 'admin@hotel.test', 'admin', '2026-11-29 13:00:00', '$2y$12$phLXmPYKXv5O8GKSm32rb.hczJxWzFclNSsaitmQZh5hR53Uort0W', NULL, '2026-11-29 13:00:00', '2026-11-29 13:00:00'),
(2, 'Front Desk Staff', 'Front', 'Desk Staff', 'staff@hotel.test', 'staff', '2026-11-29 13:00:00', '$2y$12$phLXmPYKXv5O8GKSm32rb.hczJxWzFclNSsaitmQZh5hR53Uort0W', NULL, '2026-11-29 13:00:00', '2026-11-29 13:00:00'),
(3, 'Sample Guest', 'Sample', 'Guest', 'guest@hotel.test', 'guest', '2026-11-29 13:00:00', '$2y$12$phLXmPYKXv5O8GKSm32rb.hczJxWzFclNSsaitmQZh5hR53Uort0W', NULL, '2026-11-29 13:00:00', '2026-11-29 13:00:00');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

-- Data for `room_types`
LOCK TABLES `room_types` WRITE;
/*!40000 ALTER TABLE `room_types` DISABLE KEYS */;
INSERT INTO `room_types` (`id`, `name`, `description`, `base_price`, `capacity`, `created_at`, `updated_at`) VALUES
(1, 'Standard', 'Comfortable room with essentials.', 1500.00, 2, '2026-11-29 13:00:00', '2026-11-29 13:00:00'),
(2, 'Deluxe', 'Spacious room with city view.', 2500.00, 3, '2026-11-29 13:00:00', '2026-11-29 13:00:00'),
(3, 'Suite', 'Premium suite with living area.', 4500.00, 4, '2026-11-29 13:00:00', '2026-11-29 13:00:00');
/*!40000 ALTER TABLE `room_types` ENABLE KEYS */;
UNLOCK TABLES;

-- Data for `rooms`
LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` (`id`, `room_number`, `room_type_id`, `floor`, `status`, `image`, `created_at`, `updated_at`) VALUES
(1, '101', 1, 1, 'available', NULL, '2026-11-29 13:00:00', '2026-11-29 13:00:00'),
(2, '102', 1, 1, 'occupied', NULL, '2026-11-29 13:00:00', '2026-11-29 13:00:00'),
(3, '103', 1, 1, 'available', NULL, '2026-11-29 13:00:00', '2026-11-29 13:00:00'),
(4, '201', 2, 2, 'cleaning', NULL, '2026-11-29 13:00:00', '2026-11-29 13:00:00'),
(5, '202', 2, 2, 'available', NULL, '2026-11-29 13:00:00', '2026-11-29 13:00:00'),
(6, '203', 2, 2, 'available', NULL, '2026-11-29 13:00:00', '2026-11-29 13:00:00'),
(7, '301', 3, 3, 'occupied', NULL, '2026-11-29 13:00:00', '2026-11-29 13:00:00'),
(8, '302', 3, 3, 'available', NULL, '2026-11-29 13:00:00', '2026-11-29 13:00:00'),
(9, '303', 3, 3, 'available', NULL, '2026-11-29 13:00:00', '2026-11-29 13:00:00');
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

-- Data for `guests`
LOCK TABLES `guests` WRITE;
/*!40000 ALTER TABLE `guests` DISABLE KEYS */;
INSERT INTO `guests` (`id`, `user_id`, `first_name`, `last_name`, `email`, `phone`, `address`, `id_type`, `id_number`, `id_file`, `created_at`, `updated_at`) VALUES
(1, 3, 'Sample', 'Guest', 'guest@hotel.test', '09170000001', 'Bacolod City, Negros Occidental', 'National ID', '1234-5678-9012-3456', NULL, '2026-11-29 10:00:00', '2026-11-29 10:00:00'),
(2, NULL, 'Maria', 'Santos', 'maria.santos@example.com', '09171234501', 'Brgy. Mandalagan, Bacolod City', 'Driver''s License', 'N02-23-456789', NULL, '2026-11-26 10:00:00', '2026-11-26 10:00:00'),
(3, NULL, 'Juan', 'Dela Cruz', 'juan.delacruz@example.com', '09181234502', 'Talisay City, Negros Occidental', 'National ID', '4321-8765-2109-6543', NULL, '2026-11-18 10:00:00', '2026-11-18 10:00:00'),
(4, NULL, 'Ana', 'Reyes', 'ana.reyes@example.com', '09191234503', 'Silay City, Negros Occidental', 'Passport', 'P1234567A', NULL, '2026-12-01 10:00:00', '2026-12-01 10:00:00'),
(5, NULL, 'Carlo', 'Mendoza', 'carlo.mendoza@example.com', '09201234504', 'Iloilo City', 'UMID', 'CRN-0033-1234567-8', NULL, '2026-12-01 10:00:00', '2026-12-01 10:00:00'),
(6, NULL, 'Liza', 'Navarro', 'liza.navarro@example.com', '09211234505', 'Cebu City', 'Driver''s License', 'D03-19-765432', NULL, '2026-12-03 10:00:00', '2026-12-03 10:00:00'),
(7, NULL, 'Mark', 'Villanueva', 'mark.villanueva@example.com', '09221234506', 'Dumaguete City', 'Other', 'SSS-34-5678901-2', NULL, '2026-12-02 10:00:00', '2026-12-02 10:00:00');
/*!40000 ALTER TABLE `guests` ENABLE KEYS */;
UNLOCK TABLES;

-- Data for `reservations`
LOCK TABLES `reservations` WRITE;
/*!40000 ALTER TABLE `reservations` DISABLE KEYS */;
INSERT INTO `reservations` (`id`, `reference_no`, `guest_id`, `room_id`, `check_in_date`, `check_out_date`, `adults`, `children`, `status`, `total_amount`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'RES-261126-K7M2', 2, 1, '2026-11-28', '2026-12-01', 2, 0, 'checked_out', 4500.00, 2, '2026-11-26 10:00:00', '2026-11-26 15:00:00'),
(2, 'RES-261128-P4QX', 3, 4, '2026-11-30', '2026-12-03', 2, 0, 'checked_out', 7500.00, 2, '2026-11-28 10:00:00', '2026-11-28 15:00:00'),
(3, 'RES-261201-T9WD', 4, 7, '2026-12-02', '2026-12-06', 3, 0, 'checked_in', 18000.00, 2, '2026-12-01 10:00:00', '2026-12-01 15:00:00'),
(4, 'RES-261201-B3NH', 5, 2, '2026-12-02', '2026-12-04', 2, 0, 'checked_in', 3000.00, 2, '2026-12-01 10:00:00', '2026-12-01 15:00:00'),
(5, 'RES-261203-Z6RC', 6, 5, '2026-12-04', '2026-12-07', 2, 0, 'confirmed', 7500.00, NULL, '2026-12-03 10:00:00', '2026-12-03 15:00:00'),
(6, 'RES-261203-F8LV', 1, 8, '2026-12-10', '2026-12-13', 2, 0, 'confirmed', 13500.00, 3, '2026-12-03 10:00:00', '2026-12-03 15:00:00'),
(7, 'RES-261202-H2JY', 7, 3, '2026-12-08', '2026-12-10', 2, 0, 'pending', 3000.00, 2, '2026-12-02 10:00:00', '2026-12-02 15:00:00'),
(8, 'RES-261202-M5GA', 2, 6, '2026-12-15', '2026-12-18', 2, 0, 'cancelled', 7500.00, 2, '2026-12-02 10:00:00', '2026-12-02 15:00:00'),
(9, 'RES-261118-C7ES', 3, 9, '2026-11-20', '2026-11-22', 2, 0, 'checked_out', 9000.00, 2, '2026-11-18 10:00:00', '2026-11-18 15:00:00');
/*!40000 ALTER TABLE `reservations` ENABLE KEYS */;
UNLOCK TABLES;

-- Data for `check_ins`
LOCK TABLES `check_ins` WRITE;
/*!40000 ALTER TABLE `check_ins` DISABLE KEYS */;
INSERT INTO `check_ins` (`id`, `reservation_id`, `checked_in_at`, `checked_out_at`, `processed_by`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-11-28 14:05:00', '2026-12-01 11:20:00', 2, '2026-11-28 14:05:00', '2026-12-01 11:20:00'),
(2, 2, '2026-11-30 14:30:00', '2026-12-03 10:45:00', 2, '2026-11-30 14:30:00', '2026-12-03 10:45:00'),
(3, 3, '2026-12-02 15:10:00', NULL, 2, '2026-12-02 15:10:00', '2026-12-02 15:10:00'),
(4, 4, '2026-12-02 13:50:00', NULL, 2, '2026-12-02 13:50:00', '2026-12-02 13:50:00'),
(5, 9, '2026-11-20 14:00:00', '2026-11-22 11:00:00', 1, '2026-11-20 14:00:00', '2026-11-22 11:00:00');
/*!40000 ALTER TABLE `check_ins` ENABLE KEYS */;
UNLOCK TABLES;

-- Data for `invoices`
LOCK TABLES `invoices` WRITE;
/*!40000 ALTER TABLE `invoices` DISABLE KEYS */;
INSERT INTO `invoices` (`id`, `reservation_id`, `subtotal`, `tax`, `discount`, `total`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 4850.00, 0.00, 0.00, 4850.00, 'paid', '2026-11-28 14:05:00', '2026-11-28 14:05:00'),
(2, 2, 7980.00, 0.00, 500.00, 7480.00, 'paid', '2026-11-30 14:30:00', '2026-11-30 14:30:00'),
(3, 3, 18000.00, 0.00, 0.00, 18000.00, 'partial', '2026-12-02 15:10:00', '2026-12-02 15:10:00'),
(4, 4, 3000.00, 0.00, 0.00, 3000.00, 'unpaid', '2026-12-02 13:50:00', '2026-12-02 13:50:00'),
(5, 9, 9000.00, 0.00, 0.00, 9000.00, 'paid', '2026-11-20 14:00:00', '2026-11-20 14:00:00');
/*!40000 ALTER TABLE `invoices` ENABLE KEYS */;
UNLOCK TABLES;

-- Data for `invoice_items`
LOCK TABLES `invoice_items` WRITE;
/*!40000 ALTER TABLE `invoice_items` DISABLE KEYS */;
INSERT INTO `invoice_items` (`id`, `invoice_id`, `description`, `amount`, `created_at`, `updated_at`) VALUES
(1, 1, 'Room 101 charge (3 night(s))', 4500.00, '2026-11-28 14:05:00', '2026-11-28 14:05:00'),
(2, 1, 'Room service - dinner', 350.00, '2026-11-28 14:05:00', '2026-11-28 14:05:00'),
(3, 2, 'Room 201 charge (3 night(s))', 7500.00, '2026-11-30 14:30:00', '2026-11-30 14:30:00'),
(4, 2, 'Minibar', 480.00, '2026-11-30 14:30:00', '2026-11-30 14:30:00'),
(5, 3, 'Room 301 charge (4 night(s))', 18000.00, '2026-12-02 15:10:00', '2026-12-02 15:10:00'),
(6, 4, 'Room 102 charge (2 night(s))', 3000.00, '2026-12-02 13:50:00', '2026-12-02 13:50:00'),
(7, 5, 'Room 303 charge (2 night(s))', 9000.00, '2026-11-20 14:00:00', '2026-11-20 14:00:00');
/*!40000 ALTER TABLE `invoice_items` ENABLE KEYS */;
UNLOCK TABLES;

-- Data for `payments`
LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` (`id`, `invoice_id`, `amount`, `method`, `paid_at`, `received_by`, `created_at`, `updated_at`) VALUES
(1, 1, 3000.00, 'cash', '2026-11-28 14:10:00', 2, '2026-11-28 14:10:00', '2026-11-28 14:10:00'),
(2, 1, 1850.00, 'gcash', '2026-12-01 11:15:00', 2, '2026-12-01 11:15:00', '2026-12-01 11:15:00'),
(3, 2, 7480.00, 'card', '2026-12-03 10:40:00', 2, '2026-12-03 10:40:00', '2026-12-03 10:40:00'),
(4, 3, 10000.00, 'bank', '2026-12-02 15:20:00', 2, '2026-12-02 15:20:00', '2026-12-02 15:20:00'),
(5, 5, 9000.00, 'cash', '2026-11-22 10:55:00', 1, '2026-11-22 10:55:00', '2026-11-22 10:55:00');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;


-- Auto-increment values follow the highest id in each table automatically.

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
-- End of backup
