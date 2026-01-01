-- SQL Advent Calendar - Day 6
-- Title: Ski Resort Snowfall Rankings
-- Difficulty: hard
--
-- Question:
-- Buddy is planning a winter getaway and wants to rank ski resorts by annual snowfall. Can you help him bucket these ski resorts into quartiles?
--
-- Buddy is planning a winter getaway and wants to rank ski resorts by annual snowfall. Can you help him bucket these ski resorts into quartiles?
--

-- Table Schema:
-- Table: resort_monthly_snowfall
--   resort_id: INT
--   resort_name: VARCHAR
--   snow_month: INT
--   snowfall_inches: DECIMAL
--

-- My Solution:

SELECT
  resort_name,
  total_snowfall,
  NTILE(4) over (order by total_snowfall DESC) as snowfall_quartile
FROM (
  SELECT
    resort_name,
    SUM(snowfall_inches) AS total_snowfall
  from resort_monthly_snowfall
  GROUP by resort_name
) as annual_snowfall
order by total_snowfall desc;
