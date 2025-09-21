# 🛒 E-commerce Database Schema

A simple, yet powerful, relational database designed for an e-commerce platform using MySQL. This schema is built to track customers, products, orders, and the specific items within each order.

## 🚀 Getting Started

To set up this database, simply execute the `ecommerce_db.sql` file in your MySQL environment. This will create the database and all the necessary tables with their relationships and constraints.

## 📦 Database Structure

The database is composed of four main tables, each serving a specific purpose:

### `Customers` 🧑
This table holds all customer information, including their contact details.
- `customer_id` (Primary Key, Auto-Increment)
- `email` (Unique Constraint)

### `Products` 🛍️
This table stores details about all the items available for sale.
- `product_id` (Primary Key, Auto-Increment)
- `price`
- `stock_quantity`

### `Orders` 📝
This table tracks individual orders placed by customers.
- `order_id` (Primary Key, Auto-Increment)
- `customer_id` (Foreign Key)
- `order_date`
- `status` (ENUM with predefined values: 'Pending', 'Shipped', 'Delivered', 'Cancelled')

### `Order_Details` 📜
This is a **junction table** that resolves the many-to-many relationship between `Orders` and `Products`. It details which products are in each order and at what quantity.
- `order_id` (Composite Primary Key, Foreign Key)
- `product_id` (Composite Primary Key, Foreign Key)
- `quantity`
- `price_at_time_of_purchase`

---

## 🔗 Relationships

The database is designed with proper relational integrity:
- **One-to-Many**: A `Customer` can place many `Orders`.
- **Many-to-Many**: An `Order` can contain multiple `Products`, and a `Product` can be part of many `Orders`. This relationship is managed by the `Order_Details` table.

## 📝 Sample Data

The SQL script includes optional `INSERT` statements to populate the tables with sample data. This is great for testing and understanding how the tables relate to each other.