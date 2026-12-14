-- 1) MONEY OUT
-- ===========================================================================================
-- Spliting details column to get transaction/account type, account number & account name
-- ===========================================================================================

-- ===============================
-- get transaction/account type
-- ===============================
SELECT
    details,
    split_part(details, ' to ',1) AS transaction_type,
    substring(
        substring(details FROM position(' to ' IN details) + 4) FROM '([0-9][0-9*]*) '
    ) AS account,
    btrim(
        regexp_replace(
            substring(details FROM position(' to ' IN details) + 4),
            '^.*?([0-9][0-9*]*) ',
            '' 
        )
    ) AS account_name 
FROM unified_transactions
WHERE withdrawn <0
    AND channel = 'M-Pesa'
    AND details LIKE '% to %';


-- ==============================================
--  get transaction/account type & account number 
-- ==============================================

SELECT
    details,
    split_part(details, ' to ',1) AS transaction_type,
    substring(
        substring(details FROM position(' to ' IN details) + 4) FROM '([0-9][0-9*]*) '
    ) AS account,
    btrim(
        regexp_replace(
            substring(details FROM position(' to ' IN details) + 4),
            '^.*?([0-9][0-9*]*) ',
            '' 
        )
    ) AS account_name -- FIX: Corrected the closing parentheses.
FROM unified_transactions
WHERE withdrawn <0
    AND channel = 'M-Pesa'
    AND details LIKE '% to %';


-- ==============================================================
--  transaction/account type, account number & account name 
-- ==============================================================
SELECT
    details,
    split_part(details, ' to ',1) AS transaction_type,
    CASE 
        WHEN position(' to ' IN details) >0
        THEN substring(
            substring(details FROM position(' to ' IN details) + 4) FROM '([0-9][0-9*]*) '
        )
        ELSE NULL
    END AS account,
    CASE 
        WHEN position(' to ' IN details) >0
        THEN btrim(
            regexp_replace(
                substring(details FROM position(' to ' IN details) + 4),
                '^.*?([0-9][0-9*]*) ',
                ''
            ),
            ' - '
        )
        ELSE NULL
    END AS account_name
FROM unified_transactions
WHERE withdrawn <0
    -- AND channel = 'M-Pesa'
    -- AND details LIKE '% to %';


-- 1) MONEY IN
-- ==============================================================
--  transaction/account type, account number & account name 
-- ==============================================================
SELECT
    details,
    split_part(details, ' from ',1) AS transaction_type,
    CASE 
        WHEN position(' from ' IN details) >0
    THEN substring(
        substring(details FROM position(' from ' IN details) + 6) FROM '([0-9][0-9*]*) '
        ) 
        ELSE NULL 
    END AS account,
    CASE 
        WHEN position(' from ' IN details) >0
    THEN btrim(
        regexp_replace(
            substring(details FROM position(' from ' IN details) + 6), 
            '^.*?([0-9][0-9*]*) ',
            ''
        ),
        ' - '
    )
        ELSE NULL
    END AS account_name
FROM unified_transactions
WHERE paid_in >0
    -- AND channel = 'M-Pesa'
    -- AND details LIKE '% from %';


-- =====================================================
-- How many transactions are there???
-- =====================================================

SELECT
    COUNT(transaction_id) AS total_transactions
FROM mpesa_transactions_till mtl;




-- =====================================================
-- What columns are there and their names???
-- =====================================================

SELECT *
FROM mpesa_transactions_till mtl
LIMIT 400;


-- =====================================================
-- How much money has come in and out??
-- =====================================================

SELECT
    EXTRACT(YEAR FROM mt.completion_time) AS year,
    EXTRACT(MONTH FROM mt.completion_time) AS month,
    TO_CHAR(SUM(mt.paid_in), 'FM999,999,999,990.00') AS total_received,
    TO_CHAR(SUM(mt.withdrawn), 'FM999,999,999,990.00') AS total_paid
FROM mpesa_transactions mt
GROUP BY EXTRACT(YEAR FROM mt.completion_time),
        EXTRACT(MONTH FROM mt.completion_time)
ORDER BY EXTRACT(YEAR FROM mt.completion_time),
        EXTRACT(MONTH FROM mt.completion_time);


-- =====================================================
-- What are the oldest and latest transaction dates??? (2026-2-12 : 2026-6-12)
-- =====================================================

SELECT
    MIN(completion_time) AS oldest_transaction_date,
    MAX(completion_time) AS latest_tansaction_date
FROM mpesa_transactions mt;


-- =====================================================
-- Just curious how much I spent on paybill charges, not much apparently!!
-- =====================================================

SELECT
    EXTRACT(YEAR FROM mt.completion_time) AS year,
    EXTRACT(MONTH FROM mt.completion_time) AS month,
    -- TO_CHAR(SUM(mt.paid_in), 'FM999,999,999,990.00') AS total_receivable,
    TO_CHAR(SUM(mt.withdrawn), 'FM999,999,999,990.00') AS payable_bank_charge
FROM mpesa_transactions mt
WHERE mt.details = 'Pay Bill Charge'
GROUP BY EXTRACT(YEAR FROM mt.completion_time), EXTRACT(MONTH FROM mt.completion_time)
ORDER BY EXTRACT(MONTH FROM mt.completion_time);


-- =====================================================
-- How mmany transactions are there???
-- =====================================================

SELECT
    COUNT(DISTINCT receipt_no) AS total_transactions
FROM mpesa_transactions_till mtl;


-- =====================================================
-- What columns are there and what are their names???
-- =====================================================

SELECT *
FROM mpesa_transactions_till mtl
LIMIT 100;


-- =====================================================
-- How many types of transaction charges are there and what are they???
-- =====================================================


SELECT
    COUNT(DISTINCT mtl.details) AS no_unique_charges
FROM mpesa_transactions_till mtl;


SELECT DISTINCT
    mtl.details AS charge_type
FROM mpesa_transactions_till mtl
ORDER BY mtl.details;


-- =====================================================
-- How many types of transaction charges are there and what are they???
-- =====================================================


SELECT
    COUNT(DISTINCT mt.details) AS no_unique_charges
FROM mpesa_transactions mt;


SELECT DISTINCT
    mt.details AS charge_type
FROM mpesa_transactions mt
ORDER BY mt.details;


-- =====================================================
-- How much money has come in and out??
-- =====================================================

SELECT
    EXTRACT(YEAR FROM mtl.completion_time) AS year,
    EXTRACT(MONTH FROM mtl.completion_time) AS month,
    TO_CHAR(SUM(mtl.paid_in), 'FM999,999,999,990.00') AS total_received,
    TO_CHAR(SUM(mtl.withdrawn), 'FM999,999,999,990.00') AS total_paid
FROM mpesa_transactions_till mtl
GROUP BY EXTRACT(YEAR FROM mtl.completion_time),
         EXTRACT(MONTH FROM mtl.completion_time)
ORDER BY EXTRACT(YEAR FROM mtl.completion_time),
        EXTRACT(MONTH FROM mtl.completion_time);