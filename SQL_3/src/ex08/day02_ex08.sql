SELECT pn.name
FROM person_order AS po
	JOIN person AS pn
	ON pn.id = po.person_id
	JOIN menu AS m
	ON m.id = po.menu_id
WHERE 
	(pn.address = 'Moscow' 
	OR pn.address = 'Samara')
	AND pn.gender = 'male'
	AND (m.pizza_name = 'pepperoni pizza' 
	OR m.pizza_name = 'mushroom pizza')
ORDER BY name DESC;
	
