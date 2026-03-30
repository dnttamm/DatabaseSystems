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
-- Table structure for table `teams`
--

CREATE TABLE `teams` (
  `team_id` varchar(20) NOT NULL,
  `team_name` varchar(100) DEFAULT NULL,
  `country_code` char(3) NOT NULL,
  `country` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teams`
--

INSERT INTO `teams` (`team_id`, `team_name`, `country_code`, `country`) VALUES
('ARCMTEAM3---CHN01', 'China', 'CHN', 'People\'s Republic of China'),
('ARCMTEAM3---COL01', 'Colombia', 'COL', 'Colombia'),
('ARCMTEAM3---FRA01', 'France', 'FRA', 'France'),
('ARCMTEAM3---GBR01', 'Great Britain', 'GBR', 'Great Britain'),
('ARCMTEAM3---IND01', 'India', 'IND', 'India'),
('ARCMTEAM3---ITA01', 'Italy', 'ITA', 'Italy'),
('ARCMTEAM3---JPN01', 'Japan', 'JPN', 'Japan'),
('ARCMTEAM3---KAZ01', 'Kazakhstan', 'KAZ', 'Kazakhstan'),
('ARCMTEAM3---KOR01', 'Korea', 'KOR', 'Republic of Korea'),
('ARCMTEAM3---MEX01', 'Mexico', 'MEX', 'Mexico'),
('ARCMTEAM3---TPE01', 'Chinese Taipei', 'TPE', 'Chinese Taipei'),
('ARCMTEAM3---TUR01', 'Türkiye', 'TUR', 'Türkiye'),
('ARCWTEAM3---GER01', 'Germany', 'GER', 'Germany'),
('ARCWTEAM3---INA01', 'Indonesia', 'INA', 'Indonesia'),
('ARCWTEAM3---MAS01', 'Malaysia', 'MAS', 'Malaysia'),
('ARCWTEAM3---NED01', 'Netherlands', 'NED', 'Netherlands'),
('ARCWTEAM3---USA01', 'United States', 'USA', 'United States of America'),
('ARCXTEAM2---AUS01', 'Australia', 'AUS', 'Australia'),
('ARCXTEAM2---BRA01', 'Brazil', 'BRA', 'Brazil'),
('ARCXTEAM2---CAN01', 'Canada', 'CAN', 'Canada'),
('ARCXTEAM2---CZE01', 'Czechia', 'CZE', 'Czechia'),
('ARCXTEAM2---EGY01', 'Egypt', 'EGY', 'Egypt'),
('ARCXTEAM2---ESP01', 'Spain', 'ESP', 'Spain'),
('ARCXTEAM2---ISR01', 'Israel', 'ISR', 'Israel'),
('ARCXTEAM2---MDA01', 'Republic of Moldova', 'MDA', 'Republic of Moldova'),
('ARCXTEAM2---SLO01', 'Slovenia', 'SLO', 'Slovenia'),
('ARCXTEAM2---UKR01', 'Ukraine', 'UKR', 'Ukraine'),
('ARCXTEAM2---UZB01', 'Uzbekistan', 'UZB', 'Uzbekistan'),
('ARCXTEAM2---VIE01', 'Vietnam', 'VIE', 'Vietnam'),
('ATHM4X100M--GHA01', 'Ghana', 'GHA', 'Ghana'),
('ATHM4X100M--JAM01', 'Jamaica', 'JAM', 'Jamaica'),
('ATHM4X100M--LBR01', 'Liberia', 'LBR', 'Liberia'),
('ATHM4X100M--NGR01', 'Nigeria', 'NGR', 'Nigeria'),
('ATHM4X100M--RSA01', 'South Africa', 'RSA', 'South Africa'),
('ATHM4X400M--BEL01', 'Belgium', 'BEL', 'Belgium'),
('ATHM4X400M--BOT01', 'Botswana', 'BOT', 'Botswana'),
('ATHM4X400M--POL01', 'Poland', 'POL', 'Poland'),
('ATHM4X400M--TTO01', 'Trinidad and Tobago', 'TTO', 'Trinidad and Tobago'),
('ATHM4X400M--ZAM01', 'Zambia', 'ZAM', 'Zambia'),
('ATHW4X100M--CIV01', 'Côte d\'Ivoire', 'CIV', 'Côte d\'Ivoire'),
('ATHW4X100M--SUI01', 'Switzerland', 'SUI', 'Switzerland'),
('ATHW4X400M--CUB01', 'Cuba', 'CUB', 'Cuba'),
('ATHW4X400M--IRL01', 'Ireland', 'IRL', 'Ireland'),
('ATHW4X400M--NOR01', 'Norway', 'NOR', 'Norway'),
('ATHX42KWALKTECU01', 'PINTADO BD / MOREJON G', 'ECU', 'Ecuador'),
('ATHX42KWALKTHUN01', 'VENYERCSAN B / RECSEI R', 'HUN', 'Hungary'),
('ATHX42KWALKTPER01', 'RODRIGUEZ/GARCIA LEON', 'PER', 'Peru'),
('ATHX42KWALKTSVK01', 'CERNY D / BURZALOVA H', 'SVK', 'Slovakia'),
('ATHX4X400M--BAH01', 'Bahamas', 'BAH', 'Bahamas'),
('ATHX4X400M--DOM01', 'Dominican Republic', 'DOM', 'Dominican Republic'),
('ATHX4X400M--KEN01', 'Kenya', 'KEN', 'Kenya'),
('BDMMDOUBLES-DEN01', 'ASTRUP Kim / RASMUSSEN Anders Skaarup', 'DEN', 'Denmark'),
('BDMMDOUBLES-THA01', 'JOMKOH Supak / KEDREN Kittinupong', 'THA', 'Thailand'),
('BDMWDOUBLES-BUL01', 'STOEVA Gabriela / STOEVA Stefani', 'BUL', 'Bulgaria'),
('BDMWDOUBLES-HKG01', 'YEUNG Nga Ting / YEUNG Pui Lam', 'HKG', 'Hong Kong, China'),
('BDMXDOUBLES-ALG01', 'MAMMERI Koceila / MAMMERI Tanina Violette', 'ALG', 'Algeria'),
('BDMXDOUBLES-SGP01', 'HEE Yong Kai Terry / TAN Wei Han Jessica', 'SGP', 'Singapore'),
('BK3MTEAM3---LAT01', 'Latvia', 'LAT', 'Latvia'),
('BK3MTEAM3---LTU01', 'Lithuania', 'LTU', 'Lithuania'),
('BK3MTEAM3---SRB01', 'Serbia', 'SRB', 'Serbia'),
('BK3WTEAM3---AZE01', 'Azerbaijan', 'AZE', 'Azerbaijan'),
('BKBMTEAM5---GRE01', 'Greece', 'GRE', 'Greece'),
('BKBMTEAM5---PUR01', 'Puerto Rico', 'PUR', 'Puerto Rico'),
('BKBMTEAM5---SSD01', 'South Sudan', 'SSD', 'South Sudan'),
('CSPMC2-500M-AIN01', 'PETROV Zakhar / KOROVASHKOV Alexey', 'AIN', 'AIN'),
('CSPMC2-500M-ANG01', 'ANTONIO Manuel / SANDA Benilson', 'ANG', 'Angola'),
('CSPMC2-500M-NZL01', 'BROWN Max / CLANCY Grant', 'NZL', 'New Zealand'),
('CSPMC2-500M-ROU01', 'SPRINCEAN Ilie / NUTA Oleg', 'ROU', 'Romania'),
('CSPMK2-500M-POR01', 'RIBEIRO Joao / BAPTISTA Messias', 'POR', 'Portugal'),
('CSPWC2-500M-CHI01', 'MAILLIARD Maria Jose / GOMEZ Paula', 'CHI', 'Chile'),
('CSPWK2-500M-SWE01', 'STENSILS Linnea / WIKBERG Moa', 'SWE', 'Sweden'),
('CTRMMADISON-AUT01', 'Austria', 'AUT', 'Austria'),
('DIVW10MTEAM2PRK01', 'DPR Korea', 'PRK', 'Democratic People\'s Republic of Korea'),
('EQUODRESTEAMFIN01', 'Finland', 'FIN', 'Finland'),
('EQUOJUMPTEAMKSA01', 'Saudi Arabia', 'KSA', 'Saudi Arabia'),
('EQUOJUMPTEAMUAE01', 'UA Emirates', 'UAE', 'United Arab Emirates'),
('FBLMTEAM11--ARG01', 'Argentina', 'ARG', 'Argentina'),
('FBLMTEAM11--GUI01', 'Guinea', 'GUI', 'Guinea'),
('FBLMTEAM11--IRQ01', 'Iraq', 'IRQ', 'Iraq'),
('FBLMTEAM11--MAR01', 'Morocco', 'MAR', 'Morocco'),
('FBLMTEAM11--MLI01', 'Mali', 'MLI', 'Mali'),
('FBLMTEAM11--PAR01', 'Paraguay', 'PAR', 'Paraguay'),
('FENMTEAMEPEEVEN01', 'Venezuela', 'VEN', 'Venezuela'),
('FENMTEAMSABRIRI01', 'IR Iran', 'IRI', 'Islamic Republic of Iran'),
('HBLMTEAM7---CRO01', 'Croatia', 'CRO', 'Croatia'),
('JUDXTEAM6---EOR01', 'EOR', 'EOR', 'Refugee Olympic Team'),
('JUDXTEAM6---GEO01', 'Georgia', 'GEO', 'Georgia'),
('JUDXTEAM6---MGL01', 'Mongolia', 'MGL', 'Mongolia'),
('ROWMSCULL4--EST01', 'Estonia', 'EST', 'Estonia'),
('ROWWSCULL2-LTUN01', 'Tunisia', 'TUN', 'Tunisia'),
('RU7MTEAM7---FIJ01', 'Fiji', 'FIJ', 'Fiji'),
('RU7MTEAM7---SAM01', 'Samoa', 'SAM', 'Samoa'),
('RU7MTEAM7---URU01', 'Uruguay', 'URU', 'Uruguay'),
('SHOXAPMT----PAK01', 'Pakistan', 'PAK', 'Pakistan'),
('T027137076094', 'Russian Federation', 'RUS', 'Russian Federation'),
('T083223008017', 'German Dem. Republic', 'GDR', 'German Democratic Republic'),
('T104147084217', 'Unified Team', 'EUN', 'Unified Team'),
('T173034009013', 'FRG', 'FRG', 'Federal Republic of Germany'),
('T246128120147', 'Kuwait', 'KUW', 'Kuwait'),
('T80296594', 'USSR', 'URS', 'USSR'),
('T91040376', 'Bahrain', 'BRN', 'Bahrain'),
('team_id', 'team_name', 'cou', 'country'),
('TENMDOUBLES-LBN01', 'Habib / Hassan', 'LBN', 'Lebanon'),
('VBVMTEAM2---QAT01', 'Cherif/Ahmed', 'QAT', 'Qatar'),
('WPOMTEAM7---MNE01', 'Montenegro', 'MNE', 'Montenegro');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `teams`
--
ALTER TABLE `teams`
  ADD PRIMARY KEY (`team_id`),
  ADD UNIQUE KEY `country_code` (`country_code`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
