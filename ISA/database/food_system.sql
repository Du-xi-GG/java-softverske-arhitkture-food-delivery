-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               10.4.32-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             12.11.0.7065
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for food_system
CREATE DATABASE IF NOT EXISTS `food_system` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `food_system`;

-- Dumping structure for table food_system.category
CREATE TABLE IF NOT EXISTS `category` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT,
  `category_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table food_system.category: ~5 rows (approximately)
INSERT INTO `category` (`category_id`, `category_name`) VALUES
	(1, 'Pica'),
	(2, 'Burger'),
	(3, 'Ramen'),
	(5, 'Pita');

-- Dumping structure for table food_system.customer_order
CREATE TABLE IF NOT EXISTS `customer_order` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `restaurant_id` int(11) NOT NULL,
  `delivery_person_id` int(11) DEFAULT NULL,
  `order_date` datetime NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `order_status` varchar(20) NOT NULL,
  PRIMARY KEY (`order_id`),
  KEY `customer_order_users_user_id_fk` (`user_id`),
  KEY `fk_order_restaurant` (`restaurant_id`),
  KEY `fk_order_delivery_person` (`delivery_person_id`),
  CONSTRAINT `customer_order_users_user_id_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_order_delivery_person` FOREIGN KEY (`delivery_person_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_order_restaurant` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurant` (`restaurant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table food_system.customer_order: ~4 rows (approximately)
INSERT INTO `customer_order` (`order_id`, `user_id`, `restaurant_id`, `delivery_person_id`, `order_date`, `total_price`, `order_status`) VALUES
	(1, 2, 1, NULL, '2026-06-02 10:30:12', 1700.00, 'pending'),
	(2, 3, 2, NULL, '2026-06-01 10:30:52', 1000.00, 'delivered'),
	(3, 2, 3, NULL, '2026-06-02 12:31:32', 1700.00, 'delivered'),
	(4, 3, 1, NULL, '2026-06-02 11:32:17', 900.00, 'failed');

-- Dumping structure for table food_system.menu
CREATE TABLE IF NOT EXISTS `menu` (
  `item_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `price` decimal(38,2) DEFAULT NULL,
  `restaurant_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  PRIMARY KEY (`item_id`),
  KEY `menu_category_category_id_fk` (`category_id`),
  KEY `menu_restaurant_restaurant_id_fk` (`restaurant_id`),
  CONSTRAINT `menu_category_category_id_fk` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`),
  CONSTRAINT `menu_restaurant_restaurant_id_fk` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurant` (`restaurant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table food_system.menu: ~3 rows (approximately)
INSERT INTO `menu` (`item_id`, `name`, `price`, `restaurant_id`, `category_id`) VALUES
	(1, 'Capricciosa', 900.00, 1, 1),
	(2, 'Cheeseburger', 700.00, 2, 2),
	(3, 'Miso Soup', 1000.00, 3, 3);

-- Dumping structure for table food_system.menu_categories
CREATE TABLE IF NOT EXISTS `menu_categories` (
  `menu_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  KEY `FKt7dvdjwx8oxt93ctqucat2jpw` (`category_id`),
  CONSTRAINT `FKt7dvdjwx8oxt93ctqucat2jpw` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table food_system.menu_categories: ~0 rows (approximately)

-- Dumping structure for table food_system.order_item
CREATE TABLE IF NOT EXISTS `order_item` (
  `order_item_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `menu_item_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `subtotal` int(11) DEFAULT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `order_item_menu_item_item_id_fk` (`menu_item_id`),
  KEY `order_item_orders_order_id_fk` (`order_id`),
  CONSTRAINT `order_item_menu_item_item_id_fk` FOREIGN KEY (`menu_item_id`) REFERENCES `menu` (`item_id`),
  CONSTRAINT `order_item_orders_order_id_fk` FOREIGN KEY (`order_id`) REFERENCES `customer_order` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table food_system.order_item: ~2 rows (approximately)
INSERT INTO `order_item` (`order_item_id`, `order_id`, `menu_item_id`, `quantity`, `subtotal`) VALUES
	(1, 1, 1, 2, NULL),
	(2, 1, 2, 1, NULL);

-- Dumping structure for table food_system.payment
CREATE TABLE IF NOT EXISTS `payment` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `payment_status` varchar(30) NOT NULL,
  `payment_date` datetime NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `payment_customer_order_order_id_fk` (`order_id`),
  CONSTRAINT `payment_customer_order_order_id_fk` FOREIGN KEY (`order_id`) REFERENCES `customer_order` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table food_system.payment: ~0 rows (approximately)

-- Dumping structure for table food_system.restaurant
CREATE TABLE IF NOT EXISTS `restaurant` (
  `restaurant_id` int(11) NOT NULL AUTO_INCREMENT,
  `restaurant_name` varchar(255) DEFAULT NULL,
  `restaurant_address` varchar(255) NOT NULL,
  `working_hours` varchar(255) DEFAULT NULL,
  `rating` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`restaurant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table food_system.restaurant: ~3 rows (approximately)
INSERT INTO `restaurant` (`restaurant_id`, `restaurant_name`, `restaurant_address`, `working_hours`, `rating`) VALUES
	(1, 'Pizza House', 'Nemanjina', '09:00-23:00', '4.1'),
	(2, 'Burger King', 'Danijelova', '11:00-23:00', '3.8'),
	(3, 'Budha Bar', 'Kapetan-Misina', '12:00-00:00', '4.5'),
	(4, 'Kafana Kod Ace', 'Beograd', '08:00-22:00', '4.5');

-- Dumping structure for table food_system.role
CREATE TABLE IF NOT EXISTS `role` (
  `role_id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table food_system.role: ~3 rows (approximately)
INSERT INTO `role` (`role_id`) VALUES
	(1),
	(2),
	(3);

-- Dumping structure for table food_system.roles
CREATE TABLE IF NOT EXISTS `roles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table food_system.roles: ~2 rows (approximately)
INSERT INTO `roles` (`id`, `name`) VALUES
	(1, 'employee'),
	(2, 'customer');

-- Dumping structure for table food_system.users
CREATE TABLE IF NOT EXISTS `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `contact_number` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table food_system.users: ~3 rows (approximately)
INSERT INTO `users` (`user_id`, `first_name`, `last_name`, `email`, `password`, `address`, `contact_number`) VALUES
	(1, 'Marko UPDATED', 'Petrovic', 'marko@gmail.com', '123', 'Novi Sad', '123456'),
	(2, 'marko', 'petrovic', 'marko@gmail.com', '123', 'beograd', '0604523523'),
	(3, 'stefan', 'nikolic', 'stefan@gmail.com', '123', 'beograd', '0611345325');

-- Dumping structure for table food_system.user_role
CREATE TABLE IF NOT EXISTS `user_role` (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  PRIMARY KEY (`user_id`),
  KEY `user_role_role_role_id_fk` (`role_id`),
  CONSTRAINT `user_role_role_role_id_fk` FOREIGN KEY (`role_id`) REFERENCES `role` (`role_id`),
  CONSTRAINT `user_role_users_user_id_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table food_system.user_role: ~2 rows (approximately)
INSERT INTO `user_role` (`user_id`, `role_id`) VALUES
	(1, 1),
	(2, 3),
	(3, 2);

-- Dumping structure for table food_system.user_roles
CREATE TABLE IF NOT EXISTS `user_roles` (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  KEY `FKh8ciramu9cc9q3qcqiv4ue8a6` (`role_id`),
  KEY `FKhfh9dx7w3ubf1co1vdev94g3f` (`user_id`),
  CONSTRAINT `FKh8ciramu9cc9q3qcqiv4ue8a6` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `FKhfh9dx7w3ubf1co1vdev94g3f` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table food_system.user_roles: ~0 rows (approximately)

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
