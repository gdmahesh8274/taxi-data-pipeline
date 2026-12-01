WITH expected_months AS (
    SELECT DATE '2024-01-01' AS source_month
    UNION ALL
    SELECT DATE '2024-02-01'
)

SELECT
    m.source_month,
    COUNT(r.source_month) AS zones_in_report
FROM expected_months AS m
LEFT JOIN {{ ref('monthly_top_pickup_zones') }} AS r
    ON m.source_month = r.source_month
GROUP BY m.source_month
HAVING COUNT(r.source_month) <> 5
