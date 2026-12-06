-- ============================================================
-- Swiggy Sales Analysis | Step 1: create table, load, clean
-- Works on MySQL 8+, PostgreSQL and SQLite (ANSI SQL).
-- ============================================================

-- 1. Raw table (one row = one dish listing)
CREATE TABLE swiggy_raw (
    state            VARCHAR(50),
    city             VARCHAR(50),
    order_date       VARCHAR(40),     -- text such as 'Sunday, June 29, 2025'
    day              VARCHAR(3),
    quarter          VARCHAR(2),
    week             INT,
    restaurant_name  VARCHAR(150),
    location         VARCHAR(150),
    category         VARCHAR(150),
    dish_name        VARCHAR(250),
    food_type        VARCHAR(10),
    price_inr        DECIMAL(10,2),
    rating           DECIMAL(3,1),
    rating_count     INT,
    month            VARCHAR(3)
);

-- 2. Load data/raw/swiggy_data.csv (use ONE of these, skip the header row)
--    MySQL:
--      LOAD DATA LOCAL INFILE 'data/raw/swiggy_data.csv' INTO TABLE swiggy_raw
--      FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;
--    PostgreSQL:
--      \copy swiggy_raw FROM 'data/raw/swiggy_data.csv' WITH (FORMAT csv, HEADER true);
--    SQLite:
--      .mode csv
--      .import --skip 1 data/raw/swiggy_data.csv swiggy_raw
--    Or use the import wizard in MySQL Workbench / pgAdmin / DBeaver.

-- 3. Data-quality checks
SELECT COUNT(*) AS total_rows FROM swiggy_raw;                          -- expect 197430

SELECT SUM(CASE WHEN state IS NULL OR city IS NULL OR restaurant_name IS NULL
                 OR dish_name IS NULL OR price_inr IS NULL OR rating IS NULL THEN 1 ELSE 0 END) AS rows_with_nulls
FROM swiggy_raw;                                                         -- expect 0

SELECT COUNT(*) AS duplicate_rows FROM (
    SELECT 1 FROM swiggy_raw
    GROUP BY state, city, order_date, day, quarter, week, restaurant_name, location,
             category, dish_name, food_type, price_inr, rating, rating_count, month
    HAVING COUNT(*) > 1
) d;                                                                     -- groups of duplicates

SELECT MIN(price_inr) AS min_price, MAX(price_inr) AS max_price,
       MIN(rating) AS min_rating, MAX(rating) AS max_rating
FROM swiggy_raw;

-- 4. Clean table: remove exact duplicate rows
CREATE TABLE swiggy AS
SELECT DISTINCT * FROM swiggy_raw;

SELECT COUNT(*) AS clean_rows FROM swiggy;                              -- expect 197404
