
-- Populate account-owner mapping
-- account owner mapping table for same organzations with different account names to standard

INSERT INTO account_owner_mapping(
match_pattern,
matched_entity
)
VALUES(
'Z'
)


-- Create outgoing transactions mapped view
CREATE OR REPLACE VIEW outgoing_transactions_mapped AS
SELECT
    o.*,
    COALESCE(m.matched_entity, o.account_name) AS matched_entity
FROM outgoing_transactions o
LEFT JOIN LATERAL (
    SELECT
        a.matched_entity
    FROM account_owner_mapping a
    WHERE o.account_name ILIKE '%' || a.match_pattern || '%'
    ORDER BY LENGTH(a.match_pattern) DESC
    LIMIT 1
) m ON TRUE;

