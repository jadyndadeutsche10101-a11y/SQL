-- ============================================================
-- 04_test_queries.sql
-- IU Portfolio Project: Build a Data Mart in SQL - DLBDSPBDM01
-- Purpose: Professional development-phase test cases for the
-- Airbnb-style booking database.
-- Screenshot note: Queries use LIMIT where useful so results are readable
-- in MySQL Workbench screenshots.
-- ============================================================

USE airbnb_data_mart;

-- Test Case 1: Basic Table Retrieval
-- Purpose:
-- Confirm that the main listings table contains realistic seed records.
-- Tables used:
-- listings
-- Expected output:
-- A screenshot-friendly list of 10 active listings with prices and capacity.
SELECT
  listing_id,
  title,
  max_guests,
  bedrooms,
  nightly_price,
  cleaning_fee,
  is_active
FROM listings
ORDER BY listing_id
LIMIT 10;

-- Test Case 2: Host, Listing, Address, City, and Country Join
-- Purpose:
-- Demonstrate a multi-table relationship from host user profile to listing location.
-- Tables used:
-- users, host_profiles, listings, addresses, cities, countries
-- Expected output:
-- Host names with superhost status, listing titles, full city/country location, and nightly price.
SELECT
  l.listing_id,
  CONCAT(u.first_name, ' ', u.last_name) AS host_name,
  hp.is_superhost,
  l.title,
  a.street_line1,
  c.city_name,
  co.country_name,
  l.nightly_price
FROM users u
JOIN host_profiles hp ON hp.user_id = u.user_id
JOIN listings l ON l.host_user_id = u.user_id
JOIN addresses a ON a.address_id = l.address_id
JOIN cities c ON c.city_id = a.city_id
JOIN countries co ON co.country_id = c.country_id
ORDER BY l.listing_id
LIMIT 10;

-- Test Case 3: Booking Flow From Guest to Listing to Room to Payment
-- Purpose:
-- Prove the main booking workflow from guest account through stay details and payment.
-- Tables used:
-- bookings, users, listings, booking_rooms, rooms, payments, payment_methods, booking_statuses
-- Expected output:
-- Booking rows with guest name, listing, room, status, payment method, and paid amount.
SELECT
  b.booking_id,
  CONCAT(g.first_name, ' ', g.last_name) AS guest_name,
  l.title AS listing_title,
  r.room_name,
  bs.status_name,
  pm.method_name,
  pm.provider_name,
  p.payment_status,
  p.amount
FROM bookings b
JOIN users g ON g.user_id = b.guest_user_id
JOIN listings l ON l.listing_id = b.listing_id
JOIN booking_statuses bs ON bs.booking_status_id = b.booking_status_id
JOIN booking_rooms br ON br.booking_id = b.booking_id
JOIN rooms r ON r.room_id = br.room_id
LEFT JOIN payments p ON p.booking_id = b.booking_id
LEFT JOIN payment_methods pm ON pm.payment_method_id = p.payment_method_id
ORDER BY b.booking_id
LIMIT 10;

-- Test Case 4: Ternary Relationship - booking_rooms
-- Purpose:
-- Demonstrate that booking_rooms connects three entities: booking, room, and guest user.
-- Tables used:
-- booking_rooms, bookings, rooms, users
-- Expected output:
-- Each row shows one booking-room-guest assignment with the assigned guest name.
SELECT
  br.booking_room_id,
  br.booking_id,
  r.room_name,
  CONCAT(u.first_name, ' ', u.last_name) AS guest_account,
  br.assigned_guest_name
FROM booking_rooms br
JOIN bookings b ON b.booking_id = br.booking_id
JOIN rooms r ON r.room_id = br.room_id
JOIN users u ON u.user_id = br.guest_user_id
ORDER BY br.booking_room_id
LIMIT 10;

-- Test Case 5: Ternary Relationship - host_verifications
-- Purpose:
-- Demonstrate that host_verifications connects host user, verification type, and verifying admin user.
-- Tables used:
-- host_verifications, users, verification_types
-- Expected output:
-- Host verification records with host, verification type, admin reviewer, status, and date.
SELECT
  hv.host_verification_id,
  CONCAT(host_user.first_name, ' ', host_user.last_name) AS host_name,
  vt.type_name AS verification_type,
  CONCAT(admin_user.first_name, ' ', admin_user.last_name) AS admin_reviewer,
  hv.verification_status,
  hv.verified_at
FROM host_verifications hv
JOIN users host_user ON host_user.user_id = hv.host_user_id
JOIN verification_types vt ON vt.verification_type_id = hv.verification_type_id
JOIN users admin_user ON admin_user.user_id = hv.verifying_admin_user_id
ORDER BY hv.host_verification_id
LIMIT 10;

-- Test Case 6: Ternary Relationship - booking_fees
-- Purpose:
-- Demonstrate that booking_fees connects booking, fee type, and charged user.
-- Tables used:
-- booking_fees, bookings, fee_types, users
-- Expected output:
-- Booking fee rows showing the fee category, charged user, platform flag, and amount.
SELECT
  bf.booking_fee_id,
  bf.booking_id,
  ft.fee_name,
  ft.is_platform_fee,
  CONCAT(u.first_name, ' ', u.last_name) AS charged_user,
  bf.amount,
  bf.currency
FROM booking_fees bf
JOIN bookings b ON b.booking_id = bf.booking_id
JOIN fee_types ft ON ft.fee_type_id = bf.fee_type_id
JOIN users u ON u.user_id = bf.charged_user_id
ORDER BY bf.booking_fee_id
LIMIT 10;

-- Test Case 7: Recursive User Referral Relationship
-- Purpose:
-- Prove the self-referencing users.referred_by_user_id relationship.
-- Tables used:
-- users
-- Expected output:
-- Users with the account that referred them, including NULL for the original user.
SELECT
  u.user_id,
  CONCAT(u.first_name, ' ', u.last_name) AS user_name,
  u.email,
  CONCAT(ref.first_name, ' ', ref.last_name) AS referred_by
FROM users u
LEFT JOIN users ref ON ref.user_id = u.referred_by_user_id
ORDER BY u.user_id
LIMIT 20;

-- Test Case 8: Host Earning Calculation
-- Purpose:
-- Validate host revenue after platform fees using the analytical earnings view.
-- Tables used:
-- vw_host_earnings
-- Expected output:
-- Hosts ordered by estimated earnings, including gross revenue and platform fee totals.
SELECT
  host_user_id,
  host_name,
  booking_count,
  gross_room_revenue,
  platform_fees,
  estimated_host_earnings
FROM vw_host_earnings
ORDER BY estimated_host_earnings DESC
LIMIT 10;

-- Test Case 9: Platform Commission Calculation
-- Purpose:
-- Calculate platform commission from fee rows marked as platform fees.
-- Tables used:
-- booking_fees, fee_types, bookings, listings, users
-- Expected output:
-- Platform commission by host, based on service, host, processing, or conversion fees.
SELECT
  h.user_id AS host_user_id,
  CONCAT(h.first_name, ' ', h.last_name) AS host_name,
  COUNT(DISTINCT b.booking_id) AS bookings_with_platform_fees,
  SUM(bf.amount) AS platform_commission_total
FROM booking_fees bf
JOIN fee_types ft ON ft.fee_type_id = bf.fee_type_id
JOIN bookings b ON b.booking_id = bf.booking_id
JOIN listings l ON l.listing_id = b.listing_id
JOIN users h ON h.user_id = l.host_user_id
WHERE ft.is_platform_fee = TRUE
GROUP BY h.user_id, host_name
ORDER BY platform_commission_total DESC
LIMIT 10;

-- Test Case 10: Listing Availability Search
-- Purpose:
-- Show available listing-date rows with meaningful availability and price data.
-- Tables used:
-- availability_calendar, listings, addresses, cities
-- Expected output:
-- Available listings for January 2026, excluding blocked dates.
SELECT
  ac.available_date,
  l.listing_id,
  l.title,
  c.city_name,
  l.max_guests,
  COALESCE(ac.nightly_price_override, l.nightly_price) AS searchable_price,
  ac.minimum_nights
FROM availability_calendar ac
JOIN listings l ON l.listing_id = ac.listing_id
JOIN addresses a ON a.address_id = l.address_id
JOIN cities c ON c.city_id = a.city_id
WHERE ac.is_available = TRUE
ORDER BY ac.available_date, searchable_price
LIMIT 10;

-- Test Case 11: Review and Rating Analysis
-- Purpose:
-- Analyze listing ratings and short review comments for completed stay quality.
-- Tables used:
-- reviews, listings, bookings, booking_statuses
-- Expected output:
-- Listings with average rating, number of reviews, and latest review date.
SELECT
  l.listing_id,
  l.title,
  ROUND(AVG(r.rating), 2) AS average_rating,
  COUNT(r.review_id) AS review_count,
  MAX(r.created_at) AS latest_review_at
FROM reviews r
JOIN listings l ON l.listing_id = r.listing_id
JOIN bookings b ON b.booking_id = r.booking_id
JOIN booking_statuses bs ON bs.booking_status_id = b.booking_status_id
WHERE bs.status_name = 'Completed'
GROUP BY l.listing_id, l.title
ORDER BY average_rating DESC, review_count DESC
LIMIT 10;

-- Test Case 12: Wishlist and Listing Analysis
-- Purpose:
-- Show how users save listings and which listings appear in wishlists.
-- Tables used:
-- wishlists, wishlist_items, users, listings, addresses, cities
-- Expected output:
-- Wishlist rows with owner, listing title, city, visibility, and saved note.
SELECT
  w.wishlist_id,
  w.wishlist_name,
  CONCAT(u.first_name, ' ', u.last_name) AS wishlist_owner,
  l.title,
  c.city_name,
  w.is_public,
  wi.note
FROM wishlists w
JOIN users u ON u.user_id = w.user_id
JOIN wishlist_items wi ON wi.wishlist_id = w.wishlist_id
JOIN listings l ON l.listing_id = wi.listing_id
JOIN addresses a ON a.address_id = l.address_id
JOIN cities c ON c.city_id = a.city_id
ORDER BY w.wishlist_id
LIMIT 10;

-- Test Case 13: Message Conversation Between Guest and Host
-- Purpose:
-- Verify sender, receiver, and optional booking relationships in guest-host messages.
-- Tables used:
-- messages, users, bookings, listings
-- Expected output:
-- A short conversation for booking 1 with sender, receiver, subject, and read status.
SELECT
  m.message_id,
  b.booking_id,
  l.title AS listing_title,
  CONCAT(sender.first_name, ' ', sender.last_name) AS sender_name,
  CONCAT(receiver.first_name, ' ', receiver.last_name) AS receiver_name,
  m.subject,
  m.sent_at,
  m.is_read
FROM messages m
JOIN users sender ON sender.user_id = m.sender_user_id
JOIN users receiver ON receiver.user_id = m.receiver_user_id
LEFT JOIN bookings b ON b.booking_id = m.booking_id
LEFT JOIN listings l ON l.listing_id = b.listing_id
WHERE m.booking_id = 1
ORDER BY m.sent_at
LIMIT 10;

-- Test Case 14: Database Reporting View Usage
-- Purpose:
-- Demonstrate that the reporting views created in 03_views_procedures.sql are usable for portfolio reporting.
-- Tables used:
-- vw_listing_overview, vw_booking_revenue, vw_guest_activity, vw_available_listings
-- Expected output:
-- A combined report showing listing, booking revenue, guest activity, and availability view outputs.
SELECT
  'Listing Overview' AS report_name,
  CAST(listing_id AS CHAR) AS record_id,
  title AS item_name,
  city_name AS metric_one,
  CAST(nightly_price AS CHAR) AS metric_two
FROM (
  SELECT listing_id, title, city_name, nightly_price
  FROM vw_listing_overview
  ORDER BY listing_id
  LIMIT 5
) listing_report
UNION ALL
SELECT
  'Booking Revenue',
  CAST(booking_id AS CHAR),
  title,
  status_name,
  CAST(calculated_total AS CHAR)
FROM (
  SELECT booking_id, title, status_name, calculated_total
  FROM vw_booking_revenue
  ORDER BY booking_id
  LIMIT 5
) revenue_report
UNION ALL
SELECT
  'Guest Activity',
  CAST(guest_user_id AS CHAR),
  guest_name,
  CAST(booking_count AS CHAR),
  CAST(total_paid AS CHAR)
FROM (
  SELECT guest_user_id, guest_name, booking_count, total_paid
  FROM vw_guest_activity
  ORDER BY guest_user_id
  LIMIT 5
) guest_report
UNION ALL
SELECT
  'Available Listings',
  CAST(listing_id AS CHAR),
  title,
  city_name,
  CAST(searchable_price AS CHAR)
FROM (
  SELECT listing_id, title, city_name, searchable_price
  FROM vw_available_listings
  ORDER BY listing_id
  LIMIT 5
) availability_report
LIMIT 20;
