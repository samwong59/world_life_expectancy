USE world_life_expectancy;

# Rank GDPs from highest to lowest that aren't zero
SELECT 
	GDP,
	DENSE_RANK() OVER(ORDER BY GDP DESC) AS rank_
FROM
	world_life_expectancy
WHERE
	GDP <> 0;

# Find how many GDPs there are so we can work out values to find median and interquartile ranges
SELECT
	MAX(rank_)
FROM (
	SELECT 
		GDP,
		DENSE_RANK() OVER(ORDER BY GDP DESC) AS rank_
	FROM
		world_life_expectancy
	WHERE
		GDP <> 0) AS rank_table;
   
# Find the maximum, minimum, median, upper quartile and lower quartile of GDPs   
SELECT
	DISTINCT *
FROM (
	SELECT 
		GDP,
		DENSE_RANK() OVER(ORDER BY GDP DESC) AS rank_
	FROM
		world_life_expectancy
	WHERE
		GDP <> 0) AS rank_table
WHERE 
	rank_ = 1
    OR rank_ = 490
    OR rank_ = 980
    OR rank_ = 1470
    OR rank_ = 1960;
    
# Group GDPs into buckets of low, lower, higher and high, and then finds the life expectancy of each group
# Shows the trend of life expectancy rising alongside GDP
SELECT
	ROUND(AVG(IF(GDP <= 826, `life expectancy`, NULL)), 1) AS low_GDPs_life_expectancy,
    ROUND(AVG(IF(GDP > 826 AND GDP <= 3139, `life expectancy`, NULL)), 1) AS lower_GDPs_life_expectancy,
    ROUND(AVG(IF(GDP > 3139 AND GDP <= 8558, `life expectancy`, NULL)), 1) AS higher_GDPs_life_expectancy,
    ROUND(AVG(IF(GDP > 8558, `life expectancy`, NULL)), 1) AS high_GDPs_life_expectancy
FROM
	world_life_expectancy
WHERE 
	GDP <> 0;
    
