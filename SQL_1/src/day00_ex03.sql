SELECT DISTINCT person_id, person_id, visit_date 
FROM person_visit 
WHERE 
(visit_date BETWEEN '06-01-2022' AND '09-01-2022') OR pizzeria_id = 2
ORDER BY person_id DESC;