-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [X] Creates a new database with an appropriate name
--   [X] Connects to the database after creating it
--   [X] Creates a new table with an appropriate name
--   [X] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [X] The table has a primary key column with unique, auto-generated, and sequential values
--   [X] The table has at least 5 additional columns beyond the primary key
--   [X] The table has at least 3 different data types used
--   [X] The table has at least one `NOT NULL` constraint
--   [X] The table has at least one `DEFAULT` value
--   [X] The table has at least one `UNIQUE` constraint
--   [X] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================

DROP DATABASE IF EXISTS playlist_db;

CREATE DATABASE playlist_db;

\c playlist_db


-- ============================================================
-- Step 2: Create the table
-- ============================================================

CREATE TABLE playlist (
    song_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    artist TEXT NOT NULL,
    genre TEXT NOT NULL,
    year INT NOT NULL, 
    duration_seconds INT NOT NULL,
    streams INT NOT NULL DEFAULT 0,
    UNIQUE(title, artist)
);


-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================

INSERT INTO playlist 
(title, artist, genre, year, duration_seconds, streams) 
VALUES
('Tempestissimo', 't+pazolite', 'EDM', 2020, 138, 3336997),
('WYSI (When You See It)', 'Camellia', 'EDM', 2021, 201, 547552),
('Sound Chimera', 'Laur', 'EDM', 2018, 309, 1857077),
('Kisaragi Station', 'x0o0x', 'Vocaloid', 2020, 134, 26462709),
('weathergirl', 'FLAVOR FOLEY', 'Vocaloid', 2024, 261, 11036525),
('Absence', 'Rio Romeo', 'Pop', 2022, 151, 1285484),
('Promise', 'Laufey', 'Pop', 2023, 238, 14763346),
('Blackfire Backfire', 'Camellia', 'EDM', 2025, 299, 52207),
('GOD', 'log()', 'EDM', 2025, 342, 65910),
('Love Like You', 'Rebecca Sugar', 'Pop', 2016, 144, 71524737); 