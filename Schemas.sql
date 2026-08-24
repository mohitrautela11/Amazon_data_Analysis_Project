-- Amazon Project --

--Category TABLE

CREATE TABLE category
(
category_id	INT PRIMARY	KEY,
category_name VARCHAR(20)
);

--Customer TABLE
CREATE TABLE customers 
(
Customer_id INT PRIMARY KEY,	
first_name	VARCHAR(20),
last_name	VARCHAR(20),
state VARCHAR(20),
adress VARCHAR(5) DEFAULT('xxxx')
);

--Updating Table
ALTER TABLE customers
RENAME COLUMN adress TO address;

--Seller TABLE
CREATE TABLE seller
(
seller_id	INT PRIMARY KEY,
seller_name VARCHAR(25),
origin VARCHAR(5)
);

--udpating data due to error
ALTER TABLE seller
ALTER COLUMN origin TYPE VARCHAR(10);

--Product TABLE 
CREATE TABLE products
(product_id	INT PRIMARY KEY,
product_name VARCHAR(50),
price FLOAT,
cogs FLOAT,
category_id INT, --FK
CONSTRAINT product_fk_category FOREIGN KEY(category_id) REFERENCES category(category_id)
);

--Order TABLE 
CREATE TABLE orders
(order_id INT PRIMARY KEY,
order_date DATE,
customer_id INT, --FK
seller_id INT, --FK
order_status VARCHAR(15),
CONSTRAINT orders_fk_customers FOREIGN KEY(customer_id) REFERENCES customers(Customer_id),
CONSTRAINT orders_fk_sellers FOREIGN KEY(seller_id) REFERENCES seller(seller_id)
);

--Order Items TABLE
CREATE TABLE order_items
(order_item_id INT PRIMARY KEY,
order_id INT, --FK
product_id INT, --FK
quantity INT,
price_per_unit FLOAT,
CONSTRAINT orders_items_fk_order FOREIGN KEY(order_id) REFERENCES orders(order_id),
CONSTRAINT orders_items_fk_product FOREIGN KEY(product_id) REFERENCES products(product_id)
);

--Payment TABLE 
CREATE TABLE payments
(
payment_id INT PRIMARY KEY,
order_id INT, --FK
payment_date DATE,
payment_status VARCHAR(20),
CONSTRAINT payments_fk_order FOREIGN KEY(order_id) REFERENCES orders(order_id)
);

--Shipping TABLE
CREATE TABLE shipping
(shipping_id INT PRIMARY KEY,
order_id INT, --FK
shipping_date DATE,
return_date DATE,
shipping_providers VARCHAR(7),
delivery_status VARCHAR(20),
CONSTRAINT shipping_fk_order FOREIGN KEY(order_id) REFERENCES orders(order_id)
);
--Updating
ALTER TABLE shipping
ALTER COLUMN shipping_providers TYPE VARCHAR(15);

--Inventory TABLE 
CREATE TABLE inventory
(
inventory_id INT PRIMARY KEY,
product_id INT, --FK
stock INT,
warehouse_id INT,
last_stock_date DATE,
CONSTRAINT inventory_fk_product FOREIGN KEY(product_id) REFERENCES products(product_id)
);


-- End of Schemas -- 















