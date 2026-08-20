SELECT qwe.order_date,  CONCAT(name,' (age:'||age,')') AS person_information
FROM person
JOIN
		(SELECT order_date, person_id 
		FROM person_order)
		AS qwe ON person.id = qwe.person_id
ORDER BY qwe.order_date,
		 name;