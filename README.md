# Ecommerce Customer Behavior Analysis
End-to-end E-commerce Customer Behavior Analysis project using SQL and Power BI, focusing on data cleaning, exploratory data analysis (EDA), customer purchasing patterns, sales trends, and actionable business insights.

## 1. Project Overview
This project focuses on analyzing e-commerce customer behavior to understand purchasing patterns, customer preferences, sales performance, and shopping trends. Using SQL for data cleaning and analysis and Power BI for interactive visualization, the project aims to transform raw customer data into meaningful business insights.

## 2. Business Problem
E-commerce businesses generate large amounts of customer transaction data, but without proper analysis, it becomes difficult to understand customer purchasing behavior, identify sales trends, and recognize factors influencing purchase decisions.
The business needs insights into customer demographics, product preferences, purchase frequency, spending patterns, and customer satisfaction to improve business performance and support data-driven decision-making.

## 3. Project Objectives
- Clean and transform raw customer behavior data using SQL.
- Perform Exploratory Data Analysis (EDA) to identify patterns and trends.
- Analyze customer demographics and purchasing behavior.
- Evaluate sales performance and customer spending patterns.
- Identify popular product categories and purchasing preferences.
- Analyze customer satisfaction and shopping trends.
- Develop an interactive Power BI dashboard to present key performance indicators (KPIs) and business insights.
- Provide actionable recommendations to support business decisions.

## 4. Dataset Description
The project uses the E-commerce Customer Behavior Dataset (Version 2), which contains customer-level information related to demographics, purchasing activity, shopping sessions, payment methods, and delivery experience.

**Dataset Details:**
- Database Name: `ecommerce_customer_behavior`
- Table Name: `customer_behavior`
- Total Records: 17,049
- Total Columns: 18

## 5. Tools & Technologies
- SQL (MySQL): Data exploration, cleaning, and analysis.
- Microsoft Excel: Data inspection and validation.
- Microsoft Power BI: Interactive dashboards and visualization.
- GitHub: Project documentation and version control.

## 6. Project Workflow
1. Business Problem Understanding
2. Data Collection
3. Data Understanding
4. Exploratory Data Analysis (EDA)
5. Data Cleaning and Preparation
6. Data Analysis
7. Data Visualization
8. Insight Generation
9. Business Recommendations
10. Final Presentation

## 7. Data Cleaning Decisions

| Data Quality Check | Decision Taken |
|---|---|
| Original Dataset | Preserved the original `customer_behavior` table. |
| Working Table | Created `customer_behavior_cleaned` for data preparation. |
| Missing Values | Checked all 18 columns; no NULL values were found. |
| Blank Values | Checked text columns; no blank values were found. |
| Duplicate Records | Validated exact duplicate records; none were found. |
| Date Format | Converted the `Date` column from TEXT to DATE data type. |
| Invalid Dates | Validated date values; no invalid dates were found. |
| Age Validation | Checked age range and invalid values; all records were within the expected range of 18–100. |
| Numeric Validation | Checked price, quantity, discount, revenue, session duration, page views, delivery time, and customer ratings for invalid values. |
| Customer Rating | Verified that all ratings were within the valid range of 1–5. |
| Returning Customer Flag | Verified that the column contained only TRUE and FALSE values. |
| Revenue Validation | Verified the relationship: Unit Price × Quantity − Discount Amount = Total Amount, allowing a tolerance of 0.01. |
| Discount Validation | Checked that discount amounts did not exceed gross transaction amounts. |

### Final Data Quality Results

- Original Records: 17,049
- Cleaned Records: 17,049
- Total Columns: 18
- NULL Values: 0
- Blank Values: 0
- Exact Duplicate Groups: 0
- Invalid Date Values: 0
- Revenue Calculation Mismatches: 0

### Key Cleaning Decision
No records were deleted because the validation checks did not identify any records requiring removal. The original dataset was preserved, and only the working table's Date data type was converted.
**Outcome:** The cleaned dataset was validated and prepared for SQL-based data analysis and Power BI visualization.

## 8. Key Business Findings – Summary

1. **Overall Revenue:** The dataset generated total revenue of **21.78 million** across 17,049 transaction records, with an average transaction value of **1,277.44**.
2. **Product Category Performance:** **Electronics** was the highest revenue-generating category, contributing approximately **48.1%** of total revenue.
3. **City Performance:** **Istanbul** recorded the highest revenue of approximately **5.65 million**, followed by Ankara and Izmir.
4. **Payment Preferences:** **Credit Card** was the leading payment method, contributing approximately **41.6%** of total revenue.
5. **Device Performance:** **Mobile devices** generated the highest revenue, contributing approximately **55.2%** of total revenue.
6. **Customer Behaviour:** Returning-customer records accounted for approximately **88.1%** of total revenue. Returning customers represented **4,651 out of 5,000 unique customers**.
7. **Customer Satisfaction:** Approximately **71.11%** of customer ratings were 4 or 5 stars, indicating a generally positive rating distribution.
8. **Discount Analysis:** Transactions without discounts generated higher total revenue and average transaction value than discounted transactions. This is an observed difference and does not establish a causal relationship.
9. **Session Duration:** Customers with session durations of 21+ minutes had the highest average transaction value among the three session-duration groups.
10. **Page Engagement:** The 11–15 pages viewed group generated the highest total revenue among the page-view groups.

### 💡 Business Takeaways

- Electronics is a major revenue contributor and deserves focused performance monitoring.
- Istanbul represents the strongest city-level revenue opportunity in the analysed dataset.
- Mobile is an important revenue channel, making mobile shopping experience a key area to monitor.
- Customer ratings are generally positive, while customer experience and delivery performance should continue to be monitored.
- Discount strategies should be evaluated using profitability data before making decisions about their effectiveness.

**Note:** The dataset covers January 2023 to March 25, 2024. March 2024 represents a partial month. The analysis is based on transaction records and does not include profit, cost, or customer acquisition data.


## 9. Power BI Dashboard

### Sales Performance Dashboard
![Sales Performance Dashboard](Report/Ec.png)

### Customer Behavior Dashboard
![Customer Behavior Dashboard](Report/Ecc.png)
