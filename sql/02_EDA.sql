-- Combine personal M-Pesa and TILL transactions into one dataset

SELECT
    receipt_no,
    completion_time,
    details,
    transaction_status,
    paid_in,
    withdrawn,
    balance,
    'M-Pesa' AS channel
FROM mpesa_transactions

UNION ALL

SELECT
    receipt_no,
    completion_time,
    details,
    transaction_status,
    paid_in,
    withdrawn,
    balance,
    'Till' AS channel
FROM mpesa_transactions_till

ORDER BY completion_time;