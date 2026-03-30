DELIMITER //

CREATE TRIGGER UpdateTotalMedals AFTER INSERT ON medals
FOR EACH ROW
BEGIN
    DECLARE medal_type VARCHAR(50);

    SET medal_type = NEW.medal_type;  -- Get the medal type from the newly inserted record

    -- Update the total medals based on the type of medal awarded
    IF medal_type = 'Gold' THEN
        UPDATE total
        SET gold_medals = gold_medals + 1
        WHERE country_code = NEW.country_code;
    ELSEIF medal_type = 'Silver' THEN
        UPDATE total
        SET silver_medals = silver_medals + 1
        WHERE country_code = NEW.country_code;
    ELSEIF medal_type = 'Bronze' THEN
        UPDATE total
        SET bronze_medals = bronze_medals + 1
        WHERE country_code = NEW.country_code;
    END IF;
END //

DELIMITER ;
