CREATE TABLE public.incoming_transactions_classified (
    receipt_no TEXT,
    completion_time TIMESTAMP WITHOUT TIME ZONE,
    paid_in NUMERIC,
    withdrawn NUMERIC,
    channel TEXT,
    details TEXT,
    transaction_type TEXT,
    account TEXT,
    account_name TEXT,
    transaction_direction TEXT,
    financial_treatment TEXT
);

CREATE TABLE public.outgoing_transactions_classified (
    receipt_no TEXT,
    completion_time TIMESTAMP WITHOUT TIME ZONE,
    paid_in TEXT,
    withdrawn TEXT,
    channel TEXT,
    details TEXT,
    transaction_type TEXT,
    account TEXT,
    account_name TEXT,
    matched_entity TEXT,
    category TEXT,
    financial_treatment TEXT,
    classification_method TEXT
);

ALTER TABLE public.incoming_transactions_classified
ALTER COLUMN paid_in TYPE TEXT,
ALTER COLUMN withdrawn TYPE TEXT;

