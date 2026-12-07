-- Hypothesis 3: do 1-month plans churn more than 3-month plans? (sample data)
SELECT plan,
       COUNT(*)                                          AS expiring_users,
       ROUND(100.0 * SUM(1 - renewed_30d) / COUNT(*), 1) AS churn_pct
FROM subscriptions
GROUP BY plan
ORDER BY churn_pct DESC;
