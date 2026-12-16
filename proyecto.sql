-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         10.4.32-MariaDB - mariadb.org binary distribution
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.10.0.7000
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Volcando datos para la tabla proyecto.carrito: ~4 rows (aproximadamente)
INSERT  INTO `carrito` (`id_carrito`, `id_usuario`, `estado`, `created_at`) VALUES
	(1, 4, 'abierto', '2025-12-03 19:47:29'),
	(2, 2, 'abierto', '2025-12-03 19:47:58'),
	(3, 3, 'abierto', '2025-12-03 19:48:57'),
	(4, 5, 'abierto', '2025-12-03 22:48:40'),
	(5, 7, 'abierto', '2025-12-04 20:15:17');

-- Volcando datos para la tabla proyecto.compras: ~4 rows (aproximadamente)
INSERT  INTO `compras` (`id_compra`, `id_usuario`, `total`, `fecha`) VALUES
	(1, 2, 1323.00, '2025-12-03 19:50:18'),
	(2, 2, 1323.00, '2025-12-03 19:52:48'),
	(3, 3, 1333.00, '2025-12-04 00:58:06'),
	(4, 3, 1333.00, '2025-12-04 01:00:06'),
	(5, 3, 1333.00, '2025-12-04 01:01:00'),
	(6, 7, 7998.00, '2025-12-04 20:15:35'),
	(7, 3, 5332.00, '2025-12-14 18:09:00');

-- Volcando datos para la tabla proyecto.detalles_carrito: ~0 rows (aproximadamente)

-- Volcando datos para la tabla proyecto.detalles_compra: ~7 rows (aproximadamente)
INSERT  INTO `detalles_compra` (`id_detalle_compra`, `id_compra`, `id_producto`, `cantidad`, `precio_unitario`, `subtotal`) VALUES
	(1, 1, 1, 1, 1323.00, 1323.00),
	(2, 2, 1, 1, 1323.00, 1323.00),
	(3, 3, 1, 1, 1333.00, 1333.00),
	(4, 4, 1, 1, 1333.00, 1333.00),
	(5, 5, 1, 1, 1333.00, 1333.00),
	(6, 6, 1, 6, 1333.00, 7998.00),
	(7, 7, 1, 4, 1333.00, 5332.00);

-- Volcando datos para la tabla proyecto.favoritos: ~0 rows (aproximadamente)

-- Volcando datos para la tabla proyecto.products: ~3 rows (aproximadamente)
INSERT  INTO `products` (`id`, `nombre`, `descripcion`, `precio`, `imagen`, `stock`, `created_at`) VALUES
	(1, 'hola', 'dawdad', 1333.00, '693094646defd_Hockey Girl Hockeyspielerin Mädchen Feldhockey.jpeg', 23, '2025-12-03 19:54:11'),
	(2, 'dwadasda', 'dadawd', 1231231.00, '6931ed28ce345_Huella-removebg-preview (3).png', 12313, '2025-12-04 20:20:56'),
	(4, 'dasdwaa', 'sdwasd', 123123.00, '693efe4490033_IMG_20251102_181726624_HDR_AE~2.jpg', 0, '2025-12-14 18:28:49');

-- Volcando datos para la tabla proyecto.tickets: ~3 rows (aproximadamente)
INSERT  INTO `tickets` (`id_ticket`, `id_compra`, `numero_ticket`, `pdf_path`, `fecha_emision`) VALUES
	(1, 2, 'TCK-2025-000002', 'C:\\xampp\\htdocs\\api_proyecto\\controllers/../public/tickets/ticket_TCK-2025-000002.pdf', '0000-00-00 00:00:00'),
	(2, 3, 'TCK-2025-000003', 'C:\\xampp\\htdocs\\api_proyecto\\controllers/../public/tickets/ticket_TCK-2025-000003.pdf', '0000-00-00 00:00:00'),
	(3, 4, 'TCK-2025-000004', 'C:\\xampp\\htdocs\\api_proyecto\\controllers/../public/tickets/ticket_TCK-2025-000004.pdf', '0000-00-00 00:00:00'),
	(4, 5, 'TCK-2025-000005', 'C:\\xampp\\htdocs\\api_proyecto\\controllers/../public/tickets/ticket_TCK-2025-000005.pdf', '0000-00-00 00:00:00'),
	(5, 6, 'TCK-2025-000006', 'C:\\xampp\\htdocs\\api_proyecto\\controllers/../public/tickets/ticket_TCK-2025-000006.pdf', '0000-00-00 00:00:00'),
	(6, 7, 'TCK-2025-000007', 'C:\\xampp\\htdocs\\api_proyecto\\controllers/../public/tickets/ticket_TCK-2025-000007.pdf', '0000-00-00 00:00:00');

-- Volcando datos para la tabla proyecto.users: ~7 rows (aproximadamente)
INSERT  INTO `users` (`id`, `nombre`, `email`, `password`, `rol`, `token`, `created_at`) VALUES
	(1, 'Genaro Ezequiel', 'genaro429ezequiel@gmail.com', '$2y$10$/53QkPKZ5gtjMn6ga4V/qOasdA5BarLhxThnF366Ev4BYTqZdJbYC', 'admin', NULL, '2025-12-03 19:48:22'),
	(2, 'eze', 'hola@gmail.com', '$2y$10$Fe1y.GvkRn2z4LA2CH2ZfenUTLk4CPP7GtQLjx0DvD2cCiuT97BD.', 'admin', 'd0be36d6cafa0bcab446d0f36b5b8d62', '2025-12-14 18:09:45'),
	(3, 'hola', 'eze@gmail.com', '$2y$10$ULadnYtk8jIJSgnaCSLjwufmiDnNlgZqgYIW5BqJxisov48KbERjq', 'cliente', '16a3d472c851eb3b9d95e1dde160f17e', '2025-12-12 02:41:38'),
	(4, 'agus', 'agus@gmail.com', '$2y$10$FzUzfqIh3a/w4IR.ILmknOAjkNVtuPGfN5k/IHh.ze8lVKPedKJKi', 'cliente', '9ec26fe7fc09db38ec924038b04c105e', '2025-12-03 19:47:29'),
	(5, 'march', 'march@gmail.com', '$2y$10$eVZp.SgYB9nrGezdQaPc7OS4PvnHL9gsOWfUBaG1xhCx/3iNMAwU6', 'cliente', 'ef8cd878bef5564b61a405992980cf6e', '2025-12-03 22:38:13'),
	(6, 'eze', 'xd@gmail.com', '$2y$10$DPcMAy8TV0pK7wKDO3qHgujJ1NQfkghruQ59El/DpXkUEH/u0yZwq', 'cliente', '205eacf3f5f30d1dfc2646e2c2df890b', '2025-12-04 20:03:10'),
	(7, 'Genaro', 'eze2@gmail.com', '$2y$10$RWHJb6i8QpiXNHc6gyA57.9AcPJh2zTEQzA2SwLlkCqcKePPaLZcu', 'cliente', '11564ae3e7ee8acc4c6353382d48986e', '2025-12-04 20:15:17');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
