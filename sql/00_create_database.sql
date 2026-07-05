-- ============================================================
-- 00_create_database.sql
-- IU Portfolio Project: Build a Data Mart in SQL - DLBDSPBDM01
-- Purpose: Safely recreate the MySQL 8 database used by the project.
-- Execution order: Run this file first, before schema, seed data, views,
-- tests, and validation scripts.
-- ============================================================

-- Drop the database if it already exists so repeated portfolio demonstrations
-- start from a clean and predictable state.
DROP DATABASE IF EXISTS airbnb_data_mart;

-- Create the project database with utf8mb4 so international names, cities,
-- and messages are stored correctly.
CREATE DATABASE airbnb_data_mart
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- Select the new database for all scripts that follow in the execution order.
USE airbnb_data_mart;
