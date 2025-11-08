CREATE TABLE `AUTH` (
  `id` varchar(36) PRIMARY KEY,
  `name` varchar(20) NOT NULL,
  `lastname` varchar(20) NOT NULL,
  `phone` varchar(12) NOT NULL,
  `email` varchar(50) UNIQUE NOT NULL,
  `password` varchar(72) NOT NULL
);

CREATE TABLE `USERS` (
  `id` varchar(36) PRIMARY KEY,
  `auth_id` varchar(36) UNIQUE NOT NULL,
  `is_active` boolean NOT NULL,
  `role` varchar(30) NOT NULL,
  `login_attempts` int NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
);

CREATE TABLE `CARTS` (
  `id` varchar(36) PRIMARY KEY,
  `user_id` varchar(36) UNIQUE NOT NULL
);

CREATE TABLE `CART_ITEMS` (
  `id` varchar(36) PRIMARY KEY,
  `cart_id` varchar(36) NOT NULL,
  `product_id` varchar(36) NOT NULL,
  `quantity` int NOT NULL
);

CREATE TABLE `ADD_PRODUCT` (
  `id` varchar(36) PRIMARY KEY,
  `name` varchar(30) NOT NULL,
  `description` varchar(200) NOT NULL,
  `quantity` int NOT NULL,
  `price` int NOT NULL,
  `category` int NOT NULL,
  `state` int NOT NULL,
  `gender` int NOT NULL,
  `size` int NOT NULL
);

CREATE TABLE `PRODUCTS` (
  `id` varchar(36) PRIMARY KEY,
  `add_product_id` varchar(36) NOT NULL,
  `available` boolean NOT NULL,
  `outstanding` boolean NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
);

CREATE TABLE `CATEGORIES` (
  `id` int PRIMARY KEY AUTO_INCREMENT,
  `category` varchar(30) UNIQUE NOT NULL
);

CREATE TABLE `STATES` (
  `id` int PRIMARY KEY AUTO_INCREMENT,
  `state` varchar(30) UNIQUE NOT NULL
);

CREATE TABLE `GENDERS` (
  `id` int PRIMARY KEY AUTO_INCREMENT,
  `gender` varchar(30) UNIQUE NOT NULL
);

CREATE TABLE `SIZES` (
  `id` int PRIMARY KEY AUTO_INCREMENT,
  `size` varchar(30) UNIQUE NOT NULL
);

CREATE TABLE `ORDERS` (
  `id` varchar(36) PRIMARY KEY,
  `cart_id` varchar(36) NOT NULL,
  `created_at` datetime NOT NULL
);

CREATE TABLE `ORDER_ITEMS` (
  `id` varchar(36) PRIMARY KEY,
  `order_id` varchar(36) NOT NULL,
  `product_id` varchar(36) NOT NULL,
  `price` int NOT NULL,
  `quantity` int NOT NULL
);

CREATE UNIQUE INDEX `CART_ITEMS_index_0` ON `CART_ITEMS` (`cart_id`, `product_id`);

CREATE INDEX `CART_ITEMS_index_1` ON `CART_ITEMS` (`cart_id`);

CREATE INDEX `ADD_PRODUCT_index_2` ON `ADD_PRODUCT` (`category`);

CREATE INDEX `ADD_PRODUCT_index_3` ON `ADD_PRODUCT` (`state`);

CREATE INDEX `ADD_PRODUCT_index_4` ON `ADD_PRODUCT` (`gender`);

CREATE INDEX `ADD_PRODUCT_index_5` ON `ADD_PRODUCT` (`size`);

CREATE INDEX `PRODUCTS_index_6` ON `PRODUCTS` (`outstanding`);

CREATE INDEX `ORDERS_index_7` ON `ORDERS` (`cart_id`);

CREATE INDEX `ORDERS_index_8` ON `ORDERS` (`created_at`);

CREATE INDEX `ORDER_ITEMS_index_9` ON `ORDER_ITEMS` (`order_id`);

CREATE UNIQUE INDEX `ORDER_ITEMS_index_10` ON `ORDER_ITEMS` (`order_id`, `product_id`);

ALTER TABLE `USERS` ADD FOREIGN KEY (`auth_id`) REFERENCES `AUTH` (`id`);

ALTER TABLE `CARTS` ADD FOREIGN KEY (`user_id`) REFERENCES `USERS` (`id`);

ALTER TABLE `CART_ITEMS` ADD FOREIGN KEY (`cart_id`) REFERENCES `CARTS` (`id`);

ALTER TABLE `CART_ITEMS` ADD FOREIGN KEY (`product_id`) REFERENCES `PRODUCTS` (`id`);

ALTER TABLE `ADD_PRODUCT` ADD FOREIGN KEY (`category`) REFERENCES `CATEGORIES` (`id`);

ALTER TABLE `ADD_PRODUCT` ADD FOREIGN KEY (`state`) REFERENCES `STATES` (`id`);

ALTER TABLE `ADD_PRODUCT` ADD FOREIGN KEY (`gender`) REFERENCES `GENDERS` (`id`);

ALTER TABLE `ADD_PRODUCT` ADD FOREIGN KEY (`size`) REFERENCES `SIZES` (`id`);

ALTER TABLE `PRODUCTS` ADD FOREIGN KEY (`add_product_id`) REFERENCES `ADD_PRODUCT` (`id`);

ALTER TABLE `ORDERS` ADD FOREIGN KEY (`cart_id`) REFERENCES `CARTS` (`id`);

ALTER TABLE `ORDER_ITEMS` ADD FOREIGN KEY (`order_id`) REFERENCES `ORDERS` (`id`);

ALTER TABLE `ORDER_ITEMS` ADD FOREIGN KEY (`product_id`) REFERENCES `PRODUCTS` (`id`);
