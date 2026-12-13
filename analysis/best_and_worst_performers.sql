USE world_life_expectancy;

SELECT 
	*
FROM
	world_life_expectancy;
 
# Find 10 countries where life expectancy has decreased the most
SELECT
	*,
    ROUND(AVG(difference) OVER(), 1) AS average_difference
FROM (
	SELECT
		w1.country,
		ROUND(w1.`life expectancy` - w2.`life expectancy`, 1) AS difference
	FROM
		world_life_expectancy w1
		JOIN world_life_expectancy w2 ON w1.country = w2.country
		AND w1.year = 2022 
		AND w2.year = 2007
	) AS difference_table
ORDER BY
	difference ASC
LIMIT 
	10;
    
# Find 10 countries where life expectancy has increased the most
SELECT
	*,
    ROUND(AVG(difference) OVER(), 1) AS average_difference
FROM (
	SELECT
		w1.country,
		ROUND(w1.`life expectancy` - w2.`life expectancy`, 1) AS difference
	FROM
		world_life_expectancy w1
		JOIN world_life_expectancy w2 ON w1.country = w2.country
		AND w1.year = 2022 
		AND w2.year = 2007
	) AS difference_table
ORDER BY
	difference DESC
LIMIT 
	10;

