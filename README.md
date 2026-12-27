# MandiLens India – Tomato Market Price Analysis

An end-to-end data analytics project analysing tomato market prices in Ahmedabad, Gujarat, using **MySQL, Python, and Power BI**. This project explores historical price trends, market-wise price differences, price distribution, and agricultural commodity price fluctuations.

## 1. Project Overview

Agricultural commodity prices fluctuate over time due to changes in supply, demand, seasonal conditions, and market activity.

The objective of this project is to analyse historical tomato market price data, identify pricing patterns, compare market performance, and communicate meaningful insights through interactive visualisations.

The project follows an end-to-end data analytics workflow, from data exploration and SQL analysis to Python-based EDA and Power BI dashboard development.

## 2. Project Objectives

- Analyse historical tomato market prices.
- Identify average, minimum, and maximum prices.
- Understand yearly changes in average modal prices.
- Compare average prices across different agricultural markets.
- Examine price distribution and potential outliers.
- Categorise prices into High, Medium, and Low.
- Present findings through an interactive Power BI dashboard.

## 3. Dataset Information

| Attribute | Details |
|---|---|
| Commodity | Tomato |
| District | Ahmedabad |
| State | Gujarat |
| Total Records | 5,398 |
| Total Columns | 11 |
| Time Period | 2011–2026 |
| Dataset Format | CSV |

**Important dataset columns:**

- Arrival_Date
- Commodity
- Commodity_Code
- District
- Grade
- Market
- Max_Price
- Min_Price
- Modal_Price
- State
- Variety

The dataset contains market arrival dates and corresponding minimum, maximum, and modal prices.

## 4. Technology Stack

| Technology | Application |
|---|---|
| MySQL 8 | Data querying and analysis |
| Python | Exploratory Data Analysis |
| Pandas | Data manipulation |
| NumPy | Numerical calculations |
| Matplotlib | Data visualisation |
| Seaborn | Statistical visualisation |
| Power BI | Interactive dashboard development |

## 5. Project Workflow

### Step 1 – Data Exploration and Preparation

Used Python and Pandas to understand the dataset structure and prepare it for analysis.

Activities performed:

- Inspected dataset dimensions and column names.
- Examined data types and statistical summaries.
- Checked missing values.
- Checked duplicate records.
- Converted Arrival_Date into datetime format.
- Created a working copy of the dataset.
- Explored price statistics and distributions.

**Data quality checks:**
- Missing values: 0
- Duplicate records: 0

### Step 2 – SQL Analysis (MySQL)

Performed analytical queries using MySQL to explore historical tomato prices.

**SQL concepts applied:**

- SELECT, WHERE and ORDER BY
- Aggregate functions: AVG(), MIN(), MAX(), COUNT()
- GROUP BY and HAVING
- DISTINCT and LIMIT
- CASE statements for price categorisation
- ALTER TABLE and UPDATE
- Subqueries
- Common Table Expressions (CTEs)
- RANK(), DENSE_RANK() and ROW_NUMBER()
- LAG() for year-over-year comparison
- Window functions

**Key SQL analysis:**

- Calculated average, minimum, and maximum modal prices.
- Identified the highest-priced records.
- Calculated yearly and monthly average prices.
- Compared yearly average prices.
- Categorised prices into High, Medium, and Low.
- Calculated the difference between maximum and minimum prices.
- Applied ranking functions to price records.
- Compared yearly averages using LAG().

### Step 3 – Python Exploratory Data Analysis

Used Python libraries to perform exploratory analysis and understand tomato price behaviour.

**Libraries:**
- Pandas
- NumPy
- Matplotlib
- Seaborn

**Analysis performed:**

- Dataset inspection and statistical summaries.
- Missing-value and duplicate checks.
- Date conversion and year extraction.
- Average, minimum, maximum, and standard deviation calculations.
- Year-wise average modal price analysis.
- Historical price trend visualisation.
- Boxplot analysis of modal price distribution.

### Step 4 – Power BI Dashboard

Developed an interactive Power BI dashboard titled **Tomato Market Price Analysis**.

**Dashboard features:**

1. Average Price KPI – Displays average modal price.
2. Maximum Price KPI – Displays the maximum recorded price.
3. Minimum Price KPI – Displays the minimum recorded price.
4. Yearly Price Trend – Shows average modal price across years.
5. Market-wise Price Comparison – Compares average modal prices across agricultural markets.
6. Market Slicer – Filters results by market.
7. Year Slicer – Allows users to explore different years.

## 6. Key Analytical Findings

### Overall Price Statistics

| Metric | Value |
|---|---:|
| Average Modal Price | ₹1,566.46 |
| Maximum Modal Price | ₹14,000 |
| Minimum Modal Price | ₹125 |
| Standard Deviation | ₹1,299.24 |

*Note: The Power BI KPI cards for maximum and minimum prices display ₹16,000 and ₹100 respectively, based on the Max_Price and Min_Price columns.*

### Yearly Price Trend

- 2024 recorded the highest yearly average modal price at ₹2,919.05.
- Average modal prices increased substantially between 2018 and 2024, with fluctuations.
- Prices declined after reaching the 2024 peak.
- The 2026 yearly average in the available dataset was ₹2,005.08.

### Market-wise Price Comparison

| Market | Average Modal Price |
|---|---:|
| Ahmedabad APMC | ₹2,226.15 |
| Ahmedabad | ₹1,667.26 |
| Dholka (Market Yard Veg) | ₹1,484.52 |
| Dholka (Koth) | ₹1,103.54 |
| Dholka | ₹873.90 |

**Key observation:** Ahmedabad APMC recorded the highest average modal price among the five markets displayed in the dashboard, while Dholka recorded the lowest.

## 7. Business Insights

The analysis provides several useful observations:

- Tomato prices show considerable variation across the analysed period.
- Ahmedabad APMC has a higher average modal price than the other displayed markets.
- The yearly trend shows that prices do not increase consistently.
- The 2024 average modal price was notably higher than the surrounding years.
- Market-wise comparisons help identify differences in historical pricing.

These findings can help users understand historical agricultural price movements and compare market-level pricing patterns.

## 8. Dashboard Preview

![Tomato Market Price Analysis Dashboard](screenshots/dashboard.png)

## 9. Repository Structure

```text
MandiLens-India/
│
├── farm.sql
├── farm.ipynb
├── farm.pbix
├── tomato.csv
│
├── screenshots/
│   └── dashboard.png
│
└── README.md
```

## 10. Skills Demonstrated

- Data cleaning and preparation
- Exploratory Data Analysis (EDA)
- SQL querying and aggregation
- Subqueries and CTEs
- Window functions and ranking
- Python data manipulation
- Statistical analysis
- Data visualisation
- Power BI dashboard development
- Business insight generation

## 11. Project Outcome

Successfully developed an end-to-end agricultural market price analysis project using MySQL, Python, and Power BI.

The project demonstrates practical experience in working with structured datasets, performing analytical queries, exploring historical price trends, comparing market performance, and presenting findings through interactive dashboards.

---

**Project Name:** MandiLens India – Tomato Market Price Analysis  
**Domain:** Agriculture / Market Price Analytics  
**Tools:** MySQL | Python | Power BI  
**Project Type:** End-to-End Data Analytics Project
