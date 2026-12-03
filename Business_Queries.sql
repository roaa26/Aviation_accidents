# normalize injury_severity column by removing numeric values in parentheses
--------------------------------------------------------------------------
# 1. get distinct injury_severity values from accidents table
SELECT DISTINCT
injury_severity 
FROM accidents_aviation.accidents

# 1.1. check the values after removing numeric values from injury_severity column
select distinct
 injury_severity , regexp_replace( injury_severity, '\s*\([0-9]+\)', '' )
FROM accidents_aviation.accidents
;

# 2. remove numeric values from injury_severity column
UPDATE accidents_aviation.accidents
SET injury_severity =  regexp_replace( injury_severity, '\s*\([0-9]+\)', '' )
WHERE injury_severity like 'Fatal%';

# 3. check the values after removing numeric values from injury_severity column
SELECT DISTINCT
injury_severity 
FROM accidents_aviation.accidents;

----------------------------------------------------------------------------

### Business Questions

----------------------------------------------------------------------------

# How many aviation accidents are recorded in the database?
SELECT COUNT(*) AS total_accidents
FROM accidents_aviation.accidents;

# Show the number of accidents for each year, sorted chronologically.
SELECT  year as accident_year , COUNT(*) AS accidents_count
FROM accidents_aviation.accidents
GROUP BY year
ORDER BY year;

# Find the 10 countries with the highest number of recorded aviation accidents.
SELECT country, COUNT(*) AS accidents_count
FROM accidents_aviation.accidents
GROUP BY country
ORDER BY accidents_count DESC
LIMIT 10;

# Calculate the total fatalities, injuries, and uninjured people for each year.
SELECT  year as accident_year ,
 SUM(total_fatal_injuries) AS total_fatalities,
 SUM(total_injuries) AS total_injuries,
 SUM(total_uninjured) AS total_uninjured ,
 sum(Total_minor_injuries) as total_minor_injuries,
 sum(Total_serious_injuries) as total_serious_injuries
FROM accidents_aviation.accidents
GROUP BY year
ORDER BY year;

# Calculate the number of accidents for each aircraft damage category and its percentage of all accidents.
SELECT  aircraft_damage ,
 COUNT(*) AS accidents_count,
 ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM accidents_aviation.accidents
GROUP BY aircraft_damage
ORDER BY accidents_count DESC;

# Find the 10 aircraft make and models involved in the highest number of accidents.
SELECT make, model, COUNT(*) AS accidents_count
FROM accidents_aviation.accidents
GROUP BY make, model
ORDER BY accidents_count DESC
LIMIT 10;

# Compare accidents under VMC and IMC weather conditions.
SELECT weather_condition, COUNT(*) AS accidents_count
FROM accidents_aviation.accidents
GROUP BY weather_condition
ORDER BY accidents_count DESC;

# Find the 10 countries with the highest fatal accident rate, considering only countries with at least 50 accidents.
SELECT country, COUNT(*) AS total_accidents, SUM(total_fatal_injuries) AS total_fatalities
FROM accidents_aviation.accidents
GROUP BY country
HAVING COUNT(*) >= 50
ORDER BY (SUM(total_fatal_injuries) * 1.0 / COUNT(*)) DESC
LIMIT 10;

----------------------------------------------------------------------------------