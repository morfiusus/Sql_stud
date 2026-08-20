CREATE INDEX idx_person_name ON person (UPPER(name));

SET ENABLE_SEQSCAN TO OFF;

SELECT pn.name 
FROM person AS pn
WHERE UPPER(pn.name) = 'KATE';

EXPLAIN ANALYZE
SELECT pn.name 
FROM person AS pn
WHERE UPPER(pn.name) = 'KATE';