CREATE DATABASE SalesDB;
USE SalesDB;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    region VARCHAR(50)
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
INSERT INTO Customers VALUES
(1, 'Amit Sharma', 'North'),
(2, 'Riya Verma', 'South'),
(3, 'John Paul', 'West'),
(4, 'Sneha Singh', 'East');
INSERT INTO Products VALUES
(101, 'Laptop', 'Technology', 50000),
(102, 'Printer', 'Technology', 15000),
(103, 'Chair', 'Furniture', 7000),
(104, 'Table', 'Furniture', 12000);
INSERT INTO Orders VALUES
(1001, 1, 101, 2, '2023-01-10'),
(1002, 2, 103, 3, '2023-01-15'),
(1003, 3, 102, 1, '2023-02-01'),
(1004, 4, 104, 2, '2023-02-05'),
(1005, 1, 103, 1, '2023-03-01');
SELECT 
    c.customer_name,
    p.product_name,
    o.quantity,
    o.order_date
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Products p ON o.product_id = p.product_id;
SELECT 
    p.category,
    SUM(p.price * o.quantity) AS total_revenue
FROM Orders o
JOIN Products p ON o.product_id = p.product_id
GROUP BY p.category;
SELECT 
    c.region,
    SUM(p.price * o.quantity) AS regional_revenue
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Products p ON o.product_id = p.product_id
GROUP BY c.region
ORDER BY regional_revenue DESC;
SELECT customer_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders o
    JOIN Products p ON o.product_id = p.product_id
    GROUP BY customer_id
    HAVING SUM(p.price * o.quantity) > (
        SELECT AVG(total_spent)
        FROM (
            SELECT SUM(p.price * o.quantity) AS total_spent
            FROM Orders o
            JOIN Products p ON o.product_id = p.product_id
            GROUP BY customer_id
        ) AS avg_table
    )
);





