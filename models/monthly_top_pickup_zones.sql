{{ config(materialized='view') }}

WITH trips AS (
    SELECT DATE '2024-01-01' AS source_month, PULocationID
    FROM {{ source('taxi_raw', 'green_trips_2024_01') }}

    UNION ALL

    SELECT DATE '2024-02-01' AS source_month, PULocationID
    FROM {{ source('taxi_raw', 'green_trips_2024_02') }}
)

SELECT
    t.source_month,
    t.PULocationID AS pickup_zone_id,
    z.Zone AS pickup_area,
    COUNT(*) AS trip_count
FROM trips AS t
LEFT JOIN {{ source('taxi_raw', 'taxi_zones') }} AS z
    ON t.PULocationID = z.LocationID
GROUP BY t.source_month, t.PULocationID, z.Zone
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY t.source_month
    ORDER BY COUNT(*) DESC, t.PULocationID 
) <= 5
