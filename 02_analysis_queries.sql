-- ============================================================
-- Swiggy Sales Analysis | Step 2: business questions in SQL
-- Run after 01_create_and_clean.sql. Table used: swiggy
-- "Sales" = SUM(price_inr) of dish listings (menu-price sales).
-- Window functions (Q7) need MySQL 8+, PostgreSQL or SQLite 3.25+.
-- ============================================================

-- Q1. Headline KPIs
SELECT ROUND(SUM(price_inr), 2)  AS total_sales,
       COUNT(*)                  AS dish_records,
       ROUND(AVG(price_inr), 2)  AS avg_dish_price,
       ROUND(AVG(rating), 2)     AS avg_rating,
       SUM(rating_count)         AS total_rating_count,
       COUNT(DISTINCT restaurant_name) AS restaurants,
       COUNT(DISTINCT city)      AS cities
FROM swiggy;

-- Q2. Sales by state, with share of total
SELECT state,
       ROUND(SUM(price_inr), 0) AS sales,
       COUNT(*)                 AS records,
       ROUND(AVG(price_inr), 1) AS avg_price,
       ROUND(100.0 * SUM(price_inr) / (SELECT SUM(price_inr) FROM swiggy), 2) AS pct_of_sales
FROM swiggy
GROUP BY state
ORDER BY sales DESC;

-- Q3. Monthly sales and sales per day (fair across month lengths)
SELECT month,
       ROUND(SUM(price_inr), 0)   AS sales,
       COUNT(DISTINCT order_date) AS days_in_data,
       ROUND(SUM(price_inr) / COUNT(DISTINCT order_date), 0) AS sales_per_day
FROM swiggy
GROUP BY month
ORDER BY MIN(week);

-- Q4. Quarterly sales, normalised per month (Q3 only has Jul and Aug)
SELECT quarter,
       ROUND(SUM(price_inr), 0) AS sales,
       COUNT(DISTINCT month)    AS months_in_data,
       ROUND(SUM(price_inr) / COUNT(DISTINCT month), 0) AS sales_per_month
FROM swiggy
GROUP BY quarter
ORDER BY quarter;

-- Q5. Veg vs Non-Veg
SELECT food_type,
       ROUND(SUM(price_inr), 0) AS sales,
       COUNT(*)                 AS records,
       ROUND(AVG(price_inr), 1) AS avg_price,
       ROUND(AVG(rating), 2)    AS avg_rating,
       ROUND(100.0 * SUM(price_inr) / (SELECT SUM(price_inr) FROM swiggy), 1) AS pct_of_sales
FROM swiggy
GROUP BY food_type;

-- Q6. Day-of-week sales
SELECT day, ROUND(SUM(price_inr), 0) AS sales, COUNT(*) AS records
FROM swiggy
GROUP BY day
ORDER BY sales DESC;

-- Q7. Top 10 restaurants with cumulative share (window function)
WITH r AS (
    SELECT restaurant_name, SUM(price_inr) AS sales
    FROM swiggy
    GROUP BY restaurant_name
)
SELECT restaurant_name,
       ROUND(sales, 0) AS sales,
       ROUND(100.0 * SUM(sales) OVER (ORDER BY sales DESC) / SUM(sales) OVER (), 1) AS cumulative_pct
FROM r
ORDER BY sales DESC
LIMIT 10;

-- Q8. Price-band analysis
SELECT CASE WHEN price_inr <= 100  THEN '1: up to 100'
            WHEN price_inr <= 200  THEN '2: 101-200'
            WHEN price_inr <= 300  THEN '3: 201-300'
            WHEN price_inr <= 500  THEN '4: 301-500'
            WHEN price_inr <= 1000 THEN '5: 501-1000'
            ELSE '6: above 1000' END AS price_band,
       COUNT(*)                 AS records,
       ROUND(SUM(price_inr), 0) AS sales,
       ROUND(AVG(rating), 2)    AS avg_rating
FROM swiggy
GROUP BY price_band
ORDER BY price_band;

-- Q9. Best-rated restaurants (at least 100 records and 1,000 ratings)
SELECT restaurant_name, COUNT(*) AS records,
       ROUND(AVG(rating), 2) AS avg_rating, SUM(rating_count) AS rating_count
FROM swiggy
GROUP BY restaurant_name
HAVING COUNT(*) >= 100 AND SUM(rating_count) >= 1000
ORDER BY avg_rating DESC
LIMIT 10;

-- Q10. Most-rated dishes (popularity proxy)
SELECT dish_name, SUM(rating_count) AS rating_count, ROUND(AVG(price_inr), 0) AS avg_price
FROM swiggy
GROUP BY dish_name
ORDER BY rating_count DESC
LIMIT 10;

-- Q11. Records without any ratings (data-quality insight)
SELECT ROUND(100.0 * SUM(CASE WHEN rating_count = 0 THEN 1 ELSE 0 END) / COUNT(*), 1) AS pct_unrated_records
FROM swiggy;
