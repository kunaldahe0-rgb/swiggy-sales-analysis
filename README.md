# swiggy-sales-analysis
Swiggy sales analysis of 197K dish records across 28 Indian cities, using SQL for cleaning and analysis and Excel for pivot tables and a dashboard. Includes a slide-style insight report.



Swiggy Sales Analysis (SQL + Excel)

Analysis of 197K Swiggy dish records (Jan to Aug 2025) from 993 restaurants in 28 Indian cities. The data is cleaned and analysed with SQL, and summarised with Excel pivot tables and a dashboard. Findings are in a slide-style report.

Report (slides): reports/Swiggy_Insight_Report.pdf

Key numbers
Total sales	Dish records	Avg dish price	Avg rating	Restaurants	Cities
₹53.0M	197,404	₹268.50	4.34	993	28
Key insights
Demand is flat. Monthly sales stay within ₹6.3M to ₹6.8M. The Q3 "drop" only appears because Q3 has two months of data. Per month: Q1 ₹6.56M, Q2 ₹6.63M, Q3 ₹6.72M.
Karnataka (Bengaluru) leads with ₹5.46M (10.3%), mainly because it has about 2x the records of other cities. Average price per dish is higher in Uttar Pradesh, Goa and Telangana.
Veg gives 64.5% of sales. Non-veg dishes cost 33% more (₹325 vs ₹245) with almost equal ratings.
Five chains (KFC, McDonald's, Pizza Hut, Burger King, Domino's) hold 25.4% of sales.
Dishes above ₹300 are 30% of records but 54% of sales.
40% of records have zero ratings, so ratings need careful reading.

Monthly sales Top states

Repository structure
swiggy-sales-analysis/
├── data/
│   ├── raw/swiggy_data.csv              # original dataset (197,430 rows)
│   └── pivot_tables/                    # Excel pivot-table exports
├── sql/
│   ├── 01_create_and_clean.sql          # create table, load, data-quality checks, de-duplicate
│   ├── 02_analysis_queries.sql          # 11 analysis queries
│   └── results/                         # output of each query as CSV
├── excel/Swiggy_Analysis_Dashboard.xlsx # KPI tiles, charts and summary sheets
├── images/                              # charts used in the report
├── reports/Swiggy_Insight_Report.pdf    # slide-style insight report
├── LICENSE
└── README.md
Data dictionary
Column	Description
State, City	Location (each city maps to one state)
Order Date, Day, Week, Month, Quarter	Date fields (1 Jan to 31 Aug 2025)
Restaurant Name, Location	Restaurant and its locality
Category	Menu category
Dish Name	Dish listed on the menu
Food Type	Veg or Non-Veg
Price (INR)	Dish price in rupees
Rating, Rating Count	Average rating and number of ratings
How to reproduce
Open MySQL 8+, PostgreSQL or SQLite (or a tool like DBeaver or MySQL Workbench).
Run sql/01_create_and_clean.sql. It creates the table, shows how to load data/raw/swiggy_data.csv, checks quality (0 nulls, 26 duplicate rows) and creates the clean table swiggy (197,404 rows).
Run the queries in sql/02_analysis_queries.sql. Results match the files in sql/results/.
Open excel/Swiggy_Analysis_Dashboard.xlsx to see the KPIs, summary sheets and charts.
SQL skills shown

Data-quality checks, DISTINCT de-duplication, GROUP BY and HAVING, CASE WHEN price bands, sub-queries for share of total, CTEs and window functions (cumulative share).

Limitations
"Sales" is the sum of listed dish prices, not confirmed orders, so it is a proxy for demand.
City coverage is uneven (Bengaluru about 2x the others), so compare average price per dish as well as totals.
Data ends on 31 Aug 2025, so there is no full Q3 and no year-on-year view.
Tools

SQL, Microsoft Excel (pivot tables, charts, dashboard)

Author

Kunal Dahe, aspiring Data Analyst, Nagpur, India
