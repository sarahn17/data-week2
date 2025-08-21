-- 1. Total payment amount per payment date (top 5 latest)
SELECT paymentDate, SUM(amount) AS total_amount
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;

-- 2. Average credit limit per customer
SELECT customerName, country, AVG(creditLimit) AS avg_credit_limit
FROM customers
GROUP BY customerName, country;

-- 3. Total price of products ordered
SELECT productCode, quantityOrdered,
       SUM(quantityOrdered * priceEach) AS total_price
FROM orderdetails
GROUP BY productCode, quantityOrdered;

-- 4. Highest payment per check number
SELECT checkNumber, MAX(amount) AS highest_payment
FROM payments
GROUP BY checkNumber;