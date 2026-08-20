SELECT qwe.order_date,  CONCAT(name,' (age:'||age,')') AS person_information
FROM person
NATURAL JOIN
		(SELECT order_date, person_id AS id
		FROM person_order)
		AS qwe
ORDER BY qwe.order_date,
		 name;