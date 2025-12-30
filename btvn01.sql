CREATE SCHEMA session06_btvn01;
USE session06_btvn01;

CREATE TABLE categories (
categoris_id INT auto_increment primary key,
categoris_name VARCHAR(255)
);

CREATE TABLE products (
product_id INT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR(255),
product_price DOUBLE,
categoris_id INT,
FOREIGN KEY (categoris_id) REFERENCES categories(categoris_id )
);

-- Thêm 3 sản phẩm mới vào bảng products
INSERT INTO products (product_name, product_price)
VALUES
('iPhone 15', 25000000),
('MacBook Air M2', 32000000),
('Tai nghe Bluetooth', 1500000);

SELECT * FROM products;
-- Cập nhật giá của một sản phẩm đã có
UPDATE products
set product_price = 27000000
WHERE product_id = 1 ;

-- Xóa một sản phẩm
Delete FROM products 
WHERE product_id = 2;

-- Hiển thị tất cả sản phẩm, sắp xếp theo giá
SELECT product_name AS `Tên sản phẩm`, product_price AS `Giá sản phẩm`
 FROM products
ORDER BY  product_price;

-- Thống kê số lượng sản phẩm cho từng danh mục
SELECT count(product_id) AS `Số lượng`, product_name
FROM products
GROUP BY product_name;
