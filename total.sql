-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 21, 2024 at 09:14 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `new`
--

-- --------------------------------------------------------

--
-- Table structure for table `total`
--

CREATE TABLE `total` (
  `country_code` char(3) NOT NULL,
  `country` varchar(100) DEFAULT NULL,
  `gold_medals` int(11) DEFAULT 0,
  `silver_medals` int(11) DEFAULT 0,
  `bronze_medals` int(11) DEFAULT 0,
  `total` int(11) GENERATED ALWAYS AS (`gold_medals` + `silver_medals` + `bronze_medals`) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `total`
--

INSERT INTO `total` (`country_code`, `country`, `gold_medals`, `silver_medals`, `bronze_medals`) VALUES
('AIN', 'AIN', 1, 3, 1),
('ALG', 'Algeria', 2, 0, 1),
('ARG', 'Argentina', 1, 1, 1),
('AUS', 'Australia', 18, 19, 16),
('AUT', 'Austria', 2, 0, 3),
('AZE', 'Azerbaijan', 2, 2, 3),
('BEL', 'Belgium', 3, 1, 6),
('BOT', 'Botswana', 1, 1, 0),
('BRA', 'Brazil', 3, 7, 10),
('BRN', 'Bahrain', 2, 1, 1),
('BUL', 'Bulgaria', 3, 1, 3),
('CAN', 'Canada', 9, 7, 11),
('CHI', 'Chile', 1, 1, 0),
('CHN', 'People\'s Republic of China', 40, 27, 24),
('CIV', 'Côte d\'Ivoire', 0, 0, 1),
('COL', 'Colombia', 0, 3, 1),
('cou', 'country', 0, 0, 0),
('CRO', 'Croatia', 2, 2, 3),
('CUB', 'Cuba', 2, 1, 6),
('CZE', 'Czechia', 3, 0, 2),
('DEN', 'Denmark', 2, 2, 5),
('DOM', 'Dominican Republic', 1, 0, 2),
('ECU', 'Ecuador', 1, 2, 2),
('EGY', 'Egypt', 1, 1, 1),
('EOR', 'Refugee Olympic Team', 0, 0, 1),
('ESP', 'Spain', 5, 4, 9),
('FIJ', 'Fiji', 0, 1, 0),
('FRA', 'France', 16, 26, 22),
('GBR', 'Great Britain', 14, 22, 29),
('GEO', 'Georgia', 3, 3, 1),
('GER', 'Germany', 12, 13, 8),
('GRE', 'Greece', 1, 1, 6),
('HKG', 'Hong Kong, China', 2, 0, 2),
('HUN', 'Hungary', 6, 7, 6),
('INA', 'Indonesia', 2, 0, 0),
('IND', 'India', 0, 1, 5),
('IRI', 'Islamic Republic of Iran', 3, 6, 3),
('IRL', 'Ireland', 4, 0, 3),
('ISR', 'Israel', 1, 5, 1),
('ITA', 'Italy', 12, 13, 15),
('JAM', 'Jamaica', 1, 3, 2),
('JPN', 'Japan', 20, 12, 13),
('KAZ', 'Kazakhstan', 1, 3, 3),
('KEN', 'Kenya', 4, 2, 5),
('KOR', 'Republic of Korea', 13, 9, 10),
('LTU', 'Lithuania', 0, 2, 2),
('MAR', 'Morocco', 1, 0, 1),
('MAS', 'Malaysia', 0, 0, 2),
('MDA', 'Republic of Moldova', 0, 1, 3),
('MEX', 'Mexico', 0, 3, 2),
('MGL', 'Mongolia', 0, 1, 0),
('NED', 'Netherlands', 15, 7, 12),
('NOR', 'Norway', 4, 1, 3),
('NZL', 'New Zealand', 10, 7, 3),
('PAK', 'Pakistan', 1, 0, 0),
('PER', 'Peru', 0, 0, 1),
('POL', 'Poland', 1, 4, 5),
('POR', 'Portugal', 1, 2, 1),
('PRK', 'Democratic People\'s Republic of Korea', 0, 2, 4),
('PUR', 'Puerto Rico', 0, 0, 2),
('QAT', 'Qatar', 0, 0, 1),
('ROU', 'Romania', 3, 4, 2),
('RSA', 'South Africa', 1, 3, 2),
('SGP', 'Singapore', 0, 0, 1),
('SLO', 'Slovenia', 2, 1, 0),
('SRB', 'Serbia', 3, 1, 1),
('SUI', 'Switzerland', 1, 2, 5),
('SVK', 'Slovakia', 0, 0, 1),
('SWE', 'Sweden', 4, 4, 3),
('THA', 'Thailand', 1, 3, 2),
('TPE', 'Chinese Taipei', 2, 0, 5),
('TUN', 'Tunisia', 1, 1, 1),
('TUR', 'Türkiye', 0, 3, 5),
('UKR', 'Ukraine', 3, 5, 4),
('USA', 'United States of America', 40, 44, 42),
('UZB', 'Uzbekistan', 8, 2, 3),
('ZAM', 'Zambia', 0, 0, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `total`
--
ALTER TABLE `total`
  ADD PRIMARY KEY (`country_code`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `total`
--
ALTER TABLE `total`
  ADD CONSTRAINT `total` FOREIGN KEY (`country_code`) REFERENCES `teams` (`country_code`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
