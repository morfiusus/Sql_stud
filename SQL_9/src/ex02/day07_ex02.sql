WITH vis AS
(
SELECT 
	pz.name, 
	COUNT(*) AS count,
	'visit' AS action_type
FROM person_visits AS pv
	JOIN pizzeria AS pz
	ON pz.id = pv.pizzeria_id
GROUP BY pz.name
ORDER BY 
	count DESC, 
	pz.name
LIMIT 3
),
ord AS 
(
SELECT 
	pz.name, 
	COUNT(*) AS count,
	'order' AS action_type
FROM person_order AS po
	JOIN menu AS m
	ON m.id = po.menu_id
	JOIN pizzeria AS pz
	ON pz.id = m.pizzeria_id
GROUP BY pz.name
ORDER BY 
	count DESC, 
	pz.name
LIMIT 3
)
SELECT * FROM vis
UNION ALL 
SELECT * FROM ord
ORDER BY 
	action_type,
	count DESC