DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS orders;
CREATE TABLE customers(id INTEGER PRIMARY KEY, name TEXT, is_prime INTEGER, signup_date TEXT);
CREATE TABLE orders(id INTEGER PRIMARY KEY, customer_id INTEGER, order_date TEXT, status TEXT, total_amount REAL);