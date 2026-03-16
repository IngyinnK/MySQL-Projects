# 🗄️ SQL Data Analysis Project

## 📌 Overview
This project was completed as part of a **Data Technician Bootcamp**, focusing on using **SQL and relational databases** to analyse and extract insights from structured datasets.

Using **MySQL**, a series of queries were written to retrieve, filter, organise, and summarise data from relational tables. The project demonstrates how SQL can be used to explore **retail and sales data**, identify patterns, and generate meaningful business insights.

---

## 🎯 Project Objective

The objective of this project was to develop practical experience in:

- Querying relational databases
- Extracting meaningful insights from structured datasets
- Understanding relationships between tables
- Supporting business analysis using SQL

These skills are fundamental for **data analysts working with large datasets and relational database systems**.

---

## 🛠️ Skills Demonstrated

- 🗂️ Writing SQL queries using **SELECT**
- 🔎 Filtering data with **WHERE**
- 📊 Sorting results using **ORDER BY**
- 📈 Aggregating data with **GROUP BY**
- 🔗 Combining tables using **JOINs**
- 📋 Extracting insights from relational datasets
- 🧠 Understanding relational database structure and relationships

---

## 📊 SQL Concepts Used

### SELECT
Used to retrieve data from database tables.

```sql
SELECT customername, city
FROM customers;
```

This allows analysts to extract specific fields required for reporting and analysis.

---

### WHERE
Used to filter data based on specific conditions.

```sql
SELECT *
FROM products
WHERE price > 50;
```

This helps focus analysis on relevant data, such as high-value products or specific customer groups.

---

### ORDER BY
Used to organise results in ascending or descending order.

```sql
SELECT *
FROM orders
ORDER BY orderdate DESC;
```

Sorting helps identify **recent orders, top products, or priority records**.

---

### GROUP BY
Used to summarise and aggregate data across categories.

```sql
SELECT categoryname, COUNT(productname) AS totalproducts
FROM categories
GROUP BY categoryname;
```

This is useful for analysing **product distribution across categories**.

---

### JOINs
JOIN operations combine data from multiple tables to produce more meaningful reports.

```sql
SELECT productname, categoryname, suppliername
FROM products p
INNER JOIN categories c
ON p.categoryid = c.categoryid
INNER JOIN suppliers s
ON p.supplierid = s.supplierid;
```

JOINs allow analysts to link related data such as:

- Products and suppliers
- Orders and customers
- Products and categories

---

## 📖 Data Analysis & Insights

Using SQL queries, the project explored questions such as:

- Which products are supplied by each supplier?
- How many products exist in each category?
- What are the highest priced products?
- Which customers placed orders during a specific time period?

These analyses demonstrate how SQL can support **data-driven decision making in retail and sales environments**.

---

## 🧰 Tools Used

- 🗄️ **MySQL**
- 💻 **MySQL Workbench**
- 📊 **Northwind Sample Database**
- 🧠 **Relational Database Concepts**

---



