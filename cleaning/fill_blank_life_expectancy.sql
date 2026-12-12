USE world_life_expectancy;

# Find entries with blank life expectancy
SELECT 
	country
FROM
	world_life_expectancy
WHERE
	`life expectancy` = '';
  
# Set all blank life expectancy to average of previous and corresponding year life expectancy
UPDATE
	world_life_expectancy t1
    JOIN world_life_expectancy t2 ON t1.country = t2.country AND t1.year + 1 = t2.year
    JOIN world_life_expectancy t3 ON t1.country = t3.country AND t1.year - 1 = t3.year
SET
	t1.`life expectancy` = ROUND((t2.`life expectancy` + t3.`life expectancy`) / 2, 1)
WHERE 
	t1.`life expectancy` = '';
    

    