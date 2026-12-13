{{ config(materialized='table') }}

WITH date_spine AS (
    SELECT CAST(range AS DATE) AS date_day
    FROM range(DATE '2015-01-01', DATE '2018-12-31', INTERVAL 1 DAY)
)

SELECT
    date_day                                                AS date_key,
    CAST(YEAR(date_day) AS INTEGER)                         AS calendar_year,
    CAST(QUARTER(date_day) AS INTEGER)                      AS quarter_number,
    'Q' || CAST(QUARTER(date_day) AS VARCHAR)               AS quarter_name,
    CAST(MONTH(date_day) AS INTEGER)                        AS month_number,
    MONTHNAME(date_day)                                     AS month_name,
    LEFT(MONTHNAME(date_day), 3)                            AS month_short,
    CAST(YEAR(date_day) * 100 + MONTH(date_day) AS INTEGER) AS year_month_sort,
    CAST(DAY(date_day) AS INTEGER)                          AS day_of_month,
    CAST(ISODOW(date_day) AS INTEGER)                       AS iso_day_of_week,
    DAYNAME(date_day)                                       AS day_name,
    CASE WHEN ISODOW(date_day) IN (6, 7) THEN TRUE ELSE FALSE END AS is_weekend
FROM date_spine
