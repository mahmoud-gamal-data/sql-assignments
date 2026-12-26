# SQL assignments

My SQL assignments from the Route Academy data analysis track, kept as a record of the SQL I actually wrote by hand.

## Files

- `orders-table-basics.sql` - creates and populates an `orders` table, then queries it: filters, LIKE, BETWEEN, sorting and arithmetic in the WHERE clause.
- `students-aggregation.sql` - aggregation on a `students` table: count, avg, min, max, group by, having.
- `movies-joins-and-unions.sql` - joins across `movies`, `ratings` and `credits`, plus set operations: union, union all, and left joins to find rows with no match.
- `subqueries-and-ctes.sql` - scalar and correlated subqueries, then CTEs.
- `northwind-window-functions.sql` - loads the Northwind database and then answers ten analysis questions, ending with window functions: rank() for customers by order value, dense_rank() for the second highest price per category, running totals, per-partition counts and share of total.

## What I got wrong and fixed

In `subqueries-and-ctes.sql`, Q1 in the CTE section, my first attempt wrote a CTE that returned an unnamed column and then tried to filter on `price` inside it, which does not work. The fixed version names the column in the CTE and reads it from there; both are in the file, the original commented out above the fix.

## Where I am

Comfortable with joins, aggregation, subqueries, CTEs and the basics of window functions. Query performance and tuning are next.
