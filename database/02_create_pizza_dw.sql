-- ============================================================================
-- Data Warehouse Database: pizza_dw (Star Schema)
-- Populated by Talend Open Studio ETL Jobs
-- ============================================================================

CREATE TABLE IF NOT EXISTS dim_date (
    date_id SERIAL PRIMARY KEY,
    full_date DATE UNIQUE NOT NULL,
    day INT NOT NULL,
    month INT NOT NULL,
    month_name VARCHAR(20) NOT NULL,
    quarter INT NOT NULL,
    year INT NOT NULL,
    day_of_week VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS dim_order (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS dim_pizza (
    pizza_id VARCHAR(50) PRIMARY KEY,
    pizza_type_id VARCHAR(50) NOT NULL,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    size VARCHAR(10) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    ingredients TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS fact_sales (
    fact_id SERIAL PRIMARY KEY,
    order_details_id INT UNIQUE NOT NULL,
    order_id INT NOT NULL REFERENCES dim_order(order_id),
    date_id INT NOT NULL REFERENCES dim_date(date_id),
    pizza_id VARCHAR(50) NOT NULL REFERENCES dim_pizza(pizza_id),
    quantity INT NOT NULL,
    total_price NUMERIC(10, 2) NOT NULL
);

-- Indexes on foreign keys for faster Power BI star-schema queries
CREATE INDEX IF NOT EXISTS idx_fact_sales_date_id ON fact_sales(date_id);
CREATE INDEX IF NOT EXISTS idx_fact_sales_order_id ON fact_sales(order_id);
CREATE INDEX IF NOT EXISTS idx_fact_sales_pizza_id ON fact_sales(pizza_id);
