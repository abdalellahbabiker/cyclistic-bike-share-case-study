-- 1. Rides and share by rider type
SELECT
  member_casual,
  COUNT(*) AS rides,
  ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER (), 1) AS pct
FROM `your-project.cyclistic_bike_share.trips_12M_clean`
GROUP BY member_casual;

-- 2. Average and median trip length (minutes)
SELECT
  member_casual,
  ROUND(AVG(TIMESTAMP_DIFF(ended_at, started_at, SECOND)) / 60, 1) AS avg_min,
  ROUND(APPROX_QUANTILES(TIMESTAMP_DIFF(ended_at, started_at, SECOND), 100)[OFFSET(50)] / 60, 1) AS median_min
FROM `your-project.cyclistic_bike_share.trips_12M_clean`
GROUP BY member_casual;

-- 3. Rides and average length by day of week (14 rows)
SELECT
  EXTRACT(DAYOFWEEK FROM started_at) AS day_num,
  day_of_week,
  member_casual,
  COUNT(*) AS rides,
  ROUND(AVG(TIMESTAMP_DIFF(ended_at, started_at, SECOND)) / 60, 1) AS avg_min
FROM `your-project.cyclistic_bike_share.trips_12M_clean`
WHERE started_at >= TIMESTAMP('2025-11-01')
  AND started_at < TIMESTAMP('2026-11-01')
GROUP BY day_num, day_of_week, member_casual
ORDER BY day_num, member_casual;

-- 4. Rides by month (24 rows)
SELECT
  FORMAT_TIMESTAMP('%Y-%m', started_at) AS month,
  member_casual,
  COUNT(*) AS rides
FROM `your-project.cyclistic_bike_share.trips_12M_clean`
WHERE started_at >= TIMESTAMP('2025-11-01')
  AND started_at < TIMESTAMP('2026-11-01')
GROUP BY month, member_casual
ORDER BY month, member_casual;

-- 5. Rides by bike type (4 rows)
SELECT
  rideable_type,
  member_casual,
  COUNT(*) AS rides
FROM `your-project.cyclistic_bike_share.trips_12M_clean`
GROUP BY rideable_type, member_casual
ORDER BY rideable_type, member_casual;
