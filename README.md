# E-Commerce Orders — SQL Data Cleaning Project

## Overview
This project cleans a raw, messy e-commerce orders dataset (1,000 rows) using SQL
in MySQL Workbench. The raw data contained duplicate rows, inconsistent formatting,
mixed date formats, invalid dates, inconsistent country naming, and missing values.
The goal was to apply a full real-world data cleaning workflow: identify issues,
decide how to handle each one, and document the reasoning.

## Dataset
- **Raw file:** `ecommerce_orders_raw.csv`
- **Cleaned file:** `DATACLEANING1.csv`
- **Rows:** 1,000 raw → 912 after removing exact duplicates
- **Columns:** order_id, customer_name, email, product_category, product_name,
  quantity, unit_price, order_date, ship_date, country, payment_method,
  customer_phone, date_flag

**Note on data source:** This dataset was synthetically generated to practice
against a known, controlled set of data quality issues, rather than pulled from
a real company or Kaggle.

## Tools Used
- MySQL / MySQL Workbench

## Cleaning Process

### 1. Removing Duplicate Rows
- Copied the raw table into a staging table (`ecommerce_orders_1`, then
  `ecommerce_orders_2`) to preserve the original data
- Used `ROW_NUMBER()` with `PARTITION BY` across every column to identify exact
  duplicate rows
- Deleted all rows where `row_num > 1`, keeping only the first occurrence of
  each duplicate set

### 2. Standardizing Text Fields
- Trimmed extra whitespace from `customer_name`, `product_category`, and
  `product_name` using `TRIM()`
- Converted all `email` values to lowercase using `LOWER()` for consistency

### 3. Fixing Invalid Quantities
- Identified negative values in the `quantity` column (data entry errors)
- Corrected them using `ABS(quantity)` to convert negative values to positive

### 4. Cleaning Unit Price
- Converted blank string values in `unit_price` to proper `NULL`
- Changed the column data type to `DECIMAL(10,2)` for consistent numeric
  formatting

### 5. Standardizing Order Date
- Found the column contained mixed formats (`YYYY-MM-DD` and `DD/MM/YYYY`)
- Added a new `order_date_clean` column and used `STR_TO_DATE()` with a `CASE`
  statement to parse each format correctly
- Rows that failed to parse (impossible dates) were identified and flagged in
  a new `date_flag` column as `'Invalid Date'`, rather than guessing the
  intended date
- Replaced the original text `order_date` column with the cleaned `DATE` column

### 6. Standardizing Ship Date
- Applied the same mixed-format parsing approach (`STR_TO_DATE()` + `CASE`) to
  the `ship_date` column
- Replaced the original text `ship_date` column with the cleaned `DATE` column

### 7. Standardizing Country Names
- Found inconsistent country naming (`usa`, `USA`, `U.S.A.`, `United States`,
  `US`, `DE`, `germany`, `AUS`, `CA`, etc.)
- Standardized all variants to consistent values: `USA`, `UK`, `Australia`,
  `Canada`, `Germany`, using `TRIM()` + `UPPER()` matching inside `UPDATE`
  statements

### 8. Handling Missing Values
- `product_name`: filled blank/NULL values with `'Unknown'`
- `customer_name`: filled blank/NULL values with `'Unknown'`
- `payment_method`: filled blank/NULL values with `'Not Provided'`
- `email` and `customer_phone`: left as-is where missing, since fabricating
  contact information would misrepresent the data

### 9. Final Cleanup
- Dropped the helper `row_num` column once deduplication was verified complete

## Before / After
| Metric | Raw | Cleaned |
|---|---|---|
| Total rows | 1,000 | 912 |
| Duplicate rows removed | — | 88 |
| Blank product_name | — | 0 (filled with 'Unknown') |
| Blank customer_name | — | 0 (filled with 'Unknown') |
| Blank payment_method | — | 0 (filled with 'Not Provided') |
| Blank email (left as-is) | — | 24 |
| Blank customer_phone (left as-is) | — | 165 |
| Country values standardized | 10+ variants | 5 consistent values |



## Files
```
ecommerce-data-cleaning/
├── README.md
├── raw_data/
│   └── ecommerce_orders_raw.csv
├── sql/
│   └── data_cleaning.sql
└── cleaned_data/
    └── DATACLEANING1.csv
```
