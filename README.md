# SQL Practice Projects

Five independent PostgreSQL exercises. Each project is self-contained and follows the same sequence: create the schema, load sample data, then run reporting and analysis queries.

## Projects

- **Book Store** — authors, books, reviews, customers, and sales.
- **Hospital Management** — departments, doctors, patients, and appointments.
- **Library Management** — authors, books, members, and borrow records.
- **Restaurant Management** — restaurants, menus, customers, delivery agents, orders, and order items.
- **School Management** — classes, subjects, students, teachers, and grades.

## Run a project

Create a PostgreSQL database, then run the files in order from the selected project directory:

```bash
psql -d practice_db -f schema.sql
psql -d practice_db -f insert_data.sql
psql -d practice_db -f queries.sql
```

The queries exercise relational design, foreign keys, joins, aggregates, CTEs, subqueries, window functions, views, functions, procedures, triggers, transactions, and permissions where applicable.
