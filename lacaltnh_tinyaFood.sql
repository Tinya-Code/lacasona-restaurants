-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 19-12-2026 a las 00:16:49
-- Versión del servidor: 11.4.14-MariaDB-cll-lve-log
-- Versión de PHP: 8.4.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `lacaltnh_tinyaFood`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `banners`
--

CREATE TABLE `banners` (
  `id` char(36) NOT NULL DEFAULT uuid(),
  `restaurant_id` char(36) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `image_url` varchar(500) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `banners`
--

INSERT INTO `banners` (`id`, `restaurant_id`, `title`, `image_url`, `is_active`, `created_at`, `updated_at`) VALUES
('cd392143-85fb-4650-bef3-34e0fd4d5c10', '00000000-0000-0000-0000-000000000001', 'Lunes de alitas ', 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1796520847/banners/pbsmfo0jiihn6nmgv55z.jpg', 1, '2026-12-05 20:34:08', '2026-12-05 20:34:08'),
('dcb1d32c-8218-4fb8-93e7-276f7031aebf', '00000000-0000-0000-0000-000000000001', 'Jueves de pollito a la brasa', 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1796520491/banners/tekahinbxd2rludk18hd.jpg', 1, '2026-07-23 13:17:24', '2026-12-05 20:33:01'),
('edf966f9-1df5-438b-88aa-f882102d85f0', '00000000-0000-0000-0000-000000000001', 'Combos con chaufa ', 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1796520456/banners/u1ihldka4h9jtx3a8ghu.jpg', 1, '2026-10-11 12:58:40', '2026-12-05 20:33:18'),
('fd78bab8-43d7-45ec-8696-8ca173ab4089', '00000000-0000-0000-0000-000000000001', 'OFERTAS FAMILIARES ', 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1796520730/banners/grpeh40ztnsmnycaybkl.jpg', 1, '2026-07-19 22:04:26', '2026-12-05 20:32:44');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categories`
--

CREATE TABLE `categories` (
  `id` char(36) NOT NULL DEFAULT uuid(),
  `restaurant_id` char(36) NOT NULL,
  `block_id` char(36) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `categories`
--

INSERT INTO `categories` (`id`, `restaurant_id`, `block_id`, `name`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
('0d996d6b-0572-447e-bbd1-11f91efbde23', '00000000-0000-0000-0000-000000000001', 'block-3', 'Broster', NULL, 1, '2026-07-16 03:47:28', '2026-07-16 03:47:28'),
('16f70288-158c-4b3c-820d-41f576d05fd5', '00000000-0000-0000-0000-000000000001', 'block-2', 'Combinaciones', NULL, 1, '2026-07-16 03:45:42', '2026-07-16 03:45:42'),
('263f23e1-7753-42ec-a65b-8f667f1ea391', '00000000-0000-0000-0000-000000000001', 'block-7', 'Gaseosas', NULL, 1, '2026-07-16 05:30:54', '2026-07-16 05:30:54'),
('3473f7bc-7117-4853-8729-eb840bdf4650', '00000000-0000-0000-0000-000000000001', 'block-4', 'Alitas', NULL, 1, '2026-07-16 03:48:31', '2026-07-16 03:48:31'),
('4eab156f-921c-4fbe-9d20-ea54bb56b5eb', '00000000-0000-0000-0000-000000000001', 'block-1', 'Pollos a la Brasa', NULL, 1, '2026-07-16 03:44:50', '2026-07-16 03:44:50'),
('6e56e884-99d6-483a-9324-749e612d448d', '00000000-0000-0000-0000-000000000001', 'block-3', 'Chifa', NULL, 1, '2026-07-16 03:47:50', '2026-07-16 03:47:50'),
('6f95bacc-c38a-427f-9a5d-ce7586ac5810', '00000000-0000-0000-0000-000000000001', 'block-7', 'Bebidas Calientes', NULL, 1, '2026-07-16 05:31:21', '2026-07-16 05:31:21'),
('a0f058f9-1e71-4e4b-924c-02e043393a99', '00000000-0000-0000-0000-000000000001', 'block-6', 'Cocteles Clasicos', NULL, 1, '2026-07-16 03:52:02', '2026-07-18 18:07:09'),
('ac9dc222-89a1-4ee8-b0a2-d5baa497ae7e', '00000000-0000-0000-0000-000000000001', 'block-7', 'Bebidas', NULL, 1, '2026-07-16 03:52:26', '2026-07-16 03:52:26'),
('cat-0000-0000-0000-000000000001', '00000000-0000-0000-0000-000000000001', 'blk-0001', 'Parrillas', 'Carnes a la parrilla', 0, '2026-07-14 00:12:48', '2026-07-16 03:44:02'),
('cat-0000-0000-0000-000000000002', '00000000-0000-0000-0000-000000000001', 'blk-0001', 'Pollos', 'Pollos asados y fritos', 0, '2026-07-14 00:12:48', '2026-07-16 03:44:00'),
('cat-0000-0000-0000-000000000003', '00000000-0000-0000-0000-000000000001', 'blk-0001', 'Hamburguesas', 'Hamburguesas artesanales', 0, '2026-07-14 00:12:48', '2026-07-16 03:43:57'),
('cat-0000-0000-0000-000000000004', '00000000-0000-0000-0000-000000000001', 'blk-0001', 'Bebidas', 'Bebidas frias y calientes', 0, '2026-07-14 00:12:48', '2026-07-16 03:43:55'),
('cat-0000-0000-0000-000000000005', '00000000-0000-0000-0000-000000000001', 'blk-0001', 'Postres', 'Postres y dulces', 0, '2026-07-14 00:12:48', '2026-07-16 03:43:53'),
('cat-0000-0000-0000-000000000006', '00000000-0000-0000-0000-000000000001', 'blk-0001', 'Combinados', 'Platos combinados', 0, '2026-07-14 00:12:48', '2026-07-16 03:43:51'),
('e97e46ab-dc71-4335-8b3b-570e17d5d8de', '00000000-0000-0000-0000-000000000001', 'block-5', 'Salchipapas', NULL, 1, '2026-07-16 03:50:40', '2026-07-16 03:50:40');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `combos`
--

CREATE TABLE `combos` (
  `id` int(11) NOT NULL,
  `restaurant_id` char(36) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image_url` varchar(500) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `combos`
--

INSERT INTO `combos` (`id`, `restaurant_id`, `name`, `description`, `image_url`, `price`, `is_active`, `created_at`, `updated_at`) VALUES
(1, '00000000-0000-0000-0000-000000000001', 'Combo para 5', '1 pollo y 1/4 + porción de papas fritas + ensalada + Inca Kola 1.5 lt.', 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784489241/combos/mc6wirr6uxhjsrgr7qta.png', 72.00, 1, '2026-07-16 05:14:26', '2026-12-05 20:42:01'),
(2, '00000000-0000-0000-0000-000000000001', 'Combo para 6', '1 pollo y 1/2 + porción de papas + ensalada familiar + Inca Kola 1.5 lt.', 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784823634/combos/wvc8wg6m9saimiqekvf0.png', 82.00, 1, '2026-07-16 05:15:05', '2026-12-05 20:42:08'),
(3, '00000000-0000-0000-0000-000000000001', 'Mostro Familiar', '1 pollo + arroz chaufa familiar + porción de papas + ensalada + Inca Kola 1.5 lt', 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784825596/combos/ryamtp9as5d2hiheozzi.png', 75.00, 1, '2026-07-16 05:16:04', '2026-12-05 20:42:16');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gallery`
--

CREATE TABLE `gallery` (
  `id` int(11) NOT NULL,
  `restaurant_id` char(36) NOT NULL,
  `title` varchar(255) NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `gallery`
--

INSERT INTO `gallery` (`id`, `restaurant_id`, `title`, `image_url`, `description`, `created_at`, `updated_at`) VALUES
(5, '00000000-0000-0000-0000-000000000001', 'Polleria La Casona', 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784192688/gallery/u7w7vumjcsxzm3hobrti.jpg', NULL, '2026-07-16 05:04:49', '2026-07-16 05:10:59'),
(7, '00000000-0000-0000-0000-000000000001', 'Polleria La Casona', 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784193112/gallery/iiptu4cepxrtuwiytmfy.jpg', NULL, '2026-07-16 05:11:53', '2026-07-16 05:11:53'),
(8, '00000000-0000-0000-0000-000000000001', 'Polleria La Casona', 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784193123/gallery/dz7h1ddq6ovcqvqtk9h3.jpg', NULL, '2026-07-16 05:12:05', '2026-07-16 05:12:05'),
(12, '00000000-0000-0000-0000-000000000001', 'Alitas', 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1791737981/gallery/fo3r7jkokw1hgxazdriz.jpg', NULL, '2026-10-11 12:59:41', '2026-10-11 12:59:41');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `price_ranges`
--

CREATE TABLE `price_ranges` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `bonus` varchar(255) DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `price_ranges`
--

INSERT INTO `price_ranges` (`id`, `product_id`, `quantity`, `unit`, `price`, `bonus`, `is_default`, `created_at`, `updated_at`) VALUES
(13, 15, 6.00, 'unidad', 19.00, 'Porción de papas nativas', 0, '2026-07-16 05:23:29', '2026-12-05 13:50:53'),
(14, 15, 12.00, 'unidad', 34.00, 'porción de papas nativas', 0, '2026-07-16 05:25:19', '2026-12-05 13:50:53'),
(15, 15, 18.00, 'unidad', 50.00, 'porción de papas nativas', 0, '2026-07-16 05:25:19', '2026-12-05 13:50:53'),
(18, 19, 6.00, 'unidad', 19.00, 'papas fritas', 0, '2026-07-16 23:50:29', '2026-12-05 13:51:46'),
(19, 19, 12.00, 'unidad', 34.00, 'papas fritas', 0, '2026-07-16 23:50:29', '2026-12-05 13:51:46'),
(20, 19, 18.00, 'unidad', 50.00, 'papas fritas', 0, '2026-07-16 23:50:29', '2026-12-05 13:51:46'),
(21, 20, 6.00, 'unidad', 19.00, 'papas fritas', 0, '2026-07-16 23:58:15', '2026-12-05 13:59:06'),
(22, 20, 12.00, 'unidad', 34.00, 'papas fritas', 0, '2026-07-16 23:58:15', '2026-12-05 13:59:06'),
(23, 20, 18.00, 'unidad', 50.00, 'papas fritas', 0, '2026-07-16 23:58:15', '2026-12-05 13:59:06'),
(24, 21, 6.00, 'unidad', 19.00, 'papas fritas', 0, '2026-07-17 00:01:13', '2026-12-05 13:58:32'),
(25, 21, 12.00, 'unidad', 34.00, 'papas fritas', 0, '2026-07-17 00:01:13', '2026-12-05 13:58:32'),
(26, 21, 18.00, 'unidad', 50.00, 'papas fritas', 0, '2026-07-17 00:01:13', '2026-12-05 13:58:32'),
(27, 22, 6.00, 'unidad', 19.00, 'papas fritas', 0, '2026-07-17 00:02:57', '2026-12-05 13:58:59'),
(28, 22, 12.00, 'unidad', 34.00, 'papas fritas', 0, '2026-07-17 00:02:57', '2026-12-05 13:58:59'),
(29, 22, 18.00, 'unidad', 50.00, 'papas fritas', 0, '2026-07-17 00:02:57', '2026-12-05 13:58:59'),
(30, 23, 6.00, 'unidad', 19.00, 'papas fritas', 0, '2026-07-17 00:06:26', '2026-12-05 13:59:34'),
(31, 23, 12.00, 'unidad', 34.00, 'papas fritas', 0, '2026-07-17 00:06:26', '2026-12-05 13:59:34'),
(32, 23, 18.00, 'unidad', 50.00, 'papas fritas', 0, '2026-07-17 00:06:26', '2026-12-05 13:59:34'),
(33, 66, 1.00, 'jarra', 12.00, NULL, 0, '2026-07-17 01:59:19', '2026-07-17 22:16:54'),
(34, 66, 1.00, '1/2 jarra', 8.00, NULL, 0, '2026-07-17 01:59:19', '2026-07-17 22:16:54'),
(35, 67, 1.00, '1 litro', 14.00, NULL, 0, '2026-07-17 05:03:54', '2026-12-05 20:53:50'),
(36, 67, 1.00, '1/2 jarra', 8.00, NULL, 0, '2026-07-17 05:03:54', '2026-12-05 20:53:50'),
(37, 68, 1.00, 'jarra', 14.00, NULL, 0, '2026-07-17 05:05:03', '2026-07-17 22:32:12'),
(38, 68, 1.00, '1/2 jarra', 8.00, NULL, 0, '2026-07-17 05:05:03', '2026-07-17 22:32:12'),
(39, 69, 1.00, 'jarra', 14.00, NULL, 0, '2026-07-17 05:05:57', '2026-07-17 22:29:09'),
(40, 69, 1.00, '1/2 jarra', 8.00, NULL, 0, '2026-07-17 05:05:57', '2026-07-17 22:29:09'),
(41, 70, 1.00, 'jarra', 12.00, NULL, 0, '2026-07-17 05:06:53', '2026-07-17 21:51:38'),
(42, 70, 1.00, '1/2 jarra', 7.00, NULL, 0, '2026-07-17 05:06:53', '2026-07-17 21:51:38'),
(43, 71, 1.00, 'jarra', 14.00, NULL, 0, '2026-07-17 05:07:36', '2026-07-17 22:26:26'),
(44, 71, 1.00, '1/2 jarra', 8.00, NULL, 0, '2026-07-17 05:07:36', '2026-07-17 22:26:26'),
(45, 72, 1.00, 'jarra', 13.00, NULL, 0, '2026-07-17 05:08:37', '2026-07-17 14:36:29'),
(46, 72, 1.00, '1/2 jarra', 8.00, NULL, 0, '2026-07-17 05:08:37', '2026-07-17 14:36:29'),
(47, 73, 1.00, 'jarra', 14.00, NULL, 0, '2026-07-17 05:10:03', '2026-07-17 22:32:30'),
(48, 73, 1.00, '1/2 jarra', 8.00, NULL, 0, '2026-07-17 05:10:03', '2026-07-17 22:32:30'),
(49, 74, 1.00, 'jarra', 16.00, NULL, 0, '2026-07-17 05:10:55', '2026-07-17 22:23:46'),
(50, 74, 1.00, '1/2 jarra', 9.00, NULL, 0, '2026-07-17 05:10:55', '2026-07-17 22:23:46'),
(51, 80, 1.00, 'unidad', 8.00, NULL, 0, '2026-07-17 20:52:54', '2026-07-17 20:52:54'),
(52, 81, 1.00, 'unidad', 8.00, NULL, 0, '2026-07-17 20:54:18', '2026-07-17 20:54:18');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `restaurant_id` char(36) NOT NULL,
  `category_id` char(36) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_recommended` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `products`
--

INSERT INTO `products` (`id`, `restaurant_id`, `category_id`, `name`, `description`, `price`, `image_url`, `is_active`, `created_at`, `updated_at`, `is_recommended`) VALUES
(12, '00000000-0000-0000-0000-000000000001', '4eab156f-921c-4fbe-9d20-ea54bb56b5eb', 'Cuarto Casona', '1/4 de pollo + papas fritas + ensalada + crema', 18.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784873250/tinyafood/xkyaehyo99xnzallsuaz.png', 1, '2026-07-16 03:54:26', '2026-12-05 13:49:50', 1),
(13, '00000000-0000-0000-0000-000000000001', '4eab156f-921c-4fbe-9d20-ea54bb56b5eb', 'Medio Casona', '1/2 pollo + papas fritas + ensalada + crema', 33.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784822646/tinyafood/rmuy1zxasnhxdjwjynxr.png', 1, '2026-07-16 03:56:28', '2026-12-05 13:50:06', 0),
(14, '00000000-0000-0000-0000-000000000001', '4eab156f-921c-4fbe-9d20-ea54bb56b5eb', 'Clásico Casona', '1 pollo + papas fritas + ensalada + crema', 58.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784819990/tinyafood/vfqf3exkwl7qnvqtmyd6.png', 1, '2026-07-16 04:00:37', '2026-12-05 13:50:15', 0),
(15, '00000000-0000-0000-0000-000000000001', '3473f7bc-7117-4853-8729-eb840bdf4650', 'Alitas Broster', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784280579/tinyafood/kzphdqclxfrj7f9zfkkr.png', 1, '2026-07-16 05:23:29', '2026-12-05 13:50:53', 0),
(17, '00000000-0000-0000-0000-000000000001', '263f23e1-7753-42ec-a65b-8f667f1ea391', 'Inca Kola Personal', '', 4.50, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784311806/tinyafood/xqfn4ji78l32gaatq7cg.png', 1, '2026-07-16 05:33:02', '2026-12-05 13:51:17', 1),
(18, '00000000-0000-0000-0000-000000000001', '16f70288-158c-4b3c-820d-41f576d05fd5', 'Mostro', '1/4 de pollo + papas + porción de chaufa + ensalada', 20.90, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784274444/tinyafood/nvnlwmy2acjpm6eqjcct.png', 1, '2026-07-16 20:00:14', '2026-12-05 13:51:05', 1),
(19, '00000000-0000-0000-0000-000000000001', '3473f7bc-7117-4853-8729-eb840bdf4650', 'Alitas Acevichadas', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784280064/tinyafood/fwgo8wet9v56tx9ecayn.png', 1, '2026-07-16 23:50:29', '2026-12-05 13:51:46', 1),
(20, '00000000-0000-0000-0000-000000000001', '3473f7bc-7117-4853-8729-eb840bdf4650', 'Alitas Bufalo', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784281032/tinyafood/fdrfzprsduhji7k9ay3m.png', 1, '2026-07-16 23:58:15', '2026-12-05 13:59:06', 0),
(21, '00000000-0000-0000-0000-000000000001', '3473f7bc-7117-4853-8729-eb840bdf4650', 'Alitas BBQ', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784280374/tinyafood/i7pp6lj8sb5bfbqjx8dc.png', 1, '2026-07-17 00:01:13', '2026-12-05 13:58:32', 0),
(22, '00000000-0000-0000-0000-000000000001', '3473f7bc-7117-4853-8729-eb840bdf4650', 'Alitas Maracuyá', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784281056/tinyafood/yh18sxsjc0ple2hwb6qy.png', 1, '2026-07-17 00:02:57', '2026-12-05 13:58:59', 0),
(23, '00000000-0000-0000-0000-000000000001', '3473f7bc-7117-4853-8729-eb840bdf4650', 'Alitas Kola Wing', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784281091/tinyafood/rt6srwxpi6zlbmnt5vi6.png', 1, '2026-07-17 00:06:26', '2026-12-05 13:59:34', 0),
(24, '00000000-0000-0000-0000-000000000001', 'e97e46ab-dc71-4335-8b3b-570e17d5d8de', 'Salchipapa Clásica', 'Porción de papas + hot dog ahumado + cremas', 12.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784313280/tinyafood/xhnrh2i6a5a6a7ir3rvo.png', 1, '2026-07-17 00:18:52', '2026-12-05 20:47:58', 0),
(25, '00000000-0000-0000-0000-000000000001', 'e97e46ab-dc71-4335-8b3b-570e17d5d8de', 'Salchipapa Especial', 'Porción de papas + hot dog ahumado + huevo frito + cremas', 14.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784313304/tinyafood/z1ovptuojnrhsc4zillt.png', 1, '2026-07-17 00:29:22', '2026-12-05 20:50:19', 0),
(26, '00000000-0000-0000-0000-000000000001', 'e97e46ab-dc71-4335-8b3b-570e17d5d8de', 'Salchipapa a lo Pobre', 'Porción de papas + hot dog + huevo frito + plátano frito + cremas', 16.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784313329/tinyafood/obpjqeae55wziuinwmlz.png', 1, '2026-07-17 00:38:15', '2026-12-05 20:50:42', 0),
(27, '00000000-0000-0000-0000-000000000001', 'e97e46ab-dc71-4335-8b3b-570e17d5d8de', 'Salchipapa Casona', 'Porción de papas + hot dog ahumado + huevo frito + plátano frito + cremas', 18.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784313367/tinyafood/ectmgr9gkma0u29knq92.png', 1, '2026-07-17 00:43:17', '2026-12-05 20:50:54', 0),
(29, '00000000-0000-0000-0000-000000000001', '4eab156f-921c-4fbe-9d20-ea54bb56b5eb', 'Clásico Casona + Bebida', '1 pollo + papas fritas + ensalada + jarra de bebida o Inca Kola 1 Lt.', 65.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784820272/tinyafood/cg6nrkhzjmyobzhkcuxj.png', 1, '2026-07-17 01:05:26', '2026-12-05 20:46:36', 1),
(30, '00000000-0000-0000-0000-000000000001', '16f70288-158c-4b3c-820d-41f576d05fd5', 'Salchibrasa', '1/4 de pollo + papas fritas + hot dog ahumado + ensalada', 20.90, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784862238/tinyafood/qdlny6hrkrrmjc4ql15e.png', 1, '2026-07-17 01:07:15', '2026-12-05 20:43:00', 0),
(31, '00000000-0000-0000-0000-000000000001', '16f70288-158c-4b3c-820d-41f576d05fd5', 'A lo Pobre', '1/4 de pollo + papas + huevo frito + plátano frito + ensalada', 20.90, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784821566/tinyafood/t06rrzfh7c850yzrtnuq.png', 1, '2026-07-17 01:11:47', '2026-12-05 20:42:36', 0),
(32, '00000000-0000-0000-0000-000000000001', '16f70288-158c-4b3c-820d-41f576d05fd5', 'Mostrito', '1/8 de pollo + papas + porción de chaufa + ensalada (a partir de 2 platos)', 14.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784822113/tinyafood/aueqmepj6fl2oqtfgmyq.png', 1, '2026-07-17 01:12:35', '2026-12-05 20:43:16', 0),
(33, '00000000-0000-0000-0000-000000000001', '0d996d6b-0572-447e-bbd1-11f91efbde23', 'Combo Individual', '1 presa + papas + ensalada y cremas (pecho-ala-pierna-entrepierna?', 13.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784864452/tinyafood/icsvxa9w8pcvgizp92xx.png', 1, '2026-07-17 01:15:25', '2026-12-05 20:47:13', 0),
(34, '00000000-0000-0000-0000-000000000001', '0d996d6b-0572-447e-bbd1-11f91efbde23', 'Combo Duo', '2 presas + papas + ensalada + arroz blanco y cremas', 20.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784870399/tinyafood/z3zxbnn3f4uj1oauzwjr.png', 1, '2026-07-17 01:16:07', '2026-12-05 20:48:34', 0),
(35, '00000000-0000-0000-0000-000000000001', '0d996d6b-0572-447e-bbd1-11f91efbde23', 'Salchi Broster', '1 presa de broster + papas + hot dog + ensalada y cremas', 17.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784867925/tinyafood/pnsuuwu64sjzljwwdkym.png', 1, '2026-07-17 01:16:49', '2026-12-05 20:51:10', 0),
(36, '00000000-0000-0000-0000-000000000001', '0d996d6b-0572-447e-bbd1-11f91efbde23', 'Broaster Mostro', '1/4 broster + papas + ensalada + chaufa y cremas', 19.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784268746/tinyafood/rc2xbmj2az40xtlnkehg.png', 0, '2026-07-17 01:17:25', '2026-12-05 20:52:15', 0),
(37, '00000000-0000-0000-0000-000000000001', '0d996d6b-0572-447e-bbd1-11f91efbde23', 'Broaster Mostrito', '1 presa de broster + papas + ensalada + chaufa y cremas (pecho-ala-pierna-entrepierna)', 17.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784268883/tinyafood/aduigx7flgmrtlkicpcr.png', 1, '2026-07-17 01:17:52', '2026-12-05 20:49:31', 0),
(38, '00000000-0000-0000-0000-000000000001', '6e56e884-99d6-483a-9324-749e612d448d', 'Arroz Chaufa', '', 13.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784825755/tinyafood/hp0ycw1zfhprte4qcggn.png', 1, '2026-07-17 01:19:12', '2026-12-05 20:49:48', 0),
(39, '00000000-0000-0000-0000-000000000001', '6e56e884-99d6-483a-9324-749e612d448d', 'Aeropuerto', '', 15.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784826249/tinyafood/ke36b3ij9w6bj5jdfbsk.png', 1, '2026-07-17 01:19:30', '2026-12-05 20:50:06', 0),
(40, '00000000-0000-0000-0000-000000000001', '6e56e884-99d6-483a-9324-749e612d448d', 'Arroz Chaufa Compartido', '', 20.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784825771/tinyafood/h7m0nnbu83jikioentp6.png', 0, '2026-07-17 01:19:51', '2026-12-05 20:51:46', 0),
(41, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Mojito de fresa', '', 15.00, NULL, 1, '2026-07-17 01:28:23', '2026-07-17 01:28:23', 0),
(43, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Pisco Sour', '', 14.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784570231/tinyafood/ood6v2h8vpkd8actgqbw.png', 1, '2026-07-17 01:37:30', '2026-07-24 02:11:32', 1),
(44, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Maracuyá sour', '', 15.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784909790/tinyafood/m1apf1msdtnidr3sgchi.png', 1, '2026-07-17 01:37:55', '2026-07-24 12:16:31', 0),
(45, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Algarrobina', '', 15.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784569282/tinyafood/ws4wrqlih4lwafbyrins.png', 1, '2026-07-17 01:38:16', '2026-07-20 13:41:24', 0),
(47, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Chilcano', '', 12.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784570322/tinyafood/fou0djhzsfffdrcojoax.png', 1, '2026-07-17 01:39:06', '2026-07-20 13:58:43', 0),
(48, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Machu Picchu', '', 15.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784614401/tinyafood/su2xbvdk8svw7ob2clez.png', 1, '2026-07-17 01:39:24', '2026-07-21 02:13:23', 0),
(50, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Limonada de Hierba Luisa', 'Sin alcohol', 10.00, NULL, 1, '2026-07-17 01:40:32', '2026-07-17 05:16:52', 0),
(51, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Piña colada', 'Sin alcohol', 12.00, NULL, 1, '2026-07-17 01:41:27', '2026-07-17 01:41:27', 0),
(52, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Biblia', 'Piña, crema de coco y limón. (Sin alcohol)', 12.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784569262/tinyafood/ibr4a5hasjl93w0cn2ca.png', 1, '2026-07-17 01:43:22', '2026-07-20 13:41:03', 0),
(53, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Copa de Sangría', 'Vino tinto, frutas frescas y jugo de frutas.', 12.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784909064/tinyafood/d0ucxhrods8ts8xfbwh8.png', 1, '2026-07-17 01:47:57', '2026-07-24 12:04:27', 0),
(54, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Jarra de Sangría', 'Vino tinto, frutas frescas y jugo de frutas.', 35.00, NULL, 1, '2026-07-17 01:48:51', '2026-07-17 01:48:51', 0),
(55, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Santiago Queirolo', '', 35.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784566951/tinyafood/gx0rkzhz9xpobwq0trgi.png', 1, '2026-07-17 01:49:53', '2026-07-21 02:40:43', 0),
(59, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Piscina', '', 15.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784910476/tinyafood/ro2k8zosjk2epexbmuch.png', 1, '2026-07-17 01:51:33', '2026-07-24 12:27:58', 0),
(60, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Perfecto amor', '', 15.00, NULL, 1, '2026-07-17 01:52:31', '2026-07-17 01:52:31', 0),
(61, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Daiquiri de durazno', '', 15.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784820798/tinyafood/hovaokewt9wjr20wa5py.png', 1, '2026-07-17 01:53:33', '2026-07-23 11:33:20', 0),
(62, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Daiquiri de fresa', '', 15.00, NULL, 1, '2026-07-17 01:53:54', '2026-07-17 01:53:54', 0),
(63, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Cuba libre', '', 12.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784909530/tinyafood/ewyapiscvzcilq4dhaeb.png', 1, '2026-07-17 01:54:12', '2026-07-24 12:12:11', 0),
(64, '00000000-0000-0000-0000-000000000001', 'a0f058f9-1e71-4e4b-924c-02e043393a99', 'Mojito Clásico', 'Ron', 12.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784910960/tinyafood/ulxfyhmixtucdzwq3kdt.png', 1, '2026-07-17 01:54:45', '2026-07-24 12:36:04', 0),
(66, '00000000-0000-0000-0000-000000000001', 'ac9dc222-89a1-4ee8-b0a2-d5baa497ae7e', 'Limonada Americana', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784341012/tinyafood/m2mow2kfagptb3gdllfg.png', 1, '2026-07-17 01:59:19', '2026-07-17 22:16:54', 0),
(67, '00000000-0000-0000-0000-000000000001', 'ac9dc222-89a1-4ee8-b0a2-d5baa497ae7e', 'Chicha morada 1Lt', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784310831/tinyafood/kg5rjct9rvhqlxfu7nkc.png', 1, '2026-07-17 05:03:54', '2026-12-05 20:53:50', 0),
(68, '00000000-0000-0000-0000-000000000001', 'ac9dc222-89a1-4ee8-b0a2-d5baa497ae7e', 'Limonada Hawaiana', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784341931/tinyafood/n7oudbmrqaby20hdqnrd.png', 1, '2026-07-17 05:05:03', '2026-07-17 22:32:12', 0),
(69, '00000000-0000-0000-0000-000000000001', 'ac9dc222-89a1-4ee8-b0a2-d5baa497ae7e', 'Limonada de Hierba Luisa', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784341743/tinyafood/sktlqrikmohk9iqwwvrd.png', 1, '2026-07-17 05:05:57', '2026-07-17 22:29:08', 0),
(70, '00000000-0000-0000-0000-000000000001', 'ac9dc222-89a1-4ee8-b0a2-d5baa497ae7e', 'Limonada Clásica', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784339497/tinyafood/ws8bqjfmfmhqqc7d5x4s.png', 1, '2026-07-17 05:06:53', '2026-07-17 21:51:38', 0),
(71, '00000000-0000-0000-0000-000000000001', 'ac9dc222-89a1-4ee8-b0a2-d5baa497ae7e', 'Limonada de fresa', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784341585/tinyafood/u4325bn59n7wahzvn8b8.png', 1, '2026-07-17 05:07:36', '2026-07-17 22:26:26', 0),
(72, '00000000-0000-0000-0000-000000000001', 'ac9dc222-89a1-4ee8-b0a2-d5baa497ae7e', 'Maracuyá', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784313388/tinyafood/opghgxwjslqprducz2ao.png', 1, '2026-07-17 05:08:37', '2026-07-17 14:36:29', 0),
(73, '00000000-0000-0000-0000-000000000001', 'ac9dc222-89a1-4ee8-b0a2-d5baa497ae7e', 'Marcu-piña', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784341948/tinyafood/cecmawqruady6leuk52e.png', 1, '2026-07-17 05:09:07', '2026-07-17 22:32:30', 0),
(74, '00000000-0000-0000-0000-000000000001', 'ac9dc222-89a1-4ee8-b0a2-d5baa497ae7e', 'Frozen', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784341425/tinyafood/hparjgdebcygyjquxdm3.png', 1, '2026-07-17 05:10:55', '2026-07-17 22:23:46', 0),
(76, '00000000-0000-0000-0000-000000000001', '263f23e1-7753-42ec-a65b-8f667f1ea391', 'Coca Cola Personal', 'Personal', 4.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784312436/tinyafood/s7uhriflprr7wwuzn4ml.png', 1, '2026-07-17 05:12:24', '2026-07-17 14:20:37', 1),
(77, '00000000-0000-0000-0000-000000000001', '263f23e1-7753-42ec-a65b-8f667f1ea391', 'Inca Kola 1 Lt.', '', 8.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784342471/tinyafood/ldxasocroowx4nk1fwad.png', 1, '2026-07-17 05:13:11', '2026-07-17 22:41:13', 0),
(78, '00000000-0000-0000-0000-000000000001', '263f23e1-7753-42ec-a65b-8f667f1ea391', 'Inca Kola 1.5 Lts.', '', 12.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784318462/tinyafood/afa37biwis000c7wueoc.png', 1, '2026-07-17 05:13:39', '2026-07-17 22:40:52', 0),
(79, '00000000-0000-0000-0000-000000000001', '263f23e1-7753-42ec-a65b-8f667f1ea391', 'Coca Cola 1.5 Lts.', '', 12.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784353876/tinyafood/ulhyzi230bwxjcap7pfn.png', 1, '2026-07-17 05:14:12', '2026-07-18 01:51:17', 0),
(80, '00000000-0000-0000-0000-000000000001', 'ac9dc222-89a1-4ee8-b0a2-d5baa497ae7e', 'Cerveza Corona', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784310138/tinyafood/ad3f3txgemu1txrskmit.png', 1, '2026-07-17 05:14:39', '2026-07-17 20:52:54', 0),
(81, '00000000-0000-0000-0000-000000000001', 'ac9dc222-89a1-4ee8-b0a2-d5baa497ae7e', 'Cerveza Heineken', '', 0.00, 'https://res.cloudinary.com/dzdlyynhv/image/upload/v1784329973/tinyafood/k7zr0ysgdaiwsrnhenqn.png', 1, '2026-07-17 05:14:59', '2026-07-17 20:54:18', 0),
(82, '00000000-0000-0000-0000-000000000001', '6f95bacc-c38a-427f-9a5d-ce7586ac5810', 'Anís', '', 3.00, NULL, 1, '2026-07-17 05:15:20', '2026-07-17 05:15:20', 0),
(83, '00000000-0000-0000-0000-000000000001', '6f95bacc-c38a-427f-9a5d-ce7586ac5810', 'Manzanilla', '', 3.00, NULL, 1, '2026-07-17 05:15:32', '2026-07-17 05:15:32', 0),
(84, '00000000-0000-0000-0000-000000000001', '6f95bacc-c38a-427f-9a5d-ce7586ac5810', 'Hierba Luisa', '', 3.00, NULL, 1, '2026-07-17 05:15:54', '2026-07-17 05:16:35', 0),
(85, '00000000-0000-0000-0000-000000000001', '6f95bacc-c38a-427f-9a5d-ce7586ac5810', 'Té de canela y clavo', '', 3.00, NULL, 1, '2026-07-17 05:17:38', '2026-07-17 05:17:38', 0),
(86, '00000000-0000-0000-0000-000000000001', '6f95bacc-c38a-427f-9a5d-ce7586ac5810', 'Café', '', 5.00, NULL, 1, '2026-07-17 05:17:53', '2026-07-17 05:17:53', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `product_prices`
--

CREATE TABLE `product_prices` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `start_day` int(11) DEFAULT NULL,
  `end_day` int(11) DEFAULT NULL,
  `start_datetime` datetime DEFAULT NULL,
  `end_datetime` datetime DEFAULT NULL,
  `rule_type` varchar(50) NOT NULL CHECK (`rule_type` in ('DAY','PROMOTION'))
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `product_prices`
--

INSERT INTO `product_prices` (`id`, `product_id`, `price`, `name`, `description`, `start_day`, `end_day`, `start_datetime`, `end_datetime`, `rule_type`) VALUES
(14, 18, 19.00, 'Mostro Clasico', NULL, NULL, NULL, '2026-07-17 03:00:00', '2026-08-02 03:01:00', 'PROMOTION'),
(15, 19, 14.90, 'Lunes de alitas', 'Disfruta de las mejores alitas para comenzar la semana', NULL, NULL, '2026-07-19 05:11:00', '2026-12-29 08:11:00', 'PROMOTION'),
(16, 36, 20.90, 'Mostro Broaster', NULL, NULL, NULL, '2026-07-17 06:05:00', '2026-08-01 06:05:00', 'PROMOTION');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `restaurants`
--

CREATE TABLE `restaurants` (
  `id` char(36) NOT NULL DEFAULT uuid(),
  `name` varchar(255) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `location_lat` decimal(10,7) DEFAULT NULL,
  `location_lng` decimal(10,7) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `settings` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`settings`)),
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `features` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`features`))
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `restaurants`
--

INSERT INTO `restaurants` (`id`, `name`, `phone`, `address`, `location_lat`, `location_lng`, `is_active`, `settings`, `created_at`, `updated_at`, `features`) VALUES
('00000000-0000-0000-0000-000000000001', 'La casona', '+51942713879', 'Mz. 36-N Lote 7-E Plaza civica de Manchay, Huertos de Manchay', 0.0000000, 0.0000000, 1, '{\"theme\":\"dark\",\"currency\":\"PEN\",\"allowOnlineOrders\":true,\"whatsapp_config\":{\"enabled\":false,\"number\":\"+51942713879\",\"message_template\":\"Hola, quisiera hacer un pedido: \",\"show_prices\":true,\"greeting\":\"!Bienvenido a la casona¡\",\"auto_include_restaurant_name\":true},\"display_config\":{},\"order_config\":{\"enabled\":true,\"max_order_quantity\":10,\"delivery_fee\":0,\"payment_methods\":[\"cash\",\"card\",\"plin\",\"yape\"],\"accepts_reservations\":false,\"delivery_enabled\":true,\"pickup_enabled\":false},\"business_config\":{\"business_hours\":{\"monday\":{\"open\":\"12:00\",\"close\":\"23:00\",\"isOpen\":true},\"tuesday\":{\"open\":\"12:00\",\"close\":\"23:00\",\"isOpen\":true},\"wednesday\":{\"open\":\"12:00\",\"close\":\"23:00\",\"isOpen\":true},\"thursday\":{\"open\":\"12:00\",\"close\":\"23:00\",\"isOpen\":true},\"friday\":{\"open\":\"12:00\",\"close\":\"23:00\",\"isOpen\":true},\"saturday\":{\"open\":\"12:00\",\"close\":\"23:00\",\"isOpen\":true},\"sunday\":{\"open\":\"11:00\",\"close\":\"23:00\",\"isOpen\":true}},\"timezone\":\"America/Lima\",\"delivery_zones\":[],\"social_media\":{\"facebook\":\"https://www.facebook.com/profile.php?id=100093251413743&sk=photos\",\"instagram\":\"https://www.instagram.com/lacasonarestaurante_1?fbclid=IwY2xjawS-1UBleHRuA2FlbQIxMABicmlkETFuMVR4dko0Tnp3bzk0Y3RCc3J0YwZhcHBfaWQQMjIyMDM5MTc4ODIwMDg5MgABHuH73AYoOkmbBWSxRSF3x5n8Ngm2NZPSBygtS6TRvbzyUqMwDNzgLoHsNrVg_aem_0qKfe0a3w9aYTgI6IzXlgg\",\"tiktok\":\"https://www.tiktok.com/@lacasonarestaurante2\"}}}', '2026-07-14 00:11:40', '2026-12-14 21:05:36', '{\"deliveryOptions\":true}');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` char(36) NOT NULL DEFAULT uuid(),
  `firebase_uid` varchar(128) NOT NULL,
  `restaurant_id` char(36) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'staff',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `firebase_uid`, `restaurant_id`, `name`, `email`, `role`, `is_active`, `created_at`, `updated_at`) VALUES
('00000000-0000-0000-0000-000000000001', 'BFFTbMlzl6ZK53MmFCQerUzuv9K2', '00000000-0000-0000-0000-000000000001', 'Staff Tinyafood', 'lacasona@tinyafood.com', 'admin', 1, '2026-07-14 00:12:48', '2026-07-23 10:54:20');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_banners_restaurant` (`restaurant_id`);

--
-- Indices de la tabla `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_categories_restaurant` (`restaurant_id`);

--
-- Indices de la tabla `combos`
--
ALTER TABLE `combos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_combos_restaurant` (`restaurant_id`);

--
-- Indices de la tabla `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_gallery_restaurant` (`restaurant_id`);

--
-- Indices de la tabla `price_ranges`
--
ALTER TABLE `price_ranges`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_price_ranges_product` (`product_id`);

--
-- Indices de la tabla `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_products_restaurant` (`restaurant_id`),
  ADD KEY `idx_products_category` (`category_id`);

--
-- Indices de la tabla `product_prices`
--
ALTER TABLE `product_prices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_product_prices_product` (`product_id`);

--
-- Indices de la tabla `restaurants`
--
ALTER TABLE `restaurants`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `firebase_uid` (`firebase_uid`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_users_restaurant` (`restaurant_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `combos`
--
ALTER TABLE `combos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `price_ranges`
--
ALTER TABLE `price_ranges`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT de la tabla `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=87;

--
-- AUTO_INCREMENT de la tabla `product_prices`
--
ALTER TABLE `product_prices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `banners`
--
ALTER TABLE `banners`
  ADD CONSTRAINT `banners_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `combos`
--
ALTER TABLE `combos`
  ADD CONSTRAINT `combos_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `gallery`
--
ALTER TABLE `gallery`
  ADD CONSTRAINT `gallery_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `price_ranges`
--
ALTER TABLE `price_ranges`
  ADD CONSTRAINT `price_ranges_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `product_prices`
--
ALTER TABLE `product_prices`
  ADD CONSTRAINT `product_prices_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
