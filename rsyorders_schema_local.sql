-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 04-03-2026 a las 21:47:05
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `rsyorders`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `call_register`
--

CREATE TABLE `call_register` (
  `id` int(11) NOT NULL,
  `idUser` int(11) NOT NULL,
  `callNroTel` varchar(255) DEFAULT NULL,
  `callNameSender` varchar(255) DEFAULT NULL,
  `callDescription` varchar(255) NOT NULL,
  `callDate` date NOT NULL,
  `callTime` time NOT NULL,
  `isClaim` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `claims`
--

CREATE TABLE `claims` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `attendant` varchar(255) DEFAULT NULL,
  `archived` tinyint(1) DEFAULT 0,
  `status` varchar(255) DEFAULT 'Pending',
  `claim_description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `claim_status_history`
--

CREATE TABLE `claim_status_history` (
  `id` int(11) NOT NULL,
  `claim_id` int(11) NOT NULL,
  `status` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `customer`
--

CREATE TABLE `customer` (
  `id` int(11) NOT NULL,
  `fname` varchar(64) NOT NULL,
  `lname` varchar(64) NOT NULL,
  `wapp` varchar(16) DEFAULT NULL,
  `imsg` varchar(16) DEFAULT NULL,
  `shippadd` varchar(256) DEFAULT NULL,
  `zip` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `customer_incidents`
--

CREATE TABLE `customer_incidents` (
  `id` int(11) NOT NULL,
  `id_customer` int(11) NOT NULL,
  `dateincident` datetime NOT NULL,
  `description` varchar(256) DEFAULT NULL,
  `user_init` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `delivery_detail`
--

CREATE TABLE `delivery_detail` (
  `id` int(11) NOT NULL,
  `delivery_code` varchar(255) DEFAULT NULL,
  `hour_price` double DEFAULT NULL,
  `hour_quantity` double DEFAULT NULL,
  `hour_totalamount` double DEFAULT NULL,
  `delivery_day` date DEFAULT NULL,
  `initial_hour` time DEFAULT NULL,
  `final_hour` time DEFAULT NULL,
  `delivery_status` varchar(255) DEFAULT NULL,
  `receiver_person` varchar(255) DEFAULT NULL,
  `driver_name` varchar(255) DEFAULT NULL,
  `delivery_note` varchar(255) DEFAULT NULL,
  `delivery_address` varchar(255) DEFAULT NULL,
  `delivery_date` date DEFAULT NULL,
  `delivery_docpath` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `brand` varchar(128) DEFAULT NULL,
  `model` varchar(128) DEFAULT NULL,
  `year` varchar(4) DEFAULT NULL,
  `drive_type` varchar(64) DEFAULT NULL,
  `prod_type` varchar(128) DEFAULT NULL,
  `disp_liter` varchar(16) DEFAULT NULL,
  `cylinders` varchar(8) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `warranty` varchar(16) DEFAULT NULL,
  `vin_nr` varchar(64) DEFAULT NULL,
  `stock_nr` varchar(64) DEFAULT NULL,
  `core` tinyint(1) DEFAULT NULL,
  `shipping` tinyint(1) DEFAULT NULL,
  `shipp_add` varchar(255) DEFAULT NULL,
  `down_pay` double DEFAULT NULL,
  `order_code` varchar(32) DEFAULT NULL,
  `archived` tinyint(1) DEFAULT 0,
  `orderDescription` varchar(255) DEFAULT NULL,
  `transmissionType` varchar(255) DEFAULT NULL,
  `core_amount` double DEFAULT NULL,
  `deliveryproof_docpath` varchar(255) DEFAULT NULL,
  `deliveryproof_date` date DEFAULT NULL,
  `ordermiles` int(11) DEFAULT NULL,
  `delivery_detail_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `order_attachments`
--

CREATE TABLE `order_attachments` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `original_name` varchar(255) DEFAULT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pay_method`
--

CREATE TABLE `pay_method` (
  `id` int(11) NOT NULL,
  `type` varchar(128) NOT NULL,
  `ccname` varchar(255) DEFAULT NULL,
  `ccnumber` varchar(255) DEFAULT NULL,
  `ccexpdate` varchar(255) DEFAULT NULL,
  `cccvc` varchar(255) DEFAULT NULL,
  `cczip` varchar(255) DEFAULT NULL,
  `refpay` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `order_id` int(11) NOT NULL,
  `doc_path` varchar(255) DEFAULT NULL,
  `cc_last_four` varchar(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `processing_lists`
--

CREATE TABLE `processing_lists` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `public_token` varchar(64) DEFAULT NULL,
  `token_expires_at` datetime DEFAULT NULL,
  `language` varchar(10) DEFAULT 'en'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `processing_list_links`
--

CREATE TABLE `processing_list_links` (
  `id` int(11) NOT NULL,
  `list_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `token` varchar(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `processing_list_orders`
--

CREATE TABLE `processing_list_orders` (
  `list_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `status` varchar(50) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `processing_list_users`
--

CREATE TABLE `processing_list_users` (
  `list_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `status_orders`
--

CREATE TABLE `status_orders` (
  `id` int(11) NOT NULL,
  `datetime` datetime DEFAULT NULL,
  `status` varchar(128) DEFAULT NULL,
  `description` varchar(256) DEFAULT NULL,
  `user_init` int(11) DEFAULT NULL,
  `id_order_stat` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(64) NOT NULL,
  `pass` varchar(128) NOT NULL,
  `fname` varchar(128) NOT NULL,
  `lname` varchar(128) NOT NULL,
  `telws` varchar(16) DEFAULT NULL,
  `telimsg` varchar(16) DEFAULT NULL,
  `role` varchar(64) NOT NULL,
  `theme` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `call_register`
--
ALTER TABLE `call_register`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idUser` (`idUser`);

--
-- Indices de la tabla `claims`
--
ALTER TABLE `claims`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indices de la tabla `claim_status_history`
--
ALTER TABLE `claim_status_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `claim_id` (`claim_id`);

--
-- Indices de la tabla `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wapp` (`wapp`,`imsg`);

--
-- Indices de la tabla `customer_incidents`
--
ALTER TABLE `customer_incidents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_init` (`user_init`),
  ADD KEY `id_customer` (`id_customer`);

--
-- Indices de la tabla `delivery_detail`
--
ALTER TABLE `delivery_detail`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_orders_customer` (`customer_id`),
  ADD KEY `delivery_detail_id` (`delivery_detail_id`);

--
-- Indices de la tabla `order_attachments`
--
ALTER TABLE `order_attachments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indices de la tabla `pay_method`
--
ALTER TABLE `pay_method`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indices de la tabla `processing_lists`
--
ALTER TABLE `processing_lists`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `public_token` (`public_token`),
  ADD KEY `created_by` (`created_by`);

--
-- Indices de la tabla `processing_list_links`
--
ALTER TABLE `processing_list_links`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `list_id` (`list_id`);

--
-- Indices de la tabla `processing_list_orders`
--
ALTER TABLE `processing_list_orders`
  ADD PRIMARY KEY (`list_id`,`order_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indices de la tabla `processing_list_users`
--
ALTER TABLE `processing_list_users`
  ADD PRIMARY KEY (`list_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indices de la tabla `status_orders`
--
ALTER TABLE `status_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_init` (`user_init`),
  ADD KEY `id_order_stat` (`id_order_stat`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `call_register`
--
ALTER TABLE `call_register`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `claims`
--
ALTER TABLE `claims`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `claim_status_history`
--
ALTER TABLE `claim_status_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `customer`
--
ALTER TABLE `customer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `customer_incidents`
--
ALTER TABLE `customer_incidents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `delivery_detail`
--
ALTER TABLE `delivery_detail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `order_attachments`
--
ALTER TABLE `order_attachments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pay_method`
--
ALTER TABLE `pay_method`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `processing_lists`
--
ALTER TABLE `processing_lists`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `processing_list_links`
--
ALTER TABLE `processing_list_links`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `status_orders`
--
ALTER TABLE `status_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `call_register`
--
ALTER TABLE `call_register`
  ADD CONSTRAINT `call_register_ibfk_1` FOREIGN KEY (`idUser`) REFERENCES `users` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `customer_incidents`
--
ALTER TABLE `customer_incidents`
  ADD CONSTRAINT `customer_incidents_ibfk_2` FOREIGN KEY (`user_init`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `customer_incidents_ibfk_3` FOREIGN KEY (`id_customer`) REFERENCES `customer` (`id`);

--
-- Filtros para la tabla `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`id`),
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`delivery_detail_id`) REFERENCES `delivery_detail` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION;

--
-- Filtros para la tabla `order_attachments`
--
ALTER TABLE `order_attachments`
  ADD CONSTRAINT `fk_order_attachments_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `pay_method`
--
ALTER TABLE `pay_method`
  ADD CONSTRAINT `pay_method_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);

--
-- Filtros para la tabla `processing_lists`
--
ALTER TABLE `processing_lists`
  ADD CONSTRAINT `processing_lists_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `processing_list_links`
--
ALTER TABLE `processing_list_links`
  ADD CONSTRAINT `processing_list_links_ibfk_1` FOREIGN KEY (`list_id`) REFERENCES `processing_lists` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `processing_list_orders`
--
ALTER TABLE `processing_list_orders`
  ADD CONSTRAINT `processing_list_orders_ibfk_1` FOREIGN KEY (`list_id`) REFERENCES `processing_lists` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `processing_list_orders_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `processing_list_users`
--
ALTER TABLE `processing_list_users`
  ADD CONSTRAINT `processing_list_users_ibfk_1` FOREIGN KEY (`list_id`) REFERENCES `processing_lists` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `processing_list_users_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `status_orders`
--
ALTER TABLE `status_orders`
  ADD CONSTRAINT `status_orders_ibfk_2` FOREIGN KEY (`user_init`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `status_orders_ibfk_3` FOREIGN KEY (`id_order_stat`) REFERENCES `orders` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
