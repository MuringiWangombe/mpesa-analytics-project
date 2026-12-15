# M-Pesa Business Analytics

An end-to-end data analytics project exploring small business financial activity and customer behaviour using M-Pesa transaction records.

## Project Overview

Small businesses often rely on M-Pesa to receive payments, make purchases and manage day-to-day financial transactions. However, transaction records are not always structured in a way that makes it easy to understand business performance or identify customer patterns.

This project explores how M-Pesa transaction data can be transformed into meaningful business insights using Python, PostgreSQL, SQL and Power BI.

The analysis combines personal M-Pesa statements and business TILL records into a unified dataset, allowing financial activity and customer behaviour to be examined from a consolidated perspective.

## Objectives

The project aims to:

- Transform raw M-Pesa transaction records into structured, analysis-ready datasets.
- Integrate personal M-Pesa statements and business TILL records.
- Standardise transaction entities and classify financial activity.
- Analyse business income, expenditure and transaction patterns.
- Explore customer activity and repeat customer behaviour.
- Present the findings through interactive Power BI dashboards.

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Extracting and cleaning transaction data |
| PostgreSQL | Storing and integrating transaction records |
| SQL | Data transformation, classification and exploratory analysis |
| Power BI | Data modelling, measures and interactive visualisation |
| Git and GitHub | Version control and project documentation |

## Data Sources

The project uses two primary sources:

- **Personal M-Pesa statements:** Transaction records extracted from downloadable M-Pesa statement files.
- **Business M-Pesa TILL records:** Transaction records obtained from business TILL exports.

The two sources have different structures and formats. Python is used for extraction and initial cleaning before the datasets are loaded into PostgreSQL for integration and further transformation.

## Data Processing Workflow

The project follows a hybrid ETL/ELT approach, combining Python-based extraction and initial preparation with SQL-based integration and transformation.

1. **Data extraction:** Python scripts extract transaction records from the source files.
2. **Data cleaning:** Extracted records are cleaned and prepared for database loading.
3. **Data integration:** PostgreSQL combines the two transaction sources using `UNION ALL`.
4. **Data transformation:** SQL parses transaction descriptions, extracts relevant attributes and creates analytical views.
5. **Entity standardisation and classification:** Mapping tables standardise entities and apply transaction classification rules.
6. **Exploratory analysis:** SQL queries investigate transaction patterns and relevant business questions.
7. **Reporting:** Power BI connects to the prepared datasets to present financial and customer insights.

## Dashboards

The Power BI report explores financial activity and customer behaviour through interactive dashboards.

### Financial Overview

![Financial Overview](powerbi/screenshots/income.png)

### Expense Analysis

![Expense Analysis](powerbi/screenshots/expense.png)

### Expense Details

![Expense Details](powerbi/screenshots/expense_details.png)

### Customer Analysis

![Customer Analysis](powerbi/screenshots/customer_metrics.png)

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
└── powerbi/
    ├── Dashboard/
    │   └── Analytics_report_public.pbix
    │
    └── screenshots/
```

## Documentation

The supporting documentation provides further detail on the project's design, implementation and analytical decisions.

| Document | Description |
|---|---|
| [Data Architecture](docs/data_architecture.md) | System architecture, components and technology responsibilities |
| [Project Workflow](docs/project_workflow.md) | End-to-end data processing workflow |
| [Analytical Methodology](docs/analytical_methodology.md) | Data integration, transformation, classification and analytical methods |
| [Data Dictionary](docs/data_dictionary.md) | Database objects, fields, classifications and Power BI measures |
| [Project Limitations](docs/project_limitations.md) | Data constraints, assumptions and interpretation considerations |

## Data Privacy

M-Pesa transaction records contain personally identifiable information and sensitive financial details.

The public repository contains anonymised datasets and a public version of the Power BI report. Original transaction statements, private datasets and the original Power BI report are excluded from the public repository.

## Project Limitations

The analysis is based on the transaction information available in the source records. Transaction descriptions do not always establish the purpose of a payment, and some records cannot be confidently classified.

Customer identification and repeat customer metrics are also dependent on the available transaction identifiers and entity matching.

The dashboards should therefore be interpreted as transaction-based business analysis rather than a complete accounting statement or audited financial report.

For further detail, see [Project Limitations](docs/project_limitations.md).

## Conclusion

This project demonstrates how transaction data from everyday business operations can be extracted, integrated, transformed and analysed to provide greater visibility into financial activity and customer behaviour.

It also highlights the practical challenges of working with real-world financial data, particularly when transaction records were not originally designed for analytical purposes.