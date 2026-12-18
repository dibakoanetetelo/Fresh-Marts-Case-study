
---FRESH MARTS TRANSACTIONS DATASET ANALYSIS

-- Running the first 100 lines of the table
SELECT*
FROM freshmarts.default.transactions
LIMIT 100;

SELECT COUNT(*)
FROM freshmarts.default.transactions;

--Checking the number of unique transaction IDs
SELECT COUNT(DISTINCT transaction_id)
FROM freshmarts.default.transactions;

--Checking if we have nulls
SELECT*
FROM freshmarts.default.transactions
WHERE store_id IS NULL;

SELECT CASE WHEN customer_id IS NULL THEN 'Not_loyal_member'
ELSE customer_id
END AS customer_id_cleaned
FROM freshmarts.default.transactions;

SELECT COUNT(customer_id) AS None_null_count
FROM freshmarts.default.transactions;

--Counting number of stores
SELECT COUNT(DISTINCT store_id)
FROM freshmarts.default.transactions;

--Checking the start date and end date
SELECT MIN(transaction_date) AS start_dt,
Max(transaction_date) AS end_dt
FROM freshmarts.default.transactions;

--Counting how many people are using different payment methods
SELECT payment_method,
COUNT(*)
FROM freshmarts.default.transactions
GROUP BY payment_method;

--Finding the avg of the basket value
SELECT AVG(basket_value_zar) AS avg_basket_value
FROM freshmarts.default.transactions;

SELECT AVG(num_items) AS avg_basket_items_value
FROM freshmarts.default.transactions;

---FRESH MARTS STORES DATASET ANALYSIS

--checking first 100 lines
SELECT*
FROM freshmarts.default.stores
LIMIT 100;

SELECT COUNT(*)
FROM freshmarts.default.stores;

--Checking which provinces our shops are in
SELECT DISTINCT province
FROM freshmarts.default.stores;

SELECT province,
COUNT(*) AS number_of_stores
FROM freshmarts.default.stores
GROUP BY province
ORDER BY number_of_stores DESC;

--Checking oldest and newest store
SELECT MIN(opened_year) AS oldest_store,
MAX(opened_year) AS newest_store
FROM freshmarts.default.stores;

SELECT store_name,
province,
opened_year
FROM freshmarts.default.stores
ORDER BY opened_year ASC
LIMIT 10;

--Checking number of stores by format
SELECT store_format,
 COUNT(store_format) AS number_of_stores
FROM freshmarts.default.stores
GROUP BY store_format;

--Checking stores with nearby competitors
SELECT has_nearby_competitor,
COUNT(*) AS number_of_stores
FROM freshmarts.default.stores
GROUP BY has_nearby_competitor;

--Checking who manages the most stores
SELECT region_manager,
COUNT(*) AS number_of_stores
FROM freshmarts.default.stores
GROUP BY region_manager
ORDER BY number_of_stores DESC;

---FRESH MARTS STOCKOUT DATASET ANALYSIS

--Running first 100 lines of table
SELECT*
FROM freshmarts.default.stockouts
LIMIT 100;

SELECT COUNT(*)
FROM freshmarts.default.stockouts;

--Checking number of category
SELECT COUNT (DISTINCT category) AS num_categories
FROM freshmarts.default.stockouts;

--what are the categories?
SELECT DISTINCT category
FROM freshmarts.default.stockouts;

--Checking hours without/with stock
SELECT MIN(duration_hours) AS min_duration,
MAX(duration_hours) AS max_duration,
AVG(duration_hours) AS avg_duration
FROM freshmarts.default.stockouts;

--Checking nulls
SELECT*
FROM freshmarts.default.stockouts
WHERE stockout_id IS NULL
   OR store_id IS NULL
   OR date IS NULL
   OR category IS NULL
   OR duration_hours IS NULL
   OR note IS NULL;

   --Checking number of stores
   SELECT COUNT (DISTINCT store_id) AS no_of_stores
   FROM freshmarts.default.stockouts;

--Longest stockouts
SELECT*
FROM freshmarts.default.stockouts
ORDER BY duration_hours DESC
LIMIT 10;

--FRESH MARTS FINAL ANALYSIS

--FINAL BIG CODE
SELECT
t.transaction_id,
t.store_id,
s.store_name,
s.province,
s.store_format,
s.region_manager,
t.transaction_date,
t.day_of_week,
t.customer_id,
t.is_loyalty_member,
t.num_items,
t.basket_value_zar,
t.payment_method,
CASE WHEN t.num_items<= 10 THEN 'Small basket(1-10)'
WHEN t.num_items <= 25 THEN 'Medium basket(11-25)'
ELSE 'Large basket (26+)'
END AS basket_size,
CASE WHEN t.basket_value_zar<300 THEN 'Low value(<R300)'
WHEN t.basket_value_zar<600 THEN 'Medium value(R300-R599)'
ELSE 'High value(R600+)'
END AS basket_value_tier,
CASE WHEN t.is_loyalty_member = 'Yes' THEN 'loyalty Member'
ELSE 'Non-loyalty/Guest'
END AS Loyalty_segment,
CASE WHEN t.customer_id IS NULL THEN 'Guest(no ID)'
ELSE 'Known Customer'
END AS customer_type,
CASE WHEN t.day_of_week IN('Saturday','Sunday') THEN 'Weekend'
ELSE 'Weekday'
END AS day_type,
DATE_TRUNC('month',t.transaction_date) AS sales_month,
MONTH(t.transaction_date) AS sales_month_num,
QUARTER(t.transaction_date) AS sales_quater,
CASE WHEN QUARTER(t.transaction_date)=1 THEN '01'
WHEN QUARTER(t.transaction_date)=2 THEN '02'
WHEN QUARTER(t.transaction_date)=3 THEN '03'
ELSE '04'
END AS quarter_label,
CASE WHEN t.payment_method IN('Card','Mobile') THEN 'Digital payment'
ELSE 'Cash payment'
END AS payment_group,
CASE WHEN s.opened_year<2015 THEN 'Old store(before 2015)'
WHEN s.opened_year<2020 THEN 'Mid-Age store(2015-2019)'
ELSE 'New store(2020+0)'
END AS store_age,
CASE WHEN s.has_nearby_competitor= 'Yes' THEN'has competitor'
ELSE 'no competitor'
END AS competitor_status,
CASE WHEN s.floor_area_sqm<700 THEN 'Small store'
WHEN s.floor_area_sqm<1500 THEN 'Medium store'
ELSE 'Large store'
END AS store_size,
CASE WHEN so.stockout_id IS NOT NULL THEN 'Yes stockout that day'
ELSE 'No stockout that day'
END AS had_stockout_that_day,
COALESCE(so.duration_hours,0) AS stockout_hours_that_day,
COALESCE(so.category,'No stockout') AS stockout_category_that_day
FROM freshmarts.default.transactions t LEFT JOIN freshmarts.default.stores s ON t.store_id=s.store_id LEFT JOIN freshmarts.default.stockouts so ON t.store_id=so.store_id AND t.transaction_date=so. date;




