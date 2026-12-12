USE world_life_expectancy;

# Find entries that have life expectancy of 0
SELECT 
	country
FROM 
	world_life_expectancy
WHERE
	`life expectancy` = 0;
  
# Find all entries countries that have entries with life expectancy of 0
# These entries are lacking any real useful data
SELECT
	*
FROM 
	world_life_expectancy
WHERE
	country IN (
		SELECT 
			country
		FROM 
			world_life_expectancy
		WHERE
			`life expectancy` = 0
    );
    
DELETE FROM
	world_life_expectancy
WHERE
	`life expectancy` = 0;

	
    
    
