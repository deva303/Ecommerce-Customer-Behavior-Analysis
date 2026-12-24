Blank Values Analysis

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