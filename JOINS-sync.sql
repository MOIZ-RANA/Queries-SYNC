CREATE TABLE customer(
	customer_id INT PRIMARY KEY,
	name VARCHAR(30),
	city VARCHAR(30),
	Signup_DATE DATE
);
INSERT INTO customer VALUES
(1,'Ali','Lahore','2024-10-01'),
(2,'Sara','Karachi','2024-02-15'),
(3,'Ahmad','Lahore','2024-03-05'),
(4,'Ayesha','Islambad','2024-01-25'),
(5,'Bilal','Karachi','2024-04-01');

CREATE TABLE orders(
	order_id INT PRIMARY KEY,
	customer_id INT,
	Order_date DATE,
	total_amount INT
);
INSERT INTO orders VALUES
(101,2,'2024-04-01',5000),
(102,2,'2024-04-03',7000),
(103,1,'2024-04-10',3000),
(104,3,'2024-04-12',2000),
(105,2,'2024-04-15',10000);

CREATE TABLE items(
	item_id INT PRIMARY KEY,
	order_id INT,
	product_id INT,
	quantity INT,
	price INT
);

INSERT INTO items VALUES
(1,101,201,2,2000),
(2,101,202,1,1000),
(3,102,203,2,3500),
(4,103,201,1,2000),
(5,104,204,2,1000),
(6,105,205,5,2000);

SELECT * FROM items;
CREATE TABLE pruducts(
	product_id INT PRIMARY KEY,
	product_name VARCHAR(30),
	category VARCHAR(30)
);
INSERT INTO pruducts VALUES
(201,'Laptop','Electronics'),
(202,'MOUSE','Electronics'),
(203,'Phone', 'Electronics'),
(204,'Chair','Furniture'),
(205,'Table','Furniture');
--Find all customers from Karachi, sorted by signup_date (latest first).
SELECT * FROM customer 
Where city='Karachi' 
Order BY signup_date DESC;
--Find total spending per customer.
SELECT name,SUM(total_amount) AS total_spending FROM customer
INNER JOIN orders ON customer.customer_id=orders.customer_id
GROUP BY name;

--Find customers who have spent more than 8000 in total.
SELECT name,SUM(total_amount) AS total_spent FROM customer
INNER JOIN orders ON customer.customer_id=orders.customer_id
GROUP BY name HAVING SUM(total_amount)>8000;

--Find customers who never placed any order.
SELECT *
FROM customer
LEFT JOIN orders ON customer.customer_id = orders.customer_id
WHERE order_id IS NULL;

--Classify orders into categories:
--“High” → amount > 8000
--“Medium” → 4000–8000
--“Low” → < 4000
SELECT order_id,
CASE
	WHEN total_amount>8000 THEN 'High'
	WHEN total_amount>4000 OR total_amount<8000 THEN 'Medium'
	ELSE 'LOW'
END AS categories
FROM orders;

--Find total quantity sold per product category,but only show categories where total quantity > 3
SELECT category,SUM(quantity) 
FROM pruducts INNER JOIN items 
ON pruducts.product_id=items.product_id 
GROUP BY category HAVING SUM(quantity)>3; 

--Find top 2 customers who spent the most money
SELECT name,SUM(total_amount) AS most_money FROM customer
INNER JOIN orders ON customer.customer_id=orders.customer_id
GROUP BY name ORDER BY SUM(total_amount) 
DESC LIMIT 2;

