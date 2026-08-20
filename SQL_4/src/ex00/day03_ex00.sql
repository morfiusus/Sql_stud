SELECT m.pizza_name, m.price, pz.name, pv.visit_date
FROM person_visits AS pv
	JOIN person AS pn
	ON pn.id = pv.person_id
	AND pn.name = 'Kate'
	JOIN pizzeria AS pz
	ON pz.id = pv.pizzeria_id
	JOIN menu AS m
	ON pv.pizzeria_id = m.pizzeria_id
WHERE 
	m.price BETWEEN 800 AND 1000
ORDER BY 
	m.pizza_name, 
	m.price, 
	pz.name;