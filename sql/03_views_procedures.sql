-- ============================================================
-- 03_views_procedures.sql
-- Purpose: Create analytical views and stored procedures for the
-- Airbnb-style booking data mart.
-- ============================================================

USE airbnb_data_mart;

-- Remove existing views so the file can be rerun during development.
DROP VIEW IF EXISTS vw_available_listings;
DROP VIEW IF EXISTS vw_guest_activity;
DROP VIEW IF EXISTS vw_host_earnings;
DROP VIEW IF EXISTS vw_booking_revenue;
DROP VIEW IF EXISTS vw_listing_overview;

-- Business purpose: provide a listing overview with host, city, property type, price, and average rating.
CREATE VIEW vw_listing_overview AS
SELECT
  l.listing_id,
  l.title,
  CONCAT(h.first_name, ' ', h.last_name) AS host_name,
  c.city_name,
  co.country_name,
  pt.type_name AS property_type,
  cp.policy_name AS cancellation_policy,
  l.max_guests,
  l.nightly_price,
  l.cleaning_fee,
  ROUND(AVG(r.rating), 2) AS average_rating,
  COUNT(r.review_id) AS review_count
FROM listings l
JOIN users h ON h.user_id = l.host_user_id
JOIN addresses a ON a.address_id = l.address_id
JOIN cities c ON c.city_id = a.city_id
JOIN countries co ON co.country_id = c.country_id
JOIN property_types pt ON pt.property_type_id = l.property_type_id
JOIN cancellation_policies cp ON cp.cancellation_policy_id = l.cancellation_policy_id
LEFT JOIN reviews r ON r.listing_id = l.listing_id
GROUP BY l.listing_id, l.title, host_name, c.city_name, co.country_name, pt.type_name,
         cp.policy_name, l.max_guests, l.nightly_price, l.cleaning_fee;

-- Business purpose: calculate booking revenue using nights, nightly rate, fees, and payments.
CREATE VIEW vw_booking_revenue AS
SELECT
  b.booking_id,
  b.listing_id,
  l.title,
  b.guest_user_id,
  CONCAT(g.first_name, ' ', g.last_name) AS guest_name,
  bs.status_name,
  DATEDIFF(b.check_out_date, b.check_in_date) AS nights,
  b.nightly_rate,
  DATEDIFF(b.check_out_date, b.check_in_date) * b.nightly_rate AS room_revenue,
  COALESCE(fee_totals.fee_revenue, 0) AS fee_revenue,
  COALESCE(payment_totals.payment_amount, 0) AS payment_amount,
  (DATEDIFF(b.check_out_date, b.check_in_date) * b.nightly_rate) + COALESCE(fee_totals.fee_revenue, 0) AS calculated_total
FROM bookings b
JOIN listings l ON l.listing_id = b.listing_id
JOIN users g ON g.user_id = b.guest_user_id
JOIN booking_statuses bs ON bs.booking_status_id = b.booking_status_id
LEFT JOIN (
  SELECT booking_id, SUM(amount) AS fee_revenue
  FROM booking_fees
  GROUP BY booking_id
) fee_totals ON fee_totals.booking_id = b.booking_id
LEFT JOIN (
  SELECT booking_id, SUM(amount) AS payment_amount
  FROM payments
  WHERE payment_status IN ('Paid', 'Pending')
  GROUP BY booking_id
) payment_totals ON payment_totals.booking_id = b.booking_id;

-- Business purpose: show host earnings after subtracting platform fee types.
CREATE VIEW vw_host_earnings AS
SELECT
  h.user_id AS host_user_id,
  CONCAT(h.first_name, ' ', h.last_name) AS host_name,
  COUNT(DISTINCT b.booking_id) AS booking_count,
  SUM(DATEDIFF(b.check_out_date, b.check_in_date) * b.nightly_rate) AS gross_room_revenue,
  COALESCE(SUM(platform_fee_totals.platform_fees), 0) AS platform_fees,
  SUM(DATEDIFF(b.check_out_date, b.check_in_date) * b.nightly_rate)
    - COALESCE(SUM(platform_fee_totals.platform_fees), 0) AS estimated_host_earnings
FROM users h
JOIN listings l ON l.host_user_id = h.user_id
JOIN bookings b ON b.listing_id = l.listing_id
JOIN booking_statuses bs ON bs.booking_status_id = b.booking_status_id
LEFT JOIN (
  SELECT bf.booking_id, SUM(bf.amount) AS platform_fees
  FROM booking_fees bf
  JOIN fee_types ft ON ft.fee_type_id = bf.fee_type_id
  WHERE ft.is_platform_fee = TRUE
  GROUP BY bf.booking_id
) platform_fee_totals ON platform_fee_totals.booking_id = b.booking_id
WHERE bs.status_name IN ('Confirmed', 'Checked In', 'Completed', 'Extended', 'Corporate Approved')
GROUP BY h.user_id, host_name;

-- Business purpose: summarize guest booking behavior, spending, and review activity.
CREATE VIEW vw_guest_activity AS
SELECT
  g.user_id AS guest_user_id,
  CONCAT(g.first_name, ' ', g.last_name) AS guest_name,
  COUNT(DISTINCT b.booking_id) AS booking_count,
  COALESCE(SUM(p.amount), 0) AS total_paid,
  COUNT(DISTINCT r.review_id) AS reviews_written,
  MAX(b.booked_at) AS latest_booking_at
FROM users g
LEFT JOIN bookings b ON b.guest_user_id = g.user_id
LEFT JOIN payments p ON p.booking_id = b.booking_id AND p.payment_status = 'Paid'
LEFT JOIN reviews r ON r.reviewer_user_id = g.user_id
GROUP BY g.user_id, guest_name;

-- Business purpose: list currently available listing-date combinations for search demonstrations.
CREATE VIEW vw_available_listings AS
SELECT
  ac.availability_id,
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
  AND l.is_active = TRUE;

-- Remove existing stored procedures before recreating them.
DROP PROCEDURE IF EXISTS sp_calculate_booking_total;
DROP PROCEDURE IF EXISTS sp_find_available_listings;

DELIMITER //

-- Business purpose: calculate the total value of a booking from nightly stay and booking fees.
CREATE PROCEDURE sp_calculate_booking_total(IN p_booking_id INT)
BEGIN
  SELECT
    b.booking_id,
    l.title,
    DATEDIFF(b.check_out_date, b.check_in_date) AS nights,
    b.nightly_rate,
    DATEDIFF(b.check_out_date, b.check_in_date) * b.nightly_rate AS room_total,
    COALESCE(SUM(bf.amount), 0) AS fee_total,
    (DATEDIFF(b.check_out_date, b.check_in_date) * b.nightly_rate) + COALESCE(SUM(bf.amount), 0) AS booking_total
  FROM bookings b
  JOIN listings l ON l.listing_id = b.listing_id
  LEFT JOIN booking_fees bf ON bf.booking_id = b.booking_id
  WHERE b.booking_id = p_booking_id
  GROUP BY b.booking_id, l.title, b.check_in_date, b.check_out_date, b.nightly_rate;
END//

-- Business purpose: find active listings in a city for a guest count and date window.
CREATE PROCEDURE sp_find_available_listings(
  IN p_city_name VARCHAR(100),
  IN p_check_in DATE,
  IN p_check_out DATE,
  IN p_guest_count INT
)
BEGIN
  SELECT DISTINCT
    l.listing_id,
    l.title,
    c.city_name,
    l.max_guests,
    l.nightly_price,
    cp.policy_name
  FROM listings l
  JOIN addresses a ON a.address_id = l.address_id
  JOIN cities c ON c.city_id = a.city_id
  JOIN cancellation_policies cp ON cp.cancellation_policy_id = l.cancellation_policy_id
  JOIN availability_calendar ac ON ac.listing_id = l.listing_id
  WHERE c.city_name = p_city_name
    AND l.is_active = TRUE
    AND l.max_guests >= p_guest_count
    AND ac.is_available = TRUE
    AND ac.available_date >= p_check_in
    AND ac.available_date < p_check_out
    AND NOT EXISTS (
      SELECT 1
      FROM bookings b
      JOIN booking_statuses bs ON bs.booking_status_id = b.booking_status_id
      WHERE b.listing_id = l.listing_id
        AND bs.status_name NOT IN ('Cancelled By Guest', 'Cancelled By Host', 'Refunded')
        AND b.check_in_date < p_check_out
        AND b.check_out_date > p_check_in
    )
  ORDER BY l.nightly_price ASC;
END//

DELIMITER ;
