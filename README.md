# SQL Assignment Solutions

This repository contains SQL query solutions for database analysis assignments focusing on payment tracking, customer management, and order processing.

## 📋 Overview

The assignment consists of 4 SQL queries that demonstrate various database operations including aggregation, grouping, sorting, and limiting results across three main tables: `payments`, `customers`, and `orderdetails`.

## 🗃️ Database Tables

### payments
- `paymentDate`: Date when payment was made
- `amount`: Payment amount
- `checkNumber`: Reference number for the payment check

### customers
- `customerName`: Name of the customer
- `country`: Customer's country
- `creditLimit`: Credit limit assigned to customer

### orderdetails
- `productCode`: Unique identifier for products
- `quantityOrdered`: Number of units ordered
- `priceEach`: Unit price of the product

## 📝 Assignment Questions & Solutions

### Question 1: Payment Summary by Date
**Objective:** Find total payment amounts for each payment date
- Shows payment date and total amount paid
- Results sorted by payment date (newest first)
- Limited to top 5 latest payment dates
- **Key SQL Features:** `SUM()`, `GROUP BY`, `ORDER BY DESC`, `LIMIT`

### Question 2: Customer Credit Analysis
**Objective:** Calculate average credit limit per customer
- Displays customer name, country, and average credit limit
- Groups results by customer name and country
- **Key SQL Features:** `AVG()`, `GROUP BY` (multiple columns)

### Question 3: Product Order Value Analysis
**Objective:** Calculate total price of products ordered
- Shows product code, quantity ordered, and total price
- Groups by product code and quantity ordered
- **Key SQL Features:** Calculated field (`priceEach * quantityOrdered`), `SUM()`, `GROUP BY`

### Question 4: Payment Check Analysis
**Objective:** Find highest payment amount per check number
- Displays check number and highest payment amount
- Groups results by check number
- **Key SQL Features:** `MAX()`, `GROUP BY`

## 🚀 How to Use

1. **Prerequisites:**
   - MySQL database server
   - Access to a database containing the required tables (`payments`, `customers`, `orderdetails`)

2. **Running the Queries:**
   ```sql
   -- Copy and paste individual queries from the solution file
   -- Execute each query separately in your MySQL client
   ```

3. **Expected Results:**
   - **Query 1:** Top 5 payment dates with total amounts
   - **Query 2:** Customer credit limit averages by name and country
   - **Query 3:** Product order values grouped by product and quantity
   - **Query 4:** Maximum payment amounts per check number

## 🔧 Technical Requirements

- **Database System:** MySQL
- **SQL Version:** Compatible with MySQL 5.7+
- **Required Privileges:** SELECT access to all referenced tables

## 📊 Query Performance Notes

- All queries use appropriate `GROUP BY` clauses for aggregation functions
- Indexes on `paymentDate`, `customerName`, `productCode`, and `checkNumber` would improve performance
- Query 1 uses `LIMIT` to restrict result set size

## 🎯 Learning Objectives

These queries demonstrate proficiency in:
- **Aggregation Functions:** `SUM()`, `AVG()`, `MAX()`
- **Data Grouping:** Single and multiple column grouping
- **Result Sorting:** `ORDER BY` with `DESC`
- **Result Limiting:** `LIMIT` clause
- **Calculated Fields:** Mathematical operations in SELECT statements
- **Business Logic:** Converting requirements into SQL queries

## 📋 Assignment Checklist

- ✅ Query 1: Payment totals by date (top 5, sorted desc)
- ✅ Query 2: Average credit limits by customer and country
- ✅ Query 3: Product order total prices grouped appropriately
- ✅ Query 4: Maximum payment amounts by check number

## 🤝 Usage Instructions

1. Ensure your database contains the required tables with appropriate data
2. Execute queries in order or individually as needed
3. Verify results match expected business requirements
4. Modify table/column names if your schema differs

---

**Note:** These solutions assume standard MySQL syntax and the exact table/column names specified in the assignment. Adjust as necessary for your specific database schema.
