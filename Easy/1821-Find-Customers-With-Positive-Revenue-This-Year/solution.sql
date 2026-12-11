-- Find customers with positive revenue in 2021
SELECT customer_id
FROM customers
WHERE revenue > 0 AND year = 2021;
