-- Outgoing transactions view
-- Updating the outgoing transactions view to accomodated entries with 'at' as the delimeter such as withdrawals

CREATE OR REPLACE VIEW outgoing_transactions AS

WITH parsed AS (
    SELECT
        receipt_no,
        completion_time,
        paid_in,
        withdrawn,
        channel,
        details,

        CASE
            WHEN POSITION(' to ' IN LOWER(details)) > 0
                THEN POSITION(' to ' IN LOWER(details))
            WHEN POSITION(' at ' IN LOWER(details)) > 0
                THEN POSITION(' at ' IN LOWER(details))
            ELSE 0
        END AS delimiter_position

    FROM unified_transactions
    WHERE withdrawn < 0::numeric
),

extracted AS (
    SELECT
        *,
        CASE
            WHEN delimiter_position > 0
                THEN SUBSTRING(details FROM delimiter_position + 4)
            ELSE NULL
        END AS account_details

    FROM parsed
)

SELECT
    receipt_no,
    completion_time,
    paid_in,
    withdrawn,
    channel,
    details,

    CASE
        WHEN delimiter_position > 0
            THEN LEFT(details, delimiter_position - 1)
        ELSE details
    END AS transaction_type,

    CASE
        WHEN delimiter_position > 0
            THEN SUBSTRING(account_details FROM '([0-9][0-9*]*) ')
        ELSE NULL
    END AS account,

    CASE
        WHEN delimiter_position > 0
            THEN BTRIM(
                REGEXP_REPLACE(
                    account_details,
                    '^.*?([0-9][0-9*]*) ',
                    ''
                ),
                ' - '
            )
        ELSE NULL
    END AS account_name

FROM extracted;


-- Incoming transactions view
-- incoming transactions

CREATE OR REPLACE VIEW incoming_transactions AS

WITH parsed AS (
    SELECT
        receipt_no,
        completion_time,
        paid_in,
        withdrawn,
        channel,
        details,

        CASE
            WHEN POSITION(' from ' IN LOWER(details)) > 0
                THEN POSITION(' from ' IN LOWER(details))
            WHEN POSITION(' by ' IN LOWER(details)) > 0
                THEN POSITION(' by ' IN LOWER(details))
            ELSE 0
        END AS delimiter_position

    FROM unified_transactions
    WHERE paid_in >= 0::numeric
),

extracted AS (
    SELECT
        *,
            CASE
    WHEN delimiter_position > 0
        AND POSITION(' from ' IN LOWER(details)) > 0
        THEN SUBSTRING(details FROM delimiter_position + 6)

    WHEN delimiter_position > 0
        AND POSITION(' by ' IN LOWER(details)) > 0
        THEN SUBSTRING(details FROM delimiter_position + 4)

    ELSE NULL

        END AS account_details

    FROM parsed
)

SELECT
    receipt_no,
    completion_time,
    paid_in,
    withdrawn,
    channel,
    details,

    CASE
        WHEN delimiter_position > 0
            THEN LEFT(details, delimiter_position - 1)
        ELSE details
    END AS transaction_type,

    CASE
        WHEN delimiter_position > 0
            THEN SUBSTRING(account_details FROM '([0-9][0-9*]*) ')
        ELSE NULL
    END AS account,

    CASE
        WHEN delimiter_position > 0
            THEN BTRIM(
                REGEXP_REPLACE(
                    account_details,
                    '^.*?([0-9][0-9*]*) ',
                    ''
                ),
                ' - '
            )
        ELSE NULL
    END AS account_name

FROM extracted;

