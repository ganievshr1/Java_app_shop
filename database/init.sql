-- Устанавливаем кодировку соединения
SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

-- Создание базы данных
CREATE DATABASE IF NOT EXISTS shop
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Переключаемся на базу shop
USE shop;

-- =====================================================
-- Таблица пользователей
-- =====================================================
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- Таблица категорий
-- =====================================================
CREATE TABLE IF NOT EXISTS categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

-- =====================================================
-- Таблица товаров
-- =====================================================
CREATE TABLE IF NOT EXISTS products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    category_id INT,
    stock INT DEFAULT 0,
    image_url VARCHAR(500),
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- =====================================================
-- Таблица корзины
-- =====================================================
CREATE TABLE IF NOT EXISTS cart (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    UNIQUE KEY unique_cart_item (user_id, product_id)
);

-- =====================================================
-- Таблица заказов
-- =====================================================
CREATE TABLE IF NOT EXISTS orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- =====================================================
-- Таблица элементов заказа
-- =====================================================
CREATE TABLE IF NOT EXISTS order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

-- =====================================================
-- Вставка категорий (с игнорированием дубликатов)
-- =====================================================
INSERT IGNORE INTO categories (id, name, description) VALUES
(1, 'Электроника', 'Смартфоны, ноутбуки и аксессуары'),
(2, 'Смартфоны', 'Мобильные телефоны'),
(3, 'Ноутбуки', 'Портативные компьютеры'),
(4, 'Аксессуары', 'Наушники, чехлы и гаджеты'),
(5, 'Одежда', 'Мужская и женская одежда');

-- =====================================================
-- Вставка товаров (20 штук)
-- =====================================================
INSERT IGNORE INTO products (name, description, price, category_id, stock) VALUES
-- Ноутбуки (категория 3)
('Ноутбук Lenovo IdeaPad 3', '15.6 дюймов, Intel Core i5, 8GB RAM, 512GB SSD', 69999.99, 3, 15),
('Ноутбук HP Pavilion', 'AMD Ryzen 5, 16GB RAM, 512GB SSD', 84999.99, 3, 10),
('Ноутбук MacBook Air', 'Apple M1, 8GB RAM, 256GB SSD', 99999.99, 3, 12),
('Ноутбук ASUS ROG', 'Игровой, Intel Core i7, 16GB RAM, RTX 3060', 129999.99, 3, 5),

-- Смартфоны (категория 2)
('Смартфон Samsung Galaxy S23', '128GB, 8GB RAM, 50MP камера, AMOLED экран', 79999.99, 2, 25),
('Смартфон iPhone 14', '128GB, 6GB RAM, A15 Bionic, 5G', 79999.99, 2, 20),
('Смартфон Xiaomi Redmi Note 12', '128GB, 8GB RAM, 108MP камера, 120Hz экран', 29999.99, 2, 40),
('Смартфон Google Pixel 7', '128GB, 8GB RAM, лучшая камера, чистый Android', 59999.99, 2, 12),
('Смартфон OnePlus 11', '256GB, 16GB RAM, 100W зарядка, Snapdragon 8 Gen 2', 69999.99, 2, 10),

-- Аксессуары (категория 4)
('Наушники Sony WH-1000XM5', 'Беспроводные, активное шумоподавление, 30 часов работы', 3999.99, 4, 20),
('Наушники AirPods Pro 2', 'Шумоподавление, адаптивная прозрачность, пространственное аудио', 24999.99, 4, 25),
('Смарт-часы Apple Watch Series 8', 'GPS, 45mm, отслеживание здоровья, падения', 42999.99, 4, 15),
('Смарт-часы Samsung Galaxy Watch 6', '40mm, спортивные трекеры, мониторинг сна', 29999.99, 4, 12),
('Портативный аккумулятор 20000mAh', 'Быстрая зарядка, 2 USB порта, LED индикатор', 4999.99, 4, 40),

-- Одежда (категория 5)
('Футболка хлопковая', '100% хлопок, цвет черный, размеры S-XXL', 1999.99, 5, 100),
('Джинсы Slim Fit', 'Узкий крой, синие, 98% хлопок', 5999.99, 5, 70),
('Платье летнее', 'Легкое, цветочный принт, натуральные ткани', 4999.99, 5, 60),
('Куртка джинсовая', 'Демисезонная, утеплитель, стильный дизайн', 8999.99, 5, 40),
('Кроссовки Nike Air Max', 'Мужские, размеры 40-45, амортизация Air', 11999.99, 5, 50),
('Кроссовки Adidas Ultraboost', 'Женские, белые, беговая подошва Boost', 15999.99, 5, 40);

-- =====================================================
-- Тестовые пользователи (пароли захешированы MD5)
-- user: password123
-- admin: password123
-- =====================================================
INSERT IGNORE INTO users (username, email, password, role) VALUES
('user', 'user@example.com', '482c811da5d5b4bc6d497ffa98491e38', 'user'),
('admin', 'admin@example.com', '21232f297a57a5a743894a0e4a801fc3', 'admin');

-- =====================================================
-- Проверка успешности создания
-- =====================================================
SELECT '✅ База данных успешно создана!' AS Status;
SELECT COUNT(*) AS 'Всего товаров' FROM products;
SELECT COUNT(*) AS 'Всего категорий' FROM categories;
SELECT COUNT(*) AS 'Всего пользователей' FROM users;

-- Просмотр первых 5 товаров
SELECT id, name, price FROM products LIMIT 5;