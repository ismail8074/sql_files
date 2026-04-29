use `sakila`;
-- SECTION 3: QUERY QUESTIONS –  CLASSICMODELS DATABASE
-- A. customers table
-- (customers: customerNumber, customerName, city, country, creditLimit)
-- 1.	Write a query to find the maximum credit limit.
SELECT 
    *
FROM
    customer;
    
-- 2.	Write a query to find the minimum credit limit country-wise.
-- 3.	Write a query to display customer name and highest value between credit limit and 50000.
-- 4.	Write a query to replace NULL credit limit with 0.
-- 5.	Write a query to categorize customers as HIGH or LOW credit using CASE.
-- 6.	Write a query to count customers country-wise.
-- 7.	Write a query to display distinct countries.
-- 8.	Write a query to display customers whose credit limit is greater than 75000.
-- 9.	Write a query to display customers ordered by credit limit descending.
-- 10.	Write a query to limit output to first 10 customers.

-- B. orders table
-- (orders: orderNumber, orderDate, requiredDate, shippedDate, status)
-- 1.	Write a query to find number of orders placed each year.
-- 2.	Write a query to find orders placed in the month of January.
-- 3.	Write a query to calculate number of days between orderDate and requiredDate.
-- 4.	Write a query to display last day of the order month.
-- 5.	Write a query to display formatted order date.
-- 6.	Write a query to display orders placed before a specific date.
-- 7.	Write a query to display order status using CASE.
-- 8.	Write a query to display orders where shippedDate is NULL.
-- 9.	Write a query to display orders ordered by orderDate.
-- 10.	Write a query to limit output to latest 5 orders.
