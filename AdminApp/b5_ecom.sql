-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 19, 2026 at 06:16 PM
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
-- Database: `b5_ecom`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL,
  `image` varchar(200) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Leatheris', 'http://localhost:8000/shared/images/1778343290.png', '2026-05-09 10:14:51', '2026-05-09 10:14:51'),
(2, 'Samsung', 'http://localhost:8000/shared/images/1778440320.png', '2026-05-09 10:26:46', '2026-05-10 13:12:03'),
(3, 'Apple', 'http://localhost:8000/shared/images/1778344037.png', '2026-05-09 10:27:17', '2026-05-09 10:27:17'),
(4, 'Nokia', 'http://localhost:8000/shared/images/1778344072.jpg', '2026-05-09 10:27:52', '2026-05-09 10:27:52'),
(5, 'Bata', 'http://localhost:8000/shared/images/1778344090.png', '2026-05-09 10:28:10', '2026-05-09 10:28:10'),
(6, 'Apex', 'http://localhost:8000/shared/images/1778344107.png', '2026-05-09 10:28:27', '2026-05-09 10:28:27'),
(7, 'Walton', 'http://localhost:8000/shared/images/1778344123.png', '2026-05-09 10:28:43', '2026-05-09 10:28:43'),
(8, 'Singer', 'http://localhost:8000/shared/images/1778344150.png', '2026-05-09 10:29:10', '2026-05-09 10:29:10'),
(11, 'Kalvinator', 'http://localhost:8000/shared/images/1779119599.png', '2026-05-18 09:53:19', '2026-05-18 09:53:19');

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
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL,
  `image` varchar(200) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Mobile', 'http://localhost:8000/shared/images/1778522759.png', '2026-05-11 12:05:59', '2026-05-11 12:05:59'),
(2, 'Desktop Computer', 'http://localhost:8000/shared/images/1778522785.png', '2026-05-11 12:06:25', '2026-05-11 12:06:25'),
(3, 'Electrical', 'http://localhost:8000/shared/images/1778522815.png', '2026-05-11 12:06:55', '2026-05-11 12:06:55'),
(4, 'Fashion', 'http://localhost:8000/shared/images/1778522875.png', '2026-05-11 12:07:55', '2026-05-11 12:07:55'),
(5, 'Sports', 'http://localhost:8000/shared/images/1778522998.png', '2026-05-11 12:09:58', '2026-05-11 12:09:58'),
(6, 'Furniture', 'http://localhost:8000/shared/images/1778523017.png', '2026-05-11 12:10:17', '2026-05-11 12:10:17'),
(7, 'Dailey Needs', 'http://localhost:8000/shared/images/1778523056.png', '2026-05-11 12:10:56', '2026-05-11 12:10:56'),
(8, 'Toys', 'http://localhost:8000/shared/images/1778523070.png', '2026-05-11 12:11:10', '2026-05-11 12:11:10'),
(9, 'Pets', 'http://localhost:8000/shared/images/1778523116.png', '2026-05-11 12:11:56', '2026-05-11 12:11:56'),
(10, 'Test1', 'http://localhost:8000/shared/images/1778523640.png', '2026-05-11 12:20:41', '2026-05-11 12:20:41'),
(12, 'Test3', 'http://localhost:8000/shared/images/1778523682.png', '2026-05-11 12:21:22', '2026-05-11 12:21:22'),
(14, 'Home Apliance', 'http://localhost:8000/shared/images/1779044294.png', '2026-05-17 12:58:14', '2026-05-17 12:58:14');

-- --------------------------------------------------------

--
-- Table structure for table `customer_profiles`
--

CREATE TABLE `customer_profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cus_name` varchar(255) DEFAULT NULL,
  `cus_add` varchar(255) DEFAULT NULL,
  `cus_state` varchar(255) DEFAULT NULL,
  `cus_city` varchar(255) DEFAULT NULL,
  `cus_postcode` varchar(255) DEFAULT NULL,
  `cus_country` varchar(255) DEFAULT NULL,
  `cus_phone` varchar(255) DEFAULT NULL,
  `cus_fax` varchar(255) DEFAULT NULL,
  `ship_name` varchar(255) DEFAULT NULL,
  `ship_add` varchar(255) DEFAULT NULL,
  `ship_city` varchar(255) DEFAULT NULL,
  `ship_state` varchar(255) DEFAULT NULL,
  `ship_postcode` varchar(255) DEFAULT NULL,
  `ship_country` varchar(255) DEFAULT NULL,
  `ship_phone` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `total` decimal(8,2) NOT NULL,
  `vat` decimal(8,2) NOT NULL,
  `payable` decimal(8,2) NOT NULL,
  `cus_details` varchar(500) NOT NULL,
  `ship_details` varchar(500) NOT NULL,
  `tran_id` varchar(100) NOT NULL,
  `val_id` varchar(100) NOT NULL DEFAULT '0',
  `delivery_status` enum('Pending','Processing','Shipped','Delivered','Cancelled') NOT NULL,
  `payment_status` enum('Pending','Success','Fail','Cancel') NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_products`
--

CREATE TABLE `invoice_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quantity` varchar(50) NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `size` varchar(255) DEFAULT NULL,
  `color` varchar(255) DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `invoice_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
(4, '2026_04_30_181746_create_customer_profiles_table', 1),
(5, '2026_04_30_181813_create_brands_table', 1),
(6, '2026_04_30_181840_create_categories_table', 1),
(7, '2026_04_30_181933_create_products_table', 1),
(8, '2026_04_30_181948_create_product_details_table', 1),
(9, '2026_04_30_182017_create_sliders_table', 1),
(10, '2026_04_30_182035_create_wishlists_table', 1),
(11, '2026_05_02_041718_create_invoices_table', 1),
(12, '2026_05_02_043738_create_invoice_products_table', 1),
(13, '2026_05_02_043812_create_product_reviews_table', 1),
(14, '2026_05_02_043953_create_SSLcommerz_credentials_table', 1);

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
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `short_des` varchar(500) NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `is_discount` tinyint(1) NOT NULL DEFAULT 0,
  `discount_price` decimal(8,2) DEFAULT NULL,
  `image` varchar(200) NOT NULL,
  `in_stock` tinyint(1) NOT NULL DEFAULT 1,
  `stock` int(11) NOT NULL DEFAULT 0,
  `star` double NOT NULL DEFAULT 0,
  `remark` enum('popular','new','top','special','trending','regular') NOT NULL DEFAULT 'regular',
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `brand_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `title`, `short_des`, `price`, `is_discount`, `discount_price`, `image`, `in_stock`, `stock`, `star`, `remark`, `category_id`, `brand_id`, `created_at`, `updated_at`) VALUES
(1, 'Apple iphone 17e', 'The iPhone 17e Smart Phone features a 6.1-inch Super Retina XDR OLED display with 2532-by-1170 resolution at 460 ppi.', 230000.00, 0, NULL, 'http://localhost:8000/shared/images/17790428685788.webp', 1, 50, 0, 'new', 1, 3, '2026-05-17 12:34:37', '2026-05-17 12:34:37'),
(2, 'Samsung RT65K7058BS/D2 620L Black Twin Top Refrigerator', 'The Samsung RT65K7058BS/D2 620L Black Twin Top Refrigerator is a large-capacity, premium refrigerator designed for modern households that require efficiency, style, and convenience.', 65000.00, 0, NULL, 'http://localhost:8000/shared/images/17790438756687.webp', 1, 50, 0, 'regular', 3, 2, '2026-05-17 12:51:15', '2026-05-17 12:51:15'),
(3, 'Kelvinator 1.5 Ton|Rotary Compressor| Split Type AC', 'Rated Power supply 1Ph / 220-240V/50Hz, Capacity (btu/h)\r\n18000\r\nCapacity (W)\r\n5200\r\nInput (W)\r\n1690\r\nRated current (A)\r\n7.8', 900000.00, 1, 10.00, 'http://localhost:8000/shared/images/17791193509053.webp', 1, 20, 0, 'special', 3, 11, '2026-05-18 09:49:10', '2026-05-19 09:38:57');

-- --------------------------------------------------------

--
-- Table structure for table `product_details`
--

CREATE TABLE `product_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `img1` varchar(200) DEFAULT NULL,
  `img2` varchar(200) DEFAULT NULL,
  `img3` varchar(200) DEFAULT NULL,
  `img4` varchar(200) DEFAULT NULL,
  `description` longtext NOT NULL,
  `color` varchar(200) DEFAULT NULL,
  `size` varchar(200) DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_details`
--

INSERT INTO `product_details` (`id`, `img1`, `img2`, `img3`, `img4`, `description`, `color`, `size`, `product_id`, `created_at`, `updated_at`) VALUES
(1, 'http://localhost:8000/shared/images/17790428771270.jpg', 'http://localhost:8000/shared/images/17790428772749.webp', 'http://localhost:8000/shared/images/17790428776934.webp', 'http://localhost:8000/shared/images/17790428777282.png', 'The iPhone 17e Smart Phone features a 6.1-inch Super Retina XDR OLED display with 2532-by-1170 resolution at 460 ppi. The HDR screen delivers a 2,000,000:1 contrast ratio and up to 1200 nits peak brightness for vivid clarity. True Tone, Wide color P3, and Haptic Touch enhance daily viewing and interaction. A fingerprint-resistant oleophobic coating and anti-reflective layer improve usability in bright Bangladesh sunlight. The display supports multiple languages and characters simultaneously for global communication.', 'Black, White, Soft Pink', '146.7 x 71.5 x 7.8 mm', 1, '2026-05-17 12:34:37', '2026-05-17 12:34:37'),
(2, 'http://localhost:8000/shared/images/17790438755482.webp', 'http://localhost:8000/shared/images/17790438753821.webp', 'http://localhost:8000/shared/images/17790438758392.webp', 'http://localhost:8000/shared/images/17790438757585.webp', 'The Samsung RT65K7058BS/D2 620L Black Twin Top Refrigerator is a large-capacity, premium refrigerator designed for modern households that require efficiency, style, and convenience. With a massive 620-liter storage capacity and a sleek black finish, it ensures your food stays fresh longer while giving your kitchen a contemporary, luxurious look. This refrigerator is ideal for large families in Bangladesh who want spacious storage, advanced technology, and reliable performance in one appliance.', 'Black, White, Soft Pink', '836 x 1862 x 788mm', 2, '2026-05-17 12:51:15', '2026-05-17 12:51:15'),
(3, 'http://localhost:8000/shared/images/17791193508220.webp', 'http://localhost:8000/shared/images/17791193509174.webp', 'http://localhost:8000/shared/images/17791193502374.webp', 'http://localhost:8000/shared/images/17791193502722.webp', 'ated Power supply\r\n1Ph / 220-240V/50Hz\r\nWorkable Power supply\r\n1Ph / 165-260V/50Hz\r\nCooling\r\nCapacity (btu/h)\r\n18000\r\nCapacity (W)\r\n5200\r\nInput (W)\r\n1690\r\nRated current (A)\r\n7.8\r\nMax. input consumption (W)\r\n2500\r\nMax. current (A)\r\n11.6\r\nCompressor\r\nType\r\nRotary\r\nIndoor Unit\r\nIndoor Coil\r\nFin material\r\n hydrophilic\r\nTube outside dia.and material\r\nφ7mm, inner Grooved\r\nUnit dimension (W*H*D)\r\n\r\n910×295×205\r\nOutdoor unit\r\nOutdoor coil\r\nFin material\r\nGolden& hydrophilic\r\nTube outside dia.and material\r\nφ7mm, Inner Grooved\r\nUnit dimension (W*H*D) (mm)\r\n\r\n800×305×550\r\n\r\nCondenser Layer\r\nSingle & Double\r\nRefrigerant type\r\n\r\nR410A', 'Black, White, Soft Pink', '800×305×550', 3, '2026-05-18 09:49:10', '2026-05-18 09:49:10');

-- --------------------------------------------------------

--
-- Table structure for table `product_reviews`
--

CREATE TABLE `product_reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `description` varchar(1000) NOT NULL,
  `rating` int(11) NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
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
('As7w28qWUkVkPgmPfEYlrihcDod56o592fE9tAbl', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHVLVFV1aU5xWDFiRFVWdnJ4MEJLbXJYTFZKT3ZRS1k4T0ZrVW9rRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9icmFuZHMiO3M6NToicm91dGUiO3M6MTI6ImJyYW5kcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1779206369),
('KGFerBFRGziaUbBbPzd2QO5LwAGm4WjeRbLfRo0P', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUm5LcFpIdDNrdVQ0NUpmNUt5a1ZhZWQyd1ZCRTVERG1TVnNHTEw0ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jYXRlZ29yaWVzIjtzOjU6InJvdXRlIjtzOjE2OiJjYXRlZ29yaWVzLmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1779202888);

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(200) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`id`, `image`, `active`, `created_at`, `updated_at`) VALUES
(1, 'http://localhost:8000/shared/images/1778778970.jpg', 1, '2026-05-11 13:40:39', '2026-05-14 11:16:10'),
(2, 'http://localhost:8000/shared/images/1778528457.png', 1, '2026-05-11 13:40:57', '2026-05-11 13:40:57'),
(3, 'http://localhost:8000/shared/images/1778603164.jpg', 1, '2026-05-12 10:26:05', '2026-05-12 10:26:05');

-- --------------------------------------------------------

--
-- Table structure for table `sslcommerz_credentials`
--

CREATE TABLE `sslcommerz_credentials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `store_id` varchar(255) DEFAULT NULL,
  `store_password` varchar(255) DEFAULT NULL,
  `currency` varchar(255) DEFAULT NULL,
  `success_url` varchar(255) DEFAULT NULL,
  `fail_url` varchar(255) DEFAULT NULL,
  `cancel_url` varchar(255) DEFAULT NULL,
  `ipn_url` varchar(255) DEFAULT NULL,
  `init_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sslcommerz_credentials`
--

INSERT INTO `sslcommerz_credentials` (`id`, `store_id`, `store_password`, `currency`, `success_url`, `fail_url`, `cancel_url`, `ipn_url`, `init_url`, `created_at`, `updated_at`) VALUES
(1, 'your_store_id', 'your_store_password', 'BDT', 'http://localhost:8000/success', 'http://localhost:8000/fail', 'http://localhost:8000/cancel', 'http://localhost:8000/ipn', 'https://sandbox.sslcommerz.com/gwprocess/v4/api.php', '2026-05-09 00:16:14', '2026-05-09 06:27:54');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `otp` text DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user','editor') NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `otp`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin@gmail.com', NULL, '$2y$12$FIyzizCML9ccwFo8n56CxOG8UvHVQ07ZAIz0nCMP86wi37b86g9Ky', 'admin', NULL, '2026-05-09 06:38:06', '2026-05-09 06:38:06');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer_profiles`
--
ALTER TABLE `customer_profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_profiles_user_id_foreign` (`user_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoices_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `invoice_products`
--
ALTER TABLE `invoice_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_products_product_id_foreign` (`product_id`),
  ADD KEY `invoice_products_invoice_id_foreign` (`invoice_id`);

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
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`);

--
-- Indexes for table `product_details`
--
ALTER TABLE `product_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_details_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_reviews_product_id_customer_id_unique` (`product_id`,`customer_id`),
  ADD KEY `product_reviews_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sslcommerz_credentials`
--
ALTER TABLE `sslcommerz_credentials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wishlists_product_id_foreign` (`product_id`),
  ADD KEY `wishlists_customer_id_foreign` (`customer_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `customer_profiles`
--
ALTER TABLE `customer_profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoice_products`
--
ALTER TABLE `invoice_products`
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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `product_details`
--
ALTER TABLE `product_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `product_reviews`
--
ALTER TABLE `product_reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `sslcommerz_credentials`
--
ALTER TABLE `sslcommerz_credentials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `customer_profiles`
--
ALTER TABLE `customer_profiles`
  ADD CONSTRAINT `customer_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customer_profiles` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `invoice_products`
--
ALTER TABLE `invoice_products`
  ADD CONSTRAINT `invoice_products_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `product_details`
--
ALTER TABLE `product_details`
  ADD CONSTRAINT `product_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD CONSTRAINT `product_reviews_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customer_profiles` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `product_reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customer_profiles` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `wishlists_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
