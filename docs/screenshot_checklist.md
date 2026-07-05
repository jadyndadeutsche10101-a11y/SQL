# Screenshot Checklist for 20-Slide Presentation

Use this checklist to capture evidence for the IU presentation. Store screenshots in the `outputs/` folder.

| Slide | Screenshot to Capture | Source / Suggested Query |
|---|---|---|
| 1 | Project title slide with database name `airbnb_data_mart` | Presentation title slide |
| 2 | Folder structure showing `sql/`, `docs/`, `diagrams/`, and `outputs/` | File explorer or VS Code |
| 3 | Database creation success | Run `00_create_database.sql` |
| 4 | List of all database tables | `SHOW FULL TABLES WHERE Table_type = 'BASE TABLE';` |
| 5 | ER diagram overview | Open `diagrams/airbnb_erm.dbml` in dbdiagram.io |
| 6 | Example table with primary key, foreign keys, CHECK constraints, and indexes | `SHOW CREATE TABLE bookings;` |
| 7 | Recursive relationship example | `SHOW CREATE TABLE users;` or test case 7 |
| 8 | Ternary relationship example: booking rooms | Test case 4 in `04_test_queries.sql` |
| 9 | Ternary relationship example: host verifications | Test case 5 in `04_test_queries.sql` |
| 10 | Ternary relationship example: booking fees | Test case 6 in `04_test_queries.sql` |
| 11 | Seed data execution and quick counts | End of `02_seed_data.sql` or validation query 1 |
| 12 | Host/listing/location join | Test case 2 in `04_test_queries.sql` |
| 13 | Booking flow from guest to listing to room to payment | Test case 3 in `04_test_queries.sql` |
| 14 | Host earnings report | Test case 8 or `vw_host_earnings` |
| 15 | Platform commission calculation | Test case 9 |
| 16 | Availability search with available dates | Test case 10 |
| 17 | Review and rating analysis | Test case 11 |
| 18 | Wishlist and message examples | Test cases 12 and 13 |
| 19 | Reporting view usage | Test case 14 and `SHOW FULL TABLES WHERE Table_type = 'VIEW';` |
| 20 | Final validation evidence | `05_validation_checks.sql`, especially row counts, FK indexes, InnoDB/comments, and CHECK/UNIQUE constraints |

Recommended final checks before screenshots:

- Run SQL files `00` to `05` in order.
- Make sure every screenshot has the database name visible where possible.
- Use `LIMIT 10` or `LIMIT 20` outputs for readability.
- Keep table names and query comments visible in screenshots when possible.
