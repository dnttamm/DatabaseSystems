-- 1. List all the teams participated in the Paris 2024 Olympic Summer Games by their names
SELECT country AS 'Country Name' FROM teams;

-- 2. Retrieve the total number of events was held in the Paris 2024 Olympic Summer Games
SELECT COUNT(*) AS total_event FROM events;

-- 3. Find the venue where it is in Paris
SELECT venue_name, location FROM venues WHERE location = "Paris";

-- 4. Find the events where there is for women and is Archery
SELECT gender, sport_code 
FROM events
WHERE sport_code = 'ARC' AND gender LIKE '%Women%';

-- 5.Find the matches that took place in Lyon
SELECT * FROM events 
WHERE venue_code IN (
    SELECT venue_code FROM venues
	WHERE location = 'Lyon');

-- 6. Find the event date was held in 2024-08-01.
SELECT * FROM events WHERE event_date = "2024-08-01";

-- 7. Retrieve the top 5 won most medals in the database.
SELECT country, total
FROM total
ORDER BY total DESC
LIMIT 5;


-- 8. List all events in the 'Quarterfinals' round.
SELECT * FROM events WHERE phase LIKE '%Quarterfinals%';


-- 9. List 10 athletes won gold medal in swimming group by athlete_id, country_code, medal_type and order by athlete_id ASC limit 10
SELECT athlete_id, country_code, medal_type
FROM medals
WHERE medal_type = 'Gold Medal' 
  AND sport_name = 'Swimming'
GROUP BY athlete_id, country_code, medal_type
ORDER BY athlete_id ASC
LIMIT 10;

-- 10. Calculate the total of athletes who has the year of birth date after 2000.
SELECT COUNT(*) AS asthletes FROM athletes WHERE YEAR(birth_date) > 2000;



