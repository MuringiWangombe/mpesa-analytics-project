# Data Dictionary

## 1. Overview

This data dictionary describes the database structure, key analytical fields, transaction classifications and Power BI reporting metrics used in the M-Pesa Business Analytics project.

The project uses two PostgreSQL databases:

- **`mpesa_analytics`:** The main database containing the original transaction tables, mapping tables and analytical views used for data processing.
- **`mpesa_analytics_public`:** A separate database containing anonymised datasets used by the public Power BI dashboard.

The Power BI report uses the following tables from the public database:

- `public.incoming_transactions_classified`
- `public.outgoing_transactions_classified`

## 2. Database Structure

### 2.1 Main Database: `mpesa_analytics`

The main database contains five tables and seven views.

**Tables**

| Table | Purpose |
|---|---|
| `account_owner_mapping` | Stores mapping rules used to identify account owners or entities. |
| `incoming_classification_mapping` | Stores rules used to classify incoming transactions. |
| `mpesa_transactions` | Stores the original personal M-Pesa transaction records. |
| `mpesa_transactions_till` | Stores the original business TILL transaction records. |
| `transaction_classification_mapping` | Stores rules used to classify transactions based on matching criteria. |

**Views**

| View | Purpose |
|---|---|
| `incoming_transactions` | Provides the prepared incoming transaction records. |
| `incoming_transactions_mapped` | Provides incoming transactions with matched entities. |
| `incoming_transactions_classified` | Provides incoming transactions with transaction direction and financial treatment classifications. |
| `outgoing_transactions` | Provides the prepared outgoing transaction records. |
| `outgoing_transactions_mapped` | Provides outgoing transactions with matched entities. |
| `outgoing_transactions_classified` | Provides outgoing transactions with entity, category, financial treatment and classification method information. |
| `unified_transactions` | Combines transaction records from the different sources into a unified structure. |

### 2.2 Public Database: `mpesa_analytics_public`

The public database contains two anonymised tables used as the Power BI data source.

| Table | Purpose |
|---|---|
| `incoming_transactions_classified` | Contains anonymised incoming transaction records and their classifications. |
| `outgoing_transactions_classified` | Contains anonymised outgoing transaction records and their classifications. |

The public database tables are separate from the views in the main database. They are stored as physical tables (`BASE TABLE`).

## 3. Key Fields and Data Types

### 3.1 Transaction Fields

| Field | Description |
|---|---|
| `receipt_no` | Unique transaction receipt or reference number provided by M-Pesa. |
| `completion_time` | Date and time when the transaction was completed. |
| `paid_in` | Amount received in a transaction. |
| `withdrawn` | Amount deducted or withdrawn in a transaction. |
| `details` | Original transaction description provided in the M-Pesa statement. |
| `transaction_status` | Status of the transaction as recorded in the source statement. |
| `channel` | Transaction channel or source through which the transaction was conducted. |
| `transaction_type` | Describes the type of transaction. |
| `account` | Account identifier associated with the transaction. |
| `account_name` | Name associated with the account in the transaction records. |
| `transaction_direction` | Indicates whether a transaction is incoming or outgoing. |
| `matched_entity` | Entity identified through the mapping and matching process. |

### 3.2 Classification Fields

| Field | Description |
|---|---|
| `financial_treatment` | Indicates how a transaction is treated in the financial analysis. |
| `category` | Describes the purpose or nature of an outgoing transaction. |
| `classification_method` | Indicates the method used to assign a transaction classification. |

### 3.3 Data Types in the Public Database

The following data types were retrieved from PostgreSQL for the two public tables.

**Incoming transactions**

| Column | PostgreSQL data type |
|---|---|
| `receipt_no` | `text` |
| `completion_time` | `timestamp without time zone` |
| `paid_in` | `text` |
| `withdrawn` | `text` |
| `channel` | `text` |
| `details` | `text` |
| `transaction_type` | `text` |
| `account` | `text` |
| `account_name` | `text` |
| `transaction_direction` | `text` |
| `financial_treatment` | `text` |

**Outgoing transactions**

| Column | PostgreSQL data type |
|---|---|
| `receipt_no` | `text` |
| `completion_time` | `timestamp without time zone` |
| `paid_in` | `text` |
| `withdrawn` | `text` |
| `channel` | `text` |
| `details` | `text` |
| `transaction_type` | `text` |
| `account` | `text` |
| `account_name` | `text` |
| `matched_entity` | `text` |
| `category` | `text` |
| `financial_treatment` | `text` |
| `classification_method` | `text` |

**Note:** The `paid_in` and `withdrawn` columns are stored as text in the public PostgreSQL tables. They are converted to numeric values in the Power BI data preparation process to support aggregation and calculation.

## 4. Power BI Reporting Metrics and KPIs

The Power BI report uses the following measures and metrics to analyse transaction activity, business financial flows and customer behaviour.

| Measure | Description |
|---|---|
| `Received_amount` | Total incoming amount, excluding internal transfers and capital/investment transactions. |
| `withdrawn_amount` | Total outgoing amount, excluding internal transfers. The result is displayed as an absolute value. |
| `No_of_transactions_incoming` | Counts incoming transaction receipt numbers, excluding internal transfers and capital/investment transactions. |
| `No_of_transactions_outgoing` | Counts outgoing transaction receipt numbers, excluding internal transfers. |
| `Average_transaction_amount_incoming` | Average incoming transaction amount, calculated using the received amount and incoming transaction count. |
| `Average_withdrawn_amnt` | Average withdrawn amount, calculated using the withdrawn amount and outgoing transaction count. |
| `unique_customers` | Counts the distinct account identifiers in the incoming transaction records. |
| `Repeat_customers` | Counts account identifiers associated with more than one incoming transaction receipt. |

### 4.1 DAX Measure Definitions

**Received Amount**

```dax
Received_amount =
VAR PaidinTotal =
    CALCULATE(
        SUM('public incoming_transactions_classified'[paid_in]),
        KEEPFILTERS(
            'public incoming_transactions_classified'[financial_treatment]
                <> "Internal transfer"
        ),
        KEEPFILTERS(
            'public incoming_transactions_classified'[financial_treatment]
                <> "Capital / Investment"
        )
    )
RETURN
    ABS(PaidinTotal)
```

**Withdrawn Amount**

```dax
withdrawn_amount =
VAR WithdrawnTotal =
    CALCULATE(
        SUM('public outgoing_transactions_classified'[withdrawn]),
        KEEPFILTERS(
            'public outgoing_transactions_classified'[financial_treatment]
                <> "Internal transfer"
        ),
        KEEPFILTERS(
            'public outgoing_transactions_classified'[category]
                <> "Internal transfer"
        )
    )
RETURN
    ABS(WithdrawnTotal)
```

**Incoming Transactions**

```dax
No_of_transactions_incoming =
CALCULATE(
    COUNTA('public incoming_transactions_classified'[receipt_no]),
    KEEPFILTERS(
        'public incoming_transactions_classified'[financial_treatment]
            <> "Internal transfer"
    ),
    KEEPFILTERS(
        'public incoming_transactions_classified'[financial_treatment]
            <> "Capital / Investment"
    )
)
```

**Outgoing Transactions**

```dax
No_of_transactions_outgoing =
CALCULATE(
    COUNTA('public outgoing_transactions_classified'[receipt_no]),
    KEEPFILTERS(
        'public outgoing_transactions_classified'[financial_treatment]
            <> "Internal transfer"
    )
)
```

**Average Withdrawn Amount**

```dax
Average_withdrawn_amnt =
DIVIDE(
    measures_table[withdrawn_amount],
    measures_table[No_of_transactions_outgoing],
    0
)
```

**Average Incoming Transaction Amount**

```dax
Average_transaction_amount_incoming =
DIVIDE(
    measures_table[Received_amount],
    measures_table[No_of_transactions_incoming]
)
```

**Unique Customers**

```dax
unique_customers =
DISTINCTCOUNT(
    'public incoming_transactions_classified'[account]
)
```

**Repeat Customers**

```dax
Repeat_customers =
COUNTROWS(
    FILTER(
        VALUES('public incoming_transactions_classified'[account]),
        CALCULATE(
            COUNTA('public incoming_transactions_classified'[receipt_no])
        ) > 1
    )
)
```

### 4.2 Customer Identification

Customer counts are based on the `account` field in the incoming transaction dataset.

- **Unique customers:** Distinct account identifiers appearing in the incoming transaction records.
- **Repeat customers:** Account identifiers associated with more than one incoming transaction receipt.

These measures use account identifiers as the basis for customer identification.

## 5. Transaction Classification

Transactions are classified using two complementary dimensions: financial treatment and transaction category.

Financial treatment determines how a transaction is considered in the financial analysis.

Transaction category describes the nature or purpose of an outgoing transaction.

### 5.1 Financial Treatment Values

The following financial treatment values are used in the classification process:

| Financial treatment | Description |
|---|---|
| Income | Incoming funds recognised as income in the financial analysis. |
| Business expense | Outgoing transactions incurred for business purposes. |
| Personal expense | Outgoing transactions associated with personal expenditure. |
| Internal transfer | Movement of funds between accounts belonging to the same financial operation. |
| Capital / Investment | Transactions relating to capital or investment activity. |
| Unknown | Transactions whose financial treatment cannot be determined from the available information. |

### 5.2 Outgoing Transaction Categories

The outgoing transaction dataset contains the following categories:

| Category | Description |
|---|---|
| Airtime and bundles | Purchases of airtime and mobile data bundles. |
| Cash Withdrawal | Transactions involving cash withdrawals. |
| Contributions and charity | Contributions, donations and charitable payments. |
| Courier and transport | Payments related to transport and courier services. |
| Errands | Payments associated with errands and other day-to-day activities. |
| Food and groceries | Purchases of food and groceries. |
| Internal transfer | Transfers between accounts belonging to the same financial operation. |
| Makeup and cosmetics | Purchases of makeup and cosmetic products. |
| Pets | Expenses associated with pets. |
| Phone repair and maintenance | Payments for phone repairs and maintenance. |
| Recreation | Spending associated with recreational activities. |
| Rent and utilities | Rent and utility-related payments. |
| Transaction charges | Fees and charges incurred when conducting transactions. |
| Unknown | Transactions whose purpose cannot be determined from the available information. |

### 5.3 Internal Transfers

Transfers between accounts belonging to the same financial operation should not automatically be treated as new income or expenditure.

For example, funds moved from a business TILL to an M-Pesa account should not be counted as additional income simply because the funds appear as an incoming transaction in the receiving account.

Internal transfers are therefore identified separately to reduce double-counting in financial reporting.

### 5.4 Transaction Charges

Transaction charges are classified according to their financial context.

For example, charges incurred through business TILL transactions are treated as business expenses and assigned the transaction category Transaction Charges.

Where a charge is associated with an internal transfer, the transfer itself and the associated charge are classified separately. This ensures that the movement of funds is not mistaken for income or expenditure, while the actual cost of the transaction is still recognised in the financial analysis.

### 5.5 Unknown Classification

Transactions are assigned an unknown classification when the available description, source or account information is insufficient to determine their financial treatment or category.

## 6. Classification Method

The `classification_method` field records the method used to assign a transaction classification.

The outgoing transaction data includes the value `Manual`, indicating a manually assigned classification.

The field is retained to distinguish how classifications were assigned in the analytical dataset.