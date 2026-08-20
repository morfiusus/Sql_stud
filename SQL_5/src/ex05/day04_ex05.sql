CREATE VIEW v_price_with_discount AS
SELECT 
	pn.name,
	m.pizza_name,
	m.price,
	(price - price * 0.1)::int AS price_discount
FROM person_order AS po
	JOIN person AS pn
	ON pn.id = po.person_id
	JOIN menu AS m
	ON m.id = po.menu_id
ORDER BY 
	pn.name,
	m.pizza_name;
