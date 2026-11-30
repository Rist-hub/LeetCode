# Write your MySQL query statement below
/*SELECT user_id FROM activity GROUP BY user_id HAVING COUNT(session_id) = 30 AND MAX(activity_date) <= '2019-07-27';*/

SELECT activity_date AS day, COUNT(DISTINCT user_id) AS active_users FROM activity GROUP BY activity_date HAVING activity_date BETWEEN DATE_SUB('2019-07-27', INTERVAL 29 DAY) AND '2019-07-27';