SELECT
	b.name,
	COUNT(DISTINCT r.id)  AS total
FROM receipts r
JOIN branches b ON r.branch_id = b.id
GROUP BY b.id;