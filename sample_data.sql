USE food_delivery_demo;
-- Fictional demonstration data, not actual platform transactions.
INSERT INTO customers VALUES (1,'Aarav','Noida'),(2,'Meera','Delhi'),(3,'Kabir','Noida'),(4,'Riya','Ghaziabad'),(5,'Isha','Delhi'),(6,'Dev','Noida');
INSERT INTO restaurants VALUES (1,'Demo Spice Kitchen','Indian'),(2,'Demo Pizza Corner','Italian'),(3,'Demo Wok House','Chinese'),(4,'Demo Green Bowl','Healthy');
INSERT INTO orders VALUES
(1,1,1,'2026-09-03',350),(2,2,2,'2026-09-05',500),(3,3,3,'2026-09-08',280),(4,1,2,'2026-09-12',450),(5,4,1,'2026-09-18',320),(6,5,3,'2026-09-22',260),
(7,2,1,'2026-10-02',400),(8,3,2,'2026-10-05',550),(9,1,1,'2026-10-09',300),(10,4,3,'2026-10-15',380),(11,5,4,'2026-10-21',290),(12,2,4,'2026-10-28',310),
(13,1,3,'2026-11-01',420),(14,3,1,'2026-11-04',360),(15,4,2,'2026-11-08',600),(16,5,4,'2026-11-11',330),(17,2,1,'2026-11-16',480),(18,3,3,'2026-11-22',270);
INSERT INTO deliveries VALUES (1,'Delivered',30),(2,'Delivered',40),(3,'Cancelled',NULL),(4,'Delivered',35),(5,'Delivered',28),(6,'Delivered',32),(7,'Delivered',25),(8,'Cancelled',NULL),(9,'Delivered',29),(10,'Delivered',45),(11,'Delivered',24),(12,'Delivered',26),(13,'Delivered',38),(14,'Delivered',31),(15,'Delivered',42),(16,'Delivered',27),(17,'Cancelled',NULL),(18,'Pending',NULL);
