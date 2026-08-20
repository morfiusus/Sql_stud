CREATE FUNCTION fnc_persons_female()
RETURNS SETOF v_persons_female AS $$
	SELECT * FROM v_persons_female
$$ LANGUAGE SQL;

SELECT *
FROM fnc_persons_female();

CREATE FUNCTION fnc_persons_male()
RETURNS SETOF v_persons_male AS $$
	SELECT * FROM v_persons_male
$$ LANGUAGE SQL;

SELECT *
FROM fnc_persons_male();