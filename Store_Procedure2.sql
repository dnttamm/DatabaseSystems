DELIMITER //

CREATE PROCEDURE CalculateAverageAttendanceByCity()
BEGIN
    SELECT 
        v.location AS city,
        AVG(e.event_id) AS average_attendance
    FROM 
        venues v
    LEFT JOIN 
        events e ON v.venue_code = e.venue_code  -- Joining on the venue code
    GROUP BY 
        v.location  -- Grouping by city
    ORDER BY 
        average_attendance DESC;  -- Ordering by average attendance in descending order
END //

DELIMITER ;

