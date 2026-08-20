SELECT 
	pz.name
FROM person AS pn
	LEFT JOIN person_visits AS pv
	ON pn.id = pv.person_id
	AND pn.name = 'Andrey'
	JOIN pizzeria AS pz
	ON pz.id = pv.pizzeria_id	
EXCEPT
	SELECT 
		pz.name
	FROM person AS pn
		LEFT JOIN person_order AS po
		ON pn.id = po.person_id
		AND pn.name = 'Andrey'
		JOIN menu AS m
		ON po.menu_id = m.id
		JOIN pizzeria AS pz
		ON pz.id = m.pizzeria_id
ORDER BY name;