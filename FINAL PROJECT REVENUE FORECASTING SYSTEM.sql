CREATE DATABASE RevenueForecastDB;

USE RevenueForecastDB;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(100)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE Regions (
    region_id INT PRIMARY KEY AUTO_INCREMENT,
    region_name VARCHAR(50)
);

CREATE TABLE Sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    region_id INT,
    quantity INT,
    sale_date DATE,
    total_amount DECIMAL(10,2),

    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (region_id) REFERENCES Regions(region_id)
);

CREATE TABLE RevenueForecast (
    forecast_id INT PRIMARY KEY AUTO_INCREMENT,
    month_name VARCHAR(20),
    predicted_revenue DECIMAL(12,2),
    generated_date DATE
);

CREATE TABLE AuditLog (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    action_performed VARCHAR(100),
    action_date DATETIME
);

INSERT INTO Customers(customer_name, city, phone, email) VALUES
('Arun Kumar','Chennai','9876543201','arun1@gmail.com'),
('Priya Sharma','Madurai','9876543202','priya2@gmail.com'),
('Kavin Raj','Coimbatore','9876543203','kavin3@gmail.com'),
('Sneha Reddy','Trichy','9876543204','sneha4@gmail.com'),
('Rahul Das','Salem','9876543205','rahul5@gmail.com'),
('Aisha Khan','Erode','9876543206','aisha6@gmail.com'),
('Vikram Singh','Vellore','9876543207','vikram7@gmail.com'),
('Meena Devi','Tirunelveli','9876543208','meena8@gmail.com'),
('Rohit Kumar','Karur','9876543209','rohit9@gmail.com'),
('Pooja Sharma','Thoothukudi','9876543210','pooja10@gmail.com'),
('Ajay Kumar','Chennai','9876543211','ajay11@gmail.com'),
('Divya Sri','Madurai','9876543212','divya12@gmail.com'),
('Harish Kumar','Coimbatore','9876543213','harish13@gmail.com'),
('Nisha','Trichy','9876543214','nisha14@gmail.com'),
('Sanjay','Salem','9876543215','sanjay15@gmail.com'),
('Deepika','Erode','9876543216','deepika16@gmail.com'),
('Varun','Vellore','9876543217','varun17@gmail.com'),
('Keerthi','Tirunelveli','9876543218','keerthi18@gmail.com'),
('Mohan','Karur','9876543219','mohan19@gmail.com'),
('Anjali','Thoothukudi','9876543220','anjali20@gmail.com'),
('Ramesh','Chennai','9876543221','ramesh21@gmail.com'),
('Lavanya','Madurai','9876543222','lavanya22@gmail.com'),
('Suresh','Coimbatore','9876543223','suresh23@gmail.com'),
('Preethi','Trichy','9876543224','preethi24@gmail.com'),
('Dinesh','Salem','9876543225','dinesh25@gmail.com'),
('Karthik','Erode','9876543226','karthik26@gmail.com'),
('Swetha','Vellore','9876543227','swetha27@gmail.com'),
('Ganesh','Tirunelveli','9876543228','ganesh28@gmail.com'),
('Yamini','Karur','9876543229','yamini29@gmail.com'),
('Akash','Thoothukudi','9876543230','akash30@gmail.com'),
('Naveen','Chennai','9876543231','naveen31@gmail.com'),
('Reshma','Madurai','9876543232','reshma32@gmail.com'),
('Saravanan','Coimbatore','9876543233','saravanan33@gmail.com'),
('Monika','Trichy','9876543234','monika34@gmail.com'),
('Praveen','Salem','9876543235','praveen35@gmail.com'),
('Harini','Erode','9876543236','harini36@gmail.com'),
('Bharath','Vellore','9876543237','bharath37@gmail.com'),
('Shalini','Tirunelveli','9876543238','shalini38@gmail.com'),
('Ashwin','Karur','9876543239','ashwin39@gmail.com'),
('Ritika','Thoothukudi','9876543240','ritika40@gmail.com'),
('Abishek','Chennai','9876543241','abishek41@gmail.com'),
('Nivetha','Madurai','9876543242','nivetha42@gmail.com'),
('Kishore','Coimbatore','9876543243','kishore43@gmail.com'),
('Vaishnavi','Trichy','9876543244','vaishnavi44@gmail.com'),
('Manoj','Salem','9876543245','manoj45@gmail.com'),
('Sathya','Erode','9876543246','sathya46@gmail.com'),
('Jeeva','Vellore','9876543247','jeeva47@gmail.com'),
('Pavithra','Tirunelveli','9876543248','pavithra48@gmail.com'),
('Lokesh','Karur','9876543249','lokesh49@gmail.com'),
('Janani','Thoothukudi','9876543250','janani50@gmail.com');

INSERT INTO Products(product_name, category, price) VALUES
('Laptop','Electronics',55000),
('Mobile','Electronics',25000),
('Headphones','Accessories',2000),
('Keyboard','Accessories',1500),
('Mouse','Accessories',800),
('Monitor','Electronics',12000),
('Printer','Electronics',9000),
('Tablet','Electronics',30000),
('Camera','Electronics',45000),
('Smart Watch','Wearables',5000);

INSERT INTO Regions(region_name) VALUES
('North'),
('South'),
('East'),
('West'),
('Central');

INSERT INTO Sales(customer_id, product_id, region_id, quantity, sale_date, total_amount) VALUES
(1,1,1,1,'2026-01-01',55000),
(2,2,2,2,'2026-01-02',50000),
(3,3,3,3,'2026-01-03',6000),
(4,4,4,2,'2026-01-04',3000),
(5,5,5,5,'2026-01-05',4000),
(6,6,1,1,'2026-01-06',12000),
(7,7,2,1,'2026-01-07',9000),
(8,8,3,1,'2026-01-08',30000),
(9,9,4,1,'2026-01-09',45000),
(10,10,5,2,'2026-01-10',10000),
(11,1,1,1,'2026-01-11',55000),
(12,2,2,2,'2026-01-12',50000),
(13,3,3,3,'2026-01-13',6000),
(14,4,4,2,'2026-01-14',3000),
(15,5,5,5,'2026-01-15',4000),
(16,6,1,1,'2026-01-16',12000),
(17,7,2,1,'2026-01-17',9000),
(18,8,3,1,'2026-01-18',30000),
(19,9,4,1,'2026-01-19',45000),
(20,10,5,2,'2026-01-20',10000),
(21,1,1,1,'2026-01-21',55000),
(22,2,2,2,'2026-01-22',50000),
(23,3,3,3,'2026-01-23',6000),
(24,4,4,2,'2026-01-24',3000),
(25,5,5,5,'2026-01-25',4000),
(26,6,1,1,'2026-01-26',12000),
(27,7,2,1,'2026-01-27',9000),
(28,8,3,1,'2026-01-28',30000),
(29,9,4,1,'2026-01-29',45000),
(30,10,5,2,'2026-01-30',10000),
(31,1,1,1,'2026-02-01',55000),
(32,2,2,2,'2026-02-02',50000),
(33,3,3,3,'2026-02-03',6000),
(34,4,4,2,'2026-02-04',3000),
(35,5,5,5,'2026-02-05',4000),
(36,6,1,1,'2026-02-06',12000),
(37,7,2,1,'2026-02-07',9000),
(38,8,3,1,'2026-02-08',30000),
(39,9,4,1,'2026-02-09',45000),
(40,10,5,2,'2026-02-10',10000),
(41,1,1,1,'2026-02-11',55000),
(42,2,2,2,'2026-02-12',50000),
(43,3,3,3,'2026-02-13',6000),
(44,4,4,2,'2026-02-14',3000),
(45,5,5,5,'2026-02-15',4000),
(46,6,1,1,'2026-02-16',12000),
(47,7,2,1,'2026-02-17',9000),
(48,8,3,1,'2026-02-18',30000),
(49,9,4,1,'2026-02-19',45000),
(50,10,5,2,'2026-02-20',10000);

select * from customers;

select * from products;

select * from regions;

select * from revenueforecast;

select * from sales;

SELECT * FROM Sales
WHERE total_amount > 30000;

SELECT * FROM Customers
LIMIT 5;

SELECT DISTINCT city
FROM Customers;

SELECT * FROM Products
ORDER BY price DESC;

SELECT region_id,
SUM(total_amount) AS TotalRevenue
FROM Sales
GROUP BY region_id;

SELECT region_id,
COUNT(*) AS TotalSales
FROM Sales
GROUP BY region_id
HAVING COUNT(*) > 5;

SELECT *
FROM Products
WHERE price BETWEEN 5000 AND 30000;

SELECT city
FROM Customers
UNION
SELECT region_name
FROM Regions;

SELECT 
AVG(total_amount) AS AverageRevenue
FROM Sales;

SELECT 
s.sale_id,
c.customer_name,
p.product_name,
s.total_amount
FROM Sales s
INNER JOIN Customers c
ON s.customer_id = c.customer_id
INNER JOIN Products p
ON s.product_id = p.product_id;

SELECT 
c.customer_id,
c.customer_name,
s.sale_id,
s.total_amount
FROM Customers c
LEFT JOIN Sales s  
ON c.customer_id = s.customer_id;

SELECT 
c.customer_name,
s.sale_id,
s.total_amount
FROM Customers c
RIGHT JOIN Sales s
ON c.customer_id = s.customer_id;

SELECT 
s.sale_id,
c.customer_name,
p.product_name,
r.region_name,
s.total_amount
FROM Sales s
JOIN Customers c ON s.customer_id = c.customer_id
JOIN Products p ON s.product_id = p.product_id
JOIN Regions r ON s.region_id = r.region_id;

SELECT customer_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Sales
    WHERE total_amount > 50000
);

CREATE VIEW MonthlyRevenue AS
SELECT 
MONTH(sale_date) AS MonthNo,
SUM(total_amount) AS Revenue
FROM Sales
GROUP BY MONTH(sale_date);

SELECT * FROM MonthlyRevenue;

CREATE TRIGGER trg_after_sale_insert
AFTER INSERT ON Sales
FOR EACH ROW
INSERT INTO AuditLog(action_performed, action_date)
VALUES ('New Sale Inserted', NOW());

INSERT INTO Sales(customer_id, product_id, region_id, quantity, sale_date, total_amount)
VALUES(1,2,1,1,'2026-03-01',25000);

SELECT * FROM AuditLog;

DELIMITER //

CREATE PROCEDURE GetTotalRevenue()
BEGIN
    SELECT 
    SUM(total_amount) AS TotalRevenue
    FROM Sales;
END //

DELIMITER ;

CALL GetTotalRevenue();

DELIMITER //

CREATE PROCEDURE ProductRevenueCursor()
BEGIN

DECLARE done INT DEFAULT FALSE;
DECLARE p_name VARCHAR(100);

DECLARE cur CURSOR FOR
SELECT product_name FROM Products;

DECLARE CONTINUE HANDLER FOR NOT FOUND
SET done = TRUE;

OPEN cur;

read_loop: LOOP

FETCH cur INTO p_name;

IF done THEN
LEAVE read_loop;
END IF;

SELECT p_name;

END LOOP;

CLOSE cur;

END //

DELIMITER ;

CALL ProductRevenueCursor();

SELECT
MONTH(sale_date) AS MonthNo,
SUM(total_amount) AS MonthlyRevenue
FROM Sales
GROUP BY MONTH(sale_date)
ORDER BY MonthNo;

