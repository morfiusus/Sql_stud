INSERT INTO person_visits
VALUES
	(
	(SELECT MAX(id)+1 FROM person_visits),
	(SELECT id FROM person WHERE name = 'Dmitriy'),
	(SELECT pizzeria_id FROM menu AS m
		JOIN pizzeria AS pz 
		ON pz.id = m.pizzeria_id
		AND pz.name <> 'Papa Johns'
	WHERE m.price < 800 LIMIT 1),
	'2022-01-08'
	)

REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;