SELECT m.pizza_name,
	   pz.name AS pizzeria_name
FROM person_order AS po
	JOIN menu AS m
	ON m.id = po.menu_id
	JOIN pizzeria AS pz
	ON pz.id = m.pizzeria_id
	JOIN person AS pn
	ON pn.id = po.person_id
WHERE pn.name = 'Anna' OR pn.name = 'Denis'
ORDER BY m.pizza_name,
		 pz.name;