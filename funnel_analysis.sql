SELECT *
FROM funnel_analysis_data;

-- Checking and removing duplicate
WITH duplicates AS (
	SELECT *,
		ROW_NUMBER() OVER(
			PARTITION BY `User ID`, `Event`, Device, `Channel`, `Product Category`, Revenue, Region
            ORDER BY `User ID`
		) AS row_num
	FROM funnel_analysis_data
) 
DELETE
FROM funnel_analysis_data
WHERE `USER ID` IN (
	SELECT `User ID`
    FROM duplicates
    WHERE row_num > 1
);

-- Turn Event Time from text to date format
ALTER TABLE funnel_analysis_data
MODIFY COLUMN `Event Time` DATETIME;

-- Checking for null and empty rows
SELECT * 
FROM funnel_analysis_data
WHERE `User ID` IS NULL OR `User ID` = ''
OR `Event` IS NULL OR `Event` = ''
OR Device IS NULL OR Device = ''
OR Region IS NULL OR Region = ''
OR `Channel` IS NULL OR `Channel` = ''
OR `Product Category` IS NULL OR `Product Category` = ''
OR Revenue IS NULL OR Revenue < 0
OR `Event Time`  IS NULL;

-- Exploratory Data Analysis section
-- 1. which users finish the journey(purchase) and which drop out along the way?
WITH stage_count AS (
	SELECT 
		COUNT(DISTINCT `User ID`) 
	FROM funnel_analysis_data
)
SELECT 
    (SELECT COUNT(DISTINCT `User ID`) FROM funnel_analysis_data WHERE `Event` = 'Browse') - (SELECT COUNT(DISTINCT `User ID`) FROM funnel_analysis_data WHERE `Event` = 'Add to Cart') AS Browse_to_Cart_Dropoff,
    (SELECT COUNT(DISTINCT `User ID`) FROM funnel_analysis_data WHERE `Event` = 'Add to Cart') - (SELECT COUNT(DISTINCT `User ID`) FROM funnel_analysis_data WHERE `Event` = 'Checkout') AS Cart_to_Checkout_Dropoff,
    (SELECT COUNT(DISTINCT `User ID`) FROM funnel_analysis_data WHERE `Event` = 'Checkout') - (SELECT COUNT(DISTINCT `User ID`) FROM funnel_analysis_data WHERE `Event` = 'Purchase') AS Checkout_to_Purchase_Dropoff
FROM stage_count;

SELECT COUNT(DISTINCT `User ID`) AS Total FROM funnel_analysis_data WHERE `Event` = 'Purchase'AND YEAR(`Event Time`) = '2025' GROUP BY YEAR(`Event Time`) ORDER BY Total DESC;

-- 2. Which devices users who actually purchased used?
SELECT DISTINCT
	Device, 
    COUNT(DISTINCT `User ID`) AS number_of_purchases,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM funnel_analysis_data
WHERE `Event` = 'Purchase'
GROUP BY Device
ORDER BY Total_Revenue DESC;

-- 3. Peak period for purchases?
SELECT
    COUNT(DISTINCT `User ID`) AS number_of_purchases,
    ROUND(SUM(Revenue)) AS Total_Revenue,
    MONTHNAME(`Event Time`) AS peak_month,
    YEAR(`Event Time`) AS peak_year,
    HOUR(`Event Time`) AS peak_hour
FROM funnel_analysis_data
WHERE `Event` = 'Purchase'
GROUP BY peak_month, peak_year, peak_hour
ORDER BY Total_Revenue DESC;

-- 4. Which category is the most purchased?
SELECT 
	`Product Category`,
    COUNT(DISTINCT `User ID`) AS number_of_purchases,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM funnel_analysis_data
WHERE `Event` = 'Purchase'
GROUP BY `Product Category`
ORDER BY Total_Revenue DESC;

-- 5. which region generates the most revenue
SELECT 
	Region,
    COUNT(DISTINCT `User ID`) AS number_of_purchases,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM funnel_analysis_data
WHERE `Event` = 'Purchase'
GROUP BY Region
ORDER BY Total_Revenue DESC;

-- 6. Which channel is the biggest revenue driver?
SELECT 
	`Channel`, 
    COUNT(DISTINCT `User ID`) AS Total_of_Purchases,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM funnel_analysis_data
WHERE `Event` = 'purchase'
GROUP BY `Channel`
ORDER BY Total_Revenue DESC;

-- 7. Conversion rate per Category
WITH Browse_Count AS (
	SELECT
		`Product Category`,
		COUNT(DISTINCT `User ID`) AS Browsers
	FROM funnel_analysis_data
    WHERE `Event` = 'Browse'
    GROUP BY `Product Category`
),
Purchase_Count AS (
	SELECT 
		`Product Category`,
		COUNT(DISTINCT `User ID`) AS Purchasers
	FROM funnel_analysis_data
    WHERE `Event` = 'Purchase'
    GROUP BY `Product Category`
)
SELECT 
	b.`Product Category`,
	ROUND((p.Purchasers / b.Browsers)) * 100 AS Conversion_Rate
FROM Browse_Count b
JOIN Purchase_Count p ON b.`Product Category` = p.`Product Category`
ORDER BY Conversion_Rate DESC;