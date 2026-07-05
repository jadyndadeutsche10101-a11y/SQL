-- ============================================================
-- 05_validation_checks.sql
-- Purpose: Validation queries for screenshots and IU presentation evidence.
-- These outputs prove row counts, integrity, objects, and database size.
-- ============================================================

USE airbnb_data_mart;

-- Validation 01: Row count for every table. Expected result: every row_count is at least 20.
SELECT 'users' AS table_name, COUNT(*) AS row_count FROM users UNION ALL
SELECT 'roles', COUNT(*) FROM roles UNION ALL
SELECT 'user_roles', COUNT(*) FROM user_roles UNION ALL
SELECT 'host_profiles', COUNT(*) FROM host_profiles UNION ALL
SELECT 'guest_profiles', COUNT(*) FROM guest_profiles UNION ALL
SELECT 'countries', COUNT(*) FROM countries UNION ALL
SELECT 'cities', COUNT(*) FROM cities UNION ALL
SELECT 'addresses', COUNT(*) FROM addresses UNION ALL
SELECT 'property_types', COUNT(*) FROM property_types UNION ALL
SELECT 'cancellation_policies', COUNT(*) FROM cancellation_policies UNION ALL
SELECT 'listings', COUNT(*) FROM listings UNION ALL
SELECT 'rooms', COUNT(*) FROM rooms UNION ALL
SELECT 'listing_photos', COUNT(*) FROM listing_photos UNION ALL
SELECT 'amenities', COUNT(*) FROM amenities UNION ALL
SELECT 'listing_amenities', COUNT(*) FROM listing_amenities UNION ALL
SELECT 'availability_calendar', COUNT(*) FROM availability_calendar UNION ALL
SELECT 'booking_statuses', COUNT(*) FROM booking_statuses UNION ALL
SELECT 'bookings', COUNT(*) FROM bookings UNION ALL
SELECT 'booking_rooms', COUNT(*) FROM booking_rooms UNION ALL
SELECT 'payment_methods', COUNT(*) FROM payment_methods UNION ALL
SELECT 'payments', COUNT(*) FROM payments UNION ALL
SELECT 'reviews', COUNT(*) FROM reviews UNION ALL
SELECT 'messages', COUNT(*) FROM messages UNION ALL
SELECT 'wishlists', COUNT(*) FROM wishlists UNION ALL
SELECT 'wishlist_items', COUNT(*) FROM wishlist_items UNION ALL
SELECT 'verification_types', COUNT(*) FROM verification_types UNION ALL
SELECT 'host_verifications', COUNT(*) FROM host_verifications UNION ALL
SELECT 'fee_types', COUNT(*) FROM fee_types UNION ALL
SELECT 'booking_fees', COUNT(*) FROM booking_fees
ORDER BY table_name;

-- Validation 02: Detect any bookings with missing guest, listing, or status references.
-- Expected result: zero rows.
SELECT b.booking_id
FROM bookings b
LEFT JOIN users u ON u.user_id = b.guest_user_id
LEFT JOIN listings l ON l.listing_id = b.listing_id
LEFT JOIN booking_statuses bs ON bs.booking_status_id = b.booking_status_id
WHERE u.user_id IS NULL OR l.listing_id IS NULL OR bs.booking_status_id IS NULL;

-- Validation 03: Detect any listing with missing host, address, property type, or cancellation policy.
-- Expected result: zero rows.
SELECT l.listing_id
FROM listings l
LEFT JOIN users h ON h.user_id = l.host_user_id
LEFT JOIN addresses a ON a.address_id = l.address_id
LEFT JOIN property_types pt ON pt.property_type_id = l.property_type_id
LEFT JOIN cancellation_policies cp ON cp.cancellation_policy_id = l.cancellation_policy_id
WHERE h.user_id IS NULL OR a.address_id IS NULL OR pt.property_type_id IS NULL OR cp.cancellation_policy_id IS NULL;

-- Validation 04: Detect any orphan records in ternary relationship tables.
-- Expected result: zero rows.
SELECT 'booking_rooms' AS source_table, booking_room_id AS source_id
FROM booking_rooms br
LEFT JOIN bookings b ON b.booking_id = br.booking_id
LEFT JOIN rooms r ON r.room_id = br.room_id
LEFT JOIN users u ON u.user_id = br.guest_user_id
WHERE b.booking_id IS NULL OR r.room_id IS NULL OR u.user_id IS NULL
UNION ALL
SELECT 'host_verifications', host_verification_id
FROM host_verifications hv
LEFT JOIN users host_user ON host_user.user_id = hv.host_user_id
LEFT JOIN verification_types vt ON vt.verification_type_id = hv.verification_type_id
LEFT JOIN users admin_user ON admin_user.user_id = hv.verifying_admin_user_id
WHERE host_user.user_id IS NULL OR vt.verification_type_id IS NULL OR admin_user.user_id IS NULL
UNION ALL
SELECT 'booking_fees', booking_fee_id
FROM booking_fees bf
LEFT JOIN bookings b ON b.booking_id = bf.booking_id
LEFT JOIN fee_types ft ON ft.fee_type_id = bf.fee_type_id
LEFT JOIN users u ON u.user_id = bf.charged_user_id
WHERE b.booking_id IS NULL OR ft.fee_type_id IS NULL OR u.user_id IS NULL;

-- Validation 05: Show database size using information_schema for portfolio screenshots.
SELECT
  table_schema AS database_name,
  ROUND(SUM(data_length + index_length) / 1024 / 1024, 2) AS size_mb
FROM information_schema.tables
WHERE table_schema = 'airbnb_data_mart'
GROUP BY table_schema;

-- Validation 06: Show all base tables in the project database.
SHOW FULL TABLES WHERE Table_type = 'BASE TABLE';

-- Validation 07: Show all views in the project database.
SHOW FULL TABLES WHERE Table_type = 'VIEW';

-- Validation 08: Show stored procedures created for the project.
SHOW PROCEDURE STATUS WHERE Db = 'airbnb_data_mart';

-- Validation 09: Show foreign key columns and their supporting left-most indexes for examiner evidence.
-- Expected result: every foreign key column appears with at least one index where seq_in_index = 1.
SELECT
  kcu.table_name,
  kcu.column_name,
  kcu.referenced_table_name,
  kcu.referenced_column_name,
  GROUP_CONCAT(DISTINCT s.index_name ORDER BY s.index_name SEPARATOR ', ') AS supporting_indexes
FROM information_schema.key_column_usage kcu
JOIN information_schema.statistics s
  ON s.table_schema = kcu.table_schema
  AND s.table_name = kcu.table_name
  AND s.column_name = kcu.column_name
  AND s.seq_in_index = 1
WHERE kcu.table_schema = 'airbnb_data_mart'
  AND kcu.referenced_table_name IS NOT NULL
GROUP BY
  kcu.table_name,
  kcu.column_name,
  kcu.referenced_table_name,
  kcu.referenced_column_name
ORDER BY kcu.table_name, kcu.column_name;

-- Validation 10: Confirm all tables use InnoDB and have descriptive table comments.
-- Expected result: every table shows engine = InnoDB and has_comment = YES.
SELECT
  table_name,
  engine,
  CASE WHEN table_comment IS NOT NULL AND table_comment <> '' THEN 'YES' ELSE 'NO' END AS has_comment,
  table_comment
FROM information_schema.tables
WHERE table_schema = 'airbnb_data_mart'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- Validation 11: Show important CHECK and UNIQUE constraints for examiner evidence.
-- Expected result: includes booking date, review rating, payment amount, availability duplicate,
-- wishlist duplicate, and wishlist item duplicate constraints.
SELECT
  tc.table_name,
  tc.constraint_name,
  tc.constraint_type
FROM information_schema.table_constraints tc
WHERE tc.table_schema = 'airbnb_data_mart'
  AND tc.constraint_type IN ('CHECK', 'UNIQUE')
ORDER BY tc.table_name, tc.constraint_type, tc.constraint_name;
