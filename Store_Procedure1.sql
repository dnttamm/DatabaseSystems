DELIMITER //

CREATE PROCEDURE GetFinalEventDetails(IN phase VARCHAR(100))
BEGIN
    SELECT 
        e.event_date, 
        t1.team_name AS team1_name, 
        t2.team_name AS team2_name
    FROM 
        events e
    LEFT JOIN (
        SELECT 
            medal_id,  -- You can also include medal_id if you want to track medals
            team_id  -- Assuming team_id exists in your medals table
        FROM 
            medals 
        WHERE 
            medal_type = 'Gold'  -- Assuming 'Gold' indicates the first team
    ) AS medals1 ON e.event_name = medals1.event_name  -- Match events by event_name or use another appropriate link
    LEFT JOIN (
        SELECT 
            medal_id, 
            team_id  -- Assuming team_id exists in your medals table
        FROM 
            medals 
        WHERE 
            medal_type = 'Silver'  -- Assuming 'Silver' indicates the second team
    ) AS medals2 ON e.event_name = medals2.event_name  -- Match events by event_name or use another appropriate link
    LEFT JOIN teams t1 ON medals1.team_id = t1.team_id
    LEFT JOIN teams t2 ON medals2.team_id = t2.team_id
    WHERE 
        e.phase LIKE CONCAT('%', phase, '%')  -- Filtering based on phase
    ORDER BY 
        e.event_date;  -- Ordering by event date
END //

DELIMITER ;


-- How to run:
-- CALL  GetFinalEventDetails('FINAL');

