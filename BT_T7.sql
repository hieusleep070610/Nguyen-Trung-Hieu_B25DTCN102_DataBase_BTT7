CREATE DATABASE MINI_MART_DB;
USE MINI_MART_DB;

CREATE TABLE customers(
    customers_id INT PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(50) NOT NULL,
    customer_type ENUM('Normal','VIP') DEFAULT 'Normal'
);

CREATE TABLE products(
    products_id INT PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(20) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK(price > 0),
    stock INT NOT NULL CHECK(stock >=0)
);

CREATE TABLE orders(
    order_id INT PRIMARY KEY,
    customers_id INT NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('completed','cancelled') NOT NULL,
    FOREIGN KEY(customers_id) REFERENCES customers(customers_id)
);

CREATE TABLE order_details(
    order_details_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK(quantity >0),
    total_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY(order_id) REFERENCES orders(order_id),
    FOREIGN KEY(product_id) REFERENCES products(products_id)
);

INSERT INTO customers VALUES
(1,'Nguyen Van A','0987654321','Ha Noi','VIP'),
(2,'Tran Thi B','0987654322','Hai Phong','Normal'),
(3,'Le Van C','0987654323','Da Nang','VIP'),
(4,'Pham Thi D','0987654324','Hue','Normal'),
(5,'Hoang Van E','0987654325','Can Tho','Normal'),
(6,'Vu Thi F','0987654326','Ha Noi','Normal'),
(7,'Do Van G','0987654327','Nam Dinh','Normal');

INSERT INTO products VALUES
(1,'Gao ST25','Food',180000,30),
(2,'Mi Tom Hao Hao','Food',4500,200),
(3,'Sua Tuoi Vinamilk','Drink',32000,50),
(4,'Pepsi Lon','Drink',10000,100),
(5,'Nuoc Cam Ep','Drink',25000,0),
(6,'Nuoc Rua Chen','Household',35000,40),
(7,'Bot Giat Omo','Household',120000,20),
(8,'Banh Oreo','Food',18000,60),
(9,'Dau Goi Clear','Household',95000,25),
(10,'Cafe G7','Drink',85000,45);

INSERT INTO orders VALUES
(1,1,'2026-04-01','completed'),
(2,2,'2026-04-02','completed'),
(3,3,'2026-04-03','cancelled'),
(4,4,'2026-04-04','completed'),
(5,5,'2026-04-05','completed');

INSERT INTO order_details(order_id,product_id,quantity,total_price) VALUES
(1,1,2,360000),
(1,3,1,32000),
(2,2,10,45000),
(2,4,5,50000),
(4,1,1,180000),
(4,9,2,190000),
(5,2,6,27000),
(5,3,2,64000);

UPDATE products
SET stock = stock - 5
WHERE products_id = 1 AND stock >=5;
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_details;
