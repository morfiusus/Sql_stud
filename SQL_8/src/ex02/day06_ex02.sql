SELECT 
	pn.name,
	m.pizza_name,
	m.price, 
	(m.price * (1-ds.discount/100))::int AS discount_price,
	pz.name AS pizzeria_name
FROM person_discounts AS ds
	JOIN pizzeria AS pz
	ON pz.id = ds.pizzeria_id
	JOIN menu AS m
	ON m.pizzeria_id= pz.id
	JOIN person AS pn
	ON pn.id = ds.person_id
ORDER BY 1,2;
	