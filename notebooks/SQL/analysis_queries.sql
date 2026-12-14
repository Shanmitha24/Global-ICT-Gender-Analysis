-- ===================================================================
-- Global ICT Gender Representation Analysis
-- Database: employment_db
-- Description: Analytical view and key business queries for ICT employment
-- ===================================================================

USE employment_db;

-- -------------------------------------------------------------------
-- 1. Create Analytical View (Reshapes long format into structured columns)
-- -------------------------------------------------------------------
CREATE OR REPLACE VIEW v_ict_employment AS
SELECT 
    `ref_area` AS area_code,
    `ref_area.label` AS country,
    `time` AS year,
    ROUND(MAX(CASE WHEN `sex.label` = 'Female' THEN `obs_value` END), 3) AS female_emp_k,
    ROUND(MAX(CASE WHEN `sex.label` = 'Male' THEN `obs_value` END), 3) AS male_emp_k,
    ROUND(MAX(CASE WHEN `sex.label` = 'Total' THEN `obs_value` END), 3) AS total_emp_k,
    ROUND(
        MAX(CASE WHEN `sex.label` = 'Female' THEN `obs_value` END) / 
        NULLIF(MAX(CASE WHEN `sex.label` = 'Total' THEN `obs_value` END), 0) * 100, 
        2
    ) AS women_share_pct
FROM `emp_2emp_sex_eco_nb_a-filtered-2026-12-09`
GROUP BY `ref_area`, `ref_area.label`, `time`;

-- -------------------------------------------------------------------
-- Query 1: Top 10 Countries by Women's Share in 2021 (Excluding Aggregates)
-- -------------------------------------------------------------------
SELECT 
    country,
    year,
    female_emp_k,
    total_emp_k,
    women_share_pct
FROM v_ict_employment
WHERE year = 2021
  AND area_code NOT LIKE 'X%'
ORDER BY women_share_pct DESC
LIMIT 10;

-- -------------------------------------------------------------------
-- Query 2: Bottom 10 Countries by Women's Share in 2021
-- -------------------------------------------------------------------
SELECT 
    country,
    year,
    female_emp_k,
    total_emp_k,
    women_share_pct
FROM v_ict_employment
WHERE year = 2021
  AND area_code NOT LIKE 'X%'
ORDER BY women_share_pct ASC
LIMIT 10;

-- -------------------------------------------------------------------
-- Query 3: Countries where Women Comprise 50% or More of ICT Workforce
-- -------------------------------------------------------------------
SELECT 
    country,
    year,
    female_emp_k,
    total_emp_k,
    women_share_pct
FROM v_ict_employment
WHERE year = 2021 
  AND women_share_pct >= 50.0
  AND area_code NOT LIKE 'X%'
ORDER BY women_share_pct DESC;

-- -------------------------------------------------------------------
-- Query 4: World Total Trend Across Years (Macro Trend)
-- -------------------------------------------------------------------
SELECT 
    year,
    female_emp_k,
    male_emp_k,
    total_emp_k,
    women_share_pct
FROM v_ict_employment
WHERE country = 'World'
ORDER BY year ASC;

-- -------------------------------------------------------------------
-- Query 5: Top 10 Countries by Absolute Female Employment Growth (2016-2021)
-- Identifies the real volume drivers using CTEs
-- -------------------------------------------------------------------
WITH data_2016 AS (
    SELECT area_code, country, female_emp_k AS female_2016
    FROM v_ict_employment
    WHERE year = 2016
      AND area_code NOT LIKE 'X%'
),
data_2021 AS (
    SELECT area_code, country, female_emp_k AS female_2021
    FROM v_ict_employment
    WHERE year = 2021
      AND area_code NOT LIKE 'X%'
)
SELECT 
    d21.country,
    d16.female_2016,
    d21.female_2021,
    ROUND(d21.female_2021 - d16.female_2016, 2) AS absolute_growth_k,
    ROUND(((d21.female_2021 - d16.female_2016) / NULLIF(d16.female_2016, 0)) * 100, 2) AS pct_growth
FROM data_2021 d21
JOIN data_2016 d16 ON d21.area_code = d16.area_code
ORDER BY absolute_growth_k DESC
LIMIT 10;