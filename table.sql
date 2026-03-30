DROP DATABASE IF EXISTS Olympic_21525830;
CREATE DATABASE Olympic_21525830;
USE Olympic_21525830;


--
-- Table structure for table `sports`
--

CREATE TABLE `sports` (
  `sport_code` char(3) NOT NULL,
  `sport_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for table `sports`
--
ALTER TABLE `sports`
  ADD PRIMARY KEY (`sport_code`);
COMMIT;


--
-- Table structure for table `teams`
--

CREATE TABLE `teams` (
  `team_id` varchar(20) NOT NULL,
  `team_name` varchar(100) NOT NULL,
  `country_code` char(3) NOT NULL,
  `country` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for table `teams`
--
ALTER TABLE `teams`
  ADD PRIMARY KEY (`team_id`),
  ADD UNIQUE KEY `country_code` (`country_code`);
COMMIT;

--
-- Table structure for table `venues`
--
CREATE TABLE `venues` (
  `venue_code` char(3) NOT NULL,
  `venue_name` varchar(100) NOT NULL,
  `location` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


--
-- Indexes for table `venues`
--
ALTER TABLE `venues`
  ADD PRIMARY KEY (`venue_code`);
COMMIT;


CREATE TABLE `events` (
  `event_id` int(11) NOT NULL,
  `event_date` date NOT NULL,
  `sport_code` char(3) NOT NULL,
  `event_name` varchar(100) NOT NULL,
  `gender` varchar(50),
  `phase` varchar(100),
  `venue_code` char(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`event_id`),
  ADD KEY `venue_code` (`venue_code`),
  ADD KEY `sport_code` (`sport_code`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events` FOREIGN KEY (`venue_code`) REFERENCES `venues` (`venue_code`) ON DELETE CASCADE,
  ADD CONSTRAINT `events` FOREIGN KEY (`sport_code`) REFERENCES `sports` (`sport_code`) ON DELETE CASCADE;
COMMIT;

--
-- Table structure for table `medals`
--
CREATE TABLE `athletes` (
  `athlete_id` int(11) NOT NULL,
  `athlete_name` varchar(100) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `birth_date` date,
  `country_code` char(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for table `athletes`
--

ALTER TABLE `athletes`
  ADD PRIMARY KEY (`athlete_id`);


--
-- Table structure for table `medals`
--

CREATE TABLE `medals` (
  `medal_id` int(11) NOT NULL,
  `medal_date` date DEFAULT NULL,
  `medal_type` varchar(50) DEFAULT NULL,
  `athlete_id` int(11) DEFAULT NULL,
  `gender` varchar(50) DEFAULT NULL,
  `sport_name` varchar(100) NOT NULL,
  `event_name` varchar(100) NOT NULL,
  `country_code` char(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for table `medals`
--
ALTER TABLE `medals`
  ADD KEY `medals` (`athlete_id`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `medals`
--
ALTER TABLE `medals`
  ADD CONSTRAINT `medals` FOREIGN KEY (`athlete_id`) REFERENCES `athletes` (`athlete_id`) ON DELETE CASCADE;
COMMIT;

--
-- Table structure for table `total`
--
CREATE TABLE `total` (
  `country_code` char(3) NOT NULL,
  `country` varchar(100) NOT NULL,
  `gold_medals` int(11) DEFAULT 0,
  `silver_medals` int(11) DEFAULT 0,
  `bronze_medals` int(11) DEFAULT 0,
  `total` int(11) GENERATED ALWAYS AS (`gold_medals` + `silver_medals` + `bronze_medals`) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for table `total`
--
ALTER TABLE `total`
  ADD PRIMARY KEY (`country_code`);



