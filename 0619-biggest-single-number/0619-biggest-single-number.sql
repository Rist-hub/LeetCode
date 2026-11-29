# Write your MySQL query statement below
SELECT MAX(max_num) AS num FROM (SELECT num AS max_num FROM mynumbers GROUP BY num HAVING count(num) = 1) AS max_num_sub;