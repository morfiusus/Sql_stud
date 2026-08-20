WITH fem AS 
(
    SELECT
		pz.name AS pizzeria_name, 
		pn.gender,
		COUNT (*) AS num
    FROM person_visits pv
	    JOIN person pn 
		ON pv.person_id = pn.id
		AND pn.gender = 'female'
		JOIN pizzeria pz 
		ON pv.pizzeria_id = pz.id
	GROUP BY
		pz.name, 
		pn.gender
),
 mal AS 
(
    SELECT	
		pz.name AS pizzeria_name, 
		pn.gender,
		COUNT (*) AS num
    FROM person_visits pv
	    JOIN person pn 
		ON pv.person_id = pn.id
		AND pn.gender = 'male'
		JOIN pizzeria pz 
		ON pv.pizzeria_id = pz.id
	GROUP BY
		pz.name, 
		pn.gender
)
SELECT 
	mal.pizzeria_name
FROM mal
	JOIN fem
	ON fem.pizzeria_name = mal.pizzeria_name
	AND mal.num<>fem.num
ORDER BY 
	pizzeria_name;

