use cts_db;
CREATE TABLE Order_Details (

    order_id INT,

    product_id INT,

    order_date DATE,

    product_name VARCHAR(50),

    PRIMARY KEY (order_id, product_id)

);
 
 
INSERT INTO Order_Details VALUES

(1, 101, '2025-01-10', 'Laptop'),

(1, 102, '2025-01-10', 'Mouse'),

(2, 101, '2025-01-12', 'Laptop');
 
CREATE TABLE Orders (

    order_id INT PRIMARY KEY,

    order_date DATE

);
 
INSERT INTO Orders VALUES

(1, '2025-01-10'),

(2, '2025-01-12');
 
CREATE TABLE Products (

    product_id INT PRIMARY KEY,

    product_name VARCHAR(50)

);
 
INSERT INTO Products VALUES

(101, 'Laptop'),

(102, 'Mouse');
 
CREATE TABLE Order_Items (

    order_id INT,

    product_id INT,

    PRIMARY KEY (order_id, product_id),

    FOREIGN KEY (order_id) REFERENCES Orders(order_id),

    FOREIGN KEY (product_id) REFERENCES Products(product_id)

);
 
INSERT INTO Order_Items VALUES

(1, 101),

(1, 102),

(2, 101);

 select * from orders;
 