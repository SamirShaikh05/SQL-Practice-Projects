# Book Store

A PostgreSQL exercise for modeling a bookstore and writing sales-oriented reports.

## Model

The schema connects `authors` to `books`, `books` to `reviews`, and `customers` to `sales`. It is suitable for practicing catalog lookups, customer reviews, author performance, and sales totals.

## Files

- `schema.sql` — table definitions and constraints.
- `insert_data.sql` — sample authors, books, customers, reviews, and sales.
- `queries.sql` — joins and reporting queries over the sample catalog and sales data.
