# E-Commerce Business Intelligence & Sales Analytics

### End-to-End Data Analytics Project | Advanced Excel • MySQL • Power BI

## 1. Project Overview

This project analyses the Brazilian E-Commerce Public Dataset (Olist), available on Kaggle to understand sales performance, customer purchasing behaviour, product categories, seller performance, payment methods and delivery operations.

The objective is to transform raw e-commerce data into meaningful business insights using Advanced Excel, MySQL and Power BI.

## 2. Business Objectives

- Analyse overall sales and revenue performance.
- Identify high-performing product categories and sellers.
- Understand customer purchasing behaviour and repeat purchases.
- Analyse payment methods and order statuses.
- Examine delivery performance and data consistency.
- Develop interactive dashboards for business decision-making.

## 3. Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning, formulas, PivotTables and exploratory analysis |
| MySQL | Database management, SQL queries and business analysis |
| Power BI | Data modelling, DAX measures and interactive dashboards |

## 4. Dataset

**Dataset:** Brazilian E-Commerce Public Dataset by Olist

**Source:** [Olist Dataset – Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The project uses multiple related datasets:

- Orders
- Order Items
- Customers
- Products
- Sellers
- Payments
- Reviews
- Geolocation
- Product Category Translation

The orders dataset contains 99,441 records.

## 5. Project Workflow

### Phase 1: Excel Analysis

- Inspected and cleaned the datasets.
- Identified missing values and duplicate records.
- Performed date and data consistency checks.
- Applied COUNTIF, XLOOKUP, IF, AND, OR and other Excel functions.
- Created PivotTables and charts.
- Analysed monthly sales, customer behaviour, product categories and seller performance.

### Phase 2: MySQL Analysis

- Created the `ecommerce_analysis` database.
- Imported and structured multiple datasets.
- Established primary keys and foreign key relationships.
- Performed data validation.
- Used SQL concepts including:
  - SELECT, WHERE and ORDER BY
  - GROUP BY and HAVING
  - Aggregate functions
  - JOIN operations
  - Subqueries
  - DISTINCT and COUNT
- Conducted sales, customer, product, seller, payment and delivery analysis.

### Phase 3: Power BI Dashboards

Developed three interactive dashboard pages:
## 📊 Power BI Dashboard Previews

### 1. Executive Sales Overview
![Executive Sales Overview](Sales%20performance%20dashboard.png)

### 2. Product & Category Analysis
![Product & Category Analysis](Product%20%26%20Category%20Analysis%20Dashboard.png)

### 3. Customer & Seller Intelligence
![Customer & Seller Intelligence](Customer%20%26%20Seller%20Intelligence%20Dashboard.png)

**Dashboard 1 – Sales Performance Overview**
- Total Revenue
- Total Orders
- Total Customers
- Average Order Value
- Total Freight
- Monthly Revenue Trend
- Top 10 Product Categories by Revenue
- Order Status Distribution
- Top 10 States by Seller Revenue

**Dashboard 2 – Product & Category Analysis**
- Total Products
- Total Items Sold
- Total Product Revenue
- Total Categories
- Product Category Revenue Contribution
- Quantity Sold by Category
- Top 10 Products by Revenue
- Product Distribution by Weight Group

**Dashboard 3 – Customer & Seller Intelligence**
- Repeat Customers
- Repeat Customer Rate
- Active Sellers
- Average Orders per Customer
- Customer Type Distribution by State
- Revenue Decomposition Tree
- Customer Activity Matrix
- Seller Count by State

## 6. Key Business Findings

- Total product revenue analysed: R$13,591,643.70.
- Total orders analysed: 99,441.
- Average order value: R$136.68.
- November 2017 recorded the highest monthly revenue.
- São Paulo was the leading seller state by revenue.
- The top 10 product categories contributed approximately 62.36% of product revenue.

## 7. Project Structure

```text
E-Commerce-Sales-Analysis/
│
├── Excel/
│   ├── Ecommerce_Business_Analysis.xlsx
│   └── README.md
│
├── MySQL_Queries/
│   ├── SQL Analysis Queries
│
├── PowerBI/
│   ├── Power BI Dashboard (.pbix)
│   ├── Dashboard Report (.pdf)
│   └── README.md
│
├── .gitattributes
└── README.md
```

## 8. Project Limitations

- Product cost information was unavailable; therefore, actual profit and profit margins could not be calculated.
- A complete returns and refunds dataset was unavailable; therefore, actual return rates and refund analysis could not be calculated.
- Payments associated with cancelled orders do not necessarily indicate retained payments or completed refunds.

## 9. Skills Demonstrated

- Data Cleaning and Preparation
- Exploratory Data Analysis
- Advanced Microsoft Excel
- MySQL
- Database Management
- Data Modelling
- Power BI
- DAX Measures
- Data Visualization
- Business Intelligence
- Analytical Thinking

## 10. Conclusion

This project demonstrates an end-to-end data analytics workflow, from raw dataset preparation and SQL-based analysis to interactive Power BI dashboards.

It showcases the ability to work with relational datasets, perform business-oriented analysis and communicate findings through data visualizations.
