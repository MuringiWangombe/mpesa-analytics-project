-- mpesa transaction table for till 

CREATE TABLE mpesa_transactions_till (
    transaction_id SERIAL PRIMARY KEY,
    receipt_no VARCHAR,
    completion_time TIMESTAMP,
    details TEXT,
    transaction_status VARCHAR,
    paid_in NUMERIC,
    withdrawn NUMERIC,
    balance NUMERIC
);


-- account owner mapping table for same organzations with different account names to standard

CREATE TABLE account_owner_mapping(
mapping_id SERIAL PRIMARY KEY,
match_pattern VARCHAR(255) NOT NULL UNIQUE,
matched_entity VARCHAR(255) NOT NULL
);