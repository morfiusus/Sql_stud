(SELECT 
	pz.name
FROM person_order AS po
	JOIN menu AS m 
	ON m.id = po.menu_id
	JOIN pizzeria AS pz
	ON pz.id = m.pizzeria_id
	LEFT JOIN person AS pn 
	ON pn.id = po.person_id 
	AND pn.gender = 'female'
WHERE pn.id IS NOT NULL

EXCEPT 
SELECT 
	pz.name
FROM person_order AS po
	JOIN menu AS m 
	ON m.id = po.menu_id
	JOIN pizzeria AS pz 
	ON pz.id = m.pizzeria_id
	LEFT JOIN person AS pn 
	ON pn.id = po.person_id 
	AND pn.gender = 'male'
WHERE pn.id IS NOT NULL)
UNION
	(SELECT 
		pz.name
	FROM person_order AS po
		JOIN menu AS m 
		ON m.id = po.menu_id
		JOIN pizzeria AS pz 
		ON pz.id = m.pizzeria_id
		LEFT JOIN person AS pn 
		ON pn.id = po.person_id 
		AND pn.gender = 'male'
	WHERE pn.id IS NOT NULL
	EXCEPT 
		SELECT 
			pz.name
		FROM person_order AS po
			JOIN menu AS m 
			ON m.id = po.menu_id
			JOIN pizzeria AS pz 
			ON pz.id = m.pizzeria_id
			LEFT JOIN person AS pn 
			ON pn.id = po.person_id 
			AND pn.gender = 'female'
		WHERE pn.id IS NOT NULL)
ORDER BY name;

