Business Insights

## 1. Overview

This stage focuses on analyzing the cleaned e-commerce customer behavior dataset using SQL to identify sales trends, customer behavior patterns, product performance, payment preferences, and customer experience insights.

**Dataset:** `customer_behavior_cleaned`

**Total Records Analyzed:** 17,049

**Analysis Tool:** MySQL Workbench

**Project Tools:** SQL and Power BI

---

## 2. Overall Sales Performance

### Objective
To evaluate the overall sales performance and understand the key business metrics.

### Key Findings
- Total Records: 17,049
- Total Revenue: 21,779,052.59
- Average Transaction Value: 1,277.44
- Total Quantity Sold: 51,341
- Average Discount Amount: 69.79

### Business Insight
The dataset generated approximately 21.78 million in total revenue across 17,049 records, with an average transaction value of approximately 1,277.44.

---

## 3. Monthly Revenue Trend Analysis

### Objective
To analyze monthly revenue trends and identify high-performing and low-performing months.

### Key Findings
- Highest Revenue Month: December 2023 (1,586,213.77)
- Lowest Revenue Month: January 2023 (1,311,603.21)
- Revenue fluctuated throughout 2023, with December recording the highest monthly revenue.
- March 2024 recorded revenue of 1,272,101.99.

### Business Insight
Monthly revenue varied throughout the observed period. December 2023 recorded the highest revenue, indicating a potentially important period for further seasonal analysis.

**Note:** The dataset ends on March 25, 2024. Therefore, March 2024 represents a partial month and should not be directly compared with complete months.

---

## 4. Product Category Performance Analysis

### Objective
To identify the product categories contributing the most revenue and sales quantity.

### Key Findings
- Highest Revenue Category: Electronics (10,481,897.65)
- Second Highest Revenue Category: Home & Garden (4,023,903.94)
- Highest Quantity Sold: Sports (6,856)
- Lowest Revenue Category: Books (360,399.11)
- Electronics contributed approximately 48.1% of total revenue.

### Business Insight
Electronics is the leading revenue-generating category, while Sports recorded the highest quantity sold.

The difference between revenue and quantity rankings highlights the importance of evaluating both sales volume and transaction value.

---

## 5. City-wise Revenue Analysis

### Objective
To evaluate revenue performance across different cities.

### Key Findings
- Highest Revenue City: Istanbul (5,646,595.78)
- Second Highest Revenue City: Ankara (3,052,443.10)
- Highest Average Transaction Value: Bursa (1,346.33)
- Lowest Average Transaction Value: Adana (1,140.51)
- Lowest Revenue City: Eskisehir (909,093.77)

### Business Insight
Istanbul is the largest revenue-contributing city, accounting for approximately 25.9% of total revenue.

Bursa recorded the highest average transaction value, while Eskisehir recorded the lowest total revenue.

These findings can help identify cities for further regional sales analysis.

---

## 6. Payment Method Analysis

### Objective
To understand customer payment method usage and its contribution to revenue.

### Key Findings
- Highest Revenue Payment Method: Credit Card (9,069,714.65)
- Second Highest: Debit Card (5,152,182.83)
- Credit Card recorded the highest number of records (6,801).
- Lowest Revenue Payment Method: Cash on Delivery (1,053,813.86)
- Credit Card contributed approximately 41.6% of total revenue.

### Business Insight
Credit Card is the leading payment method in terms of both revenue and record count.

Cash on Delivery has the lowest revenue contribution among the observed payment methods.

The business can use these findings to understand payment method usage within the dataset.

---

## 7. Device-wise Performance Analysis

### Objective
To analyze sales performance across different customer device types.

### Key Findings
- Highest Revenue Device: Mobile (12,028,685.29)
- Second Highest: Desktop (7,661,437.07)
- Lowest Revenue Device: Tablet (2,088,930.23)
- Mobile contributed approximately 55.2% of total revenue.
- Desktop recorded the highest average transaction value (1,310.77).

### Business Insight
Mobile is the leading device in terms of revenue and record count.

Desktop users have a slightly higher average transaction value than Mobile and Tablet users.

These findings highlight the importance of evaluating device-wise customer behavior.

---

## 8. Discount Analysis

### Objective
To evaluate the relationship between discount application and transaction performance.

### Key Findings
- Records Without Discount: 10,572
- Records With Discount: 6,477
- Total Discount Amount: 1,189,817.92
- Revenue Without Discount: 14,148,290.77
- Revenue With Discount: 7,630,761.82
- Average Transaction Value Without Discount: 1,338.28
- Average Transaction Value With Discount: 1,178.13

### Business Insight
Approximately 38% of records had a discount applied.

Records without discounts recorded a higher average transaction value than discounted records.

The business should evaluate discount strategies carefully to understand their impact on transaction value and sales volume.

**Note:** This analysis identifies differences between discounted and non-discounted records. It does not establish that discounts caused lower transaction values.

---

## 9. Returning vs Non-Returning Customer Analysis

### Objective
To compare revenue contribution and transaction behavior between returning and non-returning customers.

### Key Findings

**Returning Customers**
- Records: 15,039
- Unique Customers: 4,651
- Total Revenue: 19,190,720.46
- Average Transaction Value: 1,276.06

**Non-Returning Customers**
- Records: 2,010
- Unique Customers: 2,010
- Total Revenue: 2,588,332.13
- Average Transaction Value: 1,287.73

### Business Insight
Returning-customer records contribute approximately 88.1% of total revenue.

Non-returning customers have a slightly higher average transaction value than returning customers.

Customer retention appears important because returning-customer records contribute the majority of recorded revenue.

---

## 10. Customer Rating Analysis

### Objective
To understand customer rating distribution and evaluate the overall customer feedback pattern.

### Key Findings

| Customer Rating | Records | Percentage |
|---|---:|---:|
| 1 Star | 781 | 4.58% |
| 2 Stars | 1,487 | 8.72% |
| 3 Stars | 2,658 | 15.59% |
| 4 Stars | 5,863 | 34.39% |
| 5 Stars | 6,260 | 36.72% |

- Most Common Rating: 5 Stars
- Second Most Common Rating: 4 Stars
- Combined 4-Star and 5-Star Ratings: 71.11%
- Average Customer Rating: Approximately 3.90 out of 5.

### Business Insight
The majority of recorded ratings are positive, with approximately 71.11% of records receiving 4 or 5 stars.

However, low ratings should be investigated to identify potential customer experience improvement areas.

---

## 11. Delivery Time vs Customer Rating Analysis

### Objective
To investigate whether delivery duration varies across different customer rating groups.

### Key Findings

| Customer Rating | Average Delivery Time |
|---|---:|
| 1 Star | 6.61 Days |
| 2 Stars | 6.57 Days |
| 3 Stars | 6.49 Days |
| 4 Stars | 6.50 Days |
| 5 Stars | 6.48 Days |

- Highest Average Delivery Time: 1-Star Rating Group (6.61 Days)
- Lowest Average Delivery Time: 5-Star Rating Group (6.48 Days)
- Difference: 0.13 Days

### Business Insight
Average delivery time is relatively similar across all rating groups.

Delivery time alone does not appear to explain much of the variation in customer ratings in this dataset.

Other factors may also influence customer ratings.

---

## 12. Session Duration vs Revenue Analysis

### Objective
To evaluate transaction performance across different customer session duration groups.

### Key Findings

| Session Duration | Records | Average Transaction Value | Total Revenue |
|---|---:|---:|---:|
| 1–10 Minutes | 1,426 | 1,365.69 | 1,947,475.47 |
| 11–20 Minutes | 15,276 | 1,265.28 | 19,328,355.63 |
| 21+ Minutes | 347 | 1,450.21 | 503,221.49 |

- Highest Revenue Group: 11–20 Minutes
- Highest Average Transaction Value: 21+ Minutes
- Lowest Average Transaction Value: 11–20 Minutes

### Business Insight
The 11–20 minute session group contributes the highest total revenue because it contains the largest number of records.

The 21+ minute group has the highest average transaction value but a relatively small number of records.

Longer sessions do not necessarily correspond to higher total revenue.

---

## 13. Pages Viewed vs Revenue Analysis

### Objective
To evaluate the relationship between customer browsing activity and transaction performance.

### Key Findings

| Pages Viewed | Records | Average Transaction Value | Total Revenue |
|---|---:|---:|---:|
| 1–5 Pages | 1,016 | 1,225.43 | 1,245,034.48 |
| 6–10 Pages | 11,742 | 1,271.76 | 14,933,002.65 |
| 11–15 Pages | 4,268 | 1,303.87 | 5,564,903.13 |
| 16+ Pages | 23 | 1,570.10 | 36,112.33 |

- Highest Revenue Group: 6–10 Pages
- Highest Average Transaction Value: 16+ Pages
- The 11–15 page group has a higher average transaction value than the 1–5 and 6–10 page groups.

### Business Insight
Average transaction value increases across the first three browsing groups.

The 6–10 page group generates the highest total revenue due to its large record count.

The 16+ page group has a very small sample size, so its average transaction value should be interpreted cautiously.

---

## 14. Overall Business Insights

Based on the SQL analysis, the following key business insights were identified:

1. **Revenue Contribution:** The dataset generated approximately 21.78 million in total revenue.

2. **Product Performance:** Electronics is the leading revenue-generating product category, contributing approximately 48.1% of total revenue.

3. **Geographical Performance:** Istanbul is the highest revenue-generating city, contributing approximately 25.9% of total revenue.

4. **Payment Behavior:** Credit Card is the leading payment method in terms of revenue and record count.

5. **Device Performance:** Mobile contributes approximately 55.2% of total revenue.

6. **Customer Retention:** Returning-customer records contribute approximately 88.1% of total revenue.

7. **Customer Satisfaction:** Approximately 71.11% of records have a customer rating of 4 or 5 stars.

8. **Discount Performance:** Non-discounted records have a higher average transaction value than discounted records.

9. **Customer Engagement:** Longer browsing sessions and higher page views show some differences in average transaction value, but these patterns do not establish causation.

10. **Delivery Experience:** Average delivery time is relatively similar across customer rating groups.

---

## 15. Business Recommendations

Based on the observed findings, the following recommendations can be considered:

1. **Focus on Electronics:** Investigate the factors behind Electronics' high revenue contribution and identify opportunities to sustain its performance.

2. **Regional Sales Strategy:** Study Istanbul's sales performance and investigate opportunities in lower-revenue cities.

3. **Mobile Experience:** Continue evaluating the mobile shopping experience because Mobile contributes the highest revenue.

4. **Customer Retention:** Develop strategies to encourage repeat purchases and strengthen customer relationships.

5. **Discount Optimization:** Evaluate discount effectiveness by comparing transaction value, quantity sold, and revenue across customer segments.

6. **Customer Experience:** Investigate the reasons behind low customer ratings and identify improvement opportunities.

7. **Customer Engagement:** Study browsing behavior to understand how product discovery and website navigation relate to transaction value.

---

## 16. Analysis Limitations

- The dataset represents a defined observation period from January 1, 2023, to March 25, 2024.
- March 2024 contains partial-month data.
- Revenue represents recorded transaction amounts; profit and operating costs are not available.
- Record counts should not automatically be interpreted as unique orders or shopping sessions.
- Observed relationships do not establish causation.
- Small groups, such as customers viewing 16+ pages, require cautious interpretation.
- Customer lifetime value and long-term retention cannot be calculated reliably from the available fields alone.

---

## 17. Conclusion

The SQL-based analysis provided insights into overall sales performance, monthly revenue trends, product category performance, geographical sales distribution, payment behavior, device usage, discount patterns, customer retention, customer ratings, delivery experience, and customer engagement.

The findings identify important revenue contributors and potential areas for business improvement.

This analysis stage establishes a foundation for the next project stage: **Step 7 – Data Visualization using Power BI.**

---

**Project:** E-commerce Customer Behavior Analysis

**Analysis Stage:** Step 6 – Data Analysis

**Tool Used:** MySQL Workbench

**Status:** Completed