# SQL Data Warehouse Project

A data warehouse project built with Microsoft SQL Server using the Medallion Architecture (Bronze, Silver, and Gold). The project integrates CRM and ERP data, performs data cleaning and transformation, and provides an analytical data model.

## Data Architecture

```mermaid
flowchart LR
    A[CRM CSV Files] --> C[Bronze Layer]
    B[ERP CSV Files] --> C
    C --> D[Silver Layer]
    D --> E[Gold Layer]
    E --> F[Reporting and Analytics]
```

- **Bronze:** Loads raw CSV data into SQL Server using `BULK INSERT`.
- **Silver:** Cleans and standardizes data, removes duplicate customer records, handles missing values, and transforms dates and sales information.
- **Gold:** Integrates CRM and ERP data into a star schema using SQL views.

## Technologies

- Microsoft SQL Server
- T-SQL
- CSV files
- Stored Procedures
- SQL Views
- ETL
- Dimensional Modeling

## Project Structure

```text
sql_dwh_project/
├── bronze/
│   ├── create_bronze_tables.sql
│   ├── bulk_load_to_bronze_crm_cust.sql
│   └── bronze_checks.sql
├── silver/
│   ├── silver_create_tables.sql
│   ├── loads.sql
│   ├── silver_cleaning_normalization.sql
│   └── silver_checks.sql
├── gold/
│   ├── gold_layer.sql
│   └── gold_checks.sql
├── source_crm/
│   ├── cust_info.csv
│   ├── prd_info.csv
│   └── sales_details.csv
├── source_erp/
│   ├── CUST_AZ12.csv
│   ├── LOC_A101.csv
│   └── PX_CAT_G1V2.csv
└── README.md
```

## Data Model

| View | Type | Description |
| --- | --- | --- |
| `gold.dim_customers` | Dimension | Customer details, demographics, and country |
| `gold.dim_products` | Dimension | Product details, categories, and costs |
| `gold.fact_sales` | Fact | Sales transactions, quantities, prices, and dates |

## Data Quality

The project includes SQL checks for duplicate records, missing values, invalid dates, inconsistent sales calculations, and unmatched dimension keys.

## Getting Started

1. Create a database named `DataWareHouse` in SQL Server and select it.
2. Run `bronze/create_bronze_tables.sql` to create the schemas and Bronze tables.
3. Update the CSV file paths in `bronze/bulk_load_to_bronze_crm_cust.sql`, run the script, and execute `EXEC bronze.load_bronze;`.
4. Run `silver/silver_create_tables.sql` and then `silver/loads.sql`. The latter defines and executes the `silver.load_bronze` procedure.
5. Run the three view definitions in `gold/gold_layer.sql` in separate batches, in their existing order.
6. Run the quality check scripts for each layer.

**Note:** The source CSV files are not included in this project archive and must be supplied separately. The Bronze check script requires a syntax correction (a trailing comma before `FROM`) before running in full. The scripts have been reviewed but not executed against a live SQL Server instance.

## Author

Ulvi Rasulov
