-- Single row (specific columns)
INSERT INTO table_name (col1, col2, col3)
VALUES (val1, val2, val3);

-- Multiple rows in one statement
INSERT INTO table_name (col1, col2)
VALUES
  (val1a, val2a),
  (val1b, val2b);

-- Using DEFAULT and NULL
INSERT INTO table_name (col1, col2, col3)
VALUES (val1, DEFAULT, NULL);

-- Copy rows from another table (INSERT ... SELECT)
INSERT INTO archive_table (col1, col2)
SELECT col1, col2
FROM source_table
WHERE condition;

-- Upsert (MySQL)
INSERT INTO table_name (id, col1)
VALUES (1, 'new_val')
ON DUPLICATE KEY UPDATE col1 = VALUES(col1);

-- Upsert (PostgreSQL / SQLite)
INSERT INTO table_name (id, col1)
VALUES (1, 'new_val')
ON CONFLICT (id) DO UPDATE SET col1 = EXCLUDED.col1;

-- Update specific rows (always double-check WHERE!)
UPDATE table_name
SET col1 = val1, col2 = val2
WHERE condition;

-- Conditional update using CASE
UPDATE table_name
SET col1 = CASE
    WHEN cond1 THEN res1
    WHEN cond2 THEN res2
    ELSE res3
END;

-- Update using a subquery
UPDATE table_name
SET col1 = col1 + 100
WHERE fk_id IN (SELECT id FROM other_table WHERE condition);

-- Update with JOIN (MySQL)
UPDATE t1
JOIN t2 ON t1.id = t2.t1_id
SET t1.col1 = t2.col2
WHERE t2.condition;

-- Delete matching rows
DELETE FROM table_name
WHERE condition;

-- Delete ALL rows (keeps table structure)
DELETE FROM table_name;

-- Delete using a subquery
DELETE FROM table_name
WHERE fk_id IN (SELECT id FROM other_table WHERE condition);

-- Delete with correlated subquery (NOT EXISTS)
DELETE FROM t1
WHERE NOT EXISTS (
    SELECT 1 FROM t2 WHERE t2.t1_id = t1.id
);

-- Delete duplicates keeping lowest ID (MySQL)
DELETE t1
FROM table_name t1
JOIN table_name t2
  ON t1.email = t2.email AND t1.id > t2.id;

-- Delete limited sorted rows (MySQL)
DELETE FROM table_name
WHERE condition
ORDER BY col1 ASC
LIMIT 3;

SELECT DISTINCT col1, COUNT(*) AS cnt, AVG(col2) AS avg_val
FROM table1 t1
LEFT JOIN table2 t2 ON t1.id = t2.t1_id
WHERE t1.status = 'Active'
GROUP BY col1
HAVING COUNT(*) > 5
ORDER BY avg_val DESC
LIMIT 10 OFFSET 0;
