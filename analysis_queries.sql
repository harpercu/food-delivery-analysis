USE food_delivery_demo;
-- 1. Total orders
SELECT COUNT(*) AS total_orders FROM orders;
-- 2. Delivered order value (not platform profit)
SELECT SUM(o.amount) AS delivered_order_value FROM orders o JOIN deliveries d ON o.order_id=d.order_id WHERE d.status='Delivered';
-- 3. Order status breakdown
SELECT status, COUNT(*) AS orders_count FROM deliveries GROUP BY status;
-- 4. Restaurant popularity (all orders)
SELECT r.name, COUNT(o.order_id) AS orders_count FROM restaurants r LEFT JOIN orders o ON r.restaurant_id=o.restaurant_id GROUP BY r.restaurant_id,r.name ORDER BY orders_count DESC,r.name;
-- 5. Customer order frequency, including customers with no orders
SELECT c.name, COUNT(o.order_id) AS orders_count FROM customers c LEFT JOIN orders o ON c.customer_id=o.customer_id GROUP BY c.customer_id,c.name ORDER BY orders_count DESC,c.name;
-- 6. Average completed delivery time by restaurant
SELECT r.name, ROUND(AVG(d.delivery_minutes),2) AS avg_minutes FROM restaurants r JOIN orders o ON r.restaurant_id=o.restaurant_id JOIN deliveries d ON o.order_id=d.order_id WHERE d.status='Delivered' GROUP BY r.restaurant_id,r.name ORDER BY avg_minutes;
-- 7. Monthly delivered order value
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS order_month, SUM(o.amount) AS delivered_value FROM orders o JOIN deliveries d ON o.order_id=d.order_id WHERE d.status='Delivered' GROUP BY DATE_FORMAT(o.order_date,'%Y-%m') ORDER BY order_month;
-- 8. Repeat customers
SELECT c.name, COUNT(*) AS orders_count FROM customers c JOIN orders o ON c.customer_id=o.customer_id GROUP BY c.customer_id,c.name HAVING COUNT(*) > 1 ORDER BY orders_count DESC,c.name;
-- 9. Orders above average order amount
SELECT order_id, amount FROM orders WHERE amount > (SELECT AVG(amount) FROM orders) ORDER BY amount DESC,order_id;
-- 10. Cancellation percentage
SELECT ROUND(100.0*SUM(CASE WHEN status='Cancelled' THEN 1 ELSE 0 END)/COUNT(*),2) AS cancellation_pct FROM deliveries;
