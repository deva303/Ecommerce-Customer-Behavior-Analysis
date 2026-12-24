Check duplicate records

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
