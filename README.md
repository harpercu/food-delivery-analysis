# Online Food Delivery Order Analysis

A beginner-friendly MySQL 8.0.16+ project analysing fictional food delivery transactions. The dataset is synthetic, not sourced from any real delivery platform.

## Database
Four tables: customers, restaurants, orders and deliveries. Primary and foreign keys connect customers and restaurants to orders; each order has at most one delivery record.

## Run
In MySQL Workbench, execute schema.sql, sample_data.sql and analysis_queries.sql in that order on a fresh demo database. Scripts are intended for a first run, not repeated inserts.

## Analysis
Ten queries cover order counts, delivered order value, status breakdown, restaurant popularity, customer frequency, delivery duration, monthly sales, repeat customers, above-average orders and cancellation rate.

## Expected checks (calculated from sample rows)
- 18 orders: 14 delivered, 3 cancelled, 1 pending.
- Cancellation rate: 16.67%.
- Delivered order value is gross order value, not profit or platform commission.

## Concepts
Primary/foreign keys, JOIN, LEFT JOIN, GROUP BY, HAVING, COUNT, SUM, AVG, CASE, subqueries and date formatting.

Reference: https://dev.mysql.com/doc/refman/8.0/en/aggregate-functions.html

AI-assisted educational prototype. Review and execute the queries before presenting it as a skills demonstration. No live platform integration.
