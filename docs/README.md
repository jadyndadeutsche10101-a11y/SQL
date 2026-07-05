# Airbnb Data Mart SQL Portfolio Project

## Project Title

Airbnb Data Mart SQL Portfolio Project

## Course

**Build a Data Mart in SQL, DLBDSPBDM01**  
IU International University of Applied Sciences

## Project Objective

This project implements an Airbnb-style booking database and small analytical data mart in MySQL 8. The objective is to transform a conceptual ER model into a normalized relational schema, populate it with realistic international seed data, and demonstrate that the database supports listing management, host and guest profiles, bookings, rooms, payments, reviews, messages, wishlists, verification workflows, fees, and reporting views.

The final result is suitable for the IU development/reflection phase because it includes the schema, seed data, views, stored procedures, test cases, validation checks, documentation, and an ER model in DBML format.

## Tools Used

- MySQL 8
- InnoDB storage engine
- utf8mb4 character set
- VS Code
- SQLTools, MySQL Workbench, or DBeaver
- dbdiagram.io for DBML-based ER diagram visualization

## Folder Structure

```text
airbnb-data-mart-sql/
  sql/
    00_create_database.sql
    01_schema.sql
    02_seed_data.sql
    03_views_procedures.sql
    04_test_queries.sql
    05_validation_checks.sql
  docs/
    README.md
    data_dictionary.md
    implementation_summary.md
    test_case_documentation.md
    screenshot_checklist.md
  diagrams/
    airbnb_erm.dbml
  outputs/
    keep_screenshots_here.txt
```

## Execution Order

Run the SQL files in this order:

1. `00_create_database.sql`
2. `01_schema.sql`
3. `02_seed_data.sql`
4. `03_views_procedures.sql`
5. `04_test_queries.sql`
6. `05_validation_checks.sql`

This order is important because the database must exist before tables are created, parent tables must exist before child tables, seed data must exist before views and tests are meaningful, and validation checks should be run after all project objects have been created.

## Terminal Commands

From the `airbnb-data-mart-sql` folder:

```bash
mysql -u root -p < sql/00_create_database.sql
mysql -u root -p airbnb_data_mart < sql/01_schema.sql
mysql -u root -p airbnb_data_mart < sql/02_seed_data.sql
mysql -u root -p airbnb_data_mart < sql/03_views_procedures.sql
mysql -u root -p airbnb_data_mart < sql/04_test_queries.sql
mysql -u root -p airbnb_data_mart < sql/05_validation_checks.sql
```

In MySQL Workbench, DBeaver, or SQLTools, open each SQL file and execute it in the same order.

## Explanation of SQL Files

| File | Purpose |
|---|---|
| `00_create_database.sql` | Drops and recreates the `airbnb_data_mart` database using `utf8mb4`. |
| `01_schema.sql` | Creates all 29 InnoDB tables with primary keys, foreign keys, unique constraints, CHECK constraints, indexes, and table comments. |
| `02_seed_data.sql` | Inserts at least 20 realistic rows into every table and ends with quick row-count checks. |
| `03_views_procedures.sql` | Creates analytical views and stored procedures for listing overview, revenue, host earnings, guest activity, availability search, and booking total calculation. |
| `04_test_queries.sql` | Contains 14 professional IU development-phase test cases with purpose, tables used, expected output, and screenshot-friendly queries. |
| `05_validation_checks.sql` | Provides row-count validation, foreign key integrity checks, database size, object lists, InnoDB/comment checks, and constraint evidence. |

## Key Database Features

- 29 relational entities/tables.
- At least 20 rows in every table.
- Normalized design close to third normal form.
- MySQL 8 syntax with InnoDB and `utf8mb4`.
- Primary keys on every table.
- Foreign keys for all relationships.
- Indexes on all foreign key columns.
- Unique constraints for email, role names, reference values, availability dates, wishlist names, and duplicate junction rows.
- CHECK constraints for positive prices, positive guest counts, valid ratings, valid coordinates, valid dates, payment status values, and verification status values.
- Recursive relationship through `users.referred_by_user_id`.
- Ternary relationships through `booking_rooms`, `host_verifications`, and `booking_fees`.
- Lookup/reference tables instead of ENUM for reusable categories such as roles, property types, booking statuses, verification types, and fee types.
- Views and stored procedures to demonstrate reporting and simple data mart behavior.

## Testing Approach

Testing is documented in `04_test_queries.sql` and `docs/test_case_documentation.md`. The test cases demonstrate:

- basic table retrieval,
- host/listing/location joins,
- complete booking flow,
- all three ternary relationships,
- recursive user referrals,
- host earnings and platform commission,
- listing availability search,
- review/rating analysis,
- wishlist/listing analysis,
- guest-host message conversations,
- reporting view usage.

The validation script `05_validation_checks.sql` provides additional evidence for row counts, foreign key integrity, object creation, database size, storage engine, table comments, and important constraints.

## Screenshot Guide

Capture screenshots from MySQL Workbench, DBeaver, or SQLTools after running the scripts. Recommended screenshots include:

- database created,
- tables visible,
- ER diagram from DBML,
- example `CREATE TABLE` statement with constraints,
- successful seed data execution,
- row count validation,
- booking flow test case,
- ternary relationship test cases,
- recursive relationship test case,
- host earnings and platform commission,
- availability search,
- review analysis,
- wishlist analysis,
- message conversation,
- reporting view output,
- views and procedures list,
- database size query,
- InnoDB/table comment validation,
- CHECK and UNIQUE constraint validation.

Use `docs/screenshot_checklist.md` as the presentation checklist.

## Final Submission Checklist

- [ ] Run all SQL files in the required order.
- [ ] Confirm every table has at least 20 rows.
- [ ] Confirm test queries return readable results.
- [ ] Capture screenshots listed in `screenshot_checklist.md`.
- [ ] Export or screenshot the DBML ER diagram.
- [ ] Include `README.md`, `data_dictionary.md`, `implementation_summary.md`, and `test_case_documentation.md`.
- [ ] Confirm the project folder contains `sql/`, `docs/`, `diagrams/`, and `outputs/`.
- [ ] Use the screenshots and implementation summary in the IU portfolio reflection.
