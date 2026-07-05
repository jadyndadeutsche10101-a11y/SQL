-- ============================================================
-- 01_schema.sql
-- Purpose: Create the normalized Airbnb-style booking database schema.
-- Notes: Tables use MySQL 8, InnoDB, utf8mb4, primary keys, foreign keys,
-- unique constraints, CHECK constraints, and indexes.
-- Design note: The schema avoids ENUM columns. Stable business categories
-- such as roles, booking statuses, property types, amenities, verification
-- types, and fee types are represented as lookup/reference tables. Some
-- controlled workflow values use VARCHAR plus CHECK constraints for beginner
-- readability.
-- Index note: Every foreign key is indexed. When a foreign key column is the
-- left-most column in a UNIQUE or composite index, that index also supports
-- the foreign key efficiently in MySQL/InnoDB.
-- ============================================================

USE airbnb_data_mart;

-- ------------------------------------------------------------
-- Core user and authorization tables
-- ------------------------------------------------------------

-- The users table stores platform accounts. The referred_by_user_id column
-- implements a recursive/self-referencing relationship between users.
CREATE TABLE users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  referred_by_user_id INT NULL,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60) NOT NULL,
  email VARCHAR(120) NOT NULL,
  phone VARCHAR(30) NULL,
  password_hash VARCHAR(255) NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT uq_users_email UNIQUE (email),
  CONSTRAINT fk_users_referred_by
    FOREIGN KEY (referred_by_user_id) REFERENCES users(user_id)
    ON DELETE SET NULL ON UPDATE CASCADE,
  INDEX idx_users_referred_by_user_id (referred_by_user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Stores platform user accounts and the recursive referral relationship.';

-- The roles table stores reusable platform roles such as guest, host, and admin.
CREATE TABLE roles (
  role_id INT AUTO_INCREMENT PRIMARY KEY,
  role_name VARCHAR(50) NOT NULL,
  role_description VARCHAR(255) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_roles_role_name UNIQUE (role_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Reference table for reusable platform authorization roles.';

-- The user_roles junction table connects users to roles and supports many-to-many authorization.
CREATE TABLE user_roles (
  user_role_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  role_id INT NOT NULL,
  assigned_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_user_roles_user_role UNIQUE (user_id, role_id),
  CONSTRAINT fk_user_roles_user
    FOREIGN KEY (user_id) REFERENCES users(user_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_user_roles_role
    FOREIGN KEY (role_id) REFERENCES roles(role_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  INDEX idx_user_roles_role_id (role_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Many-to-many junction table assigning roles to users.';

-- The host_profiles table extends users with host-specific business attributes.
CREATE TABLE host_profiles (
  host_profile_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  host_since DATE NOT NULL,
  host_bio TEXT NULL,
  response_rate DECIMAL(5,2) NOT NULL DEFAULT 0.00,
  is_superhost BOOLEAN NOT NULL DEFAULT FALSE,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT uq_host_profiles_user UNIQUE (user_id),
  CONSTRAINT chk_host_profiles_response_rate CHECK (response_rate BETWEEN 0 AND 100),
  CONSTRAINT fk_host_profiles_user
    FOREIGN KEY (user_id) REFERENCES users(user_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Extension table containing host-specific profile attributes.';

-- The guest_profiles table extends users with guest-specific travel preferences.
CREATE TABLE guest_profiles (
  guest_profile_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  preferred_language VARCHAR(40) NOT NULL DEFAULT 'English',
  travel_style VARCHAR(80) NOT NULL,
  loyalty_points INT NOT NULL DEFAULT 0,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT uq_guest_profiles_user UNIQUE (user_id),
  CONSTRAINT chk_guest_profiles_loyalty_points CHECK (loyalty_points >= 0),
  CONSTRAINT fk_guest_profiles_user
    FOREIGN KEY (user_id) REFERENCES users(user_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Extension table containing guest-specific travel preferences.';

-- ------------------------------------------------------------
-- Location and listing reference tables
-- ------------------------------------------------------------

-- The countries table stores normalized country reference data.
CREATE TABLE countries (
  country_id INT AUTO_INCREMENT PRIMARY KEY,
  country_name VARCHAR(80) NOT NULL,
  iso_code CHAR(2) NOT NULL,
  CONSTRAINT uq_countries_country_name UNIQUE (country_name),
  CONSTRAINT uq_countries_iso_code UNIQUE (iso_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Country reference data for normalized listing locations.';

-- The cities table stores city records linked to countries.
CREATE TABLE cities (
  city_id INT AUTO_INCREMENT PRIMARY KEY,
  country_id INT NOT NULL,
  city_name VARCHAR(100) NOT NULL,
  region_name VARCHAR(100) NULL,
  CONSTRAINT uq_cities_country_city UNIQUE (country_id, city_name),
  CONSTRAINT fk_cities_country
    FOREIGN KEY (country_id) REFERENCES countries(country_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  INDEX idx_cities_country_id (country_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='City reference data linked to countries.';

-- The addresses table stores normalized listing addresses linked to cities.
CREATE TABLE addresses (
  address_id INT AUTO_INCREMENT PRIMARY KEY,
  city_id INT NOT NULL,
  street_line1 VARCHAR(120) NOT NULL,
  street_line2 VARCHAR(120) NULL,
  postal_code VARCHAR(20) NOT NULL,
  latitude DECIMAL(9,6) NOT NULL,
  longitude DECIMAL(9,6) NOT NULL,
  CONSTRAINT uq_addresses_location UNIQUE (city_id, street_line1, postal_code),
  CONSTRAINT chk_addresses_latitude CHECK (latitude BETWEEN -90 AND 90),
  CONSTRAINT chk_addresses_longitude CHECK (longitude BETWEEN -180 AND 180),
  CONSTRAINT fk_addresses_city
    FOREIGN KEY (city_id) REFERENCES cities(city_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  INDEX idx_addresses_city_id (city_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Normalized physical addresses linked to cities.';

-- The property_types table stores listing category reference values.
CREATE TABLE property_types (
  property_type_id INT AUTO_INCREMENT PRIMARY KEY,
  type_name VARCHAR(60) NOT NULL,
  type_description VARCHAR(255) NOT NULL,
  CONSTRAINT uq_property_types_type_name UNIQUE (type_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Reference table describing listing property categories.';

-- The cancellation_policies table stores normalized cancellation rules for listings.
CREATE TABLE cancellation_policies (
  cancellation_policy_id INT AUTO_INCREMENT PRIMARY KEY,
  policy_name VARCHAR(60) NOT NULL,
  refund_percentage DECIMAL(5,2) NOT NULL,
  cutoff_hours INT NOT NULL,
  policy_description VARCHAR(255) NOT NULL,
  CONSTRAINT uq_cancellation_policies_policy_name UNIQUE (policy_name),
  CONSTRAINT chk_cancellation_refund CHECK (refund_percentage BETWEEN 0 AND 100),
  CONSTRAINT chk_cancellation_cutoff CHECK (cutoff_hours >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Reference table describing cancellation and refund rules.';

-- The listings table stores rentable properties owned by host users.
CREATE TABLE listings (
  listing_id INT AUTO_INCREMENT PRIMARY KEY,
  host_user_id INT NOT NULL,
  address_id INT NOT NULL,
  property_type_id INT NOT NULL,
  cancellation_policy_id INT NOT NULL,
  title VARCHAR(140) NOT NULL,
  description TEXT NOT NULL,
  max_guests INT NOT NULL,
  bedrooms INT NOT NULL,
  bathrooms DECIMAL(3,1) NOT NULL,
  nightly_price DECIMAL(10,2) NOT NULL,
  cleaning_fee DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT chk_listings_max_guests CHECK (max_guests > 0),
  CONSTRAINT chk_listings_bedrooms CHECK (bedrooms >= 0),
  CONSTRAINT chk_listings_bathrooms CHECK (bathrooms >= 0),
  CONSTRAINT chk_listings_nightly_price CHECK (nightly_price > 0),
  CONSTRAINT chk_listings_cleaning_fee CHECK (cleaning_fee >= 0),
  CONSTRAINT fk_listings_host_user
    FOREIGN KEY (host_user_id) REFERENCES users(user_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_listings_address
    FOREIGN KEY (address_id) REFERENCES addresses(address_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_listings_property_type
    FOREIGN KEY (property_type_id) REFERENCES property_types(property_type_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_listings_cancellation_policy
    FOREIGN KEY (cancellation_policy_id) REFERENCES cancellation_policies(cancellation_policy_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  INDEX idx_listings_host_user_id (host_user_id),
  INDEX idx_listings_address_id (address_id),
  INDEX idx_listings_property_type_id (property_type_id),
  INDEX idx_listings_cancellation_policy_id (cancellation_policy_id),
  INDEX idx_listings_price (nightly_price)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Main rentable property table linked to host, address, type, and policy.';

-- The rooms table stores room-level detail for each listing.
CREATE TABLE rooms (
  room_id INT AUTO_INCREMENT PRIMARY KEY,
  listing_id INT NOT NULL,
  room_name VARCHAR(80) NOT NULL,
  room_type VARCHAR(60) NOT NULL,
  bed_count INT NOT NULL,
  max_occupancy INT NOT NULL,
  has_private_bath BOOLEAN NOT NULL DEFAULT FALSE,
  CONSTRAINT uq_rooms_listing_room UNIQUE (listing_id, room_name),
  CONSTRAINT chk_rooms_bed_count CHECK (bed_count > 0),
  CONSTRAINT chk_rooms_max_occupancy CHECK (max_occupancy > 0),
  CONSTRAINT fk_rooms_listing
    FOREIGN KEY (listing_id) REFERENCES listings(listing_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX idx_rooms_listing_id (listing_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Room-level details for each listing.';

-- The listing_photos table stores image metadata for listing galleries.
CREATE TABLE listing_photos (
  photo_id INT AUTO_INCREMENT PRIMARY KEY,
  listing_id INT NOT NULL,
  photo_url VARCHAR(255) NOT NULL,
  caption VARCHAR(140) NOT NULL,
  display_order INT NOT NULL,
  is_cover_photo BOOLEAN NOT NULL DEFAULT FALSE,
  CONSTRAINT uq_listing_photos_order UNIQUE (listing_id, display_order),
  CONSTRAINT chk_listing_photos_display_order CHECK (display_order > 0),
  CONSTRAINT fk_listing_photos_listing
    FOREIGN KEY (listing_id) REFERENCES listings(listing_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX idx_listing_photos_listing_id (listing_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Photo metadata for listing galleries.';

-- The amenities table stores reusable amenity reference values.
CREATE TABLE amenities (
  amenity_id INT AUTO_INCREMENT PRIMARY KEY,
  amenity_name VARCHAR(80) NOT NULL,
  amenity_category VARCHAR(60) NOT NULL,
  CONSTRAINT uq_amenities_amenity_name UNIQUE (amenity_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Reference table for reusable listing amenities.';

-- The listing_amenities junction table connects listings and amenities.
CREATE TABLE listing_amenities (
  listing_amenity_id INT AUTO_INCREMENT PRIMARY KEY,
  listing_id INT NOT NULL,
  amenity_id INT NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_listing_amenities_listing_amenity UNIQUE (listing_id, amenity_id),
  CONSTRAINT fk_listing_amenities_listing
    FOREIGN KEY (listing_id) REFERENCES listings(listing_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_listing_amenities_amenity
    FOREIGN KEY (amenity_id) REFERENCES amenities(amenity_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  INDEX idx_listing_amenities_amenity_id (amenity_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Many-to-many junction table connecting listings and amenities.';

-- The availability_calendar table stores daily availability and date-specific rates.
CREATE TABLE availability_calendar (
  availability_id INT AUTO_INCREMENT PRIMARY KEY,
  listing_id INT NOT NULL,
  available_date DATE NOT NULL,
  is_available BOOLEAN NOT NULL DEFAULT TRUE,
  nightly_price_override DECIMAL(10,2) NULL,
  minimum_nights INT NOT NULL DEFAULT 1,
  CONSTRAINT uq_availability_listing_date UNIQUE (listing_id, available_date),
  CONSTRAINT chk_availability_price_override CHECK (nightly_price_override IS NULL OR nightly_price_override > 0),
  CONSTRAINT chk_availability_minimum_nights CHECK (minimum_nights > 0),
  CONSTRAINT fk_availability_listing
    FOREIGN KEY (listing_id) REFERENCES listings(listing_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX idx_availability_date (available_date),
  INDEX idx_availability_listing_available (listing_id, is_available)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Date-level availability and price overrides for each listing.';

-- ------------------------------------------------------------
-- Booking, payment, and fee tables
-- ------------------------------------------------------------

-- The booking_statuses table stores normalized booking lifecycle values.
CREATE TABLE booking_statuses (
  booking_status_id INT AUTO_INCREMENT PRIMARY KEY,
  status_name VARCHAR(50) NOT NULL,
  status_description VARCHAR(255) NOT NULL,
  CONSTRAINT uq_booking_statuses_status_name UNIQUE (status_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Reference table for booking lifecycle statuses.';

-- The bookings table connects guests, listings, and booking statuses.
CREATE TABLE bookings (
  booking_id INT AUTO_INCREMENT PRIMARY KEY,
  guest_user_id INT NOT NULL,
  listing_id INT NOT NULL,
  booking_status_id INT NOT NULL,
  check_in_date DATE NOT NULL,
  check_out_date DATE NOT NULL,
  guest_count INT NOT NULL,
  nightly_rate DECIMAL(10,2) NOT NULL,
  booked_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT chk_bookings_dates CHECK (check_out_date > check_in_date),
  CONSTRAINT chk_bookings_guest_count CHECK (guest_count > 0),
  CONSTRAINT chk_bookings_nightly_rate CHECK (nightly_rate > 0),
  CONSTRAINT fk_bookings_guest_user
    FOREIGN KEY (guest_user_id) REFERENCES users(user_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_bookings_listing
    FOREIGN KEY (listing_id) REFERENCES listings(listing_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_bookings_status
    FOREIGN KEY (booking_status_id) REFERENCES booking_statuses(booking_status_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  INDEX idx_bookings_guest_user_id (guest_user_id),
  INDEX idx_bookings_listing_dates (listing_id, check_in_date, check_out_date),
  INDEX idx_bookings_booking_status_id (booking_status_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Booking fact table connecting guest, listing, status, dates, and rate.';

-- The booking_rooms table is a ternary relationship between bookings, rooms, and guest users.
CREATE TABLE booking_rooms (
  booking_room_id INT AUTO_INCREMENT PRIMARY KEY,
  booking_id INT NOT NULL,
  room_id INT NOT NULL,
  guest_user_id INT NOT NULL,
  assigned_guest_name VARCHAR(120) NOT NULL,
  CONSTRAINT uq_booking_rooms_booking_room_guest UNIQUE (booking_id, room_id, guest_user_id),
  CONSTRAINT fk_booking_rooms_booking
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_booking_rooms_room
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_booking_rooms_guest_user
    FOREIGN KEY (guest_user_id) REFERENCES users(user_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  INDEX idx_booking_rooms_room_id (room_id),
  INDEX idx_booking_rooms_guest_user_id (guest_user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Ternary junction table connecting booking, room, and guest user.';

-- The payment_methods table stores normalized payment method reference data.
CREATE TABLE payment_methods (
  payment_method_id INT AUTO_INCREMENT PRIMARY KEY,
  method_name VARCHAR(60) NOT NULL,
  provider_name VARCHAR(80) NOT NULL,
  is_digital BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT uq_payment_methods_method_provider UNIQUE (method_name, provider_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Reference table for supported payment methods and providers.';

-- The payments table records booking payments made through payment methods.
CREATE TABLE payments (
  payment_id INT AUTO_INCREMENT PRIMARY KEY,
  booking_id INT NOT NULL,
  payment_method_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  currency CHAR(3) NOT NULL DEFAULT 'EUR',
  payment_status VARCHAR(30) NOT NULL,
  paid_at DATETIME NULL,
  transaction_reference VARCHAR(80) NOT NULL,
  CONSTRAINT uq_payments_transaction_reference UNIQUE (transaction_reference),
  CONSTRAINT chk_payments_amount CHECK (amount > 0),
  CONSTRAINT chk_payments_status CHECK (payment_status IN ('Pending', 'Paid', 'Refunded', 'Failed')),
  CONSTRAINT fk_payments_booking
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_payments_payment_method
    FOREIGN KEY (payment_method_id) REFERENCES payment_methods(payment_method_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  INDEX idx_payments_booking_id (booking_id),
  INDEX idx_payments_payment_method_id (payment_method_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Payment transactions linked to bookings and payment methods.';

-- The fee_types table stores reusable booking fee categories.
CREATE TABLE fee_types (
  fee_type_id INT AUTO_INCREMENT PRIMARY KEY,
  fee_name VARCHAR(70) NOT NULL,
  fee_description VARCHAR(255) NOT NULL,
  is_platform_fee BOOLEAN NOT NULL DEFAULT FALSE,
  CONSTRAINT uq_fee_types_fee_name UNIQUE (fee_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Reference table for booking fee categories.';

-- The booking_fees table is a ternary relationship between booking, fee type, and charged user.
CREATE TABLE booking_fees (
  booking_fee_id INT AUTO_INCREMENT PRIMARY KEY,
  booking_id INT NOT NULL,
  fee_type_id INT NOT NULL,
  charged_user_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  currency CHAR(3) NOT NULL DEFAULT 'EUR',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_booking_fees_booking_type_user UNIQUE (booking_id, fee_type_id, charged_user_id),
  CONSTRAINT chk_booking_fees_amount CHECK (amount > 0),
  CONSTRAINT fk_booking_fees_booking
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_booking_fees_fee_type
    FOREIGN KEY (fee_type_id) REFERENCES fee_types(fee_type_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_booking_fees_charged_user
    FOREIGN KEY (charged_user_id) REFERENCES users(user_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  INDEX idx_booking_fees_fee_type_id (fee_type_id),
  INDEX idx_booking_fees_charged_user_id (charged_user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Ternary junction table connecting booking, fee type, and charged user.';

-- ------------------------------------------------------------
-- Social, trust, and engagement tables
-- ------------------------------------------------------------

-- The reviews table stores listing reviews linked to bookings, reviewers, reviewed users, and listings.
CREATE TABLE reviews (
  review_id INT AUTO_INCREMENT PRIMARY KEY,
  booking_id INT NOT NULL,
  reviewer_user_id INT NOT NULL,
  reviewed_user_id INT NOT NULL,
  listing_id INT NOT NULL,
  rating INT NOT NULL,
  review_text TEXT NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_reviews_booking_reviewer UNIQUE (booking_id, reviewer_user_id),
  CONSTRAINT chk_reviews_rating CHECK (rating BETWEEN 1 AND 5),
  CONSTRAINT fk_reviews_booking
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_reviews_reviewer_user
    FOREIGN KEY (reviewer_user_id) REFERENCES users(user_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_reviews_reviewed_user
    FOREIGN KEY (reviewed_user_id) REFERENCES users(user_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_reviews_listing
    FOREIGN KEY (listing_id) REFERENCES listings(listing_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  INDEX idx_reviews_listing_id (listing_id),
  INDEX idx_reviews_reviewer_user_id (reviewer_user_id),
  INDEX idx_reviews_reviewed_user_id (reviewed_user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Review records linked to booking, reviewer, reviewed user, and listing.';

-- The messages table stores guest-host communication and can optionally reference a booking.
CREATE TABLE messages (
  message_id INT AUTO_INCREMENT PRIMARY KEY,
  sender_user_id INT NOT NULL,
  receiver_user_id INT NOT NULL,
  booking_id INT NULL,
  subject VARCHAR(120) NOT NULL,
  message_body TEXT NOT NULL,
  sent_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_read BOOLEAN NOT NULL DEFAULT FALSE,
  CONSTRAINT fk_messages_sender_user
    FOREIGN KEY (sender_user_id) REFERENCES users(user_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_messages_receiver_user
    FOREIGN KEY (receiver_user_id) REFERENCES users(user_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_messages_booking
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
    ON DELETE SET NULL ON UPDATE CASCADE,
  INDEX idx_messages_sender_user_id (sender_user_id),
  INDEX idx_messages_receiver_user_id (receiver_user_id),
  INDEX idx_messages_booking_id (booking_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Message records between users, optionally linked to a booking.';

-- The wishlists table stores named collections created by users.
CREATE TABLE wishlists (
  wishlist_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  wishlist_name VARCHAR(100) NOT NULL,
  is_public BOOLEAN NOT NULL DEFAULT FALSE,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_wishlists_user_name UNIQUE (user_id, wishlist_name),
  CONSTRAINT fk_wishlists_user
    FOREIGN KEY (user_id) REFERENCES users(user_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX idx_wishlists_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Named user collections of saved listings.';

-- The wishlist_items table connects wishlists and listings.
CREATE TABLE wishlist_items (
  wishlist_item_id INT AUTO_INCREMENT PRIMARY KEY,
  wishlist_id INT NOT NULL,
  listing_id INT NOT NULL,
  added_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  note VARCHAR(180) NULL,
  CONSTRAINT uq_wishlist_items_wishlist_listing UNIQUE (wishlist_id, listing_id),
  CONSTRAINT fk_wishlist_items_wishlist
    FOREIGN KEY (wishlist_id) REFERENCES wishlists(wishlist_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_wishlist_items_listing
    FOREIGN KEY (listing_id) REFERENCES listings(listing_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX idx_wishlist_items_listing_id (listing_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Junction table connecting wishlists and listings without duplicates.';

-- The verification_types table stores reusable host verification categories.
CREATE TABLE verification_types (
  verification_type_id INT AUTO_INCREMENT PRIMARY KEY,
  type_name VARCHAR(70) NOT NULL,
  type_description VARCHAR(255) NOT NULL,
  CONSTRAINT uq_verification_types_type_name UNIQUE (type_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Reference table for host verification evidence types.';

-- The host_verifications table is a ternary relationship between host user, verification type, and verifying admin user.
CREATE TABLE host_verifications (
  host_verification_id INT AUTO_INCREMENT PRIMARY KEY,
  host_user_id INT NOT NULL,
  verification_type_id INT NOT NULL,
  verifying_admin_user_id INT NOT NULL,
  verified_at DATETIME NOT NULL,
  verification_status VARCHAR(30) NOT NULL,
  notes VARCHAR(255) NULL,
  CONSTRAINT uq_host_verifications_host_type_admin UNIQUE (host_user_id, verification_type_id, verifying_admin_user_id),
  CONSTRAINT chk_host_verifications_status CHECK (verification_status IN ('Pending', 'Approved', 'Rejected')),
  CONSTRAINT fk_host_verifications_host_user
    FOREIGN KEY (host_user_id) REFERENCES users(user_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_host_verifications_type
    FOREIGN KEY (verification_type_id) REFERENCES verification_types(verification_type_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_host_verifications_admin_user
    FOREIGN KEY (verifying_admin_user_id) REFERENCES users(user_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  INDEX idx_host_verifications_type_id (verification_type_id),
  INDEX idx_host_verifications_admin_user_id (verifying_admin_user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Ternary junction table connecting host, verification type, and admin reviewer.';
