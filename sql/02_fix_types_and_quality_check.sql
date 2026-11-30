-- Step 1: fix ride_id type (run only on tables where ride_id loaded as INT64)
-- CREATE OR REPLACE TABLE `your-project.cyclistic_bike_share.YYYYMM-divvy-trip-data` AS
-- SELECT * EXCEPT(ride_id), CAST(ride_id AS STRING) AS ride_id
-- FROM `your-project.cyclistic_bike_share.YYYYMM-divvy-trip-data`;

-- Step 2: data quality check before cleaning (Nov 2025 - Oct 2026)
SELECT
  COUNT(*) AS total_rows,
  COUNT(*) - COUNT(DISTINCT ride_id) AS duplicate_rows,
  COUNTIF(ride_id IS NULL OR started_at IS NULL OR ended_at IS NULL
          OR member_casual IS NULL OR rideable_type IS NULL) AS null_core_rows,
  COUNTIF(TIMESTAMP_DIFF(ended_at, started_at, SECOND) < 15) AS too_short,
  COUNTIF(TIMESTAMP_DIFF(ended_at, started_at, SECOND) > 86400) AS too_long,
  COUNTIF(start_station_name IS NULL) AS null_start_station,
  COUNTIF(end_station_name IS NULL) AS null_end_station
FROM `your-project.cyclistic_bike_share.20*`
WHERE _TABLE_SUFFIX LIKE '%-divvy-trip-data'
  AND SUBSTR(_TABLE_SUFFIX, 1, 4) BETWEEN '2511' AND '2610';
