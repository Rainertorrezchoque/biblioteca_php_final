-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 13-08-2025 a las 20:35:30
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
-- Base de datos: `biblioteca1`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `activity_log`
--

CREATE TABLE `activity_log` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `details` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `authors`
--

CREATE TABLE `authors` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `author_book`
--

CREATE TABLE `author_book` (
  `book_id` int(11) NOT NULL,
  `author_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `books`
--

CREATE TABLE `books` (
  `id` int(11) NOT NULL,
  `code` varchar(100) NOT NULL,
  `isbn` varchar(20) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `publisher_id` int(11) NOT NULL,
  `edition` varchar(50) DEFAULT NULL,
  `publication_year` year(4) DEFAULT NULL,
  `category_id` int(11) NOT NULL,
  `total_copies` int(11) DEFAULT 0 CHECK (`total_copies` >= 0),
  `location` varchar(50) DEFAULT NULL,
  `status` tinyint(4) DEFAULT 0 COMMENT '0=disponible,1=prestado,2=reservado,3=mantenimiento',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `books`
--

INSERT INTO `books` (`id`, `code`, `isbn`, `title`, `publisher_id`, `edition`, `publication_year`, `category_id`, `total_copies`, `location`, `status`, `created_at`, `updated_at`) VALUES
(1, '001', '978-84-18-09512-5', 'Cien Años de Soledad', 4, '50 Aniversario', '2017', 2, 5, 'Estantería A1', 0, '2025-08-08 05:44:34', '2025-08-08 05:44:34'),
(2, '002', '978-07-43-27356-5', 'El Código Da Vinci', 5, 'Primera', '2003', 5, 3, 'Estantería B2', 0, '2025-08-08 05:53:23', '2025-08-08 05:53:23'),
(3, '003', '978-05-45-01022-1', 'Harry Potter y la Piedra Filosofal', 6, '20 Aniversario', '1997', 6, 8, 'Sección Infantil F3', 0, '2025-08-08 05:55:19', '2025-08-08 05:55:19'),
(4, '004', '978-607-31-0176-0', 'El Principito', 1, 'Clásica', '1943', 7, 10, 'Estantería C4', 0, '2025-08-09 02:21:41', '2025-08-09 02:21:41'),
(5, '005', '978-07-43-27356-5', 'El Señor de los Anillos', 2, 'Edición de Coleccionista', '1954', 9, 4, 'Estantería E6', 0, '2025-08-10 01:24:52', '2025-08-10 01:24:52'),
(6, '006', '978-958-5457-30-7', 'El Amor en los Tiempos del Cólera', 4, 'Única', '1985', 4, 1, 'Estantería A2', 0, '2025-08-10 01:41:10', '2025-08-10 01:41:10');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Ciencia', '2025-08-08 01:39:28', '2025-08-08 01:39:28'),
(2, 'Literatura', '2025-08-08 01:39:28', '2025-08-08 01:39:28'),
(3, 'Tecnología', '2025-08-08 01:39:28', '2025-08-08 01:39:28'),
(4, 'Novela', '2025-08-08 01:48:35', '2025-08-08 01:48:35'),
(5, 'Misterio', '2025-08-08 01:48:35', '2025-08-08 01:48:35'),
(6, 'Fantasía', '2025-08-08 01:48:35', '2025-08-08 01:48:35'),
(7, 'Fábula', '2025-08-08 01:48:35', '2025-08-08 01:48:35'),
(8, 'Ciencia Ficción', '2025-08-08 01:48:35', '2025-08-08 01:48:35'),
(9, 'Fantasía Épica', '2025-08-08 01:48:35', '2025-08-08 01:48:35'),
(10, 'Clásico', '2025-08-08 01:48:35', '2025-08-08 01:48:35'),
(11, 'Poesía', '2025-08-08 01:48:35', '2025-08-08 01:48:35');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `copies`
--

CREATE TABLE `copies` (
  `id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `internal_code` varchar(100) NOT NULL,
  `status` tinyint(4) DEFAULT 0 COMMENT '0=disponible,1=prestado,2=reservado,3=mantenimiento,4=perdido',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `loans`
--

CREATE TABLE `loans` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `copy_id` int(11) NOT NULL,
  `loan_date` datetime DEFAULT current_timestamp(),
  `expected_return_date` datetime NOT NULL,
  `actual_return_date` datetime DEFAULT NULL,
  `status` tinyint(4) DEFAULT 0 COMMENT '0=activo,1=completado,2=atrasado,3=perdido',
  `fine_amount` decimal(8,2) DEFAULT 0.00 CHECK (`fine_amount` >= 0),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `type` tinyint(4) NOT NULL COMMENT '0=reserva,1=devolucion,2=multa,3=recordatorio',
  `message` text NOT NULL,
  `sent_at` datetime DEFAULT current_timestamp(),
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `publishers`
--

CREATE TABLE `publishers` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `publishers`
--

INSERT INTO `publishers` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Editorial Alfa', '2025-08-08 01:39:28', '2025-08-08 01:39:28'),
(2, 'Beta Books', '2025-08-08 01:39:28', '2025-08-08 01:39:28'),
(3, 'Gamma Press', '2025-08-08 01:39:28', '2025-08-08 01:39:28'),
(4, 'Editorial Sudamericana', '2025-08-08 01:43:12', '2025-08-08 01:43:12'),
(5, 'Umbriel Editores', '2025-08-08 01:43:12', '2025-08-08 01:43:12'),
(6, 'Salamandra', '2025-08-08 01:43:12', '2025-08-08 01:43:12');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reservations`
--

CREATE TABLE `reservations` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `reservation_date` datetime DEFAULT current_timestamp(),
  `expiration_date` datetime NOT NULL,
  `status` tinyint(4) DEFAULT 0 COMMENT '0=pendiente,1=activa,2=completada,3=cancelada',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sections`
--

CREATE TABLE `sections` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `dui` varchar(20) DEFAULT NULL,
  `nie` varchar(20) DEFAULT NULL,
  `name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `type` tinyint(4) NOT NULL COMMENT '0=admin,1=bibliotecario,2=docente,3=estudiante,4=personal,5=visitante',
  `status` tinyint(4) DEFAULT 1 COMMENT '0=inactivo,1=activo',
  `section_id` int(11) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `dui`, `nie`, `name`, `last_name`, `email`, `email_verified_at`, `phone`, `password`, `type`, `status`, `section_id`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, '12345678-9', 'ABCDEF12345', 'Juan', 'Perez', 'juan.perez@example.com', NULL, '5555-5555', '$2y$10$V.ovRnkhEQgI6YhM/4synu0ZXGe.8Jl3wajUm5ZNzbqImP.kGP2tW', 5, 0, NULL, NULL, '2025-07-31 21:23:34', '2025-07-31 22:22:27'),
(4, '7501802', '', 'rainer', 'torrez', 'rainertorrez@academy.edu', NULL, '72172951', '$2y$12$EqCC2qAPlUe9JP/yQk1CceI0oHVHLtcLPFbX6KEwWZEwxznVx4z7C', 0, 0, NULL, NULL, '2025-07-31 21:49:26', '2025-08-01 05:47:59'),
(5, '12121212', 'asdasdasd', 'javier', 'torrez', 'javier@academy.edu', NULL, '60310813', '$2y$10$kaJvgZL1bVaX3TrbMKWFDuRJCnFbEqYP8zgWKCNzk3bku/e/V3rZW', 1, 0, NULL, NULL, '2025-07-31 22:53:53', '2025-08-09 02:35:42'),
(8, '45781236', NULL, 'aldo', 'alvares', 'aldo@academy.edu', NULL, '5252525', '$2y$12$S0z6sZYCK1BtrpfxnSSp4OgdGu83QobFmgn7qr3HBxko4h46XTCem', 0, 1, NULL, NULL, '2025-08-01 07:16:16', '2025-08-01 07:16:16'),
(10, '6295847', NULL, 'ramon', 'valdes', 'ramon@academy.edu', NULL, '33322255', '$2y$12$3QpLldI2TBrimnwKy2RdquFcDH0K2eFCMjgvLbErRiP4fMy85Tlau', 5, 1, NULL, NULL, '2025-08-01 08:21:09', '2025-08-01 08:21:32'),
(11, '5552222', NULL, 'maria', 'algo', 'maria@academy.edu', NULL, '45454578', '$2y$12$co4JSFalhq9mXdx7QsGkq.YzlblXsomNwo2LoZwTnSOYUv7V4ELy6', 3, 1, NULL, NULL, '2025-08-03 01:54:44', '2025-08-03 01:54:44'),
(12, '58961473', NULL, 'lola', 'azul', 'lola@academy.edu', NULL, '35476212', '$2y$12$UvvCsJatCJnCkwr8WmXjr.QlbqRX9FPGjgIP8XwRy/8t4qASTXsIy', 1, 1, NULL, NULL, '2025-08-08 06:59:35', '2025-08-08 06:59:35'),
(13, '3254789', NULL, 'noelia', 'lobo', 'noelia@academy.edu', NULL, '23236655', '$2y$12$uxcHaEUKrxZwEuAtWSdeJ.EN6njGNHmmvxubzfSE8jl7EVJAylAR2', 0, 1, NULL, NULL, '2025-08-09 23:11:22', '2025-08-09 23:11:35');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indices de la tabla `authors`
--
ALTER TABLE `authors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `author_book`
--
ALTER TABLE `author_book`
  ADD PRIMARY KEY (`book_id`,`author_id`),
  ADD KEY `author_id` (`author_id`);

--
-- Indices de la tabla `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `publisher_id` (`publisher_id`),
  ADD KEY `idx_books_title` (`title`);

--
-- Indices de la tabla `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `copies`
--
ALTER TABLE `copies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `internal_code` (`internal_code`),
  ADD KEY `book_id` (`book_id`),
  ADD KEY `idx_copies_status` (`status`);

--
-- Indices de la tabla `loans`
--
ALTER TABLE `loans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `copy_id` (`copy_id`),
  ADD KEY `idx_loans_status` (`status`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indices de la tabla `publishers`
--
ALTER TABLE `publishers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `book_id` (`book_id`),
  ADD KEY `idx_reservations_status` (`status`);

--
-- Indices de la tabla `sections`
--
ALTER TABLE `sections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `dui` (`dui`),
  ADD UNIQUE KEY `nie` (`nie`),
  ADD KEY `section_id` (`section_id`),
  ADD KEY `idx_users_type` (`type`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `authors`
--
ALTER TABLE `authors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `books`
--
ALTER TABLE `books`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `copies`
--
ALTER TABLE `copies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `loans`
--
ALTER TABLE `loans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `publishers`
--
ALTER TABLE `publishers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `reservations`
--
ALTER TABLE `reservations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sections`
--
ALTER TABLE `sections`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `activity_log`
--
ALTER TABLE `activity_log`
  ADD CONSTRAINT `activity_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `author_book`
--
ALTER TABLE `author_book`
  ADD CONSTRAINT `author_book_ibfk_1` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `author_book_ibfk_2` FOREIGN KEY (`author_id`) REFERENCES `authors` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `books`
--
ALTER TABLE `books`
  ADD CONSTRAINT `books_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `books_ibfk_2` FOREIGN KEY (`publisher_id`) REFERENCES `publishers` (`id`);

--
-- Filtros para la tabla `copies`
--
ALTER TABLE `copies`
  ADD CONSTRAINT `copies_ibfk_1` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `loans`
--
ALTER TABLE `loans`
  ADD CONSTRAINT `loans_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `loans_ibfk_2` FOREIGN KEY (`copy_id`) REFERENCES `copies` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `reservations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reservations_ibfk_2` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`section_id`) REFERENCES `sections` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
