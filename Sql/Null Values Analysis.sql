Null values check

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
