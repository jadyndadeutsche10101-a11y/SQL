# Data Dictionary

Project database: `airbnb_data_mart`  
Notation: `PK` = primary key, `FK` = foreign key, `UQ` = unique constraint, `CHK` = check constraint.

All tables use MySQL 8, InnoDB, and `utf8mb4`. Monetary columns use `DECIMAL(10,2)`. Date-only values use `DATE`; event timestamps use `DATETIME`.

## users

Stores platform accounts and supports the recursive referral relationship.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| user_id | INT | PK | Unique user identifier. |
| referred_by_user_id | INT | FK -> users.user_id | User who referred this account. |
| first_name | VARCHAR(60) | NOT NULL | User first name. |
| last_name | VARCHAR(60) | NOT NULL | User last name. |
| email | VARCHAR(120) | UQ, NOT NULL | Unique email address. |
| phone | VARCHAR(30) |  | Optional phone number. |
| password_hash | VARCHAR(255) | NOT NULL | Stored password hash value for account security. |
| is_active | BOOLEAN | NOT NULL | Indicates whether account is active. |
| created_at | DATETIME | NOT NULL | Account creation timestamp. |
| updated_at | DATETIME | NOT NULL | Last update timestamp. |

## roles

Stores reusable authorization roles.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| role_id | INT | PK | Unique role identifier. |
| role_name | VARCHAR(50) | UQ, NOT NULL | Role name such as Guest, Host, or Admin. |
| role_description | VARCHAR(255) | NOT NULL | Role purpose. |
| created_at | DATETIME | NOT NULL | Creation timestamp. |

## user_roles

Junction table assigning roles to users.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| user_role_id | INT | PK | Unique assignment identifier. |
| user_id | INT | FK -> users.user_id, UQ pair | User receiving the role. |
| role_id | INT | FK -> roles.role_id, UQ pair | Assigned role. |
| assigned_at | DATETIME | NOT NULL | Role assignment timestamp. |

## host_profiles

Extends users with host-specific attributes.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| host_profile_id | INT | PK | Unique host profile identifier. |
| user_id | INT | FK -> users.user_id, UQ | User account acting as host. |
| host_since | DATE | NOT NULL | Date the user became a host. |
| host_bio | TEXT |  | Host biography. |
| response_rate | DECIMAL(5,2) | CHK 0-100 | Host response rate percentage. |
| is_superhost | BOOLEAN | NOT NULL | Superhost indicator. |
| created_at | DATETIME | NOT NULL | Creation timestamp. |
| updated_at | DATETIME | NOT NULL | Last update timestamp. |

## guest_profiles

Extends users with guest-specific travel preferences.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| guest_profile_id | INT | PK | Unique guest profile identifier. |
| user_id | INT | FK -> users.user_id, UQ | User account acting as guest. |
| preferred_language | VARCHAR(40) | NOT NULL | Preferred communication language. |
| travel_style | VARCHAR(80) | NOT NULL | Guest travel preference. |
| loyalty_points | INT | CHK >= 0 | Non-negative loyalty points. |
| created_at | DATETIME | NOT NULL | Creation timestamp. |
| updated_at | DATETIME | NOT NULL | Last update timestamp. |

## countries

Country reference table.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| country_id | INT | PK | Unique country identifier. |
| country_name | VARCHAR(80) | UQ, NOT NULL | Country name. |
| iso_code | CHAR(2) | UQ, NOT NULL | Two-letter ISO country code. |

## cities

City reference table linked to countries.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| city_id | INT | PK | Unique city identifier. |
| country_id | INT | FK -> countries.country_id, UQ pair | Country containing the city. |
| city_name | VARCHAR(100) | UQ pair, NOT NULL | City name. |
| region_name | VARCHAR(100) |  | State, province, or region name. |

## addresses

Normalized physical addresses for listings.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| address_id | INT | PK | Unique address identifier. |
| city_id | INT | FK -> cities.city_id, UQ group | City for the address. |
| street_line1 | VARCHAR(120) | UQ group, NOT NULL | Primary street address. |
| street_line2 | VARCHAR(120) |  | Apartment, suite, or unit detail. |
| postal_code | VARCHAR(20) | UQ group, NOT NULL | Postal or ZIP code. |
| latitude | DECIMAL(9,6) | CHK -90 to 90 | Geographic latitude. |
| longitude | DECIMAL(9,6) | CHK -180 to 180 | Geographic longitude. |

## property_types

Reference table for listing property categories.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| property_type_id | INT | PK | Unique property type identifier. |
| type_name | VARCHAR(60) | UQ, NOT NULL | Property category name. |
| type_description | VARCHAR(255) | NOT NULL | Description of category. |

## cancellation_policies

Reference table for cancellation rules.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| cancellation_policy_id | INT | PK | Unique policy identifier. |
| policy_name | VARCHAR(60) | UQ, NOT NULL | Policy name. |
| refund_percentage | DECIMAL(5,2) | CHK 0-100 | Refund percentage. |
| cutoff_hours | INT | CHK >= 0 | Hours before check-in when policy cutoff applies. |
| policy_description | VARCHAR(255) | NOT NULL | Policy explanation. |

## listings

Main rentable property table.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| listing_id | INT | PK | Unique listing identifier. |
| host_user_id | INT | FK -> users.user_id | Host account owning the listing. |
| address_id | INT | FK -> addresses.address_id | Listing address. |
| property_type_id | INT | FK -> property_types.property_type_id | Listing property category. |
| cancellation_policy_id | INT | FK -> cancellation_policies.cancellation_policy_id | Cancellation policy used by listing. |
| title | VARCHAR(140) | NOT NULL | Public listing title. |
| description | TEXT | NOT NULL | Public listing description. |
| max_guests | INT | CHK > 0 | Maximum guest capacity. |
| bedrooms | INT | CHK >= 0 | Number of bedrooms. |
| bathrooms | DECIMAL(3,1) | CHK >= 0 | Number of bathrooms. |
| nightly_price | DECIMAL(10,2) | CHK > 0 | Standard nightly price. |
| cleaning_fee | DECIMAL(10,2) | CHK >= 0 | Cleaning fee. |
| is_active | BOOLEAN | NOT NULL | Indicates whether listing is bookable. |
| created_at | DATETIME | NOT NULL | Creation timestamp. |
| updated_at | DATETIME | NOT NULL | Last update timestamp. |

## rooms

Room-level detail for listings.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| room_id | INT | PK | Unique room identifier. |
| listing_id | INT | FK -> listings.listing_id, UQ pair | Listing containing the room. |
| room_name | VARCHAR(80) | UQ pair, NOT NULL | Room name. |
| room_type | VARCHAR(60) | NOT NULL | Room category. |
| bed_count | INT | CHK > 0 | Number of beds. |
| max_occupancy | INT | CHK > 0 | Maximum room occupancy. |
| has_private_bath | BOOLEAN | NOT NULL | Indicates private bathroom availability. |

## listing_photos

Photo metadata for listing galleries.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| photo_id | INT | PK | Unique photo identifier. |
| listing_id | INT | FK -> listings.listing_id, UQ pair | Listing shown in photo. |
| photo_url | VARCHAR(255) | NOT NULL | URL or path to photo. |
| caption | VARCHAR(140) | NOT NULL | Photo caption. |
| display_order | INT | UQ pair, CHK > 0 | Photo order in gallery. |
| is_cover_photo | BOOLEAN | NOT NULL | Indicates cover image. |

## amenities

Reference table for amenities.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| amenity_id | INT | PK | Unique amenity identifier. |
| amenity_name | VARCHAR(80) | UQ, NOT NULL | Amenity name. |
| amenity_category | VARCHAR(60) | NOT NULL | Amenity category. |

## listing_amenities

Junction table between listings and amenities.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| listing_amenity_id | INT | PK | Unique listing-amenity identifier. |
| listing_id | INT | FK -> listings.listing_id, UQ pair | Listing with amenity. |
| amenity_id | INT | FK -> amenities.amenity_id, UQ pair | Amenity assigned to listing. |
| created_at | DATETIME | NOT NULL | Assignment timestamp. |

## availability_calendar

Date-level availability and price overrides.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| availability_id | INT | PK | Unique availability identifier. |
| listing_id | INT | FK -> listings.listing_id, UQ pair | Listing for availability date. |
| available_date | DATE | UQ pair, NOT NULL | Calendar date. |
| is_available | BOOLEAN | NOT NULL | Whether the listing is available. |
| nightly_price_override | DECIMAL(10,2) | CHK NULL or > 0 | Optional date-specific price. |
| minimum_nights | INT | CHK > 0 | Minimum nights required. |

## booking_statuses

Reference table for booking lifecycle states.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| booking_status_id | INT | PK | Unique status identifier. |
| status_name | VARCHAR(50) | UQ, NOT NULL | Booking status name. |
| status_description | VARCHAR(255) | NOT NULL | Booking status explanation. |

## bookings

Booking fact table.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| booking_id | INT | PK | Unique booking identifier. |
| guest_user_id | INT | FK -> users.user_id | Guest making the booking. |
| listing_id | INT | FK -> listings.listing_id | Listing being booked. |
| booking_status_id | INT | FK -> booking_statuses.booking_status_id | Current booking status. |
| check_in_date | DATE | CHK checkout after checkin | Check-in date. |
| check_out_date | DATE | CHK checkout after checkin | Check-out date. |
| guest_count | INT | CHK > 0 | Number of guests. |
| nightly_rate | DECIMAL(10,2) | CHK > 0 | Nightly rate at booking time. |
| booked_at | DATETIME | NOT NULL | Booking creation timestamp. |

## booking_rooms

Ternary relationship between bookings, rooms, and guest users.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| booking_room_id | INT | PK | Unique booking-room assignment. |
| booking_id | INT | FK -> bookings.booking_id, UQ group | Booking record. |
| room_id | INT | FK -> rooms.room_id, UQ group | Assigned room. |
| guest_user_id | INT | FK -> users.user_id, UQ group | Guest assigned to the room. |
| assigned_guest_name | VARCHAR(120) | NOT NULL | Display name for assigned guest. |

## payment_methods

Reference table for payment methods.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| payment_method_id | INT | PK | Unique payment method identifier. |
| method_name | VARCHAR(60) | UQ pair, NOT NULL | Payment method category. |
| provider_name | VARCHAR(80) | UQ pair, NOT NULL | Payment provider name. |
| is_digital | BOOLEAN | NOT NULL | Indicates digital payment method. |

## payments

Payment transaction table.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| payment_id | INT | PK | Unique payment identifier. |
| booking_id | INT | FK -> bookings.booking_id | Booking being paid. |
| payment_method_id | INT | FK -> payment_methods.payment_method_id | Payment method used. |
| amount | DECIMAL(10,2) | CHK > 0 | Payment amount. |
| currency | CHAR(3) | NOT NULL | Three-letter currency code. |
| payment_status | VARCHAR(30) | CHK allowed values | Payment status. |
| paid_at | DATETIME |  | Payment timestamp when applicable. |
| transaction_reference | VARCHAR(80) | UQ, NOT NULL | External transaction reference. |

## fee_types

Reference table for booking fee categories.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| fee_type_id | INT | PK | Unique fee type identifier. |
| fee_name | VARCHAR(70) | UQ, NOT NULL | Fee category name. |
| fee_description | VARCHAR(255) | NOT NULL | Description of fee. |
| is_platform_fee | BOOLEAN | NOT NULL | Indicates platform commission or processing fee. |

## booking_fees

Ternary relationship between booking, fee type, and charged user.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| booking_fee_id | INT | PK | Unique booking fee identifier. |
| booking_id | INT | FK -> bookings.booking_id, UQ group | Booking charged. |
| fee_type_id | INT | FK -> fee_types.fee_type_id, UQ group | Fee type charged. |
| charged_user_id | INT | FK -> users.user_id, UQ group | User charged the fee. |
| amount | DECIMAL(10,2) | CHK > 0 | Fee amount. |
| currency | CHAR(3) | NOT NULL | Three-letter currency code. |
| created_at | DATETIME | NOT NULL | Fee creation timestamp. |

## reviews

Review records for bookings, users, and listings.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| review_id | INT | PK | Unique review identifier. |
| booking_id | INT | FK -> bookings.booking_id, UQ pair | Booking being reviewed. |
| reviewer_user_id | INT | FK -> users.user_id, UQ pair | User writing review. |
| reviewed_user_id | INT | FK -> users.user_id | User being reviewed. |
| listing_id | INT | FK -> listings.listing_id | Listing connected to review. |
| rating | INT | CHK 1-5 | Numeric rating. |
| review_text | TEXT | NOT NULL | Short review comment. |
| created_at | DATETIME | NOT NULL | Review creation timestamp. |

## messages

Guest-host messages, optionally linked to bookings.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| message_id | INT | PK | Unique message identifier. |
| sender_user_id | INT | FK -> users.user_id | Sending user. |
| receiver_user_id | INT | FK -> users.user_id | Receiving user. |
| booking_id | INT | FK -> bookings.booking_id | Optional related booking. |
| subject | VARCHAR(120) | NOT NULL | Message subject. |
| message_body | TEXT | NOT NULL | Message body. |
| sent_at | DATETIME | NOT NULL | Sent timestamp. |
| is_read | BOOLEAN | NOT NULL | Read status. |

## wishlists

Named listing collections owned by users.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| wishlist_id | INT | PK | Unique wishlist identifier. |
| user_id | INT | FK -> users.user_id, UQ pair | Wishlist owner. |
| wishlist_name | VARCHAR(100) | UQ pair, NOT NULL | Wishlist name unique per user. |
| is_public | BOOLEAN | NOT NULL | Public/private visibility. |
| created_at | DATETIME | NOT NULL | Creation timestamp. |

## wishlist_items

Junction table between wishlists and listings.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| wishlist_item_id | INT | PK | Unique wishlist item identifier. |
| wishlist_id | INT | FK -> wishlists.wishlist_id, UQ pair | Wishlist containing item. |
| listing_id | INT | FK -> listings.listing_id, UQ pair | Saved listing. |
| added_at | DATETIME | NOT NULL | Date/time listing was saved. |
| note | VARCHAR(180) |  | Optional user note. |

## verification_types

Reference table for host verification categories.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| verification_type_id | INT | PK | Unique verification type identifier. |
| type_name | VARCHAR(70) | UQ, NOT NULL | Verification type name. |
| type_description | VARCHAR(255) | NOT NULL | Verification explanation. |

## host_verifications

Ternary relationship between host, verification type, and verifying admin user.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| host_verification_id | INT | PK | Unique host verification identifier. |
| host_user_id | INT | FK -> users.user_id, UQ group | Host being verified. |
| verification_type_id | INT | FK -> verification_types.verification_type_id, UQ group | Verification type. |
| verifying_admin_user_id | INT | FK -> users.user_id, UQ group | Admin performing verification. |
| verified_at | DATETIME | NOT NULL | Verification timestamp. |
| verification_status | VARCHAR(30) | CHK allowed values | Pending, Approved, or Rejected. |
| notes | VARCHAR(255) |  | Verification notes. |
