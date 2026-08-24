# Amazon Sales Data Analysis (SQL Project)

---

## Project Overview

This project analyzes a simulated Amazon style e-commerce dataset with over 20,000 sales records using PostgreSQL. The goal was to apply advanced SQL techniques to answer real business questions around customer behavior, sales performance, and inventory management.

The work includes designing a normalized schema, cleaning messy data, and writing complex queries to solve operational problems that an e-commerce business would actually face.

---

## Database Setup & Design

### Schema Structure

The database has 8 tables: [`customers`](customers.csv), [`sellers`](sellers.csv), [`products`](products.csv), [`orders`](orders.csv), [`order_items`](order_items.csv), [`inventory`](inventory.csv), [`payments`](payments.csv), and [`shippings`](shipping.csv).

Each table uses primary keys and foreign key constraints to maintain integrity, along with indexing to keep queries fast on a dataset this size.

SQL scripts for the schema are in the `/sql` folder of this repo.

### Constraints

Referential integrity is enforced through foreign keys. Uniqueness is required on key identifier fields like `product_id`, `order_id`, and `customer_id`, and sensible defaults are set where needed.

---

## Data Cleaning

Before analysis, the raw data needed cleanup:

- Removed duplicate rows in the customers and orders tables
- Filled missing customer addresses with placeholder values
- Standardized null payment statuses to "Pending"
- Left null return dates untouched, since not every shipment gets returned

  Data Cleaning queries: [EDA](EDA.sql)

---

## Business Problems Identified

1. Inconsistent restocking led to low product availability
2. Certain product categories had unusually high return rates
3. Shipping delays and inconsistent delivery times across providers
4. High customer acquisition cost paired with weak retention
   
   Full list of Problem statements: [Business_Problems](Business_Problems_Questions.sql)

---

## Solving the Problems

- **Restock forecasting**: used past sales trends to predict demand and reduce stockouts
- **Product performance review**: flagged high return products and adjusted pricing and bundling strategy
- **Shipping analysis**: compared delivery providers to identify where delays were concentrated
- **Customer segmentation**: ran an RFM analysis to identify at risk customers and target them for retention campaigns

   Full Solution queries: [Solutions](Query.sql)
---

## Objectives

The main goal of this project was to demonstrate SQL proficiency on realistic e-commerce problems, covering:

- Customer behavior
- Sales trends
- Inventory management
- Payments and shipping
- Forecasting and product performance

---

## What I Learned

- Designing a normalized relational schema from scratch
- Cleaning and preparing real world style data for analysis
- Writing advanced SQL using window functions, subqueries, and joins
- Solving business questions directly through structured queries
- Optimizing queries to handle a large dataset efficiently

---

## Conclusion

This project reflects my ability to take a messy, realistic dataset and turn it into clear business insight using SQL alone, from schema design through to final recommendations.

### Entity Relationship Diagram (ERD)

[ERD](ERD.png.png)

---

## Tech Stack

- PostgreSQL
- SQL (window functions, CTEs, joins, subqueries)
