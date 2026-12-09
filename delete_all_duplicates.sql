# World Life Expectancy (Data cleaning)

USE world_life_expectancy;

SELECT * FROM world_life_expectancy;

# Find all duplicate entries
SELECT 
	*
FROM 
	(
	SELECT 
		row_id,
		country,
		year,
		RANK() OVER(PARTITION BY country, year ORDER BY Row_id) AS appearance
	FROM 
		world_life_expectancy
	) AS appearance_table
WHERE 
	appearance > 1;
    
# Delete all duplicate entries
DELETE FROM 
	world_life_expectancy
WHERE 
	row_id IN (
		SELECT 
			row_id
		FROM 
			(
			SELECT 
				row_id,
				country,
				year,
				RANK() OVER(PARTITION BY country, year ORDER BY Row_id) AS appearance
			FROM 
				world_life_expectancy
			) AS appearance_table
		WHERE 
			appearance > 1
    );



