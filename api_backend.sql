-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2025 at 07:09 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `api_backend`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_11_29_164211_create_products_table', 2),
(5, '2025_11_29_173423_create_personal_access_tokens_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 4, 'myToken', '5ab91587a6344a25e9122f3b3aa9a6dd95f07adb2a539c8db4e7028824e9fc07', '[\"*\"]', NULL, NULL, '2025-11-29 22:37:35', '2025-11-29 22:37:35'),
(2, 'App\\Models\\User', 4, 'myToken', 'a4235d2a2ae8d664e7fbe8ede8423ee61ff4cdeb46df45b80b76d384d7c9b6e9', '[\"*\"]', NULL, NULL, '2025-11-29 22:41:00', '2025-11-29 22:41:00'),
(3, 'App\\Models\\User', 4, 'myToken', 'e87a838fd801c70c02f7d9488605e904e07f42d7463ce59c2fd3e73684ff5a32', '[\"*\"]', NULL, NULL, '2025-11-29 22:58:15', '2025-11-29 22:58:15'),
(4, 'App\\Models\\User', 5, 'myToken', '4d3c9337f97914fa88d06d290794b4196eca362b7aaa56f4801b2c90987d3297', '[\"*\"]', NULL, NULL, '2025-11-29 22:59:09', '2025-11-29 22:59:09'),
(5, 'App\\Models\\User', 5, 'myToken', 'a8ca4dd2a5899997712604b3fa6a02380e3881b2e74d4254b58228df8acc6e30', '[\"*\"]', NULL, NULL, '2025-11-29 23:03:07', '2025-11-29 23:03:07'),
(6, 'App\\Models\\User', 4, 'myToken', '04a552ef808ebc51c89d71f1b8aae110cd4c331aca1f45e0715f115e10b665cc', '[\"*\"]', NULL, NULL, '2025-11-29 23:47:10', '2025-11-29 23:47:10'),
(7, 'App\\Models\\User', 4, 'myToken', 'bb6f6e5a90f17072f6f31beffa07d791db3d7b7fea8357ea41e5c0e0792b9f86', '[\"*\"]', NULL, NULL, '2025-11-29 23:48:53', '2025-11-29 23:48:53'),
(8, 'App\\Models\\User', 4, 'myToken', '5902a48b4ecb163611f472b02b0fb2c3a2fc06fc1608cbc8b5b9a77a88f8a9f7', '[\"*\"]', NULL, NULL, '2025-11-29 23:54:48', '2025-11-29 23:54:48'),
(9, 'App\\Models\\User', 4, 'myToken', 'cc51a9c134f7d1f1c36179e1f0af090e6f83e9490684e98cb468ceb85eb1eec5', '[\"*\"]', NULL, NULL, '2025-11-30 00:35:14', '2025-11-30 00:35:14'),
(10, 'App\\Models\\User', 4, 'myToken', '5906776cdc74fe57f0998df830c241a32542ccdb7d5410aa9deb179e30eb5142', '[\"*\"]', NULL, NULL, '2025-11-30 00:36:09', '2025-11-30 00:36:09'),
(11, 'App\\Models\\User', 4, 'myToken', 'e326e947ded9f2a4faf133a306f2894ee513bb002795e216159758af6a4b90aa', '[\"*\"]', NULL, NULL, '2025-11-30 01:47:50', '2025-11-30 01:47:50'),
(12, 'App\\Models\\User', 6, 'myToken', '8fb66890be0c6855eb91bb71ff82b2e174032bf447e5caa7d46888bdacb95cbe', '[\"*\"]', NULL, NULL, '2025-11-30 01:51:00', '2025-11-30 01:51:00'),
(13, 'App\\Models\\User', 4, 'myToken', '9485e7c476577dc6dcf2178c61b6122e517ae10dd133a771660cdc6730d5c63f', '[\"*\"]', NULL, NULL, '2025-11-30 01:57:47', '2025-11-30 01:57:47'),
(14, 'App\\Models\\User', 4, 'myToken', 'ec2c0c7f87403f57026eb1c31e3a313a26d1e752b90cdab119af74f1b4c1912f', '[\"*\"]', NULL, NULL, '2025-11-30 02:01:07', '2025-11-30 02:01:07'),
(15, 'App\\Models\\User', 4, 'myToken', '40e109a009320ec8c2ddc6055bae14a1f25125a706b1e2c7b5479f9c7ca2b6d6', '[\"*\"]', NULL, NULL, '2025-11-30 02:01:45', '2025-11-30 02:01:45'),
(16, 'App\\Models\\User', 4, 'myToken', '31a22fd82e51625d7ab390773319c0df49eafac15d944a43582dee70ca9f1d66', '[\"*\"]', '2025-11-30 03:04:50', NULL, '2025-11-30 02:07:24', '2025-11-30 03:04:50');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(80) NOT NULL,
  `description` longtext NOT NULL,
  `banner_image` varchar(220) DEFAULT NULL,
  `cost` int(11) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('eUAh8EV40xaMzAQBVcXWO6JWRFyDgtK6gLkq0TkV', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQktpRUdzVnRUaDI0Y0VKVFJ5eldoYW1JRWFQMHhMczZBU0JkSzIxcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764449706);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'mazen', 'aaa@gmail.com', NULL, '$2y$12$i3ch4PQ8ZfldVnU8MXtOmOqaGYpNwRuPbr6Ax9c6CmP8pZyunDnn.', NULL, '2025-11-29 21:56:02', '2025-11-29 21:56:02'),
(4, 'ajfgv', 'fefef@gmail.com', NULL, '$2y$12$6SLEmSKprqKQ4bxC9UrhMOoKXGryli4HOnHdIw4LKmpbmLlolnyOO', NULL, '2025-11-29 22:36:42', '2025-11-29 22:36:42'),
(5, 'llklk', 'faz@gmail.com', NULL, '$2y$12$U1.FvJ4SioWge2TZVKiyZ.70G8Sq.DAqMqWyFYNdGNP5IFpYmQwja', NULL, '2025-11-29 22:58:58', '2025-11-29 22:58:58'),
(6, 'sssss', 'asa@gmail.com', NULL, '$2y$12$UFNWDk7jN5dWyiIxc/k8zeay7oKArSzBEqmHeeOSEWvaieg7VoPdS', NULL, '2025-11-30 01:50:51', '2025-11-30 01:50:51');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_user_id_foreign` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
