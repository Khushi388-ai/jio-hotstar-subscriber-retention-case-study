-- 30-day churn after the season, by viewer type
-- Sample (synthetic) data. renewed_30d = 1 if the subscriber renewed within 30 days of expiry, else 0.
WITH expiring AS (
    SELECT s.user_id,
           v.viewer_type,
           s.plan,
           s.renewed_30d
    FROM subscriptions s
    JOIN viewers v ON v.user_id = s.user_id
    WHERE s.expiry_date = '2026-05-31'
)
SELECT viewer_type,
       COUNT(*)                                        AS expiring_users,
       SUM(1 - renewed_30d)                            AS churned_users,
       ROUND(100.0 * SUM(1 - renewed_30d) / COUNT(*), 1) AS churn_pct
FROM expiring
GROUP BY viewer_type
ORDER BY churn_pct DESC;
