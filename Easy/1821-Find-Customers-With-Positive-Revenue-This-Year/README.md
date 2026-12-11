# 1821. Find Customers With Positive Revenue This Year

**Difficulty:** Easy  
**Topic:** SELECT, WHERE  
**Source:** [LeetCode](https://leetcode.com/problems/find-customers-with-positive-revenue-this-year/)

## Problem statement

Return the IDs of customers whose revenue was strictly positive in 2021, in any order.

## Table: Customers

| Column | Type |
| --- | --- |
| customer_id | int |
| year | int |
| revenue | int |

Primary key: `(customer_id, year)`.

## Example

| customer_id | year | revenue |
| --- | --- | --- |
| 1 | 2021 | 30 |
| 2 | 2021 | -50 |
| 3 | 2018 | 10 |
| 4 | 2021 | 20 |

Expected customer IDs: 1, 4.

## Solution

```sql
SELECT customer_id
FROM customers
WHERE revenue > 0 AND year = 2021;
```

## Explanation

Filter for positive revenue in 2021 and return the customer IDs.
