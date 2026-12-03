
# Olist E-Commerce Intelligence | End-to-End Data Analytics

![Python](https://img.shields.io/badge/Python-Data%20Analytics-blue)
![SQL](https://img.shields.io/badge/SQL%20Server-Advanced%20SQL-red)
![Power BI](https://img.shields.io/badge/Power%20BI-Business%20Intelligence-yellow)
![DAX](https://img.shields.io/badge/DAX-Advanced%20Analytics-green)

## Project Overview

This end-to-end data analytics project explores the Brazilian
Olist E-Commerce marketplace to uncover actionable insights
into sales performance, customer purchasing behaviour,
seller performance, delivery efficiency and customer satisfaction.

The project demonstrates a complete analytics lifecycle,
from raw data profiling and cleaning to statistical analysis,
advanced SQL querying and interactive Power BI reporting.

## Business Objectives

- Evaluate overall marketplace sales and order performance.
- Identify high-performing product categories and sellers.
- Analyse monthly sales trends and growth.
- Understand repeat purchasing and customer spending behaviour.
- Identify regional delivery delays and operational challenges.
- Investigate the relationship between delivery performance
  and customer satisfaction.
- Develop interactive dashboards to support business decisions.

## Dataset

Source: Brazilian E-Commerce Public Dataset by Olist

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The dataset contains historical marketplace transactions
from 2016 to 2018.

| Dataset | Records |
|---|---:|
| Orders | 99,441 |
| Order Items | 112,650 |
| Customers | 99,441 |
| Products | 32,951 |
| Sellers | 3,095 |
| Payments | 103,886 |
| Reviews | 99,224 |
| Geolocation | 1,000,163 |
| Product Category Translation | 71 |

## Technology Stack

| Technology | Application |
|---|---|
| Python | Data profiling, cleaning, transformation and EDA |
| Pandas and NumPy | Data manipulation and analytical calculations |
| Matplotlib and Seaborn | Exploratory data visualisation |
| SciPy | Statistical analysis and hypothesis testing |
| SQL Server | Database management and analytical querying |
| SSMS | SQL development and validation |
| Power BI | Interactive business intelligence reporting |
| DAX | KPIs, ranking, filter context and time intelligence |
| VS Code and Jupyter | Python development environment |
| GitHub | Project documentation and version control |

## Project Workflow

Raw Data
→ Data Profiling
→ Data Cleaning
→ Data Transformation
→ Exploratory Data Analysis
→ Statistical Analysis
→ SQL Server Analysis
→ Power BI Data Modelling
→ Advanced DAX
→ Interactive Reporting

## Data Cleaning and Transformation

- Profiled nine source datasets for missing values,
  duplicates, data types and inconsistencies.
- Validated primary keys and relationships between datasets.
- Identified 1,411 orders with data quality issues.
- Detected chronological inconsistencies in order timestamps.
- Created business-rule validation flags.
- Removed 261,831 exact duplicate geolocation records.
- Standardised and translated product category names.
- Aggregated order items, payments and reviews at order level.
- Calculated delivery duration, processing time and delays.
- Estimated customer-to-seller geographical distance
  using the Haversine formula.
- Created analysis-ready datasets for SQL Server and Power BI.

## Key Business KPIs

| Metric | Result |
|---|---:|
| Total Orders | 99,441 |
| Delivered Orders | 96,478 |
| Delivery Completion Rate | 97.02% |
| Total Merchandise Sales | R$13,221,498.11 |
| Average Order Value | R$137.04 |
| Unique Customers | 96,096 |
| Purchasing Customers | 93,358 |
| Repeat Customers | 2,801 |
| Repeat Customer Rate | 3.00% |
| Average Delivery Duration | 12.56 days |
| Median Delivery Duration | 10.22 days |
| On-Time Delivery Rate | 93.23% |
| Late Deliveries | 6,534 |
| Average Review Score | 4.09 / 5 |

Merchandise sales represent product sales from delivered
orders, excluding freight charges. They do not represent
Olist's corporate revenue or profit.

On-time delivery includes early deliveries and deliveries
completed on the estimated calendar date.

## Power BI Dashboards

The report includes four interactive pages with synchronized
year and customer state slicers, page navigation and
Reset Filters buttons.

### 1. Executive Overview

Provides a consolidated view of business performance,
merchandise sales, orders, customers and delivery efficiency.

![Executive Overview](screenshots/01_executive_overview.png)

### 2. Sales and Product Intelligence

Explores monthly sales growth, product category contributions,
seller state performance and category rankings.

![Sales and Products](screenshots/02_sales_products.png)
### 3. Customer Intelligence

Analyses one-time and repeat customers, average customer
spending, geographical distribution and payment preferences.

![Customer Intelligence](screenshots/03_customer_intelligence.png)

### 4. Logistics and Customer Satisfaction

Evaluates regional delivery duration, late delivery rates
and customer ratings by delivery performance.

![Logistics and Satisfaction](screenshots/04_logistics_satisfaction.png)

## Key Analytical Findings

### Sales and Product Performance

- Delivered merchandise sales reached R$13.22 million.
- Health and beauty was the highest-performing product
  category, generating approximately R$1.23 million.
- The top five product categories contributed approximately
  39.83% of total merchandise sales.
- Sao Paulo-based sellers contributed approximately
  64.36% of delivered merchandise sales.
- November 2017 recorded the highest monthly merchandise
  sales, at approximately R$987,765.

### Customer Purchasing Behaviour

- Approximately 97% of purchasing customers placed only
  one delivered order during the observed period.
- Only 3% placed multiple delivered orders.
- Average one-time customer spending was R$137.96.
- Average repeat customer spending was R$260.05.
- Repeat customers spent approximately 88.5% more per
  customer during the observed period.
- Credit cards accounted for approximately 73.92% of
  known payment records.

### Logistics Performance

- Average delivery duration was 12.56 days.
- Approximately 93.23% of evaluated deliveries arrived
  on or before their estimated delivery date.
- Alagoas recorded a late delivery rate of 21.41%,
  compared with the overall rate of 6.77%.
- Sao Paulo recorded a significantly lower late delivery
  rate of approximately 4.49%.
- Regional comparisons excluded states with fewer than
  100 qualifying orders.

## Statistical Analysis

The project applied descriptive and inferential statistics
to investigate business performance and customer satisfaction.

### Techniques Used

- Mean, median and standard deviation
- Quartiles and interquartile range
- Distribution and skewness analysis
- Pearson correlation
- Spearman rank correlation
- Mann-Whitney U hypothesis testing

### Delivery Performance and Customer Ratings

| Delivery Performance | Average Order Rating |
|---|---:|
| Early | 4.29 |
| On Time | 4.04 |
| Late | 2.27 |

The Mann-Whitney U test identified a statistically
significant difference between the review score distributions
of punctual and late deliveries (p < 0.001).

Delivery delays were associated with lower customer ratings.
However, statistical association does not establish causation.

## Advanced SQL Analysis

The SQL analysis is organised into five scripts:

| Script | Purpose |
|---|---|
| 01_business_kpis.sql | Core business performance |
| 02_monthly_sales_analysis.sql | Monthly growth and cumulative sales |
| 03_seller_ranking.sql | Seller and regional performance |
| 04_customer_behaviour.sql | Customer segmentation and spending |
| 05_delivery_performance.sql | Delivery efficiency and customer ratings |

### SQL Skills Demonstrated

- Common Table Expressions (CTEs)
- JOIN operations
- Conditional aggregation
- Window functions
- ROW_NUMBER, RANK and DENSE_RANK
- LAG and PARTITION BY
- Running totals
- GROUP BY and HAVING
- Business KPI calculations
- Cross-platform data reconciliation

## Power BI and Advanced DAX

### Data Modelling

- Order-level central table
- Order items, payments and reviews detail tables
- One-to-many relationships
- Dedicated calendar table
- Single-direction filter propagation

### DAX Techniques

- CALCULATE
- DIVIDE
- DISTINCTCOUNT
- SUMX
- FILTER
- VALUES
- ALL
- ALLSELECTED
- RANKX
- VAR and RETURN
- DATEADD
- SAMEPERIODLASTYEAR
- TOTALYTD

### Reporting Features

- Interactive KPI cards
- Monthly sales and growth analysis
- Dynamic category rankings
- Conditional formatting
- Customer segmentation
- Synchronized slicers
- Page navigation
- Reset Filters buttons
- Custom report theme

## Business Recommendations

1. Investigate repeat purchasing campaigns and customer
   loyalty initiatives to improve repeat customer engagement.

2. Prioritise high-performing product categories while
   monitoring excessive concentration in specific categories
   and seller regions.

3. Investigate logistics bottlenecks in states with high
   late delivery rates.

4. Prioritise delivery improvement opportunities using
   both late delivery rates and absolute late order volumes.

5. Improve delivery reliability and proactive customer
   communication to support customer satisfaction.

## Repository Structure

    olist-ecommerce-analytics/
    |
    |-- notebooks/
    |   |-- 01_olist_data_profiling.ipynb
    |   |-- 02_olist_data_cleaning.ipynb
    |   |-- 03_olist_data_transformation.ipynb
    |   |-- 04_olist_exploratory_data_analysis.ipynb
    |
    |-- SQL/
    |   |-- 01_business_kpis.sql
    |   |-- 02_monthly_sales_analysis.sql
    |   |-- 03_seller_ranking.sql
    |   |-- 04_customer_behaviour.sql
    |   |-- 05_delivery_performance.sql
    |
    |-- powerbi/
    |   |-- Olist_Ecommerce_Analytics.pbix
    |
    |-- images/
    |   |-- 01_executive_overview.png
    |   |-- 02_sales_products.png
    |   |-- 03_customer_intelligence.png
    |   |-- 04_logistics_satisfaction.png
    |
    |-- .gitignore
    |-- README.md

## How to Reproduce the Analysis

1. Download the original Olist dataset from Kaggle.
2. Install Python and the required analytical libraries.
3. Update dataset paths in the notebooks to match your
   local folder structure.
4. Execute the four Jupyter notebooks in numerical order.
5. Import the transformed datasets into SQL Server.
6. Execute the five SQL analysis scripts.
7. Open the Power BI report in Power BI Desktop.
8. Update the SQL Server connection before refreshing
   the imported data.

Raw and transformed CSV files are not separately included
in the repository. The imported Power BI report may contain
a cached copy of the analytical datasets.

## Data Validation

Key business metrics were reconciled across Python,
SQL Server and Power BI using consistent business
definitions and filter contexts.

Validation included order counts, merchandise sales,
customer segmentation, payment records and sampled
regional logistics results.

## Analytical Limitations

- The dataset represents historical transactions
  rather than current marketplace performance.
- Repeat purchasing is measured within the observed
  dataset period, not across customer lifetimes.
- Geographical distances are straight-line estimates,
  not actual transportation routes.
- Merchandise sales exclude freight and do not measure profit.
- Payment preferences represent payment records rather
  than unique customers.
- Statistical relationships do not establish causality.

## Skills Demonstrated

Data Cleaning | Data Transformation | Exploratory Data Analysis
| Statistical Analysis | SQL Server | Advanced SQL
| Data Modelling | Power BI | Advanced DAX
| Business Intelligence | Data Validation
| Dashboard Development | Business Storytelling

## Conclusion

This project demonstrates the ability to transform complex
raw transactional data into meaningful business intelligence
through Python, SQL, statistical analysis and Power BI.

The final report provides actionable insights across
commercial performance, customer behaviour and logistics,
supporting data-driven business decision-making.

