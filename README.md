# Retail Sales Analysis Using MySQL

**Retail Sales Analysis | Revenue Analysis | Product Performance | Business Insights**

## Project Overview

This project focuses on analysing retail sales data using MySQL to evaluate sales performance, identify product trends, and generate meaningful business insights.

The objective is to explore retail data, perform data-quality checks, analyse revenue and product performance, and answer business questions using SQL.

This is an independent Data Analytics portfolio project demonstrating practical SQL skills and business-oriented analytical thinking.

## Tools & Technologies

- MySQL
- MySQL Workbench
- SQL

## Database Information

**Database:** `case3`

**Tables:**

- `sales`
- `product_prices`
- `product_hierarchy`
- `product_details`

## Business Questions & Analysis

This project addresses eight business questions:

1. **Overall Sales Performance:** Calculate total quantity sold, transactions, gross revenue, discounts and net revenue.
2. **Monthly Sales Trend:** Analyse monthly revenue and sales quantity.
3. **Member vs Non-Member Analysis:** Compare revenue, transactions and quantity between membership groups.
4. **Category-wise Sales Performance:** Identify revenue contribution by product category.
5. **Segment-wise Sales Performance:** Evaluate sales and discount performance by product segment.
6. **Top 5 Products by Revenue:** Identify the highest revenue-generating products.
7. **Best-Selling Product in Each Segment:** Identify top-selling products using SQL window functions.
8. **Average Revenue per Transaction:** Compare average transaction revenue by membership.

## SQL Concepts Demonstrated

- SELECT, WHERE and ORDER BY
- Aggregate Functions: SUM(), COUNT(), AVG()
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Common Table Expressions (CTEs)
- Window Functions: RANK()
- Date Functions: DATE_FORMAT()
- CASE Statements
- Data Quality Checks
- Business-oriented SQL Analysis

## Key Business Findings

### Overall Sales Performance

- Total quantity sold: 27,132
- Total transactions: 1,506
- Gross revenue: 773,478
- Total discount: 95,529.10
- Net revenue: 677,948.90

### Monthly Sales Trend

- Highest monthly revenue: 270,852
- Lowest monthly revenue: 243,691

### Category-wise Performance

- Top-performing category: Mens – 428,184
- Lowest-performing category: Womens – 345,294

### Segment-wise Performance

- Top-performing segment: Shirt – 243,234

### Top Product by Quantity

- Top product: Jeans

For detailed findings, see [Business Findings](insights/business_findings.md).

## Repository Structure

```text
retail-sales-analysis-mysql/
│
├── README.md
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_exploration.sql
│   ├── 03_retail_sales_analysis.sql
│   └── 04_data_quality_checks.sql
│
├── screenshots/
│   ├── 01_overall_sales_performance.png
│   ├── 02_monthly_sales_trend.png
│   ├── 03_category_analysis.png
│   ├── 04_segment_analysis.png
│   └── 05_best_selling_products_rank.png
│
└── insights/
    └── business_findings.md
```

## Project Files

| File | Description |
|---|---|
| [01 Database Setup](sql/01_database_setup.sql) | Database creation and setup |
| [02 Data Exploration](sql/02_data_exploration.sql) | Initial data exploration and record counts |
| [03 Retail Sales Analysis](sql/03_retail_sales_analysis.sql) | Business analysis queries |
| [04 Data Quality Checks](sql/04_data_quality_checks.sql) | Data quality validation queries |
| [Business Findings](insights/business_findings.md) | Summary of analytical findings |

## Project Screenshots

### 1. Overall Sales Performance

![Overall Sales Performance](screenshots/01_overall_sales_performance.png)

### 2. Monthly Sales Trend

![Monthly Sales Trend](screenshots/02_monthly_sales_trend.png)

### 3. Category Analysis

![Category Analysis](screenshots/03_category_analysis.png)

### 4. Segment Analysis

![Segment Analysis](screenshots/04_segment_analysis.png)

### 5. Best-Selling Products Ranking

![Best-Selling Products Ranking](screenshots/05_best_selling_products_rank.png)

## Key Learning Outcomes

- Explored relational database tables using MySQL.
- Used SQL queries to analyse retail sales performance.
- Applied aggregate functions to calculate business metrics.
- Used joins to combine sales and product information.
- Applied CTEs and window functions to solve analytical problems.
- Performed data quality checks to identify potential data issues.
- Developed business-focused queries to generate meaningful insights.

## Conclusion

This project demonstrates my practical application of MySQL for data exploration, retail sales analysis, and business problem-solving.

By using SQL concepts such as joins, aggregate functions, CTEs and window functions, I analysed sales performance, product trends and category-level revenue.

The project reflects my ability to use SQL to explore data, answer business questions and communicate analytical findings.

---

**Project Type:** Independent Data Analytics Portfolio Project

**Author:** Vaishnavi Vaish
