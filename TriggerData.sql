-- Insert sample data into the teams table
INSERT INTO teams (team_id, team_name, country_code, country)
VALUES 
    ('T001', 'Team A', 'USA', 'United States'),
    ('T002', 'Team B', 'USA', 'United States'),
    ('T003', 'Team C', 'CAN', 'Canada');

-- Insert sample data into the athletes table
INSERT INTO athletes (athlete_id, athlete_name, gender, birth_date, country_code)
VALUES 
    (1, 'Athlete One', 'M', '1990-01-01', 'USA'),
    (2, 'Athlete Two', 'F', '1992-02-02', 'CAN');

-- Initialize the total table for the countries
INSERT INTO total (country_code, country) VALUES ('USA', 'United States');
INSERT INTO total (country_code, country) VALUES ('CAN', 'Canada');


-- Insert medals into the medals table
INSERT INTO medals (medal_id, medal_date, medal_type, athlete_id, gender, sport_name, event_name, country_code)
VALUES
    (1, '2024-07-24', 'Gold', 1, 'M', 'Athletics', '100m', 'USA'),
    (2, '2024-07-25', 'Silver', 1, 'M', 'Athletics', '200m', 'USA'),
    (3, '2024-07-26', 'Bronze', 2, 'F', 'Swimming', '100m Freestyle', 'CAN');

-- insert for new country
INSERT INTO medals (medal_id, medal_date, medal_type, athlete_id, gender, sport_name, event_name, country_code)
VALUES (4, '2024-07-27', 'Gold', 1, 'M', 'Cycling', 'Road Race', 'GBR');

