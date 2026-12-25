Data Profiling :-
--------------

1. Check total records

SELECT COUNT(*) 
FROM customer_behavior;
--------------

2. Check all columns

DESCRIBE customer_behavior;
--------------

3. Preview first 10 records

SELECT * FROM customer_behavior LIMIT 10;
--------------

4. Null values check

SELECT
    COUNT(*) AS total_rows,
    SUM(Order_ID IS NULL) AS null_order_id,
    SUM(Customer_ID IS NULL) AS null_customer_id,
    SUM(`Date` IS NULL) AS null_date,
    SUM(Age IS NULL) AS null_age,
    SUM(Gender IS NULL) AS null_gender,
    SUM(City IS NULL) AS null_city,
    SUM(Product_Category IS NULL) AS null_product_category,
    SUM(Unit_Price IS NULL) AS null_unit_price,
    SUM(Quantity IS NULL) AS null_quantity,
    SUM(Discount_Amount IS NULL) AS null_discount,
    SUM(Total_Amount IS NULL) AS null_total_amount,
    SUM(Payment_Method IS NULL) AS null_payment_method,
    SUM(Device_Type IS NULL) AS null_device_type,
    SUM(Session_Duration_Minutes IS NULL) AS null_session_duration,
    SUM(Pages_Viewed IS NULL) AS null_pages_viewed,
    SUM(Is_Returning_Customer IS NULL) AS null_returning_customer,
    SUM(Delivery_Time_Days IS NULL) AS null_delivery_time,
    SUM(Customer_Rating IS NULL) AS null_customer_rating
FROM customer_behavior;
--------------

5. Check duplicate records

SELECT
    Order_ID,
    Customer_ID,
    `Date`,
    Age,
    Gender,
    City,
    Product_Category,
    Unit_Price,
    Quantity,
    Discount_Amount,
    Total_Amount,
    Payment_Method,
    Device_Type,
    Session_Duration_Minutes,
    Pages_Viewed,
    Is_Returning_Customer,
    Delivery_Time_Days,
    Customer_Rating,
    COUNT(*) AS duplicate_count
FROM customer_behavior
GROUP BY
    Order_ID,
    Customer_ID,
    `Date`,
    Age,
    Gender,
    City,
    Product_Category,
    Unit_Price,
    Quantity,
    Discount_Amount,
    Total_Amount,
    Payment_Method,
    Device_Type,
    Session_Duration_Minutes,
    Pages_Viewed,
    Is_Returning_Customer,
    Delivery_Time_Days,
    Customer_Rating
HAVING COUNT(*) > 1;
--------------

6. Blank values check

SELECT
    SUM(TRIM(Order_ID) = '') AS blank_order_id,
    SUM(TRIM(Customer_ID) = '') AS blank_customer_id,
    SUM(TRIM(`Date`) = '') AS blank_date,
    SUM(TRIM(Gender) = '') AS blank_gender,
    SUM(TRIM(City) = '') AS blank_city,
    SUM(TRIM(Product_Category) = '') AS blank_product_category,
    SUM(TRIM(Payment_Method) = '') AS blank_payment_method,
    SUM(TRIM(Device_Type) = '') AS blank_device_type,
    SUM(TRIM(Is_Returning_Customer) = '') AS blank_returning_customer
FROM customer_behavior;
--------------

7. Unique Customer

SELECT COUNT(DISTINCT Customer_ID) AS unique_customers
FROM customer_behavior;
--------------

8. Unique Orders

SELECT COUNT(DISTINCT Order_ID) AS unique_orders
FROM customer_behavior;
--------------

9. Dataset Date Range

SELECT
    MIN(`Date`) AS earliest_date,
    MAX(`Date`) AS latest_date
FROM customer_behavior;
--------------

10. statistical Data Profiling (Age , Total_Amount)

SELECT
    MIN(Age) AS min_age,
    MAX(Age) AS max_age,
    AVG(Age) AS avg_age,
    MIN(Total_Amount) AS min_order_value,
    MAX(Total_Amount) AS max_order_value,
    AVG(Total_Amount) AS avg_order_value
FROM customer_behavior;

WITH ranked_data AS (
    SELECT
        Age,
        Total_Amount,
        ROW_NUMBER() OVER (ORDER BY Age) AS age_rank,
        ROW_NUMBER() OVER (ORDER BY Total_Amount) AS amount_rank,
        COUNT(*) OVER () AS total_rows
    FROM customer_behavior
)

SELECT
    AVG(CASE
        WHEN age_rank IN (
            FLOOR((total_rows + 1) / 2),
            CEIL((total_rows + 1) / 2)
        )
        THEN Age
    END) AS median_age,

    AVG(CASE
        WHEN amount_rank IN (
            FLOOR((total_rows + 1) / 2),
            CEIL((total_rows + 1) / 2)
        )
        THEN Total_Amount
    END) AS median_order_value

FROM ranked_data;
--------------

11. Categorical data profiling ( Gender )

SELECT
    Gender,
    COUNT(*) AS total_records,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_behavior),
        2
    ) AS percentage
FROM customer_behavior
GROUP BY Gender
ORDER BY total_records DESC;
--------------

12. Categorical data profiling ( City ) 

SELECT
    City,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_behavior),
        2
    ) AS percentage
FROM customer_behavior
GROUP BY City
ORDER BY total_orders DESC;
--------------

13. Categorical data profiling ( Gender ) 

SELECT
    Gender,
    COUNT(*) AS total_records
FROM customer_behavior
GROUP BY Gender
ORDER BY total_records DESC;
--------------

14. Categorical data profiling ( Payment_Method ) 

SELECT
    Payment_Method,
    COUNT(*) AS total_records
FROM customer_behavior
GROUP BY Payment_Method
ORDER BY total_records DESC;
--------------

15. Categorical data profiling ( Product_Category ) 

SELECT
    Product_Category,
    COUNT(*) AS total_records
FROM customer_behavior
GROUP BY Product_Category
ORDER BY total_records DESC;
--------------

16.  Categorical data profiling ( Device_Type )

SELECT
    Device_Type,
    COUNT(*) AS total_records
FROM customer_behavior
GROUP BY Device_Type
ORDER BY total_records DESC;
--------------

17.  Categorical data profiling ( Is_Returning_Customer )

SELECT
    Is_Returning_Customer,
    COUNT(*) AS total_records
FROM customer_behavior
GROUP BY Is_Returning_Customer
ORDER BY total_records DESC;
--------------

18. Numerical Data Profiling ( Age )

SELECT
    Age,
    COUNT(*) AS total_records
FROM customer_behavior
GROUP BY Age
ORDER BY Age;
--------------

19. Invalid Age record check

SELECT
    COUNT(*) AS invalid_age_records
FROM customer_behavior
WHERE Age < 18 OR Age > 75;
--------------

20. Invalid Quantity record check

SELECT
    MIN(Quantity) AS min_quantity,
    MAX(Quantity) AS max_quantity,
    AVG(Quantity) AS avg_quantity,
    SUM(CASE WHEN Quantity <= 0 THEN 1 ELSE 0 END) AS invalid_quantity_records
FROM customer_behavior;
--------------

21. Invalid Unit_Price record check 

SELECT
    MIN(Unit_Price) AS min_unit_price,
    MAX(Unit_Price) AS max_unit_price,
    AVG(Unit_Price) AS avg_unit_price,
    SUM(CASE WHEN Unit_Price <= 0 THEN 1 ELSE 0 END) AS invalid_price_records
FROM customer_behavior;
--------------

22. Invalid Discount_Amount record check 

SELECT
    MIN(Discount_Amount) AS min_discount,
    MAX(Discount_Amount) AS max_discount,
    AVG(Discount_Amount) AS avg_discount,
    SUM(
        CASE
            WHEN Discount_Amount < 0 THEN 1
            ELSE 0
        END
    ) AS invalid_discount_records
FROM customer_behavior;
--------------

23. Invalid Total_Amount record check

SELECT
    MIN(Total_Amount) AS min_total_amount,
    MAX(Total_Amount) AS max_total_amount,
    AVG(Total_Amount) AS avg_total_amount,
    SUM(
        CASE
            WHEN Total_Amount <= 0 THEN 1
            ELSE 0
        END
    ) AS invalid_total_records
FROM customer_behavior;
--------------

24. Invalid Session_Duration_Minutes record check

SELECT
    MIN(Session_Duration_Minutes) AS min_session_duration,
    MAX(Session_Duration_Minutes) AS max_session_duration,
    AVG(Session_Duration_Minutes) AS avg_session_duration,
    SUM(CASE
        WHEN Session_Duration_Minutes <= 0 THEN 1
        ELSE 0
    END) AS invalid_session_records
FROM customer_behavior;
--------------

25. Invalid Pages_Viewed record check

SELECT
    MIN(Pages_Viewed) AS min_pages_viewed,
    MAX(Pages_Viewed) AS max_pages_viewed,
    AVG(Pages_Viewed) AS avg_pages_viewed,
    SUM(
        CASE
            WHEN Pages_Viewed <= 0 THEN 1
            ELSE 0
        END
    ) AS invalid_pages_records
FROM customer_behavior;
--------------

26. Invalid Delivery_Time_Days record check

SELECT
    MIN(Delivery_Time_Days) AS min_delivery_days,
    MAX(Delivery_Time_Days) AS max_delivery_days,
    AVG(Delivery_Time_Days) AS avg_delivery_days,
    SUM(
        CASE
            WHEN Delivery_Time_Days <= 0 THEN 1
            ELSE 0
        END
    ) AS invalid_delivery_records
FROM customer_behavior;
--------------

27. Invalid Customer_Rating record check

SELECT
    MIN(Customer_Rating) AS min_rating,
    MAX(Customer_Rating) AS max_rating,
    AVG(Customer_Rating) AS avg_rating,
    SUM(
        CASE
            WHEN Customer_Rating < 1 OR Customer_Rating > 5 THEN 1
            ELSE 0
        END
    ) AS invalid_rating_records
FROM customer_behavior;

