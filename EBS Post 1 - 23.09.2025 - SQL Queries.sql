-- Top 15 users by responsibility count, aliased for safe publishing
WITH counts AS (
  SELECT fu.user_name,
         COUNT(*) AS resp_count
  FROM   fnd_user_resp_groups_direct ur
  JOIN   fnd_user fu ON fu.user_id = ur.user_id
  WHERE  NVL(ur.end_date, SYSDATE+1) > SYSDATE   -- active assignments
  AND    NVL(fu.end_date, SYSDATE+1) > SYSDATE   -- active users
  GROUP  BY fu.user_name
),
ranked AS (
  SELECT user_name,
         resp_count,
         DENSE_RANK() OVER (ORDER BY resp_count DESC, user_name) AS rnk
  FROM   counts
)
SELECT 'USR_'||LPAD(rnk,3,'0') AS user_alias,
       resp_count
FROM   ranked
WHERE  rnk <= 15
ORDER  BY resp_count DESC, user_alias;




—---------------------------------------------------------------------------------


WITH counts AS (
  SELECT fu.user_name,
         COUNT(*) AS resp_count
  FROM   fnd_user_resp_groups_direct ur
  JOIN   fnd_user fu ON fu.user_id = ur.user_id
  WHERE  NVL(ur.end_date, SYSDATE+1) > SYSDATE
  AND    NVL(fu.end_date, SYSDATE+1) > SYSDATE
  GROUP  BY fu.user_name
)
SELECT
  COUNT(*)                                                    AS total_users,
  ROUND(AVG(resp_count),2)                                    AS avg_per_user,
  MAX(resp_count)                                             AS max_per_user,
  PERCENTILE_DISC(0.50) WITHIN GROUP (ORDER BY resp_count)    AS median_per_user,
  PERCENTILE_DISC(0.95) WITHIN GROUP (ORDER BY resp_count)    AS p95_per_user,
  SUM(CASE WHEN resp_count > 10 THEN 1 ELSE 0 END)            AS users_over_10
FROM counts;


—--------------------------------------------------------------------------