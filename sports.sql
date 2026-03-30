-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 21, 2024 at 09:13 AM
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
-- Table structure for table `sports`
--

CREATE TABLE `sports` (
  `sport_code` char(3) NOT NULL,
  `sport_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sports`
--

INSERT INTO `sports` (`sport_code`, `sport_name`) VALUES
('ARC', 'Archery'),
('ATH', 'Athletics'),
('BDM', 'Badminton'),
('BK3', '3x3 Basketball'),
('BKB', 'Basketball'),
('BKG', 'Breaking'),
('BMF', 'Cycling BMX Freestyle'),
('BMX', 'Cycling BMX Racing'),
('BOX', 'Boxing'),
('CLB', 'Sport Climbing'),
('CRD', 'Cycling Road'),
('CSP', 'Canoe Sprint'),
('CTR', 'Cycling Track'),
('DIV', 'Diving'),
('EQU', 'Equestrian'),
('FBL', 'Football'),
('FEN', 'Fencing'),
('GAR', 'Artistic Gymnastics'),
('GLF', 'Golf'),
('GRY', 'Rhythmic Gymnastics'),
('GTR', 'Trampoline Gymnastics'),
('HBL', 'Handball'),
('HOC', 'Hockey'),
('JUD', 'Judo'),
('MPN', 'Modern Pentathlon'),
('MTB', 'Cycling Mountain Bike'),
('OWS', 'Marathon Swimming'),
('ROW', 'Rowing'),
('RU7', 'Rugby Sevens'),
('SAL', 'Sailing'),
('SHO', 'Shooting'),
('SKB', 'Skateboarding'),
('spo', 'sport_name'),
('SRF', 'Surfing'),
('SWA', 'Artistic Swimming'),
('SWM', 'Swimming'),
('TEN', 'Tennis'),
('TKW', 'Taekwondo'),
('TRI', 'Triathlon'),
('TTE', 'Table Tennis'),
('VBV', 'Beach Volleyball'),
('VVO', 'Volleyball'),
('WLF', 'Weightlifting'),
('WPO', 'Water Polo'),
('WRE', 'Wrestling');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `sports`
--
ALTER TABLE `sports`
  ADD PRIMARY KEY (`sport_code`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
