-- 1. Таблица товаров
CREATE TABLE IF NOT EXISTS `products` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `name` VARCHAR(100) NOT NULL,
    `sku` VARCHAR(50) UNIQUE,           -- артикул (может быть пустым)
    `price` DECIMAL(10,2) DEFAULT 0,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Таблица остатков на складе
CREATE TABLE IF NOT EXISTS `stock` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `product_id` INT NOT NULL,
    `quantity` INT DEFAULT 0,            -- текущее количество
    `location` VARCHAR(50),              -- место хранения (стеллаж, полка)
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (`product_id`) REFERENCES `products`(`id`) ON DELETE CASCADE
);

-- 3. Таблица прихода товаров
CREATE TABLE IF NOT EXISTS `incoming` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `product_id` INT NOT NULL,
    `quantity` INT NOT NULL,
    `supplier` VARCHAR(100),             -- от кого пришло
    `received_date` DATE,                -- дата прихода
    `notes` TEXT,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (`product_id`) REFERENCES `products`(`id`) ON DELETE CASCADE
);

-- 4. Таблица расхода товаров
CREATE TABLE IF NOT EXISTS `outgoing` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `product_id` INT NOT NULL,
    `quantity` INT NOT NULL,
    `destination` VARCHAR(100),          -- куда ушло
    `shipped_date` DATE,                 -- дата отгрузки
    `notes` TEXT,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (`product_id`) REFERENCES `products`(`id`) ON DELETE CASCADE
);

-- Индексы
CREATE INDEX `idx_stock_product` ON `stock`(`product_id`);
CREATE INDEX `idx_incoming_date` ON `incoming`(`received_date`);
CREATE INDEX `idx_outgoing_date` ON `outgoing`(`shipped_date`);