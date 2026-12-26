# SQL assignments

My SQL assignments from the Route Academy data analysis track, kept as a record of the SQL I actually wrote by hand.

## Files

- `assignment1.sql` - creates and populates an `orders` table, then queries it.
- `assignment2.sql` - aggregation on a `students` table: count, avg, min, max, group by, having.
- `assignment3.sql` - joins across `movies`, `ratings` and `credits`.
- `assignment4.sql` - subqueries and CTEs.
- `assignment5.sql` - loads the Northwind database and then answers a set of analysis questions, ending with a window-functions section: ranking customers by order value, second highest price per category with dense_rank, running totals, per-partition counts and share of total.

## What I got wrong and fixed

In assignment4, Q1 in the CTE section, my first attempt wrote a CTE that returned an unnamed column and then tried to filter on `price` inside it, which does not work. The fixed version names the column in the CTE and reads it from there; both are in the file, the original commented out above the fix.

## Where I am

Comfortable with joins, aggregation, subqueries, CTEs and the basics of window functions. Query performance and tuning are next.
