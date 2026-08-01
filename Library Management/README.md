# Library Management

A PostgreSQL exercise for tracking a library catalog and borrowing activity.

## Model

`authors` and `books` describe the catalog, `members` represent borrowers, and `borrow_records` connect members and books over time. The model supports overdue, borrowing-history, and catalog-usage reports.

## Files

- `schema.sql` — table definitions and foreign keys.
- `insert_data.sql` — sample catalog and member activity.
- `queries.sql` — borrowing and library reporting queries.
