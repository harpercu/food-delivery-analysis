CREATE DATABASE IF NOT EXISTS food_delivery_demo;
USE food_delivery_demo;
CREATE TABLE customers (customer_id INT PRIMARY KEY, name VARCHAR(80) NOT NULL, city VARCHAR(80) NOT NULL);
CREATE TABLE restaurants (restaurant_id INT PRIMARY KEY, name VARCHAR(80) NOT NULL, cuisine VARCHAR(50) NOT NULL);
CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT NOT NULL, restaurant_id INT NOT NULL, order_date DATE NOT NULL, amount DECIMAL(10,2) NOT NULL CHECK(amount > 0), FOREIGN KEY(customer_id) REFERENCES customers(customer_id), FOREIGN KEY(restaurant_id) REFERENCES restaurants(restaurant_id));
CREATE TABLE deliveries (order_id INT PRIMARY KEY, status VARCHAR(20) NOT NULL, delivery_minutes INT, FOREIGN KEY(order_id) REFERENCES orders(order_id), CHECK ((status='Delivered' AND delivery_minutes IS NOT NULL AND delivery_minutes > 0) OR (status IN ('Cancelled','Pending') AND delivery_minutes IS NULL)));
