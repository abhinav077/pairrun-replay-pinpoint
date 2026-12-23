-- 40 people in 40 groups, everybody in the first group. Runs once, in pairrun's own MySQL.
SET SESSION cte_max_recursion_depth = 1000;
INSERT INTO puser (user_id, name, department, phonenumber, email)
WITH RECURSIVE n (i) AS (SELECT 1 UNION ALL SELECT i + 1 FROM n WHERE i < 40)
SELECT CONCAT('user', LPAD(i, 2, '0')), CONCAT('Pairrun User ', LPAD(i, 2, '0')), 'Pairrun', '5550100', CONCAT('user', i, '@example.com') FROM n;
INSERT INTO user_group (id)
WITH RECURSIVE n (i) AS (SELECT 1 UNION ALL SELECT i + 1 FROM n WHERE i < 40)
SELECT CONCAT('pairrun_group_', LPAD(i, 2, '0')) FROM n;
INSERT INTO user_group_member (user_group_id, member_id)
SELECT 'pairrun_group_01', user_id FROM puser;
