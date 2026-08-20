WITH vd AS (
    SELECT generate_series('2022-01-01', '2022-01-10', interval '1 day')::date AS v_date
)
SELECT v_date 
FROM vd
    LEFT JOIN person_visits pv
    ON vd.v_date = pv.visit_date
    AND (pv.person_id = 1 OR pv.person_id = 2) 
WHERE pv.visit_date IS NULL
ORDER BY vd.v_date;