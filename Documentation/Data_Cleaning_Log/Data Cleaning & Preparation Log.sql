# Data Cleaning & Preparation Log

## 1. Project Overview

The data cleaning and preparation process was performed on the `ecommerce_customer_behavior_dataset_v2` dataset using MySQL.

The objective was to validate data quality, identify inconsistencies, perform necessary transformations, and prepare the dataset for further analysis.

### Dataset Details

| Item | Details |
|---|---|
| Database | `ecommerce_customer_behavior` |
| Original Table | `customer_behavior` |
| Working Table | `customer_behavior_cleaned` |
| Total Records | 17,049 |
| Total Columns | 18 |
| Tool Used | MySQL Workbench |

---

## 2. Created a Working Copy

- Created a separate working table named `customer_behavior_cleaned`.
- Copied all records from the original table into the working table.
- Preserved the original dataset without making changes to it.
- Verified that the working table contained 17,049 records.

**Outcome:** Working copy created successfully.

---

## 3. Inspected Table Structure

- Reviewed all 18 columns and their data types.
- Identified that the `Date` column was stored as `TEXT`.
- Checked the column structure before performing data preparation.

**Outcome:** Identified the date column as requiring a datatype conversion.

---

## 4. Checked Missing Values

- Checked all 18 columns for NULL values.
- No missing values were identified.

**Outcome:** 0 NULL values found.

---

## 5. Checked Blank Values

- Checked all nine text columns for empty or whitespace-only values.
- No blank values were identified.

**Outcome:** 0 blank values found.

---

## 6. Checked Duplicate Records

- Checked for exact duplicate records across all 18 columns.
- No exact duplicate groups were identified.

**Outcome:** 0 exact duplicate groups found.

---

## 7. Validated Date Values

- Checked all date records for invalid date values.
- Verified the dataset's date range.
- Earliest date: `2023-01-01`
- Latest date: `2024-03-25`

**Outcome:** All 17,049 date values were valid.

---

## 8. Converted Date Data Type

- Changed the `Date` column data type from `TEXT` to `DATE`.
- Rechecked the table structure after conversion.
- Verified that the original date range remained unchanged.

**Outcome:** Date datatype conversion completed successfully.

---

## 9. Validated Numerical Values

Checked numerical columns for invalid values and unexpected ranges.

| Column | Minimum | Maximum | Invalid Records |
|---|---:|---:|---:|
| Age | 18 | 75 | 0 |
| Unit_Price | 5.05 | 7,900.01 | 0 |
| Quantity | 1 | 5 | 0 |
| Discount_Amount | 0 | 6,538.29 | 0 |
| Total_Amount | 6.21 | 37,852.05 | 0 |
| Session_Duration_Minutes | 4 | 26 | 0 |
| Pages_Viewed | 1 | 18 | 0 |
| Delivery_Time_Days | 1 | 25 | 0 |
| Customer_Rating | 1 | 5 | 0 |

**Outcome:** No invalid numerical values were identified based on the validation conditions used.

---

## 10. Validated Categorical Values

- Checked the `Is_Returning_Customer` column for distinct categories.
- Identified only two expected values.

| Category | Records |
|---|---:|
| True | 15,039 |
| False | 2,010 |

**Outcome:** No unexpected categorical values were identified.

---

## 11. Validated Total Amount Calculation

- Checked whether `Total_Amount` matched the expected business formula:

  `Total_Amount = (Unit_Price × Quantity) - Discount_Amount`

- Validated the calculation across all records.
- Applied a rounding tolerance of 0.01.

**Outcome:** 0 formula mismatches found.

---

## 12. Validated Discount Amount

- Checked whether any discount exceeded the original gross amount.
- No records violated this condition.

**Outcome:** 0 invalid discount records found.

---

## 13. Final Record Count Verification

Compared the original table and the prepared working table.

| Table | Records |
|---|---:|
| Original Table | 17,049 |
| Working Table | 17,049 |

**Outcome:** No records were accidentally added or removed.

---

## 14. Final Cleaning Summary

| Cleaning Activity | Status |
|---|---|
| Working Copy Creation | Completed |
| Table Structure Inspection | Completed |
| NULL Value Check | Passed |
| Blank Value Check | Passed |
| Duplicate Record Check | Passed |
| Date Validation | Passed |
| Date Datatype Conversion | Completed |
| Numerical Value Validation | Passed |
| Categorical Value Validation | Passed |
| Total Amount Validation | Passed |
| Discount Validation | Passed |
| Final Record Count Verification | Passed |

---

## 15. Conclusion

The data cleaning and preparation process was completed successfully.

The dataset was checked for missing values, blank values, duplicate records, invalid dates, numerical inconsistencies, and categorical inconsistencies.

The `Date` column was converted from `TEXT` to `DATE` to support proper date-based analysis.

The total amount calculation and discount values were also validated successfully.

No records required deletion or unnecessary correction because all validation checks passed.

The original dataset was preserved, and the prepared working table `customer_behavior_cleaned` is ready for the next stage of the project.

**Final Records:** 17,049

**Final Columns:** 18

**Project Tools:** MySQL Workbench and Power BI