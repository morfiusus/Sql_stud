SELECT 
	m.pizza_name,
	m.price,
	pz.name AS pizzeria_name
FROM menu AS m
	LEFT JOIN person_order AS po
	ON m.id = po.menu_id
	JOIN pizzeria AS pz
	ON pz.id = m.pizzeria_id
WHERE 
	po.menu_id IS NULL
ORDER BY 
	m.pizza_name,
	m.price;