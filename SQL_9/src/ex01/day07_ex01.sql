SELECT 
	pn.name, 
	COUNT(*) AS count_of_visits 
FROM person_visits AS pv
	JOIN person AS pn
	ON pn.id = pv.person_id
GROUP BY pn.name
ORDER BY 
	count_of_visits DESC, 
	pn.name
LIMIT 4;