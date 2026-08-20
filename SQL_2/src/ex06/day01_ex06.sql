SELECT qwe.action_date, name 
FROM person
	JOIN
		(SELECT order_date AS action_date, person_id 
		FROM person_order
		INTERSECT SELECT visit_date AS action_date, person_id
		FROM person_visits)
		AS qwe ON person.id = qwe.person_id
ORDER BY action_date,
		 name DESC;