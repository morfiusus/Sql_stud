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
),
total AS 
(
SELECT * FROM vis
UNION ALL 
SELECT * FROM ord
)
SELECT 
	t.name,
	SUM(count) AS total_count
FROM total AS t
GROUP BY t.name
ORDER BY 
	total_count DESC,
	t.name