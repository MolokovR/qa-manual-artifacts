SELECT * FROM users WHERE is_locked = 0;
SELECT * FROM products ORDER BY price DESC;
SELECT u.username,p.title,o.status FROM orders AS o INNER JOIN users AS u ON o.user_id = u.id INNER JOIN products AS p ON o.product_id = p.id;
SELECT u.username,u.role FROM users AS u LEFT JOIN orders AS o ON u.id = o.user_id WHERE o.id IS NULL;
SELECT u.username,COUNT(o.id) FROM users AS u LEFT JOIN orders AS o ON u.id = o.user_id GROUP BY u.username;
SELECT u.username,COUNT(o.id) FROM users AS u INNER JOIN orders AS o ON u.id = o.user_id WHERE o.status = 'completed' GROUP BY u.username HAVING COUNT(o.id) > 1;
