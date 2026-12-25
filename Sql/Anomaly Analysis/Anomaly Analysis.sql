Anomaly Analysis
-----------------

1. Total_Amount = ( Unit_Price × Quantity − Discount_Amount ) validation check

SELECT
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN ABS(
                Total_Amount -
                (Unit_Price * Quantity - Discount_Amount)
            ) > 0.01
            THEN 1
            ELSE 0
        END
    ) AS mismatched_amount_records
FROM customer_behavior;
--------------

2. Discount_Amount > ( Unit_Price * Quantity ) validation check

SELECT
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN Discount_Amount > (Unit_Price * Quantity)
            THEN 1
            ELSE 0
        END
    ) AS invalid_discount_records
FROM customer_behavior;
--------------

3.  Customer_Rating Behaviour

SELECT
    Customer_Rating,
    COUNT(*) AS rating_count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_behavior),
        2
    ) AS rating_percentage
FROM customer_behavior
GROUP BY Customer_Rating
ORDER BY Customer_Rating;
--------------

4. Date Validity Check 

SELECT
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN STR_TO_DATE(`Date`, '%Y-%m-%d') IS NULL
            THEN 1
            ELSE 0
        END
    ) AS invalid_date_records
FROM customer_behavior;
--------------

5. Unit Price ( Category-wise Analysis )

SELECT
    Product_Category,
    MIN(Unit_Price) AS min_price,
    MAX(Unit_Price) AS max_price,
    ROUND(AVG(Unit_Price), 2) AS avg_price
FROM customer_behavior
GROUP BY Product_Category
ORDER BY max_price DESC;
--------------

6. Highest Unit_Price Records 

SELECT
    Order_ID,
    Product_Category,
    Unit_Price,
    Quantity,
    Discount_Amount,
    Total_Amount
FROM customer_behavior
ORDER BY Unit_Price DESC
LIMIT 10;
--------------

7. Highest Discounts Records 

SELECT
    Order_ID,
    Product_Category,
    Unit_Price,
    Quantity,
    Discount_Amount,
    Total_Amount
FROM customer_behavior
ORDER BY Discount_Amount DESC
LIMIT 10;
--------------

8. Top 10 Discount Percentages

SELECT
    Order_ID,
    Product_Category,
    Unit_Price,
    Quantity,
    Discount_Amount,
    ROUND(
        (Discount_Amount / (Unit_Price * Quantity)) * 100,
        2
    ) AS discount_percentage
FROM customer_behavior
ORDER BY discount_percentage DESC
LIMIT 10;
--------------

9. Discount Percentage Distribution 

SELECT
    ROUND(
        (Discount_Amount / (Unit_Price * Quantity)) * 100,
        2
    ) AS discount_percentage,
    COUNT(*) AS total_records
FROM customer_behavior
GROUP BY discount_percentage
ORDER BY discount_percentage DESC;
--------------

10. Discount Percentage Buckets

SELECT
    CASE
        WHEN Discount_Amount = 0 THEN 'No Discount'
        WHEN (Discount_Amount / (Unit_Price * Quantity)) * 100 <= 5 THEN '0-5%'
        WHEN (Discount_Amount / (Unit_Price * Quantity)) * 100 <= 10 THEN '5-10%'
        WHEN (Discount_Amount / (Unit_Price * Quantity)) * 100 <= 15 THEN '10-15%'
        WHEN (Discount_Amount / (Unit_Price * Quantity)) * 100 <= 20 THEN '15-20%'
        ELSE '20-22%'
    END AS discount_range,
    COUNT(*) AS total_records
FROM customer_behavior
GROUP BY discount_range
ORDER BY MIN(
    CASE
        WHEN Discount_Amount = 0 THEN 0
        ELSE (Discount_Amount / (Unit_Price * Quantity)) * 100
    END
);
--------------

11. Total Amount Outlier Investigation

SELECT
    Order_ID,
    Product_Category,
    Unit_Price,
    Quantity,
    Discount_Amount,
    Total_Amount
FROM customer_behavior
ORDER BY Total_Amount DESC
LIMIT 10;
--------------

12. Check high-value orders by category

SELECT
    Product_Category,
    COUNT(*) AS high_value_orders,
    ROUND(AVG(Total_Amount), 2) AS avg_order_value,
    ROUND(MAX(Total_Amount), 2) AS max_order_value
FROM customer_behavior
WHERE Total_Amount > 10000
GROUP BY Product_Category
ORDER BY high_value_orders DESC;
--------------

13. Check customer spending patterns

SELECT
    Customer_ID,
    COUNT(*) AS total_orders,
    ROUND(SUM(Total_Amount), 2) AS total_spending,
    ROUND(AVG(Total_Amount), 2) AS avg_order_value
FROM customer_behavior
GROUP BY Customer_ID
ORDER BY total_spending DESC
LIMIT 10;
--------------

14. Customer purchase frequency distribution

SELECT
    total_orders,
    COUNT(*) AS number_of_customers
FROM (
    SELECT
        Customer_ID,
        COUNT(*) AS total_orders
    FROM customer_behavior
    GROUP BY Customer_ID
) AS customer_orders
GROUP BY total_orders
ORDER BY total_orders;
--------------

15. Returning vs Non-returning customer analysis

SELECT
    Is_Returning_Customer,
    COUNT(*) AS total_records,
    COUNT(DISTINCT Customer_ID) AS unique_customers,
    ROUND(SUM(Total_Amount), 2) AS total_revenue,
    ROUND(AVG(Total_Amount), 2) AS avg_order_value
FROM customer_behavior
GROUP BY Is_Returning_Customer;
--------------

16. Product category-wise revenue analysis
 
SELECT
    Product_Category,
    COUNT(*) AS total_orders,
    ROUND(SUM(Total_Amount), 2) AS total_revenue,
    ROUND(AVG(Total_Amount), 2) AS avg_order_value
FROM customer_behavior
GROUP BY Product_Category
ORDER BY total_revenue DESC;
--------------

17. City-wise revenue analysis

SELECT
    City,
    COUNT(*) AS total_orders,
    ROUND(SUM(Total_Amount), 2) AS total_revenue,
    ROUND(AVG(Total_Amount), 2) AS avg_order_value
FROM customer_behavior
GROUP BY City
ORDER BY total_revenue DESC;
--------------

18. Payment method revenue analysis

SELECT
    Payment_Method,
    COUNT(*) AS total_orders,
    ROUND(SUM(Total_Amount), 2) AS total_revenue,
    ROUND(AVG(Total_Amount), 2) AS avg_order_value
FROM customer_behavior
GROUP BY Payment_Method
ORDER BY total_revenue DESC;
--------------

19. Device type revenue analysis

SELECT
    Device_Type,
    COUNT(*) AS total_orders,
    ROUND(SUM(Total_Amount), 2) AS total_revenue,
    ROUND(AVG(Total_Amount), 2) AS avg_order_value
FROM customer_behavior
GROUP BY Device_Type
ORDER BY total_revenue DESC;
--------------

20. Customer engagement vs spending

SELECT
    CASE
        WHEN Session_Duration_Minutes <= 10 THEN '1-10 Minutes'
        WHEN Session_Duration_Minutes <= 20 THEN '11-20 Minutes'
        ELSE '21-26 Minutes'
    END AS session_duration_range,
    COUNT(*) AS total_records,
    ROUND(AVG(Total_Amount), 2) AS avg_order_value,
    ROUND(SUM(Total_Amount), 2) AS total_revenue
FROM customer_behavior
GROUP BY session_duration_range
ORDER BY MIN(Session_Duration_Minutes);
--------------

21. Pages viewed vs spending

SELECT
    CASE
        WHEN Pages_Viewed <= 5 THEN '1-5 Pages'
        WHEN Pages_Viewed <= 10 THEN '6-10 Pages'
        WHEN Pages_Viewed <= 15 THEN '11-15 Pages'
        ELSE '16-18 Pages'
    END AS pages_viewed_range,
    COUNT(*) AS total_records,
    ROUND(AVG(Total_Amount), 2) AS avg_order_value,
    ROUND(SUM(Total_Amount), 2) AS total_revenue
FROM customer_behavior
GROUP BY pages_viewed_range
ORDER BY MIN(Pages_Viewed);
--------------

22. delivery time vs customer rating

SELECT
    CASE
        WHEN Delivery_Time_Days <= 5 THEN '1-5 Days'
        WHEN Delivery_Time_Days <= 10 THEN '6-10 Days'
        ELSE '11-25 Days'
    END AS delivery_time_range,
    COUNT(*) AS total_records,
    ROUND(AVG(Customer_Rating), 2) AS avg_customer_rating,
    ROUND(AVG(Delivery_Time_Days), 2) AS avg_delivery_days
FROM customer_behavior
GROUP BY delivery_time_range
ORDER BY MIN(Delivery_Time_Days);

