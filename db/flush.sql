-- WARNING: This will delete ALL data in bookmycar_db.
-- Run this only on your local/dev database.

USE bookmycar_db;

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE bookings;
TRUNCATE TABLE booking_requests;

TRUNCATE TABLE cars;
TRUNCATE TABLE customers;
TRUNCATE TABLE hosts;

TRUNCATE TABLE packages;
TRUNCATE TABLE fuel_types;

TRUNCATE TABLE models;
TRUNCATE TABLE brands;
TRUNCATE TABLE categories;

TRUNCATE TABLE area;
TRUNCATE TABLE cities;

TRUNCATE TABLE users;
TRUNCATE TABLE roles;

SET FOREIGN_KEY_CHECKS = 1;

