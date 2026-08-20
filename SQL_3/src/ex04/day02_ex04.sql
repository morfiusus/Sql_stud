SELECT m.pizza_name,
	   pz.name,
	   m.price
FROM pizzeria AS pz
	JOIN menu AS m 
	ON pz.id = m.pizzeria_id
	WHERE m.pizza_name = 'mushroom pizza'
	   OR m.pizza_name = 'pepperoni pizza'
ORDER BY m.pizza_name,
		 pz.name;