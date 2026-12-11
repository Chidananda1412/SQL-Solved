# 1757. Recyclable and Low Fat Products

**Difficulty:** Easy  
**Topics:** SELECT, WHERE, AND, ENUM filtering  
**Source:** [LeetCode](https://leetcode.com/problems/recyclable-and-low-fat-products/)

## Problem statement

Return the IDs of products that are both low fat and recyclable, in any order.

## Table: Products

| Column | Type |
| --- | --- |
| product_id | int |
| low_fats | enum |
| recyclable | enum |

`product_id` is the primary key. Both ENUM columns accept `Y` (yes) or `N` (no).

## Example

| product_id | low_fats | recyclable |
| --- | --- | --- |
| 0 | Y | N |
| 1 | Y | Y |
| 2 | N | Y |
| 3 | Y | Y |
| 4 | N | N |

Expected output:

| product_id |
| --- |
| 1 |
| 3 |

## Solution

```sql
SELECT product_id
FROM Products
WHERE low_fats = 'Y'
  AND recyclable = 'Y';
```

## Explanation

Use AND to require both conditions to be true, and return only the product ID.

## Complexity

- Time: O(n) for a full table scan without a suitable index.
- Auxiliary space: O(1), excluding output, for a streaming scan.

## Optimization

The submitted query is already straightforward and optimal for the exercise. No alternative query is necessary. For a production workload, index usefulness depends on selectivity and the execution plan.

[SQL source file](solution.sql)
