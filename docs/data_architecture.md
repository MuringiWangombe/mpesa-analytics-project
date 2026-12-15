# Data Architecture

## Overview

The M-Pesa Business Analytics project brings together transaction records from personal M-Pesa statements and business TILL records to create a unified dataset for business analysis.

Python handles PDF extraction and initial data cleaning, after which the datasets are loaded into PostgreSQL. Within PostgreSQL, SQL is used to integrate the records, standardise transaction information, and prepare the datasets for analysis. Power BI connects to the resulting datasets to present business and customer insights through interactive dashboards.

## Data Sources

The project uses two primary transaction sources:

- **Personal M-Pesa statements:** Transaction records extracted from downloadable M-Pesa statement files.
- **Business M-Pesa TILL records:** Transaction records obtained from business TILL exports.

The two sources have different structures and formats and are processed before being integrated.

## Data Processing Pipeline

### 1. Data Extraction

Python scripts are used to extract transaction records from the source files.

The extraction process converts the original statement data into structured tabular data that can be processed further.

### 2. Data Cleaning

Extracted records undergo cleaning and preparation before being loaded into PostgreSQL.

The Python scripts responsible for these stages are:

- `data_extraction.py`
- `clean_transaction_data.py`

### 3. Data Integration

PostgreSQL is used to integrate the personal M-Pesa and business TILL datasets.

The datasets are combined using `UNION ALL` to create a unified transaction dataset.

This provides a consistent foundation for subsequent analysis while retaining records from both sources.

### 4. Data Transformation

SQL transformations prepare the integrated data for analysis.

These include:

- Parsing transaction descriptions.
- Splitting transaction details into meaningful attributes.
- Extracting transaction types and account information.
- Standardising transaction records.
- Creating analytical views.

### 5. Entity Standardisation and Transaction Classification

Mapping tables are used to improve consistency across transaction records.

Entity mapping helps identify transactions associated with the same entity despite differences in how names or descriptions appear in the source data.

Transaction classification mapping applies predefined rules to determine the financial treatment of transactions, i.e. personal or business, and more detailed categorisation such as food, utilities or deliveries.

### 6. Business Intelligence and Reporting

Power BI connects to the processed PostgreSQL datasets and presents the results through interactive reports.

The reporting layer focuses on financial performance and customer behaviour.

## Technology Architecture

| Layer | Technology | Responsibility |
|---|---|---|
| Source data | M-Pesa statements and TILL exports (PDF & Excel) | Original transaction records |
| Extraction and cleaning | Python | Extracting and preparing data |
| Database | PostgreSQL | Storing and integrating transaction data |
| Transformation | SQL | Parsing, standardisation and classification |
| Visualisation | Power BI | Reporting and business insights |
| Version control | GitHub | Source code and project documentation |

## Architecture Summary

The overall flow is:

```text
M-Pesa Statements       Business TILL Exports
        |                        |
        v                        v
          Python Extraction
                  |
                  v
             Data Cleaning
                  |
                  v
              PostgreSQL
                  |
                  v
          Data Integration
                  |
                  v
          SQL Transformations
                  |
                  v
       Entity and Transaction Mapping
                  |
                  v
          Analytical Views
                  |
                  v
               Power BI
                  |
                  v
       Business and Customer Insights
```

## Design Considerations

The architecture separates data extraction, cleaning, database transformation and reporting responsibilities.

This makes the processing pipeline easier to understand, maintain and extend.

The use of PostgreSQL provides a central location for integrating and transforming data, while Power BI focuses on presenting the resulting analytical information.