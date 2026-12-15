# Project Limitations

## 1. Overview

This project uses M-Pesa transaction records to analyse business financial activity and customer behaviour.

However, the insights generated are subject to certain limitations arising from the source data, the level of detail available in transaction descriptions, and the assumptions used when classifying transactions.

This document highlights these limitations to provide context when interpreting the results and to clarify the scope of the analysis.

## 2. Source Data Limitations

The analysis uses transaction records obtained from personal M-Pesa statements and business TILL records. These sources provide different types of transaction information and may vary in the fields, descriptions and attributes available.

Although the extraction and cleaning processes standardise the records into a consistent structure, standardisation does not eliminate all differences between the original sources. Some transaction details may still be unavailable or presented differently, which can affect how individual transactions are interpreted and classified.

The extraction and transformation processes documented in this project are based on M-Pesa statement formats available up to 31 October 2026. Safaricom may change its statement formats or the information provided in future versions. Such changes may require adjustments to the extraction and cleaning processes to maintain compatibility with the source files.

## 3. Transaction Description Limitations

Transaction descriptions do not always contain sufficient information to establish the actual purpose of a transaction.

Some descriptions may identify an account or recipient without explaining why the transaction occurred.

As a result, not all transactions can be assigned a definitive financial category.

## 4. Classification Limitations

Transaction classification relies on predefined mapping rules and the information available in each record.

While mapping improves consistency, it cannot resolve every ambiguity in the source data.

Some transactions therefore remain classified as **Unknown**.

This is an intentional classification decision. Assigning a financial purpose without sufficient supporting information could introduce inaccuracies into the analysis.

The Unknown classification should not automatically be interpreted as an error or an incomplete transformation.

## 5. Entity and Customer Identification

Customer-level analysis relies on the ability to identify and standardise entities across transaction records.

Variations in names, descriptions and available account information may affect entity matching.

Consequently:

- Some records may not be confidently associated with an existing customer.
- Different descriptions may refer to the same entity.
- The number of identifiable customers may not represent the complete customer base.
- Repeat customer metrics depend on the reliability of entity matching.

Customer metrics should therefore be interpreted in the context of the available transaction identifiers.

## 6. Financial Interpretation

Not every movement of money represents income or expenditure.

Internal transfers, capital movements and transaction charges require different financial treatments.

Incorrectly interpreting these movements could result in double-counting or misleading financial totals.

The project applies classification rules to distinguish these activities, but the results remain dependent on the accuracy of the underlying rules and source information.

The reports should therefore be interpreted as transaction-based financial analysis rather than a complete accounting statement or audited financial report.

## 7. Scope of Analysis

The project focuses on transaction-level financial activity and customer behaviour.

It does not independently establish:

- Profitability after all operating costs.
- Outstanding customer balances.
- Complete business cash flow across financial institutions.
- Customer demographics or purchasing motivations.
- The purpose of every individual transaction.

These areas require additional information beyond the transaction records currently available.

## 8. Data Privacy

M-Pesa transaction records contain personally identifiable information and sensitive financial details.

The public portfolio version should use anonymised datasets.

Original statements, customer identifiers, account numbers, phone numbers and other sensitive information should not be exposed in the public repository or published Power BI report.

## 9. Interpretation of Results

The dashboards provide analytical visibility into the available transaction data.

The results should be interpreted with consideration for source data limitations, classification assumptions and the scope of the project.

The objective is to provide a structured and transparent view of business transaction activity, rather than imply that every financial movement has been conclusively explained.