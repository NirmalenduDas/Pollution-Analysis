use  pollution
select * from pollution_data
select max(`current aqi`) from pollution_data
ALTER TABLE pollution_data
ADD category VARCHAR(30);
SET SQL_SAFE_UPDATES = 0;

UPDATE pollution_data
SET category =
    CASE
        WHEN `current aqi` <= 50 THEN 'Good'
        WHEN `current aqi` <= 100 THEN 'Satisfactory'
        WHEN `current aqi` <= 200 THEN 'Moderately Polluted'
        WHEN `current aqi` <= 300 THEN 'Poor'
        WHEN `current aqi` <= 400 THEN 'Very Poor'
        ELSE 'Severe'
    END;
SET SQL_SAFE_UPDATES = 1;
set sql_safe_updates=0;
ALTER TABLE pollution_data

ADD COLUMN base_district VARCHAR(100);
set sql_safe_updates=0;
UPDATE pollution_data
SET base_district = SUBSTRING_INDEX(district, ' (', 1);
set sql_safe_updates=1;

-- Q1)top 10 most polluted areas of India
select district,state,`Major Source of Pollution`,`Current AQI` from pollution_data order by `Current AQI` desc limit 10

-- Q2) average aqi of each state
select STATE, avg(`current aqi`) as avg_aqi  from pollution_data group by state order by avg(`current aqi`) desc;

-- Q3)MAJOR CAUSE OF POLLUTION AND AVERAGE AQI
select `Major Source of Pollution`, avg(`current aqi`) as avg_aqi
  from pollution_data group by `Major Source of Pollution` order by avg(`current aqi`) desc LIMIT 5;
  
--   Q5) no of areas in poor and severe category
SELECT COUNT(*),category
FROM pollution_data
WHERE category IN ('Severe', 'Moderately Polluted')
group by category;
-- q6)districts with highest curret AQis
select avg(`Current AQI`) as avg_aqi, base_district,state  from  pollution_data 
group by base_district , state  order by avg(`Current AQI`) desc limit 10 
-- q7) districts with  best recovery in aqi value
SELECT 
    base_district,
    state,
    AVG(`most AQI reached`) - AVG(`Current AQI`) AS variation
FROM pollution_data
GROUP BY base_district, state
ORDER BY variation DESC
LIMIT 10;
-- q8) districts with over more than national average of aqi
SELECT district, state, `Current AQI`
FROM pollution_data
WHERE `Current AQI` >
      (SELECT AVG(`Current AQI`) FROM pollution_data);




