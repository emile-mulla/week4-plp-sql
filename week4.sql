USE sales;

-- Question 1: Top 5 latest payment dates and total payment amount for each date
SELECT
    paymentDate,
    SUM(amount) AS total_amount
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;

-- Question 2: Average credit limit of each customer grouped by customer name and country
SELECT
    customerName,
    country,
    AVG(creditLimit) AS average_credit_limit
FROM customers
GROUP BY customerName, country;

-- Question 3: Total price of products ordered grouped by product code and quantity ordered
SELECT
    productCode,
    quantityOrdered,
    SUM(quantityOrdered * priceEach) AS total_price
FROM orderdetails
GROUP BY productCode, quantityOrdered;

-- Question 4: Highest payment amount for each check number
SELECT
    checkNumber,
    MAX(amount) AS highest_payment
FROM payments
GROUP BY checkNumber;