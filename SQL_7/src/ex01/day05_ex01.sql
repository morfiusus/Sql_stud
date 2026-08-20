SET enable_seqscan = OFF;

SELECT 
	m.pizza_name,
	pz.name AS pizzeria_name
FROM menu AS m
	JOIN pizzeria AS pz
	ON pz.id = m.pizzeria_id;

EXPLAIN ANALYZE
SELECT m.pizza_name, pz.name
FROM menu m JOIN pizzeria pz ON m.pizzeria_id = pz.id;