-- ============================================================
-- MIGRACIÓN A PRODUCCIÓN — Módulo Logistics (RSY)
-- Fecha: 2026-03-04
-- Generado comparando: rsyorders_schema_local.sql (local)
--                    vs rsyorders_schema_prod.sql (producción)
--
-- ¿Qué hace este script?
--   Crea las 4 tablas nuevas del módulo Logistics que existen
--   en local pero todavía no en producción.
--
-- ¿Es seguro?
--   Sí. Usa CREATE TABLE IF NOT EXISTS en todo.
--   No modifica ni elimina ninguna tabla ni dato existente.
--
-- ¿Cómo ejecutarlo?
--   Opción A - phpMyAdmin: importar este archivo en la BD rsyorders
--   Opción B - Terminal:
--     mysql -u USUARIO -p rsyorders < migrate_production.sql
-- ============================================================

SET NAMES utf8mb4;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- ============================================================
-- TABLA 1: processing_lists
-- Lista principal de logística (nombre, idioma, token público)
-- ============================================================

CREATE TABLE IF NOT EXISTS `processing_lists` (
  `id`               int(11)      NOT NULL AUTO_INCREMENT,
  `name`             varchar(255) NOT NULL,
  `created_by`       int(11)      NOT NULL,
  `created_at`       timestamp    NOT NULL DEFAULT current_timestamp(),
  `public_token`     varchar(64)           DEFAULT NULL,
  `token_expires_at` datetime              DEFAULT NULL,
  `language`         varchar(10)           DEFAULT 'en',
  PRIMARY KEY (`id`),
  UNIQUE KEY `public_token` (`public_token`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `processing_lists_ibfk_1`
    FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ============================================================
-- TABLA 2: processing_list_links
-- Links públicos compartidos (múltiples por lista, con nombre)
-- ============================================================

CREATE TABLE IF NOT EXISTS `processing_list_links` (
  `id`         int(11)      NOT NULL AUTO_INCREMENT,
  `list_id`    int(11)      NOT NULL,
  `name`       varchar(100) NOT NULL,
  `token`      varchar(64)  NOT NULL,
  `expires_at` datetime     NOT NULL,
  `created_at` timestamp    NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`),
  KEY `list_id` (`list_id`),
  CONSTRAINT `processing_list_links_ibfk_1`
    FOREIGN KEY (`list_id`) REFERENCES `processing_lists` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ============================================================
-- TABLA 3: processing_list_orders
-- Órdenes asignadas a cada lista con su estado de logística
-- ============================================================

CREATE TABLE IF NOT EXISTS `processing_list_orders` (
  `list_id`  int(11)     NOT NULL,
  `order_id` int(11)     NOT NULL,
  `status`   varchar(50)          DEFAULT 'Pending',
  PRIMARY KEY (`list_id`, `order_id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `processing_list_orders_ibfk_1`
    FOREIGN KEY (`list_id`)  REFERENCES `processing_lists` (`id`) ON DELETE CASCADE,
  CONSTRAINT `processing_list_orders_ibfk_2`
    FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)           ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ============================================================
-- TABLA 4: processing_list_users
-- Usuarios (operadores) asignados a cada lista
-- ============================================================

CREATE TABLE IF NOT EXISTS `processing_list_users` (
  `list_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`list_id`, `user_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `processing_list_users_ibfk_1`
    FOREIGN KEY (`list_id`) REFERENCES `processing_lists` (`id`) ON DELETE CASCADE,
  CONSTRAINT `processing_list_users_ibfk_2`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)            ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ============================================================
-- FIN
-- Ninguna tabla ni dato existente fue modificado o eliminado.
-- ============================================================

COMMIT;
