SELECT  
    COALESCE(p.name, '-') AS person_name,
    COALESCE(v.visit_date::TEXT, 'null') AS visit_date,
    COALESCE(pz.name, '-') AS pizzeria_name
FROM person AS p
FULL JOIN 
	(
    SELECT * 
    FROM person_visits 
    WHERE visit_date BETWEEN '2022-01-01' AND '2022-01-03'
	) AS v ON p.id = v.person_id
FULL JOIN pizzeria AS pz ON pz.id = v.pizzeria_id
ORDER BY person_name, visit_date, pizzeria_name;