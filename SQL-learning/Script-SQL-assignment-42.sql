
CREATE DATABASE IF NOT EXISTS marketplace_db;


CREATE TABLE IF NOT EXISTS marketplace_db.users (
    id INT AUTO_INCREMENT UNIQUE PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'seller', 'user') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
    updated_at TIMESTAMP,
    deleted_at TIMESTAMP
);

CREATE TABLE IF NOT EXISTS marketplace_db.product_categories (
    id INT AUTO_INCREMENT UNIQUE PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
    updated_at TIMESTAMP,
    deleted_at TIMESTAMP
);


CREATE TABLE IF NOT EXISTS marketplace_db.products (
    id INT AUTO_INCREMENT UNIQUE PRIMARY KEY,
    user_id INT NOT NULL,
    category_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
    updated_at TIMESTAMP,
    deleted_at TIMESTAMP,

    CONSTRAINT fk_products_users
        FOREIGN KEY (user_id)
        REFERENCES marketplace_db.users(id),

    CONSTRAINT fk_products_categories
        FOREIGN KEY (category_id)
        REFERENCES marketplace_db.product_categories(id)
);


CREATE TABLE marketplace_db.orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    total DECIMAL(10,2) NOT NULL,
    status ENUM('pending', 'paid', 'processing', 'completed', 'cancelled') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
    updated_at TIMESTAMP NULL,
    deleted_at TIMESTAMP NULL,

    CONSTRAINT fk_orders_users
    FOREIGN KEY (user_id)
    REFERENCES marketplace_db.users(id)
);


CREATE TABLE IF NOT EXISTS marketplace_db.order_items (
    id INT AUTO_INCREMENT UNIQUE PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    qty INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
    updated_at TIMESTAMP,
    deleted_at TIMESTAMP,

    CONSTRAINT fk_order_items_orders
        FOREIGN KEY (order_id)
        REFERENCES marketplace_db.orders(id),

    CONSTRAINT fk_order_items_products
        FOREIGN KEY (product_id)
        REFERENCES marketplace_db.products(id)
);

INSERT INTO marketplace_db.users
(name, email, password, role)
VALUES
('Bang Jeemin', 'jeemin@example.com', 'DUMMY_NOT_FOR_LOGIN', 'seller'),
('Mai', 'mai@example.com', 'DUMMY_NOT_FOR_LOGIN', 'seller'),
('Koko', 'koko@example.com', 'DUMMY_NOT_FOR_LOGIN', 'user'),
('Ryu Sarang', 'sarang@example.com', 'DUMMY_NOT_FOR_LOGIN', 'user'),
('Choi Jungeun', 'jungeun@example.com', 'DUMMY_NOT_FOR_LOGIN', 'seller'),
('Wonhee', 'wonhee@example.com', 'DUMMY_NOT_FOR_LOGIN', 'seller'),
('Minju', 'minju@example.com', 'DUMMY_NOT_FOR_LOGIN', 'seller'),
('Moka', 'moka@example.com', 'DUMMY_NOT_FOR_LOGIN', 'user'),
('Iroha', 'iroha@example.com', 'DUMMY_NOT_FOR_LOGIN', 'user'),
('Yunah', 'yunah@example.com', 'DUMMY_NOT_FOR_LOGIN', 'user'),
('Mingyu', 'mingyu@example.com', 'DUMMY_NOT_FOR_LOGIN', 'seller'),
('Wonwoo', 'wonwoo@example.com', 'DUMMY_NOT_FOR_LOGIN', 'seller'),
('Hoshi', 'hoshi@example.com', 'DUMMY_NOT_FOR_LOGIN', 'seller'),
('Woozi', 'woozi@example.com', 'DUMMY_NOT_FOR_LOGIN', 'user'),
('S.Coups', 'scoups@example.com', 'DUMMY_NOT_FOR_LOGIN', 'user');

INSERT INTO marketplace_db.product_categories
(name, description)
VALUES
('3D Sofa Models', 'Model sofa 3D untuk desain interior'),
('3D Chair Models', 'Model kursi 3D untuk visualisasi ruangan'),
('3D Table Models', 'Model meja 3D untuk desain interior'),
('3D Bed Models', 'Model tempat tidur 3D'),
('3D Cabinet Models', 'Model lemari dan kabinet 3D'),
('Furniture Blueprints', 'Gambar teknis dan rancangan furnitur'),
('Interior Design Templates', 'Template desain interior digital'),
('Living Room Design', 'Desain ruang tamu digital'),
('Bedroom Design', 'Desain kamar tidur digital'),
('Kitchen Design', 'Desain dapur digital'),
('Office Furniture Design', 'Desain furnitur kantor'),
('Furniture CAD Files', 'File CAD untuk perancangan furnitur'),
('Room Layout Templates', 'Template tata letak ruangan'),
('Minimalist Furniture Design', 'Desain furnitur minimalis'),
('Modern Interior Design', 'Desain interior bergaya modern');

INSERT INTO marketplace_db.products
(user_id, category_id, name, description, price, stock)
SELECT
    u.id,
    c.id,
    p.name,
    p.description,
    p.price,
    p.stock
FROM (
    SELECT
        'jeemin@example.com' AS email,
        '3D Sofa Models' AS category,
        'Modern Minimalist Sofa 3D' AS name,
        'Model sofa minimalis untuk interior modern' AS description,
        150000 AS price,
        20 AS stock

    UNION ALL SELECT
        'mai@example.com',
        '3D Sofa Models',
        'Luxury Leather Sofa 3D',
        'Model sofa kulit premium untuk ruang tamu',
        350000,
        10

    UNION ALL SELECT
        'jungeun@example.com',
        '3D Sofa Models',
        'Scandinavian Sofa 3D',
        'Model sofa bergaya Scandinavian',
        125000,
        15

    UNION ALL SELECT
        'wonhee@example.com',
        '3D Sofa Models',
        'Classic Velvet Sofa 3D',
        'Model sofa klasik dengan material velvet',
        175000,
        0

    UNION ALL SELECT
        'minju@example.com',
        '3D Sofa Models',
        'Premium Sofa Collection 3D',
        'Koleksi model sofa premium',
        750000,
        8

    UNION ALL SELECT
        'mingyu@example.com',
        '3D Chair Models',
        'Ergonomic Office Chair 3D',
        'Model kursi kerja ergonomis',
        85000,
        25

    UNION ALL SELECT
        'wonwoo@example.com',
        '3D Chair Models',
        'Gaming Chair 3D Model',
        'Model kursi gaming modern',
        120000,
        12

    UNION ALL SELECT
        'hoshi@example.com',
        '3D Table Models',
        'Japanese Coffee Table 3D',
        'Model meja kopi bergaya Jepang',
        95000,
        18

    UNION ALL SELECT
        'jeemin@example.com',
        '3D Table Models',
        'Luxury Dining Table 3D',
        'Model meja makan mewah',
        550000,
        5

    UNION ALL SELECT
        'mai@example.com',
        '3D Bed Models',
        'Modern King Size Bed 3D',
        'Model tempat tidur modern ukuran king',
        450000,
        7

    UNION ALL SELECT
        'jungeun@example.com',
        '3D Cabinet Models',
        'Minimalist Wardrobe 3D',
        'Model lemari pakaian minimalis',
        180000,
        0

    UNION ALL SELECT
        'wonhee@example.com',
        'Furniture Blueprints',
        'Wooden Furniture Blueprint',
        'Blueprint untuk pembuatan furnitur kayu',
        65000,
        30

    UNION ALL SELECT
        'minju@example.com',
        'Interior Design Templates',
        'Minimalist Bedroom Template',
        'Template desain kamar tidur minimalis',
        200000,
        14

    UNION ALL SELECT
        'mingyu@example.com',
        'Living Room Design',
        'Complete Living Room Design',
        'Paket desain ruang tamu lengkap',
        850000,
        6

    UNION ALL SELECT
        'wonwoo@example.com',
        'Kitchen Design',
        'Modern Kitchen Interior Design',
        'Desain interior dapur modern',
        650000,
        9
) AS p
INNER JOIN marketplace_db.users u
    ON u.email = p.email
INNER JOIN marketplace_db.product_categories c
    ON c.name = p.category;

SELECT
    id,
    name,
    price,
    stock
FROM marketplace_db.products;

SELECT COUNT(*) AS total_products
FROM marketplace_db.products;

SELECT
    p.name AS product_name,
    u.name AS seller_name,
    c.name AS category_name,
    p.price,
    p.stock
FROM marketplace_db.products p
INNER JOIN marketplace_db.users u
    ON p.user_id = u.id
INNER JOIN marketplace_db.product_categories c
    ON p.category_id = c.id;

USE marketplace_db;

CREATE TEMPORARY TABLE marketplace_db.order_seed (
    order_number VARCHAR(50),
    buyer_email VARCHAR(255),
    product_name VARCHAR(255)
);

INSERT INTO marketplace_db.order_seed
(order_number, buyer_email, product_name)
VALUES
('ORD-001', 'jeemin@example.com', 'Modern Minimalist Sofa 3D'),
('ORD-002', 'mai@example.com', 'Luxury Leather Sofa 3D'),
('ORD-003', 'koko@example.com', 'Scandinavian Sofa 3D'),
('ORD-004', 'sarang@example.com', 'Premium Sofa Collection 3D'),
('ORD-005', 'jungeun@example.com', 'Ergonomic Office Chair 3D'),
('ORD-006', 'wonhee@example.com', 'Gaming Chair 3D Model'),
('ORD-007', 'minju@example.com', 'Japanese Coffee Table 3D'),
('ORD-008', 'moka@example.com', 'Luxury Dining Table 3D'),
('ORD-009', 'iroha@example.com', 'Modern King Size Bed 3D'),
('ORD-010', 'yunah@example.com', 'Wooden Furniture Blueprint'),
('ORD-011', 'mingyu@example.com', 'Minimalist Bedroom Template'),
('ORD-012', 'wonwoo@example.com', 'Complete Living Room Design'),
('ORD-013', 'hoshi@example.com', 'Modern Kitchen Interior Design'),
('ORD-014', 'woozi@example.com', 'Modern Minimalist Sofa 3D'),
('ORD-015', 'scoups@example.com', 'Scandinavian Sofa 3D');

SELECT
    s.buyer_email,
    u.id AS user_id,
    u.name
FROM marketplace_db.order_seed s
JOIN marketplace_db.users u
    ON s.buyer_email = u.email;

SELECT
    s.order_number,
    u.id AS user_id,
    p.id AS product_id,
    p.price
FROM marketplace_db.order_seed s
JOIN marketplace_db.users u
    ON s.buyer_email = u.email
JOIN marketplace_db.products p
    ON s.product_name = p.name;

INSERT INTO marketplace_db.orders
(user_id, order_number, total, status)
SELECT
    u.id,
    s.order_number,
    p.price,
    'paid'
FROM marketplace_db.order_seed s
INNER JOIN marketplace_db.users u
    ON s.buyer_email = u.email
INNER JOIN marketplace_db.products p
    ON s.product_name = p.name
WHERE NOT EXISTS (
    SELECT 1
    FROM marketplace_db.orders o
    WHERE o.order_number = s.order_number
);


SELECT
    o.id,
    o.order_number,
    u.name AS buyer_name,
    o.total,
    o.status
FROM marketplace_db.orders o
LEFT JOIN marketplace_db.users u
    ON o.user_id = u.id
ORDER BY o.id;

SHOW CREATE TABLE marketplace_db.product_categories;

SELECT
    id,
    order_number,
    total
FROM marketplace_db.orders
ORDER BY id;

INSERT INTO marketplace_db.order_items
(order_id, product_id, qty, price, total)
SELECT
    o.id,
    p.id,
    1,
    p.price,
    p.price * 1
FROM marketplace_db.order_seed s
INNER JOIN marketplace_db.orders o
    ON s.order_number = o.order_number
INNER JOIN marketplace_db.products p
    ON s.product_name = p.name
WHERE NOT EXISTS (
    SELECT 1
    FROM marketplace_db.order_items oi
    WHERE oi.order_id = o.id
      AND oi.product_id = p.id
);

SELECT
    oi.id,
    o.order_number,
    p.name AS product_name,
    oi.qty,
    oi.price,
    oi.total
FROM marketplace_db.order_items oi
INNER JOIN marketplace_db.orders o
    ON oi.order_id = o.id
INNER JOIN marketplace_db.products p
    ON oi.product_id = p.id
ORDER BY oi.id;

SELECT
    o.order_number,
    o.total AS order_total,
    SUM(oi.total) AS items_total
FROM marketplace_db.orders o
INNER JOIN marketplace_db.order_items oi
    ON o.id = oi.order_id
GROUP BY
    o.id,
    o.order_number,
    o.total;

-- SQL Fundamentals

SELECT *
FROM marketplace_db.products;

SELECT
    name,
    price
FROM marketplace_db.products;

SELECT
    name,
    price
FROM marketplace_db.products
WHERE price BETWEEN 50000 AND 200000;

SELECT
    name,
    price,
    stock
FROM marketplace_db.products
WHERE stock = 0
   OR price > 500000;

SELECT
    name,
    price
FROM marketplace_db.products
ORDER BY price DESC
LIMIT 5;

-- Aggregation & Conditional Logic

SELECT
    COUNT(*) AS total_users
FROM marketplace_db.users;

SELECT
    COUNT(*) AS total_products
FROM marketplace_db.products;

SELECT
    COUNT(*) AS available_products
FROM marketplace_db.products
WHERE stock > 0;

SELECT
    c.name AS category_name,
    COUNT(p.id) AS total_products
FROM marketplace_db.product_categories c
LEFT JOIN marketplace_db.products p
    ON c.id = p.category_id
GROUP BY
    c.id,
    c.name;

SELECT
    c.name AS category_name,
    ROUND(AVG(p.price), 2) AS average_price
FROM marketplace_db.product_categories c
LEFT JOIN marketplace_db.products p
    ON c.id = p.category_id
GROUP BY
    c.id,
    c.name;

SELECT
    c.name AS category_name,
    COUNT(p.id) AS total_products
FROM marketplace_db.product_categories c
INNER JOIN marketplace_db.products p
    ON c.id = p.category_id
GROUP BY
    c.id,
    c.name
HAVING COUNT(p.id) > 3;

-- JOIN statements

SELECT
    p.name,
    c.name
FROM marketplace_db.products p
INNER JOIN marketplace_db.product_categories c
    ON p.category_id = c.id;

SELECT
    p.name AS product_name,
    c.name AS category_name,
    p.price,
    p.stock
FROM marketplace_db.products p
INNER JOIN marketplace_db.product_categories c
    ON p.category_id = c.id;

SELECT
    c.name AS category_name,
    p.name AS product_name
FROM marketplace_db.product_categories c
LEFT JOIN marketplace_db.products p
    ON c.id = p.category_id
ORDER BY c.name;

SELECT
    u.name AS user_name,
    o.order_number,
    o.total,
    o.status
FROM marketplace_db.users u
LEFT JOIN marketplace_db.orders o
    ON u.id = o.user_id
ORDER BY u.name;

SELECT
    o.order_number,
    u.name AS buyer_name,
    o.total,
    o.status,
    o.created_at
FROM marketplace_db.orders o
INNER JOIN marketplace_db.users u
    ON o.user_id = u.id
ORDER BY o.created_at DESC;

SELECT
    p.name AS product_name,
    u.name AS seller_name,
    p.price,
    p.stock
FROM marketplace_db.products p
INNER JOIN marketplace_db.users u
    ON p.user_id = u.id
ORDER BY u.name;

SELECT
    o.order_number,
    u.name AS buyer_name,
    p.name AS product_name,
    oi.qty,
    oi.price,
    oi.total
FROM marketplace_db.orders o
INNER JOIN marketplace_db.users u
    ON o.user_id = u.id
INNER JOIN marketplace_db.order_items oi
    ON o.id = oi.order_id
INNER JOIN marketplace_db.products p
    ON oi.product_id = p.id
ORDER BY o.order_number;

-- 

SHOW INDEX FROM marketplace_db.products;

EXPLAIN FORMAT=TRADITIONAL
SELECT
    id,
    name,
    price
FROM marketplace_db.products
WHERE price BETWEEN 50000 AND 200000;

EXPLAIN FORMAT=TRADITIONAL
SELECT
    id,
    order_number,
    total,
    status
FROM marketplace_db.orders
WHERE status = 'paid';

SELECT id, name, price
FROM marketplace_db.products
WHERE price BETWEEN 50000 AND 200000;