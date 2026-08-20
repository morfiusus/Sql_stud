SELECT DISTINCT pn.name
FROM person_order AS po
	JOIN person AS pn
	ON pn.id = po.person_id
	JOIN menu AS m
	ON m.id = po.menu_id
WHERE pn.gender = 'female'
  AND m.pizza_name IN ('pepperoni pizza', 'cheese pizza')
GROUP BY pn.id, pn.name
HAVING COUNT(DISTINCT m.pizza_name) = 2
ORDER BY pn.name;
	
