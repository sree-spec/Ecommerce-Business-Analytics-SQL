# E-Commerce Business Intelligence & Customer Analytics

## About the project

I worked with the Olist Brazilian e-commerce dataset to understand how an online marketplace performs. I used MySQL to analyse orders, sales, customer behaviour, payments and product performance. My aim was to practise SQL on a relational database and learn how to turn query results into useful business findings.

**Tools:** MySQL 8+, MySQL Workbench and SQL.

## Dataset

[Olist Brazilian E-Commerce Dataset on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dataset includes 99,441 orders in my imported orders table and nine related datasets. The original CSV files can be downloaded from Kaggle and are kept outside the public repository.

| Table | Information |
|---|---|
| customers | Customer IDs and locations |
| orders | Order status and purchase and delivery dates |
| order_items | Items, sellers, prices and freight charges |
| order_payments | Payment methods and amounts |
| order_reviews | Ratings and review details |
| products | Product categories and dimensions |
| sellers | Seller IDs and locations |
| geolocation | ZIP codes and coordinates |
| categorytranslation | English product category names |

## Database design

I created nine tables, imported the CSV files and used MySQL Workbench to generate the database diagram.

![Database ER diagram](ER_Diagram/Ecommerce_ER_Diagram.png)

## SQL work

I started with data quality checks for missing values, duplicates and invalid records, then moved on to exploratory analysis and business calculations.

| Topic | SQL file |
|---|---|
| Database creation | [01_Database_Creation.sql](SQL/01_Database_Creation.sql) |
| Table creation | [02_Table_Creation.sql](SQL/02_Table_Creation.sql) |
| Data cleaning | [03_Data_Cleaning.sql](SQL/03_Data_Cleaning.sql) |
| Exploratory data analysis | [04_Exploratory_Data_Analysis.sql](SQL/04_Exploratory_Data_Analysis.sql) |
| JOINs | [05_Joins.sql](SQL/05_Joins.sql) |
| Subqueries | [06_Subqueries.sql](SQL/06_Subqueries.sql) |
| String and date functions | [07_String_and_Date_Functions.sql](SQL/07_String_and_Date_Functions.sql) |
| Common Table Expressions | [08_CTE.sql](SQL/08_CTE.sql) |
| Window functions | [09_Window_Functions.sql](SQL/09_Window_Functions.sql) |
| Business analytics | [10_Business_Analytics.sql](SQL/10_Business_Analytics.sql) |

I practised grouping, aggregate functions, CASE WHEN, conditional counting, JOINs, subqueries, date functions and CTEs. I also studied examples of ranking functions, PARTITION BY, running totals, LAG and LEAD. The window function exercises and extended business analysis scripts are included for further practice and have not yet been validated.

## What I found

| Analysis | Main finding | Query output |
|---|---|---|
| Order performance | 96,478 of 99,441 orders were delivered (97.02%). | [Result](Screenshots/01_Business_KPIs.png) |
| Product performance | Health and beauty had the highest recorded item sales value (R$1.26 million). | [Result](Screenshots/02_Product_Performance.png) |
| Seller performance | The leading seller recorded R$229,472.63 in item sales. | [Result](Screenshots/03_Seller_Performance.png) |
| Customer locations | São Paulo had the largest customer base, with 40,302 unique customers. | [Result](Screenshots/04_Customer_Distribution.png) |
| Repeat customers | 3.12% of unique customers placed multiple orders. | [Result](Screenshots/05_Repeat_Customers.png) |
| Payments | Credit cards accounted for 73.92% of payment records. | [Result](Screenshots/06_Payment_Analysis.png) |
| Reviews | Around 77% of review records had four or five stars. | [Result](Screenshots/07_Customer_Reviews.png) |
| Monthly orders | Orders increased from 4,631 in October 2017 to 7,544 in November. | [Result](Screenshots/08_Monthly_Trends.png) |

The low repeat purchase percentage was one of the more interesting findings. I would like to investigate whether delivery times and review ratings are related to repeat purchasing.

[Read the full business insights](Business_Insights/Business_Insights.md)

## How to run the project

1. Download the CSV files from the dataset link above.
2. Open MySQL Workbench and use scripts 01 and 02 to set up a fresh database.
3. Import customers, products, sellers and category translation first, followed by orders and the dependent order tables. Geolocation can be imported separately. Let the surrogate IDs for reviews and geolocation generate automatically.
4. Run the data quality checks and then the analysis queries individually.

The schema script is a reconstruction of the local database and should be checked against the actual schema before reuse. There is no automated CSV loader, and the full script package has not been tested end to end.

## Notes

- Item sales include all recorded order statuses unless a query explicitly filters them. They do not represent confirmed revenue or profit.
- Payment percentages are based on payment records; repeat purchase percentage is not a churn rate.
- The review import needs further validation. The monthly screenshot also has some partially obscured results.
- ZIP code prefixes can repeat in the geolocation table, so joining directly on them can duplicate records.

## Author

Sreehari S — Independent SQL portfolio project for entry-level data analyst preparation.
