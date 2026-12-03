-- ===== STEP 1: DATABASE SETUP =====

DROP TABLE IF EXISTS AB_NYC_2019;

-- ===== CHECKING DATASET =====

SELECT COUNT(*) AS Total_Listings
FROM AB_NYC_2019;

-- ===== STEP 1: DATASET VERIFICATION =====

SELECT COUNT(*) AS Total_Listings
FROM AB_NYC_2019;

-- ===== STEP 2: CHECKING COLUMN NAMES =====

PRAGMA table_info(AB_NYC_2019);

-- ===== STEP 2: CHECK ACTUAL COLUMN NAMES =====

PRAGMA table_info(AB_NYC_2019);

-- ===== STEP 3: DISPLAY SAMPLE RECORDS =====

SELECT *
FROM AB_NYC_2019
LIMIT 10;

-- ===== STEP 4: CHECK MISSING VALUES =====

SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN name IS NULL THEN 1 ELSE 0 END) AS Missing_Name,
    SUM(CASE WHEN host_name IS NULL THEN 1 ELSE 0 END) AS Missing_Host_Name,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS Missing_Price,
    SUM(CASE WHEN neighbourhood IS NULL THEN 1 ELSE 0 END) AS Missing_Neighbourhood
FROM AB_NYC_2019;

-- ===== STEP 5: PRICE ANALYSIS =====

-- QUESTION 1: WHAT IS THE OVERALL PRICE RANGE?

SELECT
    COUNT(price) AS Total_Properties,
    ROUND(AVG(price), 2) AS Average_Price,
    MIN(price) AS Minimum_Price,
    MAX(price) AS Maximum_Price
FROM AB_NYC_2019;

-- ===== STEP 6: ROOM TYPE ANALYSIS =====

-- QUESTION: WHICH ROOM TYPE IS MOST POPULAR?

SELECT
    room_type,
    COUNT(*) AS Total_Properties,
    ROUND(AVG(price), 2) AS Average_Price
FROM AB_NYC_2019
GROUP BY room_type
ORDER BY Total_Properties DESC;

-- ===== STEP 7: NEIGHBOURHOOD ANALYSIS =====

-- QUESTION: WHICH NEIGHBOURHOODS HAVE THE MOST AIRBNB LISTINGS?

SELECT
    neighbourhood,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(price), 2) AS Average_Price
FROM AB_NYC_2019
GROUP BY neighbourhood
ORDER BY Total_Listings DESC
LIMIT 10;

-- ===== STEP 8: NEIGHBOURHOOD GROUP ANALYSIS =====

-- QUESTION: WHICH NEIGHBOURHOOD GROUP HAS THE MOST LISTINGS?

SELECT
    neighbourhood_group,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(price), 2) AS Average_Price,
    MIN(price) AS Minimum_Price,
    MAX(price) AS Maximum_Price
FROM AB_NYC_2019
GROUP BY neighbourhood_group
ORDER BY Total_Listings DESC;

-- ===== STEP 9: HOST ANALYSIS =====

-- QUESTION: WHO ARE THE TOP 10 HOSTS
-- WITH THE HIGHEST NUMBER OF LISTINGS?

SELECT
    host_id,
    host_name,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(price), 2) AS Average_Price
FROM AB_NYC_2019
GROUP BY host_id, host_name
ORDER BY Total_Listings DESC
LIMIT 10;

-- ===== STEP 10: PRICE COMPARISON ANALYSIS =====

-- QUESTION: HOW DOES AIRBNB PRICING DIFFER
-- ACROSS ROOM TYPES AND NEIGHBOURHOOD GROUPS?

SELECT
    neighbourhood_group,
    room_type,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(price), 2) AS Average_Price,
    MIN(price) AS Minimum_Price,
    MAX(price) AS Maximum_Price
FROM AB_NYC_2019
GROUP BY neighbourhood_group, room_type
ORDER BY Average_Price DESC;

-- ===== STEP 11: REVIEWS AND AVAILABILITY ANALYSIS =====

-- QUESTION: WHICH LISTINGS RECEIVE MORE REVIEWS
-- AND HOW DOES THEIR AVAILABILITY DIFFER?

SELECT
    room_type,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(number_of_reviews), 2) AS Average_Reviews,
    ROUND(AVG(reviews_per_month), 2) AS Monthly_Reviews,
    ROUND(AVG(availability_365), 2) AS Average_Availability
FROM AB_NYC_2019
GROUP BY room_type
ORDER BY Average_Reviews DESC;

-- ===== STEP 12: MINIMUM NIGHT ANALYSIS =====

-- QUESTION: HOW DO MINIMUM NIGHT REQUIREMENTS
-- DIFFER ACROSS ROOM TYPES?

SELECT
    room_type,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(minimum_nights), 2) AS Average_Minimum_Nights,
    MIN(minimum_nights) AS Lowest_Minimum_Nights,
    MAX(minimum_nights) AS Highest_Minimum_Nights
FROM AB_NYC_2019
GROUP BY room_type
ORDER BY Average_Minimum_Nights DESC;

-- ===== STEP 13: PRICE CATEGORY ANALYSIS =====

-- QUESTION: HOW ARE AIRBNB LISTINGS DISTRIBUTED
-- ACROSS DIFFERENT PRICE CATEGORIES?

SELECT
    CASE
        WHEN price < 50 THEN 'Budget'
        WHEN price BETWEEN 50 AND 150 THEN 'Moderate'
        WHEN price BETWEEN 151 AND 300 THEN 'Premium'
        ELSE 'Luxury'
    END AS Price_Category,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(price), 2) AS Average_Price
FROM AB_NYC_2019
GROUP BY Price_Category
ORDER BY Average_Price;

-- ===== STEP 14: NEIGHBOURHOOD PRICE RANKING =====

-- QUESTION: WHICH NEIGHBOURHOODS HAVE THE
-- HIGHEST AVERAGE AIRBNB PRICES?

SELECT
    neighbourhood,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(price), 2) AS Average_Price
FROM AB_NYC_2019
WHERE price > 0
GROUP BY neighbourhood
HAVING COUNT(*) >= 10
ORDER BY Average_Price DESC
LIMIT 10;

-- ===== STEP 15: AVAILABILITY ANALYSIS =====

-- QUESTION: WHICH NEIGHBOURHOOD GROUP HAS
-- THE HIGHEST AIRBNB PROPERTY AVAILABILITY?

SELECT
    neighbourhood_group,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(availability_365), 2) AS Average_Availability,
    MIN(availability_365) AS Minimum_Availability,
    MAX(availability_365) AS Maximum_Availability
FROM AB_NYC_2019
GROUP BY neighbourhood_group
ORDER BY Average_Availability DESC;

-- ===== STEP 16: REVIEW PERFORMANCE ANALYSIS =====

-- QUESTION: WHICH NEIGHBOURHOOD GROUP RECEIVES
-- THE HIGHEST NUMBER OF CUSTOMER REVIEWS?

SELECT
    neighbourhood_group,
    COUNT(*) AS Total_Listings,
    SUM(number_of_reviews) AS Total_Reviews,
    ROUND(AVG(number_of_reviews), 2) AS Average_Reviews,
    ROUND(AVG(reviews_per_month), 2) AS Monthly_Reviews
FROM AB_NYC_2019
GROUP BY neighbourhood_group
ORDER BY Total_Reviews DESC;
-- ===== STEP 17: PRICE OUTLIER ANALYSIS =====

-- QUESTION: ARE THERE ANY AIRBNB LISTINGS
-- WITH UNUSUALLY HIGH OR ZERO PRICES?

SELECT
    COUNT(*) AS Total_Listings,
    SUM(CASE WHEN price = 0 THEN 1 ELSE 0 END) AS Zero_Price_Listings,
    SUM(CASE WHEN price > 500 THEN 1 ELSE 0 END) AS High_Price_Listings,
    ROUND(AVG(price), 2) AS Average_Price,
    MAX(price) AS Highest_Price
FROM AB_NYC_2019;

-- ===== STEP 18: ROOM TYPE DISTRIBUTION BY NEIGHBOURHOOD GROUP =====

-- QUESTION: WHICH ROOM TYPES ARE MOST COMMON
-- IN EACH NEIGHBOURHOOD GROUP?

SELECT
    neighbourhood_group,
    room_type,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(price), 2) AS Average_Price
FROM AB_NYC_2019
GROUP BY neighbourhood_group, room_type
ORDER BY neighbourhood_group, Total_Listings DESC;

-- ===== STEP 19: LISTINGS BY AVAILABILITY CATEGORY =====

-- QUESTION: HOW MANY LISTINGS HAVE LOW, MEDIUM,
-- OR HIGH AVAILABILITY THROUGHOUT THE YEAR?

SELECT
    CASE
        WHEN availability_365 <= 30 THEN 'Low Availability'
        WHEN availability_365 <= 180 THEN 'Medium Availability'
        ELSE 'High Availability'
    END AS Availability_Category,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(price), 2) AS Average_Price
FROM AB_NYC_2019
GROUP BY Availability_Category
ORDER BY Total_Listings DESC;

-- ===== STEP 20: REVIEW STATUS ANALYSIS =====

-- QUESTION: HOW DO LISTINGS WITH REVIEWS
-- COMPARE WITH LISTINGS THAT HAVE NO REVIEWS?

SELECT
    CASE
        WHEN number_of_reviews = 0 THEN 'No Reviews'
        ELSE 'Has Reviews'
    END AS Review_Status,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(price), 2) AS Average_Price,
    ROUND(AVG(availability_365), 2) AS Average_Availability,
    ROUND(AVG(number_of_reviews), 2) AS Average_Reviews
FROM AB_NYC_2019
GROUP BY Review_Status;

-- ===== STEP 21: TOP 10 HOSTS BY TOTAL REVIEWS =====

-- QUESTION: WHICH HOSTS HAVE RECEIVED THE
-- HIGHEST NUMBER OF CUSTOMER REVIEWS?

SELECT
    host_id,
    host_name,
    COUNT(*) AS Total_Listings,
    SUM(number_of_reviews) AS Total_Reviews,
    ROUND(AVG(price), 2) AS Average_Price
FROM AB_NYC_2019
GROUP BY host_id, host_name
ORDER BY Total_Reviews DESC
LIMIT 10;

-- ===== STEP 22: LONG MINIMUM STAY ANALYSIS =====

-- QUESTION: HOW MANY LISTINGS REQUIRE
-- GUESTS TO BOOK FOR MORE THAN 30 NIGHTS?

SELECT
    CASE
        WHEN minimum_nights <= 7 THEN '1–7 Nights'
        WHEN minimum_nights <= 30 THEN '8–30 Nights'
        ELSE 'Above 30 Nights'
    END AS Stay_Category,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(price), 2) AS Average_Price,
    ROUND(AVG(number_of_reviews), 2) AS Average_Reviews
FROM AB_NYC_2019
GROUP BY Stay_Category
ORDER BY Total_Listings DESC;

-- ===== STEP 23: PRICE CATEGORY BY NEIGHBOURHOOD GROUP =====

-- QUESTION: HOW ARE DIFFERENT PRICE CATEGORIES
-- DISTRIBUTED ACROSS THE FIVE BOROUGHS?

SELECT
    neighbourhood_group,
    CASE
        WHEN price < 50 THEN 'Budget'
        WHEN price <= 150 THEN 'Moderate'
        WHEN price <= 300 THEN 'Premium'
        ELSE 'Luxury'
    END AS Price_Category,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(price), 2) AS Average_Price
FROM AB_NYC_2019
WHERE price > 0
GROUP BY neighbourhood_group, Price_Category
ORDER BY neighbourhood_group, Total_Listings DESC;

-- ===== STEP 24: CREATE NEIGHBOURHOOD SUMMARY TABLE =====

-- QUESTION: CAN WE CREATE A SUMMARY OF LISTINGS
-- FOR EACH NEIGHBOURHOOD?

DROP TABLE IF EXISTS Neighbourhood_Summary;

CREATE TABLE Neighbourhood_Summary AS
SELECT
    neighbourhood AS Neighbourhood,
    neighbourhood_group AS Borough,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(price), 2) AS Average_Price,
    ROUND(AVG(number_of_reviews), 2) AS Average_Reviews
FROM AB_NYC_2019
GROUP BY neighbourhood, neighbourhood_group;

-- ===== STEP 25: JOIN LISTINGS WITH NEIGHBOURHOOD SUMMARY =====

-- QUESTION: HOW DOES EACH LISTING COMPARE
-- WITH ITS NEIGHBOURHOOD'S OVERALL PERFORMANCE?

SELECT
    A.id AS Listing_ID,
    A.name AS Listing_Name,
    A.neighbourhood AS Neighbourhood,
    A.neighbourhood_group AS Borough,
    A.room_type AS Room_Type,
    A.price AS Listing_Price,
    N.Total_Listings AS Neighbourhood_Total_Listings,
    N.Average_Price AS Neighbourhood_Average_Price,
    N.Average_Reviews AS Neighbourhood_Average_Reviews
FROM AB_NYC_2019 AS A
INNER JOIN Neighbourhood_Summary AS N
    ON A.neighbourhood = N.Neighbourhood
    AND A.neighbourhood_group = N.Borough
LIMIT 20;
