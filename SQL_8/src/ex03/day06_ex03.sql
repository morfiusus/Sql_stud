DROP INDEX  idx_person_discounts_unique;

CREATE UNIQUE INDEX idx_person_discounts_unique 
ON person_discounts(person_id,pizzeria_id);

SET enable_seqscan = OFF;

EXPLAIN ANALYZE
SELECT 
	pn.name,
	ds.person_id, 
	ds.pizzeria_id, 
	ds.discount
FROM person_discounts AS ds
	JOIN person AS pn
	ON pn.id = ds.person_id
WHERE person_id = 2 OR person_id = 3 AND pizzeria_id = 1;

