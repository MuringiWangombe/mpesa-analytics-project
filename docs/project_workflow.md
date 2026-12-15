# M-Pesa Business Analytics

## Project Overview

This project originated from a need to better understand and manage the financial activity of a small business through its M-Pesa transaction records. Rather than relying solely on manually reviewing transaction statements, I developed an analytical process to extract, organise and analyse the available financial data.

The process brings together transaction records from personal M-Pesa statements and business TILL records, using Python and PostgreSQL to clean, standardise and prepare the data for analysis. The resulting insights are presented through interactive Power BI dashboards.

The primary objective is to improve visibility into business financial activity, understand transaction patterns, and analyse customer behaviour using transaction-level data.

## Project Objectives

- Integrate transaction data from multiple M-Pesa sources.
- Extract, clean and prepare raw transaction records for analysis.
- Standardise transaction descriptions and entities.
- Classify transactions according to their financial treatment.
- Analyse business income, expenditure and transaction activity.
- Understand customer activity and identify repeat customers.
- Present findings through interactive Power BI reports.

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data extraction and cleaning |
| PostgreSQL | Data storage, integration and transformation |
| SQL | Exploratory analysis, data modelling and analytical queries |
| Power BI | Data visualisation and business intelligence |
| Git and GitHub | Version control and project documentation |

## Project Workflow

The project uses a hybrid ETL/ELT data processing pipeline, combining Python-based extraction and initial data preparation with SQL-based integration and transformation in PostgreSQL.

1. **Data extraction:** Transaction records are extracted from M-Pesa statement files and business TILL exports.
2. **Data cleaning:** Python is used to extract, clean and prepare transaction records.
3. **Data integration:** PostgreSQL combines the transaction datasets into a unified structure.
4. **Data transformation:** SQL is used to parse transaction descriptions, extract relevant attributes and prepare analytical datasets.
5. **Entity standardisation and classification:** Mapping rules are applied to standardise entities and assign financial treatments.
6. **Exploratory analysis:** SQL is used to investigate transaction patterns and answer business questions.
7. **Business intelligence:** Power BI dashboards present financial and customer metrics.

For more detail, see [Project Workflow](docs/project_workflow.md) and [Data Architecture](docs/data_architecture.md).

## Analytical Outputs

The Power BI reporting component includes:

- **Income Analysis:** Analysis of incoming transactions, received amounts and income patterns.
- **Expense Analysis:** Analysis of outgoing transactions, expenditure patterns and transaction categories.
- **Expense Details:** Transaction-level expenditure analysis.
- **Customer Metrics:** Customer activity, unique customers, repeat customers, average transaction amounts and transaction patterns.

### Dashboard Previews

#### Income Analysis

![Income Analysis](powerbi/screenshots/income.png)

#### Expense Analysis

![Expense Analysis](powerbi/screenshots/expense.png)

#### Expense Details

![Expense Details](powerbi/screenshots/expense_details.png)

#### Customer Metrics

![Customer Metrics](powerbi/screenshots/customer_metrics.png)

## Repository Structure

```text
mpesa-analytics-project/
│
├── data/
│   └── public/
│       ├── incoming_transactions_public.csv
│       └── outgoing_transactions_public.csv
│
├── docs/
│   ├── data_architecture.md
│   ├── project_workflow.md
│   ├── analytical_methodology.md
│   ├── data_dictionary.md
│   └── project_limitations.md
│
├── powerbi/
│   ├── Dashboard/
│   │   └── Analytics_report_public.pbix
│   └── screenshots/
│
├── python/
│   ├── data_extraction.py
│   └── clean_transaction_data.py
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_EDA.sql
│   ├── 02_unified_transactions.sql
│   ├── 03_Business_Questions.sql
│   ├── 04_entity_mapping.sql
│   ├── 05_exploratory_analysis.sql
│   └── 06_public_database.sql
│
├── .gitignore
└── README.md
```

## Project Documentation

The `docs/` directory contains supporting documentation covering the project's technical architecture, processing workflow and analytical decisions.

| Document | Description |
|---|---|
| [Data Architecture](docs/data_architecture.md) | System architecture, components and technology responsibilities |
| [Project Workflow](docs/project_workflow.md) | End-to-end data processing pipeline |
| [Analytical Methodology](docs/analytical_methodology.md) | Data integration, transformation, classification and analysis methods |
| [Data Dictionary](docs/data_dictionary.md) | Database objects, fields, classifications and Power BI measures |
| [Project Limitations](docs/project_limitations.md) | Data constraints, assumptions and interpretation considerations |

## Data Privacy

The project uses financial transaction records, which may contain sensitive personal and business information.

The public portfolio version uses anonymised datasets. Original transaction statements, customer identifiers, account numbers, phone numbers and other sensitive financial details are excluded from the public repository and published Power BI report.

## Project Scope

The project focuses on transaction-level financial analysis and customer behaviour using M-Pesa data.

The accuracy of the resulting insights depends on the completeness of transaction records, the consistency of transaction descriptions and the reliability of the classification rules applied.

The analysis does not constitute a complete accounting statement or audited financial report. For further details, see [Project Limitations](docs/project_limitations.md).

## Author

**Mary Muringi Wang’ombe**

GitHub: [MuringiWangombe](https://github.com/MuringiWangombe)