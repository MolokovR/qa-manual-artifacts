SELECT o.id,u.username,p.title,o.quantity * p.price AS total_sum FROM orders AS o INNER JOIN users AS u ON o.user_id = u.id INNER JOIN products AS p ON o.product_id = p.id WHERE o.status = 'completed' ORDER BY total_sum DESC;
SELECT p.title, SUM(o.quantity),SUM(o.quantity * p.price) FROM products AS p INNER JOIN orders AS o ON o.product_id = p.id WHERE o.status = 'completed' GROUP BY p.title;
SELECT DISTINCT u.username,u.role FROM orders AS o INNER JOIN users AS u ON o.user_id = u.id WHERE o.status = 'failed';
SELECT title,price FROM products WHERE price >(SELECT AVG(price) FROM products);
SELECT user_id, product_id,COUNT(*) FROM orders GROUP BY user_id, product_id HAVING COUNT(*)>1;
SELECT status,COUNT(quantity) FROM orders GROUP BY status ORDER BY COUNT(*) DESC;
SELECT u.username,u.role FROM users AS u LEFT JOIN orders AS o ON u.id = o.user_id AND o.status = 'completed' WHERE o.id IS NULL AND u.role = 'buyer';
SELECT title,price  FROM products ORDER BY price DESC LIMIT 1;
SELECT title, price, CASE WHEN price >= 20 THEN 'Expensive' ELSE 'Budget' END AS price_category FROM products;
SELECT DISTINCT u.username FROM users AS u INNER JOIN orders AS o ON u.id = o.user_id INNER JOIN products AS p ON o.product_id = p.id WHERE p.title = 'Sauce Labs Backpack';
SELECT AVG(price) FROM products WHERE price < 25;
SELECT p.title,COUNT(o.id) FROM products AS p LEFT JOIN orders AS o ON p.id = o.product_id GROUP BY p.title;
SELECT SUM(o.quantity * p.price) FROM orders AS o INNER JOIN products AS p ON o.product_id = p.id INNER JOIN users AS u ON o.user_id = u.id WHERE o.status = 'completed' AND u.username = 'standard_user';
SELECT u.username FROM users AS u LEFT JOIN orders AS o ON u.id = o.user_id WHERE u.is_locked = 0 AND o.id IS NULL;
SELECT u.username,SUM(o.quantity) FROM users AS u INNER JOIN orders AS o ON u.id = o.user_id WHERE o.status = 'completed' GROUP BY u.username ORDER BY SUM(o.quantity) DESC;
SELECT p.title,SUM(o.quantity) FROM products AS p INNER JOIN orders AS o ON p.id = o.product_id GROUP BY p.title HAVING SUM(o.quantity) > 1;
SELECT title,price FROM products ORDER BY price ASC LIMIT 1;
SELECT p.title,COUNT(o.id) FROM products AS p INNER JOIN orders AS o ON p.id = o.product_id WHERE o.status = 'completed' GROUP BY p.title;
SELECT p.title FROM products AS p LEFT JOIN orders AS o ON p.id = o.product_id WHERE o.id IS NULL;
SELECT u.username,SUM(o.quantity * p.price) FROM users AS u INNER JOIN orders AS o ON u.id = o.user_id INNER JOIN products AS p ON p.id = o.product_id GROUP BY u.username HAVING SUM(o.quantity * p.price)>30;
SELECT COUNT(*) FROM orders;
SELECT u.username,o.id FROM users AS u INNER JOIN orders AS o ON u.id = o.user_id;
SELECT p.title,o.quantity FROM products AS p INNER JOIN orders AS o ON p.id = o.product_id WHERE o.status = 'failed';
SELECT p.title,SUM(o.quantity * p.price) FROM products AS p INNER JOIN orders AS o ON p.id = o.product_id GROUP BY p.title;
SELECT o.id,u.username FROM orders AS o INNER JOIN users AS u ON o.user_id = u.id WHERE u.is_locked = 1;
SELECT p.title, o.quantity FROM products AS p INNER JOIN orders AS o ON p.id = o.product_id WHERE o.status = 'failed';
SELECT u.username,COUNT(o.id) FROM users AS u LEFT JOIN orders AS o ON u.id = o.user_id GROUP BY u.username ORDER BY COUNT(o.id) DESC;
SELECT DISTINCT p.title FROM products AS p INNER JOIN orders AS o ON p.id = o.product_id INNER JOIN users AS u ON o.user_id = u.id WHERE u.username = 'standard_user';
SELECT u.username, SUM(o.quantity * p.price) FROM users AS u INNER JOIN orders AS o ON u.id = o.user_id INNER JOIN products AS p ON o.product_id = p.id WHERE o.status = 'completed' GROUP BY u.username HAVING SUM(o.quantity * p.price)>20 ORDER BY SUM(o.quantity * p.price) DESC;
SELECT p.title FROM products AS p LEFT JOIN orders AS o ON p.id = o.product_id AND o.status = 'completed' WHERE o.id IS NULL;
SELECT o.id, u.username, p.title FROM orders AS o INNER JOIN users AS u ON u.id = o.user_id INNER JOIN products AS p ON p.id = o.product_id ORDER BY o.quantity DESC LIMIT 2;
SELECT COUNT(*) FROM users WHERE is_locked = 0 AND role = 'buyer';
SELECT u.username, COUNT(o.id) FROM users AS u INNER JOIN orders AS o ON u.id = o.user_id GROUP BY u.username HAVING COUNT(o.id) = 1;
SELECT p.title, p.price FROM products AS p LEFT JOIN orders AS o ON p.id = o.product_id AND o.status = 'failed' WHERE o.id IS NULL;
SELECT AVG(quantity) FROM orders WHERE status = 'completed';
SELECT u.username,p.title FROM users AS u INNER JOIN orders AS o ON u.id = o.user_id INNER JOIN products AS p ON o.product_id = p.id WHERE o.status = 'completed' ORDER BY o.quantity * p.price ASC LIMIT 1;









-- СХЕМА БАЗЫ ДАННЫХ (держи перед глазами):
-- 1. users    (id, username, role, is_locked)      -> Пример: (1, 'standard_user', 'buyer', 0)
-- 2. products (id, title, price)                   -> Пример: (1, 'Sauce Labs Backpack', 29.99)
-- 3. orders   (id, user_id, product_id, quantity, status) -> Пример: (101, 1, 1, 1, 'completed')
-- СВЯЗИ: users.id = orders.user_id  |  products.id = orders.product_id
