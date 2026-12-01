# Pizza Sales Business Intelligence & Data Warehouse

An end-to-end Business Intelligence project analyzing **48,620 order line items** across **21,350 orders** (2015) using **PostgreSQL**, **Talend Open Studio**, and **Power BI**. The pipeline extracts raw CSV sales data into a staging database (`pizza_source`), transforms it via Talend ETL jobs into a Star Schema data warehouse (`pizza_dw`), and visualizes key revenue and ordering trends in an interactive Power BI dashboard.

![Pizza Sales Power BI Dashboard](bi_dashboard/dashboard_preview.png)

## Tech Stack & Architecture
* **Database:** PostgreSQL (`pizza_source` staging & `pizza_dw` Star Schema: `fact_sales`, `dim_date`, `dim_order`, `dim_pizza`)
* **ETL:** Talend Open Studio (`Load_DIM_DATE`, `Load_DIM_ORDER`, `Load_DIM_PIZZA`, `Load_FACT_SALES`)
* **BI & Visualization:** Power BI Desktop & DAX

## Repository Structure
* `data/` - Raw CSV datasets
* `database/` - PostgreSQL DDL scripts
* `etl_talend/` - Exported Talend ETL jobs
* `bi_dashboard/` - Power BI report (`.pbix`), DAX measures, and dashboard screenshot
* `docs/` - Full project documentation ([View PDF](docs/PizzaSales_BI_Project.pdf))
