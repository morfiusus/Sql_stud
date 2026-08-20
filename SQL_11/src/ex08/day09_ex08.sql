
CREATE FUNCTION fnc_fibonacci(pstop INTEGER DEFAULT 10)
RETURNS TABLE (fibonacci INTEGER) AS $$
WITH RECURSIVE fib(first,second) AS
	(	
	SELECT 0,1
	UNION ALL
	SELECT second, first+second
	FROM fib
	WHERE second < pstop
	)
SELECT first FROM fib WHERE first < pstop
$$ LANGUAGE SQL;

select * from fnc_fibonacci(100);

select * from fnc_fibonacci();