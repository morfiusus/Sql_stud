CREATE MATERIALIZED VIEW mv_dmitriy_visits_and_eats AS
SELECT pz.name
FROM person_visits AS pv
	JOIN person AS pn
	ON pn.id = pv.person_id
	JOIN pizzeria AS pz
	ON pz.id = pv.pizzeria_id
	JOIN menu AS m
	ON m.pizzeria_id = pz.id	
WHERE pn.name = 'Dmitriy' 
AND pv.visit_date = '2022-01-08'
AND m.price < 800;

SELECT * FROM mv_dmitriy_visits_and_eats