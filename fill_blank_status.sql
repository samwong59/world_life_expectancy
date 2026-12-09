USE world_life_expectancy;

# Check for any entry where status is blank
SELECT 
	*
FROM
	world_life_expectancy
WHERE 
	status = '';
  
# Check no country has changed from developing to developed during timeframe of data
SELECT
	country,
    SUM(if(status = 'Developed', 1, 0)) AS developed_statuses,
    SUM(if(status = 'Developing', 1, 0)) AS developing_statuses
FROM
	world_life_expectancy
GROUP BY 
	country
HAVING 
	developed_statuses > 0 
    AND developing_statuses > 0;
    
# Find all developed countries
SELECT 
	DISTINCT(country)
FROM
	world_life_expectancy
WHERE
	status = 'Developed';
   
# Set status to developed for all entries of developed countries where status is blank
UPDATE
	world_life_expectancy
SET 
	STATUS = 'Developed'
WHERE 
	country IN (
		SELECT 
			DISTINCT(country)
		FROM
			world_life_expectancy
		WHERE
			status = 'Developed'
    );
    
# Set status to developed for all entries of developed countries where status is blank
UPDATE 
	world_life_expectancy t1
    JOIN world_life_expectancy t2
    ON t1.country = t2.country
SET 
	t1.status = 'Developed'
WHERE 
	t1.status = ''
    AND t2.status <> ''
    AND t2.status = 'Developed';
    
# Find all devloping countries
SELECT 
	DISTINCT(country)
FROM
	world_life_expectancy
WHERE
	status = 'Developing';
    
# Set status to developing for all entries of developing countries where status is blank
UPDATE
	world_life_expectancy t1
    JOIN world_life_expectancy t2
    ON t1.country = t2.country
SET
	t1.status = 'Developing'
WHERE
	t1.status = ''
	AND t2.status <> ''
    AND t2.status = 'Developing';
    
    


    
    
	