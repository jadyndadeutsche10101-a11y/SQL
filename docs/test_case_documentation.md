# Test Case Documentation

SQL file: `sql/04_test_queries.sql`  
Purpose: document the IU development-phase tests used to prove that the Airbnb-style data mart works correctly.

Each test case in the SQL file uses this structure:

```sql
-- Test Case X: Title
-- Purpose:
-- Tables used:
-- Expected output:
SELECT ...
```

| Test Case | Title | Tables / Views Used | Expected Output | Screenshot Placeholder |
|---|---|---|---|---|
| 1 | Basic Table Retrieval | `listings` | 10 listing rows with capacity, price, cleaning fee, and active status. | `outputs/test_01_basic_table_retrieval.png` |
| 2 | Host, Listing, Address, City, and Country Join | `users`, `host_profiles`, `listings`, `addresses`, `cities`, `countries` | Host names, superhost status, listing title, address, city, country, and nightly price. | `outputs/test_02_host_listing_location_join.png` |
| 3 | Booking Flow From Guest to Listing to Room to Payment | `bookings`, `users`, `listings`, `booking_rooms`, `rooms`, `payments`, `payment_methods`, `booking_statuses` | Booking records showing guest, listing, room, booking status, payment method, payment status, and amount. | `outputs/test_03_booking_flow.png` |
| 4 | Ternary Relationship - booking_rooms | `booking_rooms`, `bookings`, `rooms`, `users` | Booking-room-guest assignments with assigned guest names. | `outputs/test_04_booking_rooms_ternary.png` |
| 5 | Ternary Relationship - host_verifications | `host_verifications`, `users`, `verification_types` | Host verification rows with host, verification type, admin reviewer, status, and timestamp. | `outputs/test_05_host_verifications_ternary.png` |
| 6 | Ternary Relationship - booking_fees | `booking_fees`, `bookings`, `fee_types`, `users` | Fee rows showing booking, fee type, charged user, platform flag, amount, and currency. | `outputs/test_06_booking_fees_ternary.png` |
| 7 | Recursive User Referral Relationship | `users` | Users listed with the account that referred them. | `outputs/test_07_recursive_users.png` |
| 8 | Host Earning Calculation | `vw_host_earnings` | Hosts ordered by estimated earnings after platform fees. | `outputs/test_08_host_earnings.png` |
| 9 | Platform Commission Calculation | `booking_fees`, `fee_types`, `bookings`, `listings`, `users` | Host-level platform commission totals from platform fee records. | `outputs/test_09_platform_commission.png` |
| 10 | Listing Availability Search | `availability_calendar`, `listings`, `addresses`, `cities` | Available January 2026 listing-date rows with searchable price and minimum nights. | `outputs/test_10_availability_search.png` |
| 11 | Review and Rating Analysis | `reviews`, `listings`, `bookings`, `booking_statuses` | Listings with average rating, review count, and latest review date. | `outputs/test_11_review_rating_analysis.png` |
| 12 | Wishlist and Listing Analysis | `wishlists`, `wishlist_items`, `users`, `listings`, `addresses`, `cities` | Wishlist owner, wishlist name, listing, city, visibility, and saved note. | `outputs/test_12_wishlist_listing_analysis.png` |
| 13 | Message Conversation Between Guest and Host | `messages`, `users`, `bookings`, `listings` | Message conversation for booking 1 with sender, receiver, subject, sent date, and read status. | `outputs/test_13_message_conversation.png` |
| 14 | Database Reporting View Usage | `vw_listing_overview`, `vw_booking_revenue`, `vw_guest_activity`, `vw_available_listings` | Combined report output proving that the reporting views are usable. | `outputs/test_14_reporting_views.png` |

## Additional Validation Evidence

The file `sql/05_validation_checks.sql` should also be executed and captured for the portfolio. It proves:

- every table has at least 20 rows,
- foreign key integrity,
- database size,
- base tables, views, and procedures,
- InnoDB table usage,
- table comments,
- foreign key index coverage,
- important CHECK and UNIQUE constraints.
