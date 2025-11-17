SELECT
    SUM(quantity * price_each) AS ri_sum
FROM receipt_items ri
LIMIT 10;