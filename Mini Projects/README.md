
# E-Commerce Database Management System
A database project that models the backend of an online shopping platform. This project uses SQL for structured relational data and MongoDB for flexible, document-based NoSQL data. It covers the complete database workflow: designing tables and collections, inserting data, querying, updating, and managing records.

## About the Project
This project was created as part of my DBMS learning journey. The goal was to apply SQL and NoSQL concepts to a realistic scenario instead of only practicing isolated queries.

An e-commerce system stores information about customers, products, orders, payments, and reviews. Some of this data fits well into relational tables, while other parts, such as product details with varying attributes, are easier to store as documents in MongoDB.

## Features
- Customer management
- Product and category management
- Order and order-item tracking
- Payment records
- Product reviews and ratings
- Inventory and stock tracking
- SQL queries for reports and analysis
- MongoDB collections for flexible product and review data

## Technologies Used

- SQL (MySQL / PostgreSQL)
- MongoDB

## Database Design
The relational part of the project includes tables such as:

- customers
- products
- categories
- orders
- order_items
- payments

The NoSQL part uses MongoDB collections for data that benefits from a flexible schema, such as product specifications and customer reviews.

## Concepts Used
- Entity-Relationship modeling
- Primary keys and foreign keys
- Constraints and relationships
- Normalization
- Joins and subqueries
- Aggregate functions and grouping
- Views
- Indexing
- CRUD operations in MongoDB
- Document-based data modeling

## How It Works

1. The database schema is created using SQL statements.
2. Sample data is inserted into the tables.
3. SQL queries are used to retrieve, filter, and summarize data.
4. MongoDB collections store flexible product and review documents.
5. CRUD operations are performed on both SQL and MongoDB data.
6. Reports such as top-selling products and customer order history
   are generated using queries.

## How to Run
### SQL Part
1. Install MySQL or PostgreSQL.
2. Open your SQL client or command line.
3. Create a database.
4. Run the schema file to create the tables.
5. Run the data file to insert sample records.
6. Execute the query files to see the results.

### MongoDB Part
1. Install MongoDB and start the server.
2. Open MongoDB Shell or MongoDB Compass.
3. Create a database and collections.
4. Insert the sample documents.
5. Run the queries to test CRUD operations.

The file names above are examples. Update them to match your actual files.


## What I Learned

- How to design a relational database for a real scenario
- How to connect multiple tables using keys and relationships
- How to write SQL queries for reports and analysis
- How to model flexible data using MongoDB documents
- How to perform CRUD operations in a NoSQL database
- When to use SQL and when to use NoSQL

