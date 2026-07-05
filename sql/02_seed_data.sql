-- ============================================================
-- 02_seed_data.sql
-- Purpose: Insert realistic portfolio seed data. Every table receives at least
-- 20 meaningful rows with valid foreign keys.
-- ============================================================

USE airbnb_data_mart;

-- Insert 20 platform users. referred_by_user_id demonstrates the recursive user relationship.
INSERT INTO users (user_id, referred_by_user_id, first_name, last_name, email, phone, password_hash, is_active, created_at) VALUES
(1, NULL, 'Maya', 'Schneider', 'maya.schneider@example.com', '+49-30-1001', 'hash_maya_01', TRUE, '2024-01-05 09:00:00'),
(2, 1, 'Jonas', 'Weber', 'jonas.weber@example.com', '+49-89-1002', 'hash_jonas_02', TRUE, '2024-01-06 10:00:00'),
(3, 1, 'Aisha', 'Khan', 'aisha.khan@example.com', '+44-20-1003', 'hash_aisha_03', TRUE, '2024-01-07 11:00:00'),
(4, 2, 'Luca', 'Rossi', 'luca.rossi@example.com', '+39-06-1004', 'hash_luca_04', TRUE, '2024-01-08 12:00:00'),
(5, 2, 'Sofia', 'Garcia', 'sofia.garcia@example.com', '+34-91-1005', 'hash_sofia_05', TRUE, '2024-01-09 13:00:00'),
(6, 3, 'Noah', 'Muller', 'noah.muller@example.com', '+41-44-1006', 'hash_noah_06', TRUE, '2024-01-10 14:00:00'),
(7, 3, 'Emma', 'Dubois', 'emma.dubois@example.com', '+33-1-1007', 'hash_emma_07', TRUE, '2024-01-11 15:00:00'),
(8, 4, 'Oliver', 'Smith', 'oliver.smith@example.com', '+1-212-1008', 'hash_oliver_08', TRUE, '2024-01-12 16:00:00'),
(9, 4, 'Amara', 'Okafor', 'amara.okafor@example.com', '+234-1-1009', 'hash_amara_09', TRUE, '2024-01-13 17:00:00'),
(10, 5, 'Elias', 'Nielsen', 'elias.nielsen@example.com', '+45-33-1010', 'hash_elias_10', TRUE, '2024-01-14 09:30:00'),
(11, 5, 'Priya', 'Menon', 'priya.menon@example.com', '+91-80-1011', 'hash_priya_11', TRUE, '2024-01-15 10:30:00'),
(12, 6, 'Hiro', 'Tanaka', 'hiro.tanaka@example.com', '+81-3-1012', 'hash_hiro_12', TRUE, '2024-01-16 11:30:00'),
(13, 6, 'Chloe', 'Martin', 'chloe.martin@example.com', '+33-4-1013', 'hash_chloe_13', TRUE, '2024-01-17 12:30:00'),
(14, 7, 'Mateo', 'Silva', 'mateo.silva@example.com', '+55-11-1014', 'hash_mateo_14', TRUE, '2024-01-18 13:30:00'),
(15, 7, 'Isabella', 'Costa', 'isabella.costa@example.com', '+351-21-1015', 'hash_isabella_15', TRUE, '2024-01-19 14:30:00'),
(16, 8, 'Liam', 'Brown', 'liam.brown@example.com', '+1-415-1016', 'hash_liam_16', TRUE, '2024-01-20 15:30:00'),
(17, 8, 'Nora', 'Hansen', 'nora.hansen@example.com', '+47-22-1017', 'hash_nora_17', TRUE, '2024-01-21 16:30:00'),
(18, 9, 'Zara', 'Ali', 'zara.ali@example.com', '+971-4-1018', 'hash_zara_18', TRUE, '2024-01-22 17:30:00'),
(19, 9, 'Theo', 'Papadopoulos', 'theo.papadopoulos@example.com', '+30-21-1019', 'hash_theo_19', TRUE, '2024-01-23 18:30:00'),
(20, 10, 'Elena', 'Petrova', 'elena.petrova@example.com', '+359-2-1020', 'hash_elena_20', TRUE, '2024-01-24 19:30:00');

-- Insert 20 roles to show a reusable authorization reference table.
INSERT INTO roles (role_id, role_name, role_description) VALUES
(1, 'Guest', 'Can search, book, review, and message hosts'),
(2, 'Host', 'Can publish listings and manage reservations'),
(3, 'Admin', 'Can verify hosts and supervise platform data'),
(4, 'Support Agent', 'Can support guests and hosts'),
(5, 'Finance Analyst', 'Can review payments and fee reports'),
(6, 'Trust Reviewer', 'Can review verification evidence'),
(7, 'Content Moderator', 'Can review listing content'),
(8, 'Marketing Viewer', 'Can analyze wishlists and demand'),
(9, 'Operations Manager', 'Can monitor booking operations'),
(10, 'Data Steward', 'Can validate master data'),
(11, 'City Manager', 'Can review local market performance'),
(12, 'Photo Auditor', 'Can review listing photo quality'),
(13, 'Risk Analyst', 'Can review suspicious bookings'),
(14, 'Partner Manager', 'Can support professional hosts'),
(15, 'Tax Reviewer', 'Can analyze tax-related fees'),
(16, 'Policy Manager', 'Can manage cancellation policies'),
(17, 'Quality Coach', 'Can coach hosts on service quality'),
(18, 'Guest Advocate', 'Can assist guests with issues'),
(19, 'API Consumer', 'Can access read-only data services'),
(20, 'Read Only Auditor', 'Can inspect records without modifying data');

-- Insert 20 user-role assignments. Users are intentionally given varied platform roles.
INSERT INTO user_roles (user_role_id, user_id, role_id, assigned_at) VALUES
(1, 1, 3, '2024-01-05 09:05:00'), (2, 2, 2, '2024-01-06 10:05:00'),
(3, 3, 2, '2024-01-07 11:05:00'), (4, 4, 2, '2024-01-08 12:05:00'),
(5, 5, 2, '2024-01-09 13:05:00'), (6, 6, 2, '2024-01-10 14:05:00'),
(7, 7, 2, '2024-01-11 15:05:00'), (8, 8, 1, '2024-01-12 16:05:00'),
(9, 9, 1, '2024-01-13 17:05:00'), (10, 10, 1, '2024-01-14 09:35:00'),
(11, 11, 1, '2024-01-15 10:35:00'), (12, 12, 1, '2024-01-16 11:35:00'),
(13, 13, 1, '2024-01-17 12:35:00'), (14, 14, 1, '2024-01-18 13:35:00'),
(15, 15, 1, '2024-01-19 14:35:00'), (16, 16, 4, '2024-01-20 15:35:00'),
(17, 17, 5, '2024-01-21 16:35:00'), (18, 18, 6, '2024-01-22 17:35:00'),
(19, 19, 7, '2024-01-23 18:35:00'), (20, 20, 8, '2024-01-24 19:35:00');

-- Insert 20 host profiles so every user can be used as a valid host in demonstrations.
INSERT INTO host_profiles (host_profile_id, user_id, host_since, host_bio, response_rate, is_superhost) VALUES
(1, 1, '2022-02-01', 'Berlin host specializing in work-friendly apartments.', 98.50, TRUE),
(2, 2, '2022-03-10', 'Munich host near museums and public transport.', 96.00, TRUE),
(3, 3, '2022-04-12', 'London host focused on family stays.', 94.25, FALSE),
(4, 4, '2022-05-15', 'Rome host offering historic neighborhood stays.', 92.75, FALSE),
(5, 5, '2022-06-18', 'Madrid host with central apartments.', 97.25, TRUE),
(6, 6, '2022-07-21', 'Zurich host with quiet lakeside spaces.', 91.50, FALSE),
(7, 7, '2022-08-24', 'Paris host with design-led studios.', 95.00, TRUE),
(8, 8, '2022-09-27', 'New York host for business travelers.', 89.50, FALSE),
(9, 9, '2022-10-30', 'Lagos host with serviced apartments.', 93.00, FALSE),
(10, 10, '2022-11-02', 'Copenhagen host near bike routes.', 96.50, TRUE),
(11, 11, '2023-01-05', 'Bengaluru host for tech conference guests.', 90.75, FALSE),
(12, 12, '2023-02-08', 'Tokyo host with compact modern rooms.', 98.00, TRUE),
(13, 13, '2023-03-11', 'Lyon host near restaurants.', 88.25, FALSE),
(14, 14, '2023-04-14', 'Sao Paulo host for long stays.', 87.50, FALSE),
(15, 15, '2023-05-17', 'Lisbon host with river-view flats.', 97.80, TRUE),
(16, 16, '2023-06-20', 'San Francisco host near startup offices.', 93.80, FALSE),
(17, 17, '2023-07-23', 'Oslo host with nature access.', 95.50, TRUE),
(18, 18, '2023-08-26', 'Dubai host with serviced high-rise stays.', 92.00, FALSE),
(19, 19, '2023-09-29', 'Athens host near cultural sites.', 94.60, TRUE),
(20, 20, '2023-10-31', 'Sofia host with budget-friendly apartments.', 91.20, FALSE);

-- Insert 20 guest profiles for realistic booking and activity analysis.
INSERT INTO guest_profiles (guest_profile_id, user_id, preferred_language, travel_style, loyalty_points) VALUES
(1, 1, 'German', 'Business travel', 420), (2, 2, 'German', 'City breaks', 380),
(3, 3, 'English', 'Family travel', 610), (4, 4, 'Italian', 'Culture travel', 220),
(5, 5, 'Spanish', 'Weekend stays', 330), (6, 6, 'German', 'Quiet retreats', 180),
(7, 7, 'French', 'Design hotels', 275), (8, 8, 'English', 'Business travel', 510),
(9, 9, 'English', 'Serviced apartments', 290), (10, 10, 'Danish', 'Sustainable travel', 350),
(11, 11, 'English', 'Conference travel', 470), (12, 12, 'Japanese', 'Urban exploration', 240),
(13, 13, 'French', 'Food tourism', 195), (14, 14, 'Portuguese', 'Long stays', 305),
(15, 15, 'Portuguese', 'River and coast trips', 410), (16, 16, 'English', 'Startup visits', 455),
(17, 17, 'Norwegian', 'Nature travel', 260), (18, 18, 'Arabic', 'Luxury stays', 520),
(19, 19, 'Greek', 'Heritage travel', 230), (20, 20, 'Bulgarian', 'Budget travel', 160);

-- Insert 20 countries for normalized geographic data.
INSERT INTO countries (country_id, country_name, iso_code) VALUES
(1, 'Germany', 'DE'), (2, 'United Kingdom', 'GB'), (3, 'Italy', 'IT'), (4, 'Spain', 'ES'),
(5, 'Switzerland', 'CH'), (6, 'France', 'FR'), (7, 'United States', 'US'), (8, 'Nigeria', 'NG'),
(9, 'Denmark', 'DK'), (10, 'India', 'IN'), (11, 'Japan', 'JP'), (12, 'Brazil', 'BR'),
(13, 'Portugal', 'PT'), (14, 'Norway', 'NO'), (15, 'United Arab Emirates', 'AE'), (16, 'Greece', 'GR'),
(17, 'Bulgaria', 'BG'), (18, 'Netherlands', 'NL'), (19, 'Austria', 'AT'), (20, 'Ireland', 'IE');

-- Insert 20 cities linked to countries.
INSERT INTO cities (city_id, country_id, city_name, region_name) VALUES
(1, 1, 'Berlin', 'Berlin'), (2, 1, 'Munich', 'Bavaria'), (3, 2, 'London', 'England'),
(4, 3, 'Rome', 'Lazio'), (5, 4, 'Madrid', 'Community of Madrid'), (6, 5, 'Zurich', 'Zurich'),
(7, 6, 'Paris', 'Ile-de-France'), (8, 7, 'New York', 'New York'), (9, 8, 'Lagos', 'Lagos'),
(10, 9, 'Copenhagen', 'Capital Region'), (11, 10, 'Bengaluru', 'Karnataka'), (12, 11, 'Tokyo', 'Tokyo'),
(13, 6, 'Lyon', 'Auvergne-Rhone-Alpes'), (14, 12, 'Sao Paulo', 'Sao Paulo'), (15, 13, 'Lisbon', 'Lisbon'),
(16, 7, 'San Francisco', 'California'), (17, 14, 'Oslo', 'Oslo'), (18, 15, 'Dubai', 'Dubai'),
(19, 16, 'Athens', 'Attica'), (20, 17, 'Sofia', 'Sofia City');

-- Insert 20 addresses used by listings.
INSERT INTO addresses (address_id, city_id, street_line1, street_line2, postal_code, latitude, longitude) VALUES
(1, 1, 'Prenzlauer Allee 42', 'Apt 3B', '10405', 52.536200, 13.424500),
(2, 2, 'Maximilianstrasse 18', 'Floor 2', '80539', 48.138100, 11.584400),
(3, 3, 'Baker Street 221', 'Suite 5', 'NW1 6XE', 51.523700, -0.158500),
(4, 4, 'Via dei Coronari 12', 'Interior 4', '00186', 41.899200, 12.469700),
(5, 5, 'Calle de Atocha 75', 'Door 6', '28012', 40.411400, -3.699300),
(6, 6, 'Seestrasse 90', 'Lake Wing', '8002', 47.357100, 8.532200),
(7, 7, 'Rue Oberkampf 33', 'Studio A', '75011', 48.865100, 2.377000),
(8, 8, 'West 29th Street 144', 'Unit 8C', '10001', 40.747900, -73.993500),
(9, 9, 'Akin Adesola Street 10', 'Flat 2', '101241', 6.428100, 3.421900),
(10, 10, 'Nyhavn 21', 'Canal View', '1051', 55.680500, 12.590800),
(11, 11, 'Indiranagar 100 Feet Road 56', 'Level 3', '560038', 12.971900, 77.641200),
(12, 12, 'Shibuya Crossing 8', 'Room 602', '150-0002', 35.659500, 139.700500),
(13, 13, 'Rue Merciere 20', 'Apt 2', '69002', 45.762300, 4.832000),
(14, 14, 'Rua Augusta 900', 'Apt 1104', '01305-100', -23.555800, -46.638800),
(15, 15, 'Rua da Prata 68', 'Top Floor', '1100-420', 38.710900, -9.137500),
(16, 16, 'Mission Street 510', 'Loft 4', '94105', 37.789000, -122.396900),
(17, 17, 'Karl Johans gate 15', 'Apt 7', '0154', 59.913800, 10.738700),
(18, 18, 'Sheikh Mohammed Boulevard 32', 'Tower B', '00000', 25.194800, 55.274400),
(19, 19, 'Adrianou Street 50', 'Courtyard', '10555', 37.974900, 23.725700),
(20, 20, 'Vitosha Boulevard 45', 'Apt 9', '1000', 42.695100, 23.320700);

-- Insert 20 property types for listing classification.
INSERT INTO property_types (property_type_id, type_name, type_description) VALUES
(1, 'Apartment', 'Self-contained urban apartment'), (2, 'Loft', 'Open-plan converted space'),
(3, 'Townhouse', 'Multi-floor city home'), (4, 'Studio', 'Compact single-room apartment'),
(5, 'Villa', 'Large private vacation home'), (6, 'Guest Suite', 'Private unit attached to a home'),
(7, 'Serviced Apartment', 'Apartment with hotel-style services'), (8, 'Condo', 'Privately owned apartment unit'),
(9, 'Bungalow', 'Single-story residential home'), (10, 'Cabin', 'Small retreat home'),
(11, 'Cottage', 'Cozy leisure property'), (12, 'Penthouse', 'Top-floor premium apartment'),
(13, 'Houseboat', 'Floating accommodation'), (14, 'Farm Stay', 'Rural working-farm accommodation'),
(15, 'Boutique Room', 'Individually designed private room'), (16, 'Shared Room', 'Bed in a shared room'),
(17, 'Tiny House', 'Small efficient standalone home'), (18, 'Ryokan Room', 'Japanese-style guest room'),
(19, 'Heritage Home', 'Historic home with preserved features'), (20, 'Eco Lodge', 'Sustainability-focused lodge');

-- Insert 20 cancellation policies with different refund and cutoff rules.
INSERT INTO cancellation_policies (cancellation_policy_id, policy_name, refund_percentage, cutoff_hours, policy_description) VALUES
(1, 'Flexible 24', 100.00, 24, 'Full refund until 24 hours before check-in'),
(2, 'Flexible 48', 100.00, 48, 'Full refund until 48 hours before check-in'),
(3, 'Moderate 72', 80.00, 72, 'Partial refund until 72 hours before check-in'),
(4, 'Moderate Week', 70.00, 168, 'Partial refund until one week before check-in'),
(5, 'Strict Week', 50.00, 168, 'Half refund until one week before check-in'),
(6, 'Strict Two Weeks', 50.00, 336, 'Half refund until two weeks before check-in'),
(7, 'Non Refundable', 0.00, 0, 'Lower rate with no refund after booking'),
(8, 'Business Flexible', 100.00, 12, 'Business travelers can cancel up to 12 hours before arrival'),
(9, 'Long Stay Moderate', 75.00, 240, 'Designed for monthly stays'),
(10, 'Long Stay Strict', 40.00, 720, 'Strict terms for long stays'),
(11, 'Event Rate', 30.00, 336, 'Special event rate with limited refund'),
(12, 'Seasonal Flexible', 90.00, 96, 'Seasonal policy with high refund before cutoff'),
(13, 'Peak Season Strict', 25.00, 504, 'Peak season policy with strict cutoff'),
(14, 'Host Friendly', 20.00, 168, 'Policy favoring host revenue protection'),
(15, 'Guest Friendly', 100.00, 6, 'Very flexible guest policy'),
(16, 'Student Travel', 85.00, 72, 'Moderate policy for student travel'),
(17, 'Conference Rate', 60.00, 120, 'Conference booking policy'),
(18, 'Family Travel', 90.00, 48, 'Family-friendly flexible policy'),
(19, 'Monthly Saver', 35.00, 720, 'Discounted monthly saver cancellation rule'),
(20, 'Luxury Strict', 15.00, 504, 'Strict cancellation for luxury properties');

-- Insert 20 listings connected to host users, addresses, property types, and cancellation policies.
INSERT INTO listings (listing_id, host_user_id, address_id, property_type_id, cancellation_policy_id, title, description, max_guests, bedrooms, bathrooms, nightly_price, cleaning_fee, is_active) VALUES
(1, 1, 1, 1, 1, 'Sunny Berlin Work Apartment', 'Quiet apartment with desk, balcony, and fast metro access.', 3, 1, 1.0, 118.00, 35.00, TRUE),
(2, 2, 2, 12, 8, 'Munich Museum Penthouse', 'Top-floor stay near museums and business districts.', 4, 2, 1.5, 210.00, 55.00, TRUE),
(3, 3, 3, 3, 18, 'London Family Townhouse', 'Family-ready townhouse with kitchen and transit access.', 6, 3, 2.0, 260.00, 70.00, TRUE),
(4, 4, 4, 19, 3, 'Historic Rome Courtyard Home', 'Character home near cafes, markets, and historic walks.', 4, 2, 1.0, 175.00, 45.00, TRUE),
(5, 5, 5, 4, 2, 'Madrid Atocha Studio', 'Compact studio close to museums and train connections.', 2, 1, 1.0, 96.00, 28.00, TRUE),
(6, 6, 6, 8, 5, 'Zurich Lakeside Condo', 'Quiet condo with lake access and mountain train links.', 3, 1, 1.0, 225.00, 60.00, TRUE),
(7, 7, 7, 15, 12, 'Paris Design Room', 'Stylish private room in a creative neighborhood.', 2, 1, 1.0, 145.00, 32.00, TRUE),
(8, 8, 8, 7, 17, 'New York Business Suite', 'Serviced apartment with desk, gym access, and doorman.', 2, 1, 1.0, 310.00, 80.00, TRUE),
(9, 9, 9, 7, 4, 'Lagos Victoria Island Flat', 'Serviced city flat with backup power and workspace.', 3, 1, 1.0, 135.00, 40.00, TRUE),
(10, 10, 10, 13, 15, 'Copenhagen Canal Houseboat', 'Floating stay near restaurants, bikes, and harbor views.', 2, 1, 1.0, 190.00, 50.00, TRUE),
(11, 11, 11, 2, 16, 'Bengaluru Startup Loft', 'Loft for conference guests near coworking spaces.', 3, 1, 1.0, 88.00, 25.00, TRUE),
(12, 12, 12, 18, 6, 'Tokyo Shibuya Ryokan Room', 'Japanese-style room with modern private amenities.', 2, 1, 1.0, 155.00, 38.00, TRUE),
(13, 13, 13, 1, 3, 'Lyon Food Quarter Apartment', 'Apartment steps from restaurants and riverside walks.', 4, 2, 1.0, 132.00, 34.00, TRUE),
(14, 14, 14, 7, 9, 'Sao Paulo Long-Stay Suite', 'Serviced apartment for remote work and monthly stays.', 2, 1, 1.0, 92.00, 30.00, TRUE),
(15, 15, 15, 12, 20, 'Lisbon River Penthouse', 'Premium river-view penthouse with terrace.', 4, 2, 2.0, 240.00, 65.00, TRUE),
(16, 16, 16, 2, 17, 'San Francisco Mission Loft', 'Bright loft near offices, cafes, and transit.', 3, 1, 1.0, 285.00, 75.00, TRUE),
(17, 17, 17, 20, 12, 'Oslo Eco City Lodge', 'Sustainable city lodge with access to forest trails.', 2, 1, 1.0, 168.00, 42.00, TRUE),
(18, 18, 18, 5, 20, 'Dubai Boulevard Villa Suite', 'Luxury suite with pool, concierge, and skyline view.', 5, 2, 2.5, 420.00, 110.00, TRUE),
(19, 19, 19, 19, 11, 'Athens Heritage Courtyard', 'Heritage stay near archaeological landmarks.', 3, 1, 1.0, 122.00, 33.00, TRUE),
(20, 20, 20, 1, 16, 'Sofia Central Budget Apartment', 'Affordable central apartment with reliable transit access.', 3, 1, 1.0, 72.00, 20.00, TRUE);

-- Insert 20 rooms, one for each listing, to support room-level booking assignments.
INSERT INTO rooms (room_id, listing_id, room_name, room_type, bed_count, max_occupancy, has_private_bath) VALUES
(1, 1, 'Garden Bedroom', 'Private bedroom', 1, 2, TRUE), (2, 2, 'Skyline Suite', 'Entire suite', 2, 4, TRUE),
(3, 3, 'Family Floor', 'Private floor', 3, 6, TRUE), (4, 4, 'Courtyard Room', 'Private bedroom', 2, 4, TRUE),
(5, 5, 'Atocha Studio Room', 'Studio', 1, 2, TRUE), (6, 6, 'Lake Room', 'Private bedroom', 1, 3, TRUE),
(7, 7, 'Design Room', 'Private bedroom', 1, 2, TRUE), (8, 8, 'Business Bedroom', 'Serviced room', 1, 2, TRUE),
(9, 9, 'Island Flat Room', 'Private bedroom', 1, 3, TRUE), (10, 10, 'Canal Cabin', 'Boat cabin', 1, 2, TRUE),
(11, 11, 'Startup Loft Room', 'Loft room', 1, 3, TRUE), (12, 12, 'Tatami Room', 'Ryokan room', 2, 2, TRUE),
(13, 13, 'Gastronomy Room', 'Private bedroom', 2, 4, TRUE), (14, 14, 'Long-Stay Room', 'Serviced room', 1, 2, TRUE),
(15, 15, 'River Suite', 'Penthouse suite', 2, 4, TRUE), (16, 16, 'Mission Loft Room', 'Loft room', 1, 3, TRUE),
(17, 17, 'Eco Lodge Room', 'Private bedroom', 1, 2, TRUE), (18, 18, 'Boulevard Suite', 'Luxury suite', 3, 5, TRUE),
(19, 19, 'Heritage Room', 'Private bedroom', 1, 3, TRUE), (20, 20, 'Vitosha Room', 'Private bedroom', 1, 3, TRUE);

-- Insert 20 listing photos for cover image metadata.
INSERT INTO listing_photos (photo_id, listing_id, photo_url, caption, display_order, is_cover_photo) VALUES
(1, 1, 'https://example.com/photos/listing01-cover.jpg', 'Bright living room with balcony', 1, TRUE),
(2, 2, 'https://example.com/photos/listing02-cover.jpg', 'Penthouse terrace over Munich', 1, TRUE),
(3, 3, 'https://example.com/photos/listing03-cover.jpg', 'Family dining room in London', 1, TRUE),
(4, 4, 'https://example.com/photos/listing04-cover.jpg', 'Historic Rome courtyard', 1, TRUE),
(5, 5, 'https://example.com/photos/listing05-cover.jpg', 'Compact Madrid studio', 1, TRUE),
(6, 6, 'https://example.com/photos/listing06-cover.jpg', 'Zurich lake window view', 1, TRUE),
(7, 7, 'https://example.com/photos/listing07-cover.jpg', 'Paris design bedroom', 1, TRUE),
(8, 8, 'https://example.com/photos/listing08-cover.jpg', 'New York serviced suite', 1, TRUE),
(9, 9, 'https://example.com/photos/listing09-cover.jpg', 'Lagos serviced living area', 1, TRUE),
(10, 10, 'https://example.com/photos/listing10-cover.jpg', 'Copenhagen canal deck', 1, TRUE),
(11, 11, 'https://example.com/photos/listing11-cover.jpg', 'Bengaluru loft workspace', 1, TRUE),
(12, 12, 'https://example.com/photos/listing12-cover.jpg', 'Tokyo tatami sleeping area', 1, TRUE),
(13, 13, 'https://example.com/photos/listing13-cover.jpg', 'Lyon apartment kitchen', 1, TRUE),
(14, 14, 'https://example.com/photos/listing14-cover.jpg', 'Sao Paulo work desk', 1, TRUE),
(15, 15, 'https://example.com/photos/listing15-cover.jpg', 'Lisbon terrace river view', 1, TRUE),
(16, 16, 'https://example.com/photos/listing16-cover.jpg', 'San Francisco loft windows', 1, TRUE),
(17, 17, 'https://example.com/photos/listing17-cover.jpg', 'Oslo eco lodge bedroom', 1, TRUE),
(18, 18, 'https://example.com/photos/listing18-cover.jpg', 'Dubai skyline suite', 1, TRUE),
(19, 19, 'https://example.com/photos/listing19-cover.jpg', 'Athens courtyard entrance', 1, TRUE),
(20, 20, 'https://example.com/photos/listing20-cover.jpg', 'Sofia apartment bedroom', 1, TRUE);

-- Insert 20 amenities used by listing_amenities.
INSERT INTO amenities (amenity_id, amenity_name, amenity_category) VALUES
(1, 'High-speed Wi-Fi', 'Connectivity'), (2, 'Dedicated workspace', 'Work'),
(3, 'Kitchen', 'Home'), (4, 'Washer', 'Home'), (5, 'Air conditioning', 'Climate'),
(6, 'Heating', 'Climate'), (7, 'Elevator', 'Building'), (8, 'Private balcony', 'Outdoor'),
(9, 'Gym access', 'Building'), (10, 'Doorman', 'Building'), (11, 'Lake view', 'View'),
(12, 'River view', 'View'), (13, 'Pet friendly', 'Policy'), (14, 'Family crib', 'Family'),
(15, 'Parking', 'Transport'), (16, 'Bike storage', 'Transport'), (17, 'Pool', 'Leisure'),
(18, 'Backup power', 'Utility'), (19, 'Breakfast basics', 'Food'), (20, 'Smart lock', 'Access');

-- Insert 20 listing-amenity connections for amenity search demonstrations.
INSERT INTO listing_amenities (listing_amenity_id, listing_id, amenity_id) VALUES
(1, 1, 1), (2, 1, 2), (3, 2, 8), (4, 2, 7), (5, 3, 14),
(6, 4, 3), (7, 5, 20), (8, 6, 11), (9, 7, 5), (10, 8, 9),
(11, 8, 10), (12, 9, 18), (13, 10, 16), (14, 11, 2), (15, 12, 19),
(16, 13, 3), (17, 14, 4), (18, 15, 12), (19, 18, 17), (20, 20, 15);

-- Insert 20 availability records showing date-specific availability, blocked dates, and price overrides.
INSERT INTO availability_calendar (availability_id, listing_id, available_date, is_available, nightly_price_override, minimum_nights) VALUES
(1, 1, '2026-01-10', TRUE, 120.00, 2), (2, 2, '2026-01-10', TRUE, 215.00, 2),
(3, 3, '2026-01-11', FALSE, NULL, 3), (4, 4, '2026-01-11', TRUE, NULL, 2),
(5, 5, '2026-01-12', TRUE, 99.00, 1), (6, 6, '2026-01-12', FALSE, NULL, 2),
(7, 7, '2026-01-13', TRUE, 150.00, 1), (8, 8, '2026-01-13', FALSE, NULL, 2),
(9, 9, '2026-01-14', TRUE, NULL, 2), (10, 10, '2026-01-14', TRUE, 198.00, 1),
(11, 11, '2026-01-15', TRUE, 92.00, 1), (12, 12, '2026-01-15', TRUE, 160.00, 2),
(13, 13, '2026-01-16', FALSE, NULL, 2), (14, 14, '2026-01-16', TRUE, 95.00, 7),
(15, 15, '2026-01-17', TRUE, 255.00, 2), (16, 16, '2026-01-17', TRUE, 295.00, 2),
(17, 17, '2026-01-18', TRUE, 175.00, 2), (18, 18, '2026-01-18', FALSE, NULL, 3),
(19, 19, '2026-01-19', TRUE, NULL, 2), (20, 20, '2026-01-19', TRUE, 75.00, 1);

-- Insert 20 booking statuses to normalize lifecycle reporting.
INSERT INTO booking_statuses (booking_status_id, status_name, status_description) VALUES
(1, 'Pending', 'Booking requested but not yet confirmed'), (2, 'Confirmed', 'Booking confirmed by the platform'),
(3, 'Checked In', 'Guest has checked in'), (4, 'Completed', 'Stay has ended successfully'),
(5, 'Cancelled By Guest', 'Guest cancelled the booking'), (6, 'Cancelled By Host', 'Host cancelled the booking'),
(7, 'Payment Failed', 'Payment could not be captured'), (8, 'Refunded', 'Booking was refunded'),
(9, 'Disputed', 'Booking is under dispute'), (10, 'No Show', 'Guest did not arrive'),
(11, 'Awaiting Verification', 'Booking waits for identity verification'), (12, 'Awaiting Payment', 'Booking waits for payment'),
(13, 'Modified', 'Booking dates or terms were modified'), (14, 'Extended', 'Guest extended the stay'),
(15, 'Shortened', 'Guest shortened the stay'), (16, 'Host Review Pending', 'Host review is pending'),
(17, 'Guest Review Pending', 'Guest review is pending'), (18, 'Archived', 'Booking is archived for reporting'),
(19, 'Manual Hold', 'Support team placed booking on hold'), (20, 'Corporate Approved', 'Corporate travel approved booking');

-- Insert 20 bookings connecting guest users, listings, and booking statuses.
-- Most reviewed bookings are completed stays; booking 6 remains cancelled for cancellation-policy analysis.
INSERT INTO bookings (booking_id, guest_user_id, listing_id, booking_status_id, check_in_date, check_out_date, guest_count, nightly_rate, booked_at) VALUES
(1, 8, 1, 4, '2025-02-01', '2025-02-04', 2, 118.00, '2025-01-05 10:00:00'),
(2, 9, 2, 4, '2025-02-05', '2025-02-08', 2, 210.00, '2025-01-06 11:00:00'),
(3, 10, 3, 4, '2025-03-10', '2025-03-15', 4, 260.00, '2025-02-01 12:00:00'),
(4, 11, 4, 4, '2025-03-12', '2025-03-16', 2, 175.00, '2025-02-02 13:00:00'),
(5, 12, 5, 4, '2025-04-01', '2025-04-03', 1, 96.00, '2025-03-01 14:00:00'),
(6, 13, 6, 5, '2025-04-05', '2025-04-09', 2, 225.00, '2025-03-02 15:00:00'),
(7, 14, 7, 4, '2025-05-01', '2025-05-04', 2, 145.00, '2025-04-01 16:00:00'),
(8, 15, 8, 4, '2025-05-08', '2025-05-11', 1, 310.00, '2025-04-02 17:00:00'),
(9, 16, 9, 4, '2025-06-01', '2025-06-06', 2, 135.00, '2025-05-01 10:30:00'),
(10, 17, 10, 4, '2025-06-10', '2025-06-12', 2, 190.00, '2025-05-02 11:30:00'),
(11, 18, 11, 4, '2025-07-02', '2025-07-05', 2, 88.00, '2025-06-01 12:30:00'),
(12, 19, 12, 4, '2025-07-08', '2025-07-10', 2, 155.00, '2025-06-02 13:30:00'),
(13, 20, 13, 4, '2025-08-01', '2025-08-04', 2, 132.00, '2025-07-01 14:30:00'),
(14, 1, 14, 4, '2025-08-05', '2025-08-15', 1, 92.00, '2025-07-02 15:30:00'),
(15, 2, 15, 4, '2025-09-01', '2025-09-04', 2, 240.00, '2025-08-01 16:30:00'),
(16, 3, 16, 4, '2025-09-10', '2025-09-13', 2, 285.00, '2025-08-02 17:30:00'),
(17, 4, 17, 4, '2025-10-01', '2025-10-03', 2, 168.00, '2025-09-01 18:30:00'),
(18, 5, 18, 4, '2025-10-10', '2025-10-14', 4, 420.00, '2025-09-02 19:30:00'),
(19, 6, 19, 4, '2025-11-01', '2025-11-04', 2, 122.00, '2025-10-01 10:45:00'),
(20, 7, 20, 4, '2025-11-08', '2025-11-12', 2, 72.00, '2025-10-02 11:45:00');

-- Insert 20 booking-room assignments as a ternary relationship between booking, room, and guest user.
INSERT INTO booking_rooms (booking_room_id, booking_id, room_id, guest_user_id, assigned_guest_name) VALUES
(1, 1, 1, 8, 'Oliver Smith'), (2, 2, 2, 9, 'Amara Okafor'), (3, 3, 3, 10, 'Elias Nielsen'),
(4, 4, 4, 11, 'Priya Menon'), (5, 5, 5, 12, 'Hiro Tanaka'), (6, 6, 6, 13, 'Chloe Martin'),
(7, 7, 7, 14, 'Mateo Silva'), (8, 8, 8, 15, 'Isabella Costa'), (9, 9, 9, 16, 'Liam Brown'),
(10, 10, 10, 17, 'Nora Hansen'), (11, 11, 11, 18, 'Zara Ali'), (12, 12, 12, 19, 'Theo Papadopoulos'),
(13, 13, 13, 20, 'Elena Petrova'), (14, 14, 14, 1, 'Maya Schneider'), (15, 15, 15, 2, 'Jonas Weber'),
(16, 16, 16, 3, 'Aisha Khan'), (17, 17, 17, 4, 'Luca Rossi'), (18, 18, 18, 5, 'Sofia Garcia'),
(19, 19, 19, 6, 'Noah Muller'), (20, 20, 20, 7, 'Emma Dubois');

-- Insert 20 payment methods for payment method usage analysis.
INSERT INTO payment_methods (payment_method_id, method_name, provider_name, is_digital) VALUES
(1, 'Credit Card', 'Visa', TRUE), (2, 'Credit Card', 'Mastercard', TRUE),
(3, 'Debit Card', 'Visa Debit', TRUE), (4, 'Digital Wallet', 'PayPal', TRUE),
(5, 'Digital Wallet', 'Apple Pay', TRUE), (6, 'Digital Wallet', 'Google Pay', TRUE),
(7, 'Bank Transfer', 'SEPA', TRUE), (8, 'Bank Transfer', 'ACH', TRUE),
(9, 'Corporate Card', 'American Express', TRUE), (10, 'Voucher', 'Airbnb Gift Credit', TRUE),
(11, 'Credit Card', 'Discover', TRUE), (12, 'Credit Card', 'Diners Club', TRUE),
(13, 'Debit Card', 'Maestro', TRUE), (14, 'Instant Bank Pay', 'Sofort', TRUE),
(15, 'Instant Bank Pay', 'iDEAL', TRUE), (16, 'UPI', 'Razorpay', TRUE),
(17, 'Mobile Money', 'M-Pesa', TRUE), (18, 'Digital Wallet', 'Alipay', TRUE),
(19, 'Digital Wallet', 'WeChat Pay', TRUE), (20, 'Cash Voucher', 'Local Partner', FALSE);

-- Insert 20 payments linked to bookings and payment methods.
-- Amounts reasonably include room revenue plus booking fees, taxes, or cleaning charges.
INSERT INTO payments (payment_id, booking_id, payment_method_id, amount, currency, payment_status, paid_at, transaction_reference) VALUES
(1, 1, 1, 409.00, 'EUR', 'Paid', '2025-01-05 10:05:00', 'TXN-2025-0001'),
(2, 2, 2, 735.00, 'EUR', 'Paid', '2025-01-06 11:05:00', 'TXN-2025-0002'),
(3, 3, 4, 1390.00, 'EUR', 'Paid', '2025-02-01 12:05:00', 'TXN-2025-0003'),
(4, 4, 7, 790.00, 'EUR', 'Paid', '2025-02-02 13:05:00', 'TXN-2025-0004'),
(5, 5, 5, 237.00, 'EUR', 'Paid', '2025-03-01 14:05:00', 'TXN-2025-0005'),
(6, 6, 3, 1010.00, 'EUR', 'Refunded', '2025-03-02 15:05:00', 'TXN-2025-0006'),
(7, 7, 6, 500.00, 'EUR', 'Paid', '2025-04-01 16:05:00', 'TXN-2025-0007'),
(8, 8, 9, 1050.00, 'USD', 'Paid', '2025-04-02 17:05:00', 'TXN-2025-0008'),
(9, 9, 8, 760.00, 'USD', 'Paid', '2025-05-01 10:35:00', 'TXN-2025-0009'),
(10, 10, 10, 460.00, 'EUR', 'Paid', '2025-05-02 11:35:00', 'TXN-2025-0010'),
(11, 11, 16, 314.00, 'EUR', 'Paid', '2025-06-01 12:35:00', 'TXN-2025-0011'),
(12, 12, 18, 360.00, 'JPY', 'Paid', '2025-06-02 13:35:00', 'TXN-2025-0012'),
(13, 13, 14, 450.00, 'EUR', 'Paid', '2025-07-01 14:35:00', 'TXN-2025-0013'),
(14, 14, 15, 1020.00, 'BRL', 'Paid', '2025-07-02 15:35:00', 'TXN-2025-0014'),
(15, 15, 1, 820.00, 'EUR', 'Paid', '2025-08-01 16:35:00', 'TXN-2025-0015'),
(16, 16, 11, 940.00, 'USD', 'Paid', '2025-08-02 17:35:00', 'TXN-2025-0016'),
(17, 17, 12, 390.00, 'EUR', 'Paid', '2025-09-01 18:35:00', 'TXN-2025-0017'),
(18, 18, 13, 1880.00, 'AED', 'Paid', '2025-09-02 19:35:00', 'TXN-2025-0018'),
(19, 19, 17, 420.00, 'EUR', 'Paid', '2025-10-01 10:50:00', 'TXN-2025-0019'),
(20, 20, 20, 328.00, 'EUR', 'Paid', '2025-10-02 11:50:00', 'TXN-2025-0020');

-- Insert 20 reviews linked to completed stays. Review 6 is a host-to-guest review for booking 1.
INSERT INTO reviews (review_id, booking_id, reviewer_user_id, reviewed_user_id, listing_id, rating, review_text, created_at) VALUES
(1, 1, 8, 1, 1, 5, 'Excellent workspace and very clear check-in instructions.', '2025-02-05 09:00:00'),
(2, 2, 9, 2, 2, 5, 'Comfortable penthouse and responsive host.', '2025-02-09 09:30:00'),
(3, 3, 10, 3, 3, 4, 'Good family layout with easy transport.', '2025-03-16 10:00:00'),
(4, 4, 11, 4, 4, 4, 'Beautiful historic location and helpful recommendations.', '2025-03-17 10:30:00'),
(5, 5, 12, 5, 5, 5, 'Perfect for a short museum trip.', '2025-04-04 11:00:00'),
(6, 1, 1, 8, 1, 5, 'Respectful guest who left the apartment tidy.', '2025-02-05 11:30:00'),
(7, 7, 14, 7, 7, 5, 'Stylish room in a lively neighborhood.', '2025-05-05 12:00:00'),
(8, 8, 15, 8, 8, 4, 'Great business amenities and building staff.', '2025-05-12 12:30:00'),
(9, 9, 16, 9, 9, 4, 'Reliable power and strong workspace setup.', '2025-06-07 13:00:00'),
(10, 10, 17, 10, 10, 5, 'Memorable canal stay and easy bike access.', '2025-06-13 13:30:00'),
(11, 11, 18, 11, 11, 4, 'Convenient for meetings and coworking.', '2025-07-06 14:00:00'),
(12, 12, 19, 12, 12, 5, 'Quiet, clean, and close to Shibuya.', '2025-07-11 14:30:00'),
(13, 13, 20, 13, 13, 4, 'Excellent restaurants nearby.', '2025-08-05 15:00:00'),
(14, 14, 1, 14, 14, 4, 'Good long-stay setup with a practical desk.', '2025-08-16 15:30:00'),
(15, 15, 2, 15, 15, 5, 'Terrace view was outstanding.', '2025-09-05 16:00:00'),
(16, 16, 3, 16, 16, 3, 'Nice space, but street noise was noticeable.', '2025-09-14 16:30:00'),
(17, 17, 4, 17, 17, 5, 'Calm and sustainable stay near nature.', '2025-10-04 17:00:00'),
(18, 18, 5, 18, 18, 4, 'Luxury experience with strong service.', '2025-10-15 17:30:00'),
(19, 19, 6, 19, 19, 5, 'Great base for cultural visits.', '2025-11-05 18:00:00'),
(20, 20, 7, 20, 20, 4, 'Good value and central location.', '2025-11-13 18:30:00');

-- Insert 20 guest-host messages, with each message optionally linked to a booking.
INSERT INTO messages (message_id, sender_user_id, receiver_user_id, booking_id, subject, message_body, sent_at, is_read) VALUES
(1, 8, 1, 1, 'Arrival time', 'I expect to arrive around 18:00. Is self check-in available?', '2025-01-30 08:00:00', TRUE),
(2, 1, 8, 1, 'Re: Arrival time', 'Yes, the smart lock code will be active from 15:00.', '2025-01-30 08:20:00', TRUE),
(3, 9, 2, 2, 'Parking question', 'Is nearby paid parking available for two nights?', '2025-02-01 09:00:00', TRUE),
(4, 2, 9, 2, 'Re: Parking question', 'A public garage is five minutes away on foot.', '2025-02-01 09:15:00', TRUE),
(5, 10, 3, 3, 'Family crib', 'Could you confirm whether a crib is available?', '2025-03-01 10:00:00', FALSE),
(6, 11, 4, 4, 'Late train', 'My train arrives late in Rome. Can I check in after 22:00?', '2025-03-05 11:00:00', TRUE),
(7, 12, 5, 5, 'Museum tips', 'Do you recommend booking museum tickets in advance?', '2025-03-20 12:00:00', TRUE),
(8, 13, 6, 6, 'Cancellation help', 'I may need to cancel because of a changed meeting.', '2025-03-25 13:00:00', TRUE),
(9, 14, 7, 7, 'Design shops', 'Are there design shops nearby?', '2025-04-20 14:00:00', FALSE),
(10, 15, 8, 8, 'Invoice request', 'Can I receive an invoice for my company?', '2025-04-25 15:00:00', TRUE),
(11, 16, 9, 9, 'Backup power', 'Is backup power available during the whole stay?', '2025-05-20 16:00:00', TRUE),
(12, 17, 10, 10, 'Bike rental', 'Can bikes be rented near the houseboat?', '2025-05-25 17:00:00', TRUE),
(13, 18, 11, 11, 'Coworking access', 'Is there a coworking space within walking distance?', '2025-06-20 18:00:00', FALSE),
(14, 19, 12, 12, 'Quiet hours', 'What are the building quiet hours?', '2025-06-25 19:00:00', TRUE),
(15, 20, 13, 13, 'Restaurant reservation', 'Could you suggest a local restaurant for Friday?', '2025-07-20 20:00:00', TRUE),
(16, 1, 14, 14, 'Monthly cleaning', 'Is cleaning included during the extended stay?', '2025-07-25 21:00:00', TRUE),
(17, 2, 15, 15, 'Terrace access', 'Is the terrace private to the penthouse?', '2025-08-20 08:30:00', TRUE),
(18, 3, 16, 16, 'Payment issue', 'The card payment failed; I am checking with the bank.', '2025-08-25 09:30:00', FALSE),
(19, 4, 17, 17, 'Trail maps', 'Do you have trail maps for the nearby forest?', '2025-09-20 10:30:00', TRUE),
(20, 5, 18, 18, 'Pool hours', 'What time does the pool close?', '2025-09-25 11:30:00', TRUE);

-- Insert 20 wishlists owned by users.
INSERT INTO wishlists (wishlist_id, user_id, wishlist_name, is_public, created_at) VALUES
(1, 1, 'Business stays', TRUE, '2024-02-01 09:00:00'), (2, 2, 'Weekend cities', TRUE, '2024-02-02 09:00:00'),
(3, 3, 'Family apartments', FALSE, '2024-02-03 09:00:00'), (4, 4, 'Historic homes', TRUE, '2024-02-04 09:00:00'),
(5, 5, 'Budget escapes', FALSE, '2024-02-05 09:00:00'), (6, 6, 'Lake and mountain', TRUE, '2024-02-06 09:00:00'),
(7, 7, 'Design rooms', TRUE, '2024-02-07 09:00:00'), (8, 8, 'Work trips', FALSE, '2024-02-08 09:00:00'),
(9, 9, 'Serviced flats', TRUE, '2024-02-09 09:00:00'), (10, 10, 'Sustainable stays', TRUE, '2024-02-10 09:00:00'),
(11, 11, 'Conference shortlist', FALSE, '2024-02-11 09:00:00'), (12, 12, 'Tokyo favorites', TRUE, '2024-02-12 09:00:00'),
(13, 13, 'Food travel', TRUE, '2024-02-13 09:00:00'), (14, 14, 'Monthly stays', FALSE, '2024-02-14 09:00:00'),
(15, 15, 'River views', TRUE, '2024-02-15 09:00:00'), (16, 16, 'Startup visits', FALSE, '2024-02-16 09:00:00'),
(17, 17, 'Nature nearby', TRUE, '2024-02-17 09:00:00'), (18, 18, 'Luxury shortlist', FALSE, '2024-02-18 09:00:00'),
(19, 19, 'Heritage trips', TRUE, '2024-02-19 09:00:00'), (20, 20, 'Affordable capitals', TRUE, '2024-02-20 09:00:00');

-- Insert 20 wishlist items connecting wishlists and listings.
INSERT INTO wishlist_items (wishlist_item_id, wishlist_id, listing_id, added_at, note) VALUES
(1, 1, 8, '2024-03-01 09:00:00', 'Strong business amenities'),
(2, 2, 5, '2024-03-02 09:00:00', 'Good train access'),
(3, 3, 3, '2024-03-03 09:00:00', 'Enough beds for family'),
(4, 4, 19, '2024-03-04 09:00:00', 'Historic courtyard'),
(5, 5, 20, '2024-03-05 09:00:00', 'Low nightly price'),
(6, 6, 6, '2024-03-06 09:00:00', 'Lake location'),
(7, 7, 7, '2024-03-07 09:00:00', 'Design area'),
(8, 8, 1, '2024-03-08 09:00:00', 'Desk and Wi-Fi'),
(9, 9, 9, '2024-03-09 09:00:00', 'Backup power'),
(10, 10, 17, '2024-03-10 09:00:00', 'Eco lodge'),
(11, 11, 11, '2024-03-11 09:00:00', 'Near coworking'),
(12, 12, 12, '2024-03-12 09:00:00', 'Ryokan style'),
(13, 13, 13, '2024-03-13 09:00:00', 'Food neighborhood'),
(14, 14, 14, '2024-03-14 09:00:00', 'Monthly stay potential'),
(15, 15, 15, '2024-03-15 09:00:00', 'River terrace'),
(16, 16, 16, '2024-03-16 09:00:00', 'Mission location'),
(17, 17, 17, '2024-03-17 09:00:00', 'Nature access'),
(18, 18, 18, '2024-03-18 09:00:00', 'Luxury pool'),
(19, 19, 4, '2024-03-19 09:00:00', 'Rome history'),
(20, 20, 20, '2024-03-20 09:00:00', 'Budget capital stay');

-- Insert 20 verification types for host trust workflows.
INSERT INTO verification_types (verification_type_id, type_name, type_description) VALUES
(1, 'Government ID', 'Official identity document verification'),
(2, 'Address Proof', 'Proof of host residence or business address'),
(3, 'Property Ownership', 'Evidence that host can rent the property'),
(4, 'Safety Checklist', 'Host confirms safety features'),
(5, 'Tax Registration', 'Tax identification or local registration'),
(6, 'Bank Account', 'Payout account validation'),
(7, 'Phone Verification', 'Host phone number confirmation'),
(8, 'Email Verification', 'Host email confirmation'),
(9, 'Business License', 'Local business license check'),
(10, 'Insurance Proof', 'Property insurance document'),
(11, 'Fire Safety', 'Fire safety evidence'),
(12, 'Accessibility Review', 'Accessibility claim verification'),
(13, 'Photo Authenticity', 'Photo and listing match check'),
(14, 'Neighborhood Permit', 'Local permit confirmation'),
(15, 'Corporate Host Review', 'Corporate host account review'),
(16, 'Background Check', 'Host background screening'),
(17, 'Bankruptcy Risk', 'Financial risk review'),
(18, 'Platform Training', 'Host completed platform training'),
(19, 'Complaint Follow-up', 'Follow-up verification after complaint'),
(20, 'Annual Recheck', 'Recurring annual host verification');

-- Insert 20 host verifications as a ternary relationship: host user, verification type, and verifying admin user.
INSERT INTO host_verifications (host_verification_id, host_user_id, verification_type_id, verifying_admin_user_id, verified_at, verification_status, notes) VALUES
(1, 2, 1, 1, '2024-04-01 09:00:00', 'Approved', 'Passport matched host profile'),
(2, 3, 2, 1, '2024-04-02 09:00:00', 'Approved', 'Utility bill accepted'),
(3, 4, 3, 1, '2024-04-03 09:00:00', 'Approved', 'Ownership record reviewed'),
(4, 5, 4, 1, '2024-04-04 09:00:00', 'Approved', 'Safety checklist complete'),
(5, 6, 5, 1, '2024-04-05 09:00:00', 'Pending', 'Tax document awaiting review'),
(6, 7, 6, 1, '2024-04-06 09:00:00', 'Approved', 'Payout account validated'),
(7, 8, 7, 1, '2024-04-07 09:00:00', 'Approved', 'Phone OTP confirmed'),
(8, 9, 8, 1, '2024-04-08 09:00:00', 'Approved', 'Email confirmed'),
(9, 10, 9, 1, '2024-04-09 09:00:00', 'Pending', 'License number requires confirmation'),
(10, 11, 10, 1, '2024-04-10 09:00:00', 'Approved', 'Insurance policy valid'),
(11, 12, 11, 1, '2024-04-11 09:00:00', 'Approved', 'Fire safety document accepted'),
(12, 13, 12, 1, '2024-04-12 09:00:00', 'Rejected', 'Accessibility claim not supported'),
(13, 14, 13, 1, '2024-04-13 09:00:00', 'Approved', 'Photos matched listing'),
(14, 15, 14, 1, '2024-04-14 09:00:00', 'Approved', 'Permit attached'),
(15, 16, 15, 1, '2024-04-15 09:00:00', 'Pending', 'Corporate review in progress'),
(16, 17, 16, 1, '2024-04-16 09:00:00', 'Approved', 'Background screen passed'),
(17, 18, 17, 1, '2024-04-17 09:00:00', 'Approved', 'No elevated risk found'),
(18, 19, 18, 1, '2024-04-18 09:00:00', 'Approved', 'Training completed'),
(19, 20, 19, 1, '2024-04-19 09:00:00', 'Pending', 'Complaint follow-up scheduled'),
(20, 1, 20, 2, '2024-04-20 09:00:00', 'Approved', 'Annual recheck complete');

-- Insert 20 fee types for normalized booking fee analysis.
INSERT INTO fee_types (fee_type_id, fee_name, fee_description, is_platform_fee) VALUES
(1, 'Cleaning Fee', 'Host cleaning charge', FALSE), (2, 'Platform Service Fee', 'Platform commission charged to guest', TRUE),
(3, 'Host Service Fee', 'Platform commission charged to host', TRUE), (4, 'City Tax', 'Municipal accommodation tax', FALSE),
(5, 'Tourism Levy', 'Regional tourism levy', FALSE), (6, 'Late Checkout Fee', 'Fee for approved late checkout', FALSE),
(7, 'Extra Guest Fee', 'Additional guest charge', FALSE), (8, 'Pet Fee', 'Fee for pet-friendly stays', FALSE),
(9, 'Parking Fee', 'Optional parking fee', FALSE), (10, 'Resort Fee', 'Facility access fee', FALSE),
(11, 'Security Deposit Hold', 'Refundable security hold', FALSE), (12, 'Damage Fee', 'Damage recovery charge', FALSE),
(13, 'Currency Conversion Fee', 'Foreign exchange handling fee', TRUE), (14, 'Payment Processing Fee', 'Payment provider fee', TRUE),
(15, 'Heating Surcharge', 'Seasonal heating surcharge', FALSE), (16, 'Air Conditioning Surcharge', 'Seasonal cooling surcharge', FALSE),
(17, 'Linen Fee', 'Linen and towel service fee', FALSE), (18, 'Breakfast Fee', 'Breakfast add-on fee', FALSE),
(19, 'Early Check-in Fee', 'Fee for approved early arrival', FALSE), (20, 'Local Registration Fee', 'Local registration administration fee', FALSE);

-- Insert 20 booking fees as a ternary relationship: booking, fee type, and charged user.
INSERT INTO booking_fees (booking_fee_id, booking_id, fee_type_id, charged_user_id, amount, currency) VALUES
(1, 1, 1, 8, 35.00, 'EUR'), (2, 2, 2, 9, 50.00, 'EUR'),
(3, 3, 3, 3, 60.00, 'EUR'), (4, 4, 4, 11, 20.00, 'EUR'),
(5, 5, 1, 12, 28.00, 'EUR'), (6, 6, 2, 13, 65.00, 'EUR'),
(7, 7, 7, 14, 30.00, 'EUR'), (8, 8, 14, 15, 22.00, 'USD'),
(9, 9, 5, 16, 18.00, 'USD'), (10, 10, 6, 17, 25.00, 'EUR'),
(11, 11, 2, 18, 24.00, 'EUR'), (12, 12, 13, 19, 12.00, 'JPY'),
(13, 13, 18, 20, 20.00, 'EUR'), (14, 14, 1, 1, 30.00, 'BRL'),
(15, 15, 10, 2, 35.00, 'EUR'), (16, 16, 14, 3, 25.00, 'USD'),
(17, 17, 15, 4, 18.00, 'EUR'), (18, 18, 20, 5, 40.00, 'AED'),
(19, 19, 4, 6, 15.00, 'EUR'), (20, 20, 9, 7, 20.00, 'EUR');

-- Quick verification: show row counts immediately after seed data is inserted.
-- Expected result: every table_count value is at least 20.
SELECT 'users' AS table_name, COUNT(*) AS table_count FROM users UNION ALL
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
