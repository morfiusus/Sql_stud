SELECT DISTINCT pn.name
FROM person_order AS po
	LEFT JOIN person AS pn
	ON pn.id = po.person_id
WHERE pn.id IS NOT NULL
ORDER BY pn.name