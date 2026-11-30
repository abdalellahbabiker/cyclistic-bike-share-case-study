-- Combine 12 monthly tables (Nov 2025 - Oct 2026) and remove invalid rows.
-- Removes: trips < 15 seconds, trips > 24 hours, duplicate ride_id.
-- Blank station names are kept on purpose (bikes locked outside stations).
CREATE OR REPLACE TABLE `your-project.cyclistic_bike_share.trips_12M_clean` AS
SELECT *
FROM `your-project.cyclistic_bike_share.20*`
WHERE _TABLE_SUFFIX LIKE '%-divvy-trip-data'
  AND SUBSTR(_TABLE_SUFFIX, 1, 4) BETWEEN '2511' AND '2610'
  AND TIMESTAMP_DIFF(ended_at, started_at, SECOND) BETWEEN 15 AND 86400
QUALIFY ROW_NUMBER() OVER (PARTITION BY ride_id ORDER BY started_at) = 1;

-- Verify final row count (expected: 6,226,983)
SELECT COUNT(*) AS rows_after
FROM `your-project.cyclistic_bike_share.trips_12M_clean`;
