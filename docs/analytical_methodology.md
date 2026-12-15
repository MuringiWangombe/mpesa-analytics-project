# Analytical Methodology

## 1. Overview

This document describes the data processing and analytical methods used in the M-Pesa Business Analytics project.

The methodology covers transaction integration, data transformation, entity standardisation, transaction classification and the calculation of business and customer metrics.

The objective is to produce consistent and meaningful analytical information from transaction records originating from different M-Pesa sources.

## 2. Data Integration

Transaction records from personal M-Pesa statements and business TILL exports are integrated into a unified dataset in PostgreSQL.

The datasets are combined using `UNION ALL`.

This approach retains all records from both sources, including transactions that may have similar attributes, without automatically removing duplicates.

The resulting unified dataset provides a common foundation for further processing.

## 3. Transaction Parsing and Transformation

Transaction descriptions contain information about the nature of a transaction and, in some cases, the associated account or entity.

SQL transformations are used to extract relevant attributes from these descriptions.

Examples include:

- Separating transaction details into distinct fields.
- Identifying transaction types.
- Extracting account numbers and account names.
- Preparing consistent fields for mapping and classification.

These transformations make the transaction data easier to query and analyse.

## 4. Entity Standardisation

Transaction descriptions may refer to the same entity using different naming conventions or variations.

Entity mapping is used to associate these variations with a consistent entity name.

A mapping table stores the matching patterns and their corresponding standardised entities.

Where multiple patterns could match a description, matching priority and pattern specificity are used to determine the preferred match.

This improves consistency in customer and entity-level analysis.

## 5. Transaction Classification

Transactions are classified using two complementary dimensions: financial treatment and transaction category.

**Financial treatment** determines how a transaction should be considered in the financial analysis. The classification distinguishes between:

- Business transactions.
- Personal transactions.
- Internal transfers.
- Unknown transactions where the available information is insufficient.

**Transaction category** describes the nature or purpose of a transaction. Depending on the transaction, categories may include income, bills and utilities, groceries, errands, charity, transaction charges, and capital or investment-related transactions.

Mapping tables contain predefined rules used to assign these classifications based on the transaction source, transaction type, description, and available account or entity information.

### 5.1 Internal Transfers

Transfers between accounts belonging to the same financial operation should not automatically be treated as new income or expenditure.

For example, funds moved from a business TILL to an M-Pesa account should not be counted as additional income simply because the funds appear as an incoming transaction in the receiving account.

Internal transfers are therefore identified separately to reduce double-counting in financial reporting.

### 5.2 Transaction Charges

Transaction charges are classified according to their financial context and the nature of the underlying transaction.

For example, charges incurred through business TILL transactions are treated as business expenses and assigned the transaction category Transaction Charges.

Where a charge is associated with an internal transfer, the transfer itself and the associated charge are classified separately. This ensures that the movement of funds is not mistaken for income or expenditure, while the actual cost of the transaction is still recognised in the financial analysis.

### 5.3 Unknown Classification

Some transactions cannot be reliably assigned a financial purpose using the available transaction descriptions.

These transactions are retained under an Unknown classification rather than being assigned an assumed category.

This preserves the distinction between what can be established from the available data and what cannot.

## 6. Financial Analysis

The financial reporting component focuses on incoming and outgoing transaction activity.

Income analysis considers qualifying incoming transactions, excluding transactions classified as internal transfers or capital/investment-related movements.

Expense analysis considers qualifying outgoing transactions while excluding internal transfers from expenditure calculations.

Transaction charges and other relevant financial treatments are analysed according to their classification.

The reporting layer uses these classifications to avoid treating every movement of money as business income or expenditure.

## 7. Customer Analysis

Customer analysis uses standardised entity information to investigate transaction activity.

The customer metrics include:

- Unique customers.
- Repeat customers.
- Average transaction amount.
- Total transaction count.
- Transaction activity by transaction type.

Repeat customers are identified based on the number of qualifying transactions associated with a standardised customer entity within the selected reporting context.

The reliability of these metrics depends on the consistency and completeness of the available entity information.

## 8. Reporting and Measures

Power BI is used to calculate and present financial and customer metrics.

SQL views provide structured datasets, while DAX measures perform calculations within the reporting model.

Date relationships and report filters allow users to analyse transaction activity over different periods and dimensions.

## 9. Methodological Considerations

The project prioritises consistent financial treatment and reliable interpretation of transaction records.

A transaction's presence in an M-Pesa statement does not automatically establish whether it represents business income, business expenditure or an internal movement of funds.

Classification rules are therefore applied to distinguish between these financial activities and to reduce the risk of misleading conclusions.