-- EDA 

SELECT * FROM category;
SELECT * FROM customers;
SELECT * FROM inventory;
SELECT * FROM order_items;
SELECT * FROM orders;
SELECT * FROM payments;
SELECT * FROM products;
SELECT * FROM seller;
SELECT * FROM shipping;


SELECT 
	DISTINCT payment_status
FROM payments;

SELECT * 
FROM shipping 
WHERE return_date IS NOT NULL;

--6747
SELECT * 
FROM orders
WHERE order_id = 6747;

SELECT * 
FROM payments
WHERE order_id = 6747;


-- END