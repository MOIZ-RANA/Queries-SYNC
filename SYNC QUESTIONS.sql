CREATE TABLE ccustomers (
    cid SERIAL PRIMARY KEY,
    fname VARCHAR(50),
    lname VARCHAR(50),
    city VARCHAR(50),
    s_date DATE
);
DROP TABLE ccustomers;

INSERT INTO ccustomers (fname, lname, city, s_date) VALUES
('John', 'Doe', 'New York', '2023-05-15'),
('Jane', 'Smith', 'California', '2023-11-20'),
('Alice', 'Johnson', 'New York', '2022-12-01'),
('Jack', 'Miller', 'Texas', '2023-01-10'),
('James', 'Wilson', 'California', '2024-02-14'),
('Jerry', 'Brown', 'New York', '2023-08-30'),
('Bob', 'Davis', 'California', '2023-03-22');

--The Specifics: "From the customers table, find everyone who signed up in 2023, lives in 'New York' or 'California', and has a name starting with the letter 'J'."

SELECT * FROM ccustomers WHERE s_date=2023 AND city='New York' OR city='California' AND fname LIKE 'J%';
CREATE TABLE products (
    pid SERIAL PRIMARY KEY,
    pname VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2),
    status VARCHAR(20),
    s_count INT
);
INSERT INTO products (pname, category, price, status, s_count) VALUES
('Smartphone X', 'Electronics', 899.99, 'In Stock', 50),
('USB Cable', 'Electronics', 15.00, 'In Stock', 100),
('Wireless Earbuds', 'Electronics', 120.00, 'Out of Stock', 0),
('Gaming Laptop', 'Electronics', 1500.00, 'Discontinued', 2),
('Office Chair', 'Furniture', 200.00, 'In Stock', 15),
('Old Tablet', 'Electronics', 300.00, 'Discontinued', 0),
('Led Monitor', 'Electronics', 250.00, 'In Stock', 10),
('Mechanical Keyboard', 'Electronics', 45.00, 'Out of Stock', 0);
SELECT * FROM products;

--"From the products table, I need a list of all products in the 'Electronics' category that cost more than $50. Sort the results so the most expensive items appear at the top."
SELECT * FROM products WHERE category='Electronics' AND price>50 ORDER BY price DESC;

--how me all products that are either 'Out of Stock' or have a status of 'Discontinued'. Only return the product_name and the stock_count."
SELECT pname,s_count from products  WHERE status='Out of Stock' OR status='Discontinued';

--"Find all customers who signed up after January 1st, 2023. Return their full name and signup date, ordered from the most recent signup to the oldest."

SELECT fname,s_date FROM ccustomers WHERE s_date>'2023-01-10' ORDER BY s_date DESC;













