-- Question 1: Total payment amount for each payment date (top 5 latest dates)
-- Display payment date and total amount, sorted by payment date descending
SELECT 
    paymentDate,
    SUM(amount) AS total_amount
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;

-- Question 2: Average credit limit of each customer
-- Display customer name, country, and average credit limit grouped by customer name and country
SELECT 
    customerName,
    country,
    AVG(creditLimit) AS average_credit_limit
FROM customers
GROUP BY customerName, country;

-- Question 3: Total price of products ordered
-- Display product code, quantity ordered, and total price grouped by product code and quantity ordered
SELECT 
    productCode,
    quantityOrdered,
    SUM(priceEach * quantityOrdered) AS total_price
FROM orderdetails
GROUP BY productCode, quantityOrdered;

-- Question 4: Highest payment amount for each check number
-- Display check number and highest amount paid for that check number
SELECT 
    checkNumber,
    MAX(amount) AS highest_amount
FROM payments
GROUP BY checkNumber;