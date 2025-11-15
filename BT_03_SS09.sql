-- Tạo bảng Products
CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL,
    product_name VARCHAR(200)
);
INSERT INTO Products (category_id, price, stock_quantity, product_name) VALUES
(1, 25000000, 50, 'Laptop Dell XPS 15'),
(1, 30000000, 40, 'Laptop MacBook Pro'),
(1, 20000000, 60, 'Laptop HP Pavilion'),
(2, 15000000, 100, 'Smartphone iPhone 15'),
(2, 12000000, 120, 'Smartphone Samsung S24'),
(2, 8000000, 150, 'Smartphone Xiaomi'),
(3, 500000, 200, 'Tai nghe Sony'),
(3, 300000, 300, 'Tai nghe JBL'),
(3, 150000, 400, 'Tai nghe Samsung'),
(4, 2000000, 80, 'Máy ảnh Canon'),
(4, 3000000, 60, 'Máy ảnh Nikon'),
(4, 1500000, 100, 'Máy ảnh Sony');
Create index idx_product_id on Products(category_id);
Create index idx_product_price on Products(price);
Explain analyze Select * from Products
Explain analyze Select * from Products WHERE category_id = 5 ORDER BY price;