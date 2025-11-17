UPDATE receipts r
JOIN (
  SELECT receipt_id, SUM(quantity * (price_each - discount)) AS total
  FROM receipt_items
  GROUP BY receipt_id
) ri ON r.id = ri.receipt_id
SET r.total_amount = ri.total;