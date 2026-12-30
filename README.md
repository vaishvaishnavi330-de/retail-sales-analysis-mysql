# retail-sales-analysis-mysql
Retail Sales Analysis using MySQL | Revenue Analysis, Product Performance &amp; Business Insights

# Retail Sales Analysis Using MySQL

## Project Overview

This project focuses on analysing retail sales data using MySQL to evaluate sales performance, identify product trends, and generate meaningful business insights.

The objective is to explore retail data, perform data-quality checks, analyse revenue and product performance, and answer business questions using SQL.

This is an independent Data Analytics portfolio project.

## Tools & Technologies

- MySQL
- MySQL Workbench
- SQL

## Database Information

**Database:** `case3`

**Tables:**
- sales
- product_prices
- product_hierarchy
- product_details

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

- SELECT, WHERE, ORDER BY
- Aggregate Functions: SUM(), COUNT(), AVG()
- GROUP BY
- INNER JOIN and LEFT JOIN
- Common Table Expressions (CTEs)
- Window Functions: RANK()
- Date Functions: DATE_FORMAT()
- CASE Statements (where applicable)
- Data Quality Checks
- Business-oriented SQL Analysis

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
│
└── insights/
    └── business_findings.md
```

## Key Learning Outcomes

- Explored relational database tables.
- Used SQL to analyse retail sales performance.
- Applied joins to combine sales and product information.
- Used CTEs and window functions to solve analytical problems.
- Developed business-focused queries to answer practical questions.

## Conclusion

This project demonstrates my practical application of MySQL for data exploration, sales analysis, and business problem-solving.

The analysis focuses on transforming raw retail data into meaningful information that can support data-driven business decisions.
