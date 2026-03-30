CREATE VIEW MedalCounts AS
SELECT 
    t.country_code,
    t.country,
    SUM(CASE WHEN m.medal_type = 'Gold' THEN 1 ELSE 0 END) AS gold_medals,
    SUM(CASE WHEN m.medal_type = 'Silver' THEN 1 ELSE 0 END) AS silver_medals,
    SUM(CASE WHEN m.medal_type = 'Bronze' THEN 1 ELSE 0 END) AS bronze_medals,
    COUNT(m.medal_id) AS total_medals
FROM 
    total t
LEFT JOIN 
    medals m ON t.country_code = m.country_code
GROUP BY 
    t.country_code, t.country;
