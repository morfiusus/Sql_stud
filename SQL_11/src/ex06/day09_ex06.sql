--DROP FUNCTION fnc_persons_female();

--DROP FUNCTION fnc_persons_male();

CREATE FUNCTION fnc_person_visits_and_eats_on_date
(
IN pperson VARCHAR DEFAULT 'Dmitriy',
IN pprice INTEGER DEFAULT 500,
IN pdate DATE DEFAULT '2022-01-08'
)
RETURNS TABLE (pizzeria_name VARCHAR) AS $$
BEGIN
    RETURN QUERY
	SELECT pz.name 
	FROM person AS pn
		JOIN person_visits AS pv
		ON pv.person_id = pn.id
		AND visit_date = pdate
		JOIN pizzeria AS pz
		ON pz.id = pv.pizzeria_id
		JOIN menu AS m
		ON m.pizzeria_id = pz.id
		AND price<pprice
WHERE pn.name = pperson;
END;
$$ LANGUAGE plpgsql;


select *  
from fnc_person_visits_and_eats_on_date(pprice := 800);

select *  
from fnc_person_visits_and_eats_on_date(pperson := 'Anna',pprice := 1300,pdate := '2022-01-01');
