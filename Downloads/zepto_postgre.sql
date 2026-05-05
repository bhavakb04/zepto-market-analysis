CREATE TABLE zepto (
sku_id SERIAL PRIMARY KEY,
category VARCHAR(100),
name VARCHAR(100),
mrp NUMERIC(8,2),
discountpercent NUMERIC(5,2),
availablequantity INTEGER,
discountedsellingprice NUMERIC(8,2),
weightingms INTEGER,
outofstock BOOLEAN,
quantity INTEGER
);
SELECT * FROM zepto;

-- product name present multiple times
SELECT name, COUNT(sku_id) AS "Number of SKUs"
FROM zepto
GROUP BY name
HAVING COUNT(sku_id) >1
ORDER BY COUNT(sku_id) DESC;

-- convert PAISE to RUPEE
UPDATE zepto
SET mrp = mrp/100,
discountedsellingprice = discountedsellingprice/100;

-- Find the top 10 best value products based on discount percentage
SELECT name, mrp, discountpercent
FROM zepto
ORDER BY discountpercent DESC
LIMIT 10;

-- Products with high mrp but out of stock
SELECT DISTINCT name, mrp
FROM ZEPTO
WHERE outofstock = TRUE AND mrp > 200
ORDER BY mrp DESC;

-- Calculate estimated revenue for each category
SELECT category,
SUM(discountedsellingprice*availablequantity) AS Total_revenue
FROM zepto
GROUP BY category
ORDER BY Total_revenue DESC;

-- Find all the products above 500 rupee and discount is less than 10%
SELECT *
FROM zepto
WHERE mrp > 500 AND discountpercent<10
ORDER BY mrp DESC;

-- Identify the top 5 categoriesoffering the highest average discount percentage
SELECT category,
ROUND(AVG(discountpercent)) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

-- Find price per gram for products above 100g and sort by best values
SELECT name, mrp, discountedsellingprice, weightingms,
ROUND((discountedsellingprice/weightingms),2) AS price_per_gram
FROM zepto
WHERE weightingms>=100
ORDER BY weightingms DESC;

-- Group the products into categories like low,medium, and bulk
SELECT DISTINCT name, weightingms,
CASE WHEN weightingms < 1000 THEN 'LOW'
	 WHEN weightingms < 5000 THEN 'MEDIUM'
	 ELSE 'BULK'
	 END AS weight_category
	 FROM zepto;

-- Total inventory weight per category
SELECT category, SUM(weightingms*availablequantity) AS total_weight_kg
FROM zepto
GROUP BY category
ORDER BY total_weight_kg DESC;

-- Dashboard
SELECT category,
COUNT(DISTINCT name) AS total_products,
SUM(availablequantity) AS total_unit,
SUM(weightingms*availablequantity)/1000 AS total_weight_kg,
ROUND(AVG(mrp)) AS avg_price,
ROUND(AVG(discountpercent)) AS avg_discount,
SUM(discountedsellingprice*availablequantity) AS estimated_revenue
FROM zepto
GROUP BY category
ORDER BY total_weight_kg DESC;