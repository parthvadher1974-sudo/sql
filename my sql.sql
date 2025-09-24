create database db;
use db;

/* 1. Create a table called employees with the following structure
 emp_id (integer, should not be NULL and should be a primary key)
 emp_name (text, should not be NULL)
 age (integer, should have a check constraint to ensure the age is at least 18)
 email (text, should be unique for each employee)
 salary (decimal, with a default value of 30,000).
 Write the SQL query to create the above table with all constraints. */
 #output
CREATE TABLE employees (
    emp_id INT NOT NULL PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    age INT CHECK (age >= 18),
    email VARCHAR(255) UNIQUE,
    salary DECIMAL(10,2) DEFAULT 30000
);


 /* 2. Explain the purpose of constraints and how they help maintain data integrity in a database. Provide examples of common types of constraints */
 #output
 -- Constraints in a database are rules applied to table columns that ensure the accuracy, reliability, and consistency of the data stored. They act like safeguards, preventing invalid or inconsistent data from being entered, which helps maintain **data integrity**. 
 
 
 
 /* 3.Why would you apply the NOT NULL constraint to a column? Can a primary key contain NULL values? Justify your answer. */
#output
 /* 
Why would you apply the NOT NULL constraint to a column?
1. The NOT NULL constraint ensures that a column must always have a value.  
2. It prevents storing NULL (unknown or missing) values in that column.  
3. This is useful when certain data is mandatory for each record.  
4. Example: In an employee table, columns like emp_id or emp_name should never be left empty.  
5. Applying NOT NULL improves data integrity by avoiding incomplete records.  

Can a primary key contain NULL values?
1. No, a primary key cannot contain NULL values.  
2. A primary key is used to uniquely identify each row in a table.  
3. By definition, a primary key is a combination of UNIQUE + NOT NULL constraints.  
4. If it allowed NULL, we could not uniquely identify a record because NULL means unknown value.  
5. Therefore, every primary key column automatically gets the NOT NULL property.  

Justification:
- Primary key ensures uniqueness and non-nullability.  
- Hence, a primary key column can never contain NULL values.  
*/


/* 
4. Explain the steps and SQL commands used to add or remove constraints on an existing table.  
#output
Steps to Add Constraint:  
1. Use ALTER TABLE command.  
2. Specify the table name.  
3. Use ADD CONSTRAINT keyword with the constraint type.  

Example (Adding UNIQUE constraint):  
ALTER TABLE employees  
ADD CONSTRAINT unique_email UNIQUE (email);  

Steps to Remove Constraint:  
1. Use ALTER TABLE command.  
2. Specify the table name.  
3. Use DROP CONSTRAINT (or DROP INDEX in MySQL for UNIQUE).  

Example (Removing UNIQUE constraint in MySQL):  
ALTER TABLE employees  
DROP INDEX unique_email;  
*/


/* 
5. Explain the consequences of attempting to insert, update, or delete data in a way that violates constraints.  
#output
Consequences:  
1. The database will reject the operation that violates the constraint.  
2. An error message is returned, and the data is not inserted/updated/deleted.  
3. This ensures data integrity is maintained.  

Examples of Constraint Violations:  
- Inserting NULL into a NOT NULL column → Error: "Column 'emp_name' cannot be null"  
- Inserting duplicate value in a UNIQUE column → Error: "Duplicate entry 'abc@example.com' for key 'unique_email'"  
- Inserting value failing CHECK constraint → Error: "Check constraint 'age' is violated"  
- Deleting a row referenced by a FOREIGN KEY → Error: "Cannot delete or update a parent row: a foreign key constraint fails"  

Thus, constraints act as rules to protect data integrity.  
*/


/* 
6. You created a products table without constraints as follows:
CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(50),
    price DECIMAL(10, 2)
);
Now, you realise that:  
- The product_id should be a primary key.  
- The price should have a default value of 50.00.  
output: 
Use ALTER TABLE to add constraints.  

ALTER TABLE products
ADD CONSTRAINT pk_product PRIMARY KEY (product_id);

ALTER TABLE products
ALTER price SET DEFAULT 50.00;  

This ensures product_id uniquely identifies each product, and price defaults to 50.00 when no value is provided.  
*/


/* 
7. You have two tables:
Students:
+------------+--------------+---------+
| student_id | student_name | class_id|
+------------+--------------+---------+
| 1          | Alice        | 101     |
| 2          | Bob          | 102     |
| 3          | Charlie      | 101     |
+------------+--------------+---------+
Classes:
+----------+-------------+
| class_id | class_name  |
+----------+-------------+
| 101      | Math        |
| 102      | Science     |
| 103      | History     |
+----------+-------------+
Query to fetch student_name and class_name for each student using INNER JOIN:
#output
SELECT s.student_name, c.class_name
FROM Students s
INNER JOIN Classes c
ON s.class_id = c.class_id;  
This will display each student with the name of the class they belong to.  
*/

-- --------------------------------------
-- Database Setup and Table Creation
-- --------------------------------------

-- Create Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT UNIQUE
);

INSERT INTO Orders (order_id, order_date, customer_id)
VALUES
    (1, '2024-01-01', 101),
    (2, '2024-01-03', 102);

-- Create Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name CHAR(20) UNIQUE
);

INSERT INTO Customers (customer_id, customer_name)
VALUES
    (101, 'Alice'),
    (102, 'Bob');

-- Create Products Table (corrected order_id to INT and NOT NULL removed for flexibility)
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name CHAR(20) UNIQUE,
    order_id INT
);

INSERT INTO Products (product_id, product_name, order_id)
VALUES
    (1, 'Laptop', 1),
    (2, 'Phone', NULL);

-- Create Sales Table
CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    product_id INT NOT NULL,
    amount FLOAT
);

INSERT INTO Sales (sale_id, product_id, amount)
VALUES
    (1, 101, 500),
    (2, 102, 300),
    (3, 101, 700);

-- Create Products Table (for Sales query)
CREATE TABLE Products_Sales (
    product_id INT PRIMARY KEY,
    product_name CHAR(20) UNIQUE
);

INSERT INTO Products_Sales (product_id, product_name)
VALUES
    (101, 'Laptop'),
    (102, 'Phone');

-- Create Order_Details Table
CREATE TABLE Order_Details (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT
);

INSERT INTO Order_Details (order_id, product_id, quantity)
VALUES
    (1, 101, 2),
    (1, 102, 1),
    (2, 101, 3);

-- --------------------------------------
-- Query 8: List all products with order_id, customer_name, and product_name
-- --------------------------------------
SELECT 
    o.order_id,
    c.customer_name,
    p.product_name
FROM 
    Orders o
LEFT JOIN Products p ON o.order_id = p.order_id
LEFT JOIN Customers c ON o.customer_id = c.customer_id

UNION

SELECT 
    p.order_id,
    NULL AS customer_name,
    p.product_name
FROM 
    Products p
LEFT JOIN Orders o ON p.order_id = o.order_id
WHERE o.order_id IS NULL;

-- --------------------------------------
-- Query 9: Total sales amount for each product
-- --------------------------------------
SELECT 
    p.product_name,
    SUM(s.amount) AS total_sales
FROM 
    Sales s
INNER JOIN Products_Sales p ON s.product_id = p.product_id
GROUP BY 
    p.product_name;

-- --------------------------------------
-- Query 10: Order_id, customer_name, and quantity of products ordered
-- --------------------------------------
SELECT 
    o.order_id,
    c.customer_name,
    od.quantity
FROM 
    Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id
INNER JOIN Order_Details od ON o.order_id = od.order_id;

-- --------------------------------------
-- Maven Movies Database Queries
-- --------------------------------------

-- Query 1: Identify primary and foreign keys in Maven Movies DB
-- Note: This is a descriptive answer, not executable SQL
/*
Primary Keys (PK):
- actor: actor_id
- address: address_id
- category: category_id
- city: city_id
- customer: customer_id
- film: film_id
- inventory: inventory_id
- payment: payment_id
- rental: rental_id
- staff: staff_id
- store: store_id

Foreign Keys (FK):
- address: city_id (references city.city_id)
- city: country_id (references country.country_id)
- customer: store_id (references store.store_id), address_id (references address.address_id)
- film: language_id (references language.language_id), original_language_id (references language.language_id)
- film_actor: actor_id (references actor.actor_id), film_id (references film.film_id)
- inventory: film_id (references film.film_id), store_id (references store.store_id)
- payment: customer_id (references customer.customer_id), rental_id (references rental.rental_id), staff_id (references staff.staff_id)
- rental: customer_id (references customer.customer_id), inventory_id (references inventory.inventory_id), staff_id (references staff.staff_id)

Differences:
- Primary Key: Uniquely identifies each record in a table, cannot be NULL, and ensures data integrity.
- Foreign Key: Links to a primary key in another table, enforces referential integrity, and can be NULL (if not restricted).
*/

-- Query 2: List all details of actors
SELECT * FROM actor;

-- Query 3: List all customer information
SELECT * FROM customer;

-- Query 4: List different countries
SELECT DISTINCT country FROM country;

-- Query 5: Display all active customers
SELECT * FROM customer WHERE active = 1;

-- Query 6: List rental IDs for customer with ID 1
SELECT rental_id FROM rental WHERE customer_id = 1;

-- Query 7: Films with rental duration > 5
SELECT * FROM film WHERE rental_duration > 5;

-- Query 8: Count films with replacement cost > 15 and < 20
SELECT COUNT(*) FROM film WHERE replacement_cost > 15 AND replacement_cost < 20;

-- Query 9: Count unique first names of actors
SELECT COUNT(DISTINCT first_name) FROM actor;

-- Query 10: First 10 customer records
SELECT * FROM customer LIMIT 10;

-- Query 11: First 3 customers whose first name starts with 'A'
SELECT * FROM customer WHERE first_name LIKE 'A%' LIMIT 3;

-- Query 12: Names of first 5 movies rated 'R'
SELECT title FROM film WHERE rating = 'R' LIMIT 5;

-- Query 13: Customers whose first name starts with 'A'
SELECT * FROM customer WHERE first_name LIKE 'A%';

-- Query 14: Customers whose first name ends with 'a'
SELECT * FROM customer WHERE first_name LIKE '%a';

-- Query 15: First 4 cities starting and ending with 'a'
SELECT city FROM city WHERE city LIKE 'a%a' LIMIT 4;

-- Query 16: Customers whose first name has 'NI' anywhere
SELECT * FROM customer WHERE first_name LIKE '%NI%';

-- Query 17: Customers with 'r' in 2nd position
SELECT * FROM customer WHERE first_name LIKE '_r%';

-- Query 18: Customers whose first name starts with 'a' and length ≥ 5
SELECT * FROM customer WHERE first_name LIKE 'a%' AND LENGTH(first_name) >= 5;

-- Query 19: Customers whose first name starts with 'a' and ends with 'o'
SELECT * FROM customer WHERE first_name LIKE 'a%o';

-- Query 20: Films with rating PG or PG-13
SELECT * FROM film WHERE rating IN ('PG', 'PG-13');

-- Query 21: Films with length between 50 and 100
SELECT * FROM film WHERE length BETWEEN 50 AND 100;

-- Query 22: Top 50 actors
SELECT * FROM actor LIMIT 50;

-- Query 23: Distinct film IDs from inventory
SELECT DISTINCT film_id FROM inventory;

-- --------------------------------------
-- Functions
-- --------------------------------------

-- Question 1: Total number of rentals
SELECT COUNT(*) AS total_rentals FROM rental;

-- Question 2: Average rental duration
SELECT AVG(rental_duration) AS avg_duration FROM film;

-- Question 3: Customer names in uppercase
SELECT UPPER(first_name), UPPER(last_name) FROM customer;

-- Question 4: Extract month from rental date
SELECT rental_id, MONTH(rental_date) AS rental_month FROM rental;

-- Question 5: Count of rentals per customer
SELECT customer_id, COUNT(*) AS rental_count
FROM rental
GROUP BY customer_id;

-- Question 6: Total revenue per store
SELECT store_id, SUM(amount) AS total_revenue
FROM payment
GROUP BY store_id;

-- Question 7: Total rentals per movie category
SELECT c.name AS category, COUNT(r.rental_id) AS total_rentals
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name;

-- Question 8: Average rental rate per language
SELECT l.name AS language, AVG(f.rental_rate) AS avg_rental_rate
FROM film f
JOIN language l ON f.language_id = l.language_id
GROUP BY l.name;

-- --------------------------------------
-- Joins
-- --------------------------------------

-- Question 9: Movie title and customer name for rentals
SELECT f.title, c.first_name, c.last_name
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN customer c ON r.customer_id = c.customer_id;

-- Question 10: Actors in "Gone with the Wind"
SELECT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.title = 'Gone with the Wind';

-- Question 11: Customer names and total amount spent
SELECT c.first_name, c.last_name, SUM(p.amount) AS total_spent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- Question 12: Movies rented by customers in 'London'
SELECT c.first_name, c.last_name, f.title
FROM customer c
JOIN address a ON c.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE ci.city = 'London'
GROUP BY c.customer_id, f.title;

-- --------------------------------------
-- Advanced Joins and GROUP BY
-- --------------------------------------

-- Question 13: Top 5 rented movies
SELECT f.title, COUNT(r.rental_id) AS rental_count
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
GROUP BY f.film_id, f.title
ORDER BY rental_count DESC
LIMIT 5;

-- Question 14: Customers who rented from both stores
SELECT r.customer_id, c.first_name, c.last_name
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN customer c ON r.customer_id = c.customer_id
WHERE i.store_id IN (1, 2)
GROUP BY r.customer_id, c.first_name, c.last_name
HAVING COUNT(DISTINCT i.store_id) = 2;

-- --------------------------------------
-- Window Functions
-- --------------------------------------

-- Question 1: Rank customers by total spending
SELECT 
    c.customer_id, 
    c.first_name, 
    c.last_name,
    SUM(p.amount) AS total_spent,
    RANK() OVER (ORDER BY SUM(p.amount) DESC) AS rank
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- Question 2: Cumulative revenue per film
SELECT 
    f.film_id, 
    f.title, 
    r.rental_date, 
    SUM(p.amount) OVER (PARTITION BY f.film_id ORDER BY r.rental_date) AS cumulative_revenue
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN payment p ON r.rental_id = p.rental_id;

-- Question 3: Average rental duration per film
SELECT 
    f.film_id, 
    f.title, 
    AVG(f.rental_duration) AS avg_rental_duration
FROM film f
GROUP BY f.film_id, f.title;

-- Question 4: Top 3 films per category by rental count
SELECT 
    category_id, 
    title, 
    rental_count
FROM (
    SELECT 
        c.category_id, 
        f.title, 
        COUNT(r.rental_id) AS rental_count,
        ROW_NUMBER() OVER (PARTITION BY c.category_id ORDER BY COUNT(r.rental_id) DESC) AS rn
    FROM film f
    JOIN film_category c ON f.film_id = c.film_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY c.category_id, f.film_id, f.title
) AS sub
WHERE rn <= 3;

-- Question 5: Difference in rental counts vs. average
WITH customer_rentals AS (
    SELECT customer_id, COUNT(*) AS total_rentals
    FROM rental
    GROUP BY customer_id
), avg_rentals AS (
    SELECT AVG(total_rentals) AS avg_rentals FROM customer_rentals
)
SELECT 
    cr.customer_id, 
    cr.total_rentals, 
    cr.total_rentals - ar.avg_rentals AS difference
FROM customer_rentals cr
CROSS JOIN avg_rentals ar;

-- Question 6: Monthly revenue trend
SELECT 
    DATE_FORMAT(r.rental_date, '%Y-%m') AS month, 
    SUM(p.amount) AS monthly_revenue
FROM rental r
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY month
ORDER BY month;

-- Question 7: Customers in top 20% by spending
SELECT 
    customer_id, 
    first_name, 
    last_name, 
    total_spent
FROM (
    SELECT 
        c.customer_id, 
        c.first_name, 
        c.last_name, 
        SUM(p.amount) AS total_spent,
        NTILE(5) OVER (ORDER BY SUM(p.amount) DESC) AS percentile_rank
    FROM customer c
    JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
) AS ranked
WHERE percentile_rank = 1;

-- Question 8: Running total of rentals per category
SELECT 
    c.category_id, 
    f.title, 
    COUNT(r.rental_id) AS rentals,
    SUM(COUNT(r.rental_id)) OVER (PARTITION BY c.category_id ORDER BY COUNT(r.rental_id)) AS running_total
FROM film f
JOIN film_category c ON f.film_id = c.film_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY c.category_id, f.title;

-- Question 9: Films with below-average rentals per category
WITH category_avg AS (
    SELECT 
        c.category_id, 
        AVG(rental_count) AS avg_rentals
    FROM (
        SELECT 
            f.film_id, 
            c.category_id, 
            COUNT(r.rental_id) AS rental_count
        FROM film f
        JOIN film_category c ON f.film_id = c.film_id
        JOIN inventory i ON f.film_id = i.film_id
        JOIN rental r ON i.inventory_id = r.inventory_id
        GROUP BY f.film_id, c.category_id
    ) AS sub
    GROUP BY c.category_id
)
SELECT 
    f.title, 
    c.category_id, 
    COUNT(r.rental_id) AS rentals
FROM film f
JOIN film_category c ON f.film_id = c.film_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, c.category_id, f.title
HAVING COUNT(r.rental_id) < (
    SELECT avg_rentals 
    FROM category_avg 
    WHERE category_id = c.category_id
);

-- Question 10: Top 5 months by revenue
SELECT 
    month, 
    monthly_revenue
FROM (
    SELECT 
        DATE_FORMAT(r.rental_date, '%Y-%m') AS month, 
        SUM(p.amount) AS monthly_revenue
    FROM rental r
    JOIN payment p ON r.rental_id = p.rental_id
    GROUP BY month
) AS monthly
ORDER BY monthly_revenue DESC
LIMIT 5;

-- --------------------------------------
-- Normalization
-- --------------------------------------

/*
1. First Normal Form (1NF)
Example Table: customer with phone_numbers column (multiple values)
Violation: Non-atomic values in phone_numbers
Normalization:
- Create new table: Customer_Phone (customer_id, phone_number)
- Each row stores one phone number per customer

2. Second Normal Form (2NF)
Example Table: film_actor (actor_id, film_id, actor_first_name, actor_last_name)
Violation: actor_first_name, actor_last_name depend only on actor_id, not the full composite key (actor_id, film_id)
Normalization:
- Move actor-specific columns to actor table:
  - film_actor: (actor_id, film_id)
  - actor: (actor_id, first_name, last_name)

3. Third Normal Form (3NF)
Example Table: payment (payment_id, customer_id, rental_id, staff_id, store_id)
Violation: store_id depends on staff_id (transitive dependency)
Normalization:
- Remove store_id from payment
- Reference store_id via staff table:
  - payment: (payment_id, customer_id, rental_id, staff_id)
  - staff: (staff_id, store_id)

4. Normalization Process (film_actor to 2NF)
Unnormalized: (actor_id, film_id, actor_first_name, actor_last_name)
Step 1 (1NF): Already atomic
Step 2 (2NF): Move actor_first_name, actor_last_name to actor table
Result:
- film_actor: (actor_id, film_id)
- actor: (actor_id, first_name, last_name)
*/

-- --------------------------------------
-- CTE Queries
-- --------------------------------------

-- Question 5: Distinct actor names and film count
WITH actor_films AS (
    SELECT 
        a.actor_id, 
        a.first_name, 
        a.last_name, 
        COUNT(fa.film_id) AS film_count
    FROM actor a
    JOIN film_actor fa ON a.actor_id = fa.actor_id
    GROUP BY a.actor_id, a.first_name, a.last_name
)
SELECT 
    first_name, 
    last_name, 
    film_count
FROM actor_films
ORDER BY film_count DESC;

-- Question 6: Film title, language, and rental rate
WITH film_info AS (
    SELECT 
        f.film_id, 
        f.title, 
        l.name AS language, 
        f.rental_rate
    FROM film f
    JOIN language l ON f.language_id = l.language_id
)
SELECT 
    title, 
    language, 
    rental_rate
FROM film_info;

-- Question 7: Total revenue per customer
WITH customer_revenue AS (
    SELECT 
        customer_id, 
        SUM(amount) AS total_spent
    FROM payment
    GROUP BY customer_id
)
SELECT 
    c.first_name, 
    c.last_name, 
    cr.total_spent
FROM customer c
JOIN customer_revenue cr ON c.customer_id = cr.customer_id
ORDER BY cr.total_spent DESC;

-- Question 8: Rank films by rental duration
WITH film_rank AS (
    SELECT 
        film_id, 
        title, 
        rental_duration,
        RANK() OVER (ORDER BY rental_duration DESC) AS rank
    FROM film
)
SELECT 
    title, 
    rental_duration, 
    rank
FROM film_rank
ORDER BY rank;

-- Question 9: Customers with more than 2 rentals
WITH frequent_customers AS (
    SELECT 
        customer_id, 
        COUNT(*) AS rental_count
    FROM rental
    GROUP BY customer_id
    HAVING COUNT(*) > 2
)
SELECT 
    c.customer_id, 
    c.first_name, 
    c.last_name, 
    fc.rental_count
FROM frequent_customers fc
JOIN customer c ON fc.customer_id = c.customer_id;

-- Question 10: Total rentals per month
WITH monthly_rentals AS (
    SELECT 
        DATE_FORMAT(rental_date, '%Y-%m') AS rental_month,
        COUNT(*) AS total_rentals
    FROM rental
    GROUP BY rental_month
)
SELECT 
    rental_month, 
    total_rentals
FROM monthly_rentals
ORDER BY rental_month;

-- Question 11: Pairs of actors in the same film
WITH actor_pairs AS (
    SELECT 
        fa1.film_id, 
        fa1.actor_id AS actor1_id, 
        fa2.actor_id AS actor2_id
    FROM film_actor fa1
    JOIN film_actor fa2 
        ON fa1.film_id = fa2.film_id
        AND fa1.actor_id < fa2.actor_id
)
SELECT 
    ap.film_id, 
    a1.first_name AS actor1_first, 
    a1.last_name AS actor1_last,
    a2.first_name AS actor2_first, 
    a2.last_name AS actor2_last
FROM actor_pairs ap
JOIN actor a1 ON ap.actor1_id = a1.actor_id
JOIN actor a2 ON ap.actor2_id = a2.actor_id
ORDER BY ap.film_id;

-- Question 12: Recursive CTE for employee hierarchy
WITH RECURSIVE employee_hierarchy AS (
    SELECT 
        staff_id, 
        first_name, 
        last_name, 
        reports_to
    FROM staff
    WHERE reports_to = 1  -- Replace with specific manager_id
    UNION ALL
    SELECT 
        s.staff_id, 
        s.first_name, 
        s.last_name, 
        s.reports_to
    FROM staff s
    JOIN employee_hierarchy eh ON s.reports_to = eh.staff_id
)
SELECT 
    staff_id, 
    first_name, 
    last_name, 
    reports_to
FROM employee_hierarchy;

 
 