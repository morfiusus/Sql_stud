--DROP FUNCTION fnc_persons_female();

--DROP FUNCTION fnc_persons_male();

CREATE FUNCTION fnc_persons
(pgender VARCHAR DEFAULT 'female')
RETURNS SETOF person AS $$
	SELECT * FROM v_persons_female WHERE pgender = 'female'
	UNION ALL
	SELECT * FROM v_persons_male WHERE pgender = 'male'
$$ LANGUAGE SQL;

select *
from fnc_persons(pgender := 'male');

select *
from fnc_persons();

