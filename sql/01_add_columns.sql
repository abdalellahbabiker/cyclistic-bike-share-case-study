-- Add trip length (HH:MM:SS) and day of week to each monthly table.
-- Repeat for each of the 12 monthly tables (replace YYYYMM).
CREATE OR REPLACE TABLE `your-project.cyclistic_bike_share.YYYYMM-divvy-trip-data` AS
SELECT
  *,
  FORMAT_TIMESTAMP('%T', TIMESTAMP_SECONDS(TIMESTAMP_DIFF(ended_at, started_at, SECOND))) AS ride_length,
  FORMAT_TIMESTAMP('%A', started_at) AS day_of_week
FROM `your-project.cyclistic_bike_share.YYYYMM-divvy-tripdata`;
