WITH vd AS (
    SELECT '2022-01-01'::date AS v_date UNION ALL
    SELECT '2022-01-02' UNION ALL
    SELECT '2022-01-03' UNION ALL
    SELECT '2022-01-04' UNION ALL
    SELECT '2022-01-05' UNION ALL
    SELECT '2022-01-06' UNION ALL
    SELECT '2022-01-07' UNION ALL
    SELECT '2022-01-08' UNION ALL
    SELECT '2022-01-09' UNION ALL
    SELECT '2022-01-10'
)
SELECT v_date 
FROM vd
    LEFT JOIN person_visits pv
    ON vd.v_date = pv.visit_date
    AND (pv.person_id = 1 OR pv.person_id = 2)
WHERE pv.visit_date IS NULL
ORDER BY vd.v_date;