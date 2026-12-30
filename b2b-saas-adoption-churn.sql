-- CREATE DATABASE saas_adoption;
-- USE saas_adoption;
-- SELECT 'accounts' AS tbl, COUNT(*) AS row_count FROM accounts
-- UNION ALL 
-- SELECT 'users', COUNT(*) FROM users
-- UNION ALL
-- SELECT 'usage_events', COUNT(*) FROM usage_events;
-- SELECT
--   plan_tier,
--   COUNT(*) AS total_accounts,
--   SUM(churn_flag) AS churned_accounts,
--   ROUND(100.0 * SUM(churn_flag) / COUNT(*), 2) AS churn_rate_pct,
--   SUM(arr_inr) AS total_arr_inr,
--   SUM(CASE WHEN churn_flag = 1 THEN arr_inr ELSE 0 END) AS lost_arr_inr
-- FROM accounts
-- GROUP BY plan_tier
-- ORDER BY total_arr_inr DESC;

-- SELECT
--   a.plan_tier,
--   COUNT(u.user_id) AS invited_users,
--   SUM(CASE WHEN u.first_login_date IS NULL OR u.first_login_date = '' THEN 1 ELSE 0 END) AS never_logged_in,
--   ROUND(
--     100.0 * SUM(CASE WHEN u.first_login_date IS NULL OR u.first_login_date = '' THEN 1 ELSE 0 END)
--     / COUNT(u.user_id),
--     2
--   ) AS never_logged_in_pct
-- FROM users u
-- JOIN accounts a
--   ON u.account_id = a.account_id
-- GROUP BY a.plan_tier
-- ORDER BY never_logged_in_pct DESC;

-- WITH first_events AS (
--   SELECT
--     account_id,
--     MIN(STR_TO_DATE(event_date, '%Y-%m-%d')) AS first_event_dt
--   FROM usage_events
--   GROUP BY account_id
-- )
-- SELECT
--   a.plan_tier,
--   COUNT(*) AS total_accounts,
--   SUM(
--     CASE
--       WHEN fe.first_event_dt IS NOT NULL
--        AND DATEDIFF(fe.first_event_dt, STR_TO_DATE(a.signup_date, '%Y-%m-%d')) <= 14
--       THEN 1 ELSE 0
--     END
--   ) AS activated_14d,
--   ROUND(
--     100.0 * SUM(
--       CASE
--         WHEN fe.first_event_dt IS NOT NULL
--          AND DATEDIFF(fe.first_event_dt, STR_TO_DATE(a.signup_date, '%Y-%m-%d')) <= 14
--         THEN 1 ELSE 0
--       END
--     ) / COUNT(*),
--     2
--   ) AS activation_rate_pct
-- FROM accounts a
-- LEFT JOIN first_events fe
--   ON a.account_id = fe.account_id
-- GROUP BY a.plan_tier;

SELECT
  DATE_FORMAT(STR_TO_DATE(a.signup_date, '%Y-%m-%d'), '%Y-%m') AS signup_cohort,
  COUNT(DISTINCT a.account_id) AS accounts,
  ROUND(100.0 * AVG(a.churn_flag), 2) AS churn_rate_pct,
  COUNT(e.event_id) AS total_events,
  ROUND(AVG(e.session_minutes), 1) AS avg_session_mins
FROM accounts a
LEFT JOIN usage_events e
  ON a.account_id = e.account_id
GROUP BY signup_cohort
ORDER BY signup_cohort;