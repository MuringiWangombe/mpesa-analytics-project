-- =====================================================
-- How mmany transactions are there???
-- =====================================================

SELECT (
	COUNT (transaction_id)
	)
	FROM mpesa_transactions ;
	completion_time
	details
	income and expenditure per month, days
	count of transactions vs income 
	
-- =====================================================
-- What columns are there and their names???
-- =====================================================

SELECT *
FROM mpesa_transactions
LIMIT 400;

-- =====================================================
-- How much money has come in and out??
-- =====================================================

SELECT
    EXTRACT(YEAR FROM mt.completion_time) AS year,
	EXTRACT(MONTH FROM mt.completion_time) AS month,
	TO_CHAR(SUM(mt.paid_in), 'FM999,999,999,990.00') AS total_receivable,
	TO_CHAR(SUM(mt.withdrawn), 'FM999,999,999,990.00') AS total_payable
FROM mpesa_transactions mt
GROUP BY EXTRACT(YEAR FROM mt.completion_time),
		EXTRACT(MONTH FROM mt.completion_time);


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
-- What are the oldest and latest transaction dates??? (2026-2-12 : 2026-6-12)
-- =====================================================

SELECT
	MIN(completion_time) AS oldest_transaction_date,
	MAX(completion_time) AS latest_tansaction_date
FROM mpesa_transactions mt;


-- =====================================================
-- How many types of transaction charges are there and what are they???
-- =====================================================

SELECT
	

 
	
