\# Sales Performance Analysis Using SQL and Excel



\## Project Overview



This project analyzes sales data using \*\*Microsoft SQL Server (SSMS) and Microsoft Excel\*\* to identify revenue trends, top-performing products, valuable customers, and key business opportunities.



The project follows a business-oriented analytics workflow: data validation, SQL querying, exploratory analysis, dashboard development, and cross-validation of results.



\## Business Objectives



The main objective is to turn raw sales transaction data into actionable business insights by answering the following questions:



1\. What are the total recorded sales, number of orders, and units sold?

2\. How do sales change month by month and year by year?

3\. Which product lines generate the highest revenue?

4\. Which individual products perform best and worst by sales?

5\. Which countries generate the most sales?

6\. Which customers contribute the most revenue?

7\. What percentage of total sales comes from each product line?

8\. How do sales vary by deal size?

9\. How are sales distributed across order statuses?

10\. Do the Excel dashboard results match the SQL results?



\## Tools and Technologies



\- \*\*Microsoft SQL Server / SSMS\*\* — data validation, aggregation, ranking, and business analysis

\- \*\*Microsoft Excel\*\* — data exploration, charts, interactive dashboard, and validation

\- \*\*SQL\*\* — `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, aggregate functions, `COUNT(DISTINCT)`, `CASE`, `CAST`, date functions, and window functions



\## Dataset



\*\*Dataset:\*\* Sales Data Sample (`sales\_data\_sample.csv`)



The dataset contains sales transaction records with fields relating to order dates, quantities, sales, product lines, product codes, customers, countries, order statuses, and deal sizes.



\### Dataset Summary



| Metric | Value |

|---|---:|

| Total records | 2,823 |

| Distinct orders | 307 |

| Distinct customer names | 92 |

| Product lines | 7 |

| Distinct product codes | 109 |

| First order date | January 6, 2003 |

| Last order date | May 31, 2005 |



\*Note: These counts reflect the dataset used in this project.\*



\## Project Workflow



\### 1. Data Validation



Performed SQL checks to examine:



\- Total row count and dataset completeness

\- Missing and blank values in selected fields

\- Order date consistency with month and year columns

\- Invalid or missing quantity, price, and sales values

\- Duplicate order-number and order-line combinations

\- Differences between recorded sales and quantity multiplied by price



Missing optional address details were retained rather than fabricated.



\*\*Data-quality finding:\*\* Some records have material differences between `SALES` and `QUANTITYORDERED × PRICEEACH`. The analysis preserves the recorded `SALES` values and documents the discrepancy rather than silently replacing the source data.



\### 2. SQL Business Analysis



SQL queries were used to analyze:



\- Overall sales KPIs

\- Monthly and annual sales trends

\- Product-line revenue and contribution percentages

\- Top and bottom products by recorded sales

\- Country-level sales performance

\- Top customers by recorded sales

\- Sales by deal size

\- Order-status distribution

\- Dataset date coverage



\### 3. Excel Dashboard



The planned Excel dashboard will present the analysis through KPI cards, charts, and summary tables.



Planned dashboard components:



\- Total recorded sales, orders, and units sold

\- Monthly sales trend

\- Annual sales comparison

\- Product-line sales contribution

\- Top-performing products

\- Sales by country

\- Top customers

\- Deal-size distribution

\- Order-status distribution



\### 4. Validation



The Excel dashboard will be checked against the corresponding SQL query results to verify that totals, rankings, percentages, and date aggregations are consistent.



\## Preliminary Findings



Based on the SQL results:



\- \*\*Total recorded sales:\*\* 10,032,628.85

\- \*\*Highest-sales year:\*\* 2004, with recorded sales of 4,724,162.59

\- \*\*Highest-sales month:\*\* November 2004, with recorded sales of 1,089,480.01

\- \*\*Leading product line:\*\* Classic Cars, contributing approximately 39.07% of recorded sales

\- \*\*Leading country:\*\* USA, with recorded sales of 3,627,982.83

\- \*\*Top customer:\*\* Euro Shopping Channel, with recorded sales of 912,294.11

\- \*\*Top product by recorded sales:\*\* `S18\_3232`, with recorded sales of 282,845.42

\- \*\*Largest deal-size contribution:\*\* Medium, contributing approximately 60.68% of recorded sales

\- \*\*Most common order status:\*\* Shipped, with 286 distinct orders



These are preliminary findings from the SQL analysis. Revenue does not necessarily equal collected cash or profit.



\## Important Analytical Considerations



\- The dataset spans January 6, 2003, through May 31, 2005. The year 2005 is incomplete, so full-year sales comparisons require caution.

\- Sales amounts are based on the source `SALES` field.

\- Product performance is measured by recorded sales, not profit, because product cost data is not included.

\- Order-status sales represent sales associated with records in each status; they do not establish whether payment was collected.

\- Missing optional address fields are not imputed with invented values.



\## Repository Structure



```text

Sales-Analysis-Project/

│

├── sales\_analysis.sql

├── sales\_data\_sample.csv

├── excel\_dashboard/

│   └── sales\_dashboard.xlsx

├── screenshots/

│   └── dashboard\_preview.png

└── README.md

```



\*This is the intended structure; include files and folders as they are created.\*



\## How to Reproduce the Analysis



1\. Obtain the source dataset and save it as `sales\_data\_sample.csv`.

2\. Open SQL Server Management Studio and connect to your SQL Server instance.

3\. Create or select the `Sales Analysis` database.

4\. Import the dataset into a table named `dbo.sales\_data\_sample`.

5\. Open `sales\_analysis.sql` and execute the queries in the documented order.

6\. Open the Excel dashboard workbook once it has been created.

7\. Compare Excel results against SQL outputs for the same date range, grouping, and sales definition.



\## Future Improvements



\- Add year-over-year and same-period sales comparisons.

\- Analyze customer concentration and repeat-purchase behavior.

\- Add interactive date, country, and product-line filters.

\- Automate data refresh and SQL-to-Excel reporting.

\- Add profit and margin analysis if reliable cost data becomes available.



\## Conclusion



This project demonstrates practical SQL skills, data-quality validation, business-focused sales analysis, and Excel dashboard development. It emphasizes not only generating reports, but also validating data and interpreting results with appropriate business context.



\## Data Source



Include the original dataset source URL and any required attribution or license details here.



\---



\*\*Author:\*\* Your Name  

\*\*Project Type:\*\* Data Analytics Portfolio Project  

\*\*Tools:\*\* Microsoft SQL Server, SSMS, Microsoft Excel

