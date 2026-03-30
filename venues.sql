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
-- Table structure for table `venues`
--

CREATE TABLE `venues` (
  `venue_code` char(3) NOT NULL,
  `venue_name` varchar(100) NOT NULL,
  `location` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `venues`
--

INSERT INTO `venues` (`venue_code`, `venue_name`, `location`) VALUES
('ALX', 'Pont Alexandre III', 'Paris'),
('AQC', 'Aquatics Centre', 'Saint-Denis'),
('BCY', 'Bercy Arena', 'Paris'),
('BOR', 'Bordeaux Stadium', 'Bordeaux'),
('CDM', 'Champ de Mars Arena', 'Paris'),
('CPL', 'Porte de La Chapelle Arena', 'Paris'),
('CTX', 'Chateauroux Shooting Centre', 'Chateauroux'),
('DEF', 'Paris La Defense Arena', 'Paris'),
('EIF', 'Eiffel Tower Stadium', 'Paris'),
('ELA', 'Elancourt Hill', 'Elancourt'),
('GRP', 'Grand Palais', 'Paris'),
('HDV', 'Hôtel de Ville', 'Paris'),
('INV', 'Invalides', 'Paris'),
('LBO', 'Le Bourget Sport Climbing Venue', 'Paris'),
('LC1', 'La Concorde 1', 'Paris'),
('LC2', 'La Concorde 2', 'Paris'),
('LGN', 'Le Golf National', 'Guyancourt'),
('LIL', 'Pierre Mauroy Stadium', 'Villeneuve-d\'Ascq'),
('LYO', 'Lyon Stadium', 'Lyon'),
('MAM', 'Marseille Marina', 'Marseille'),
('MRS', 'Marseille Stadium', 'Marseille'),
('NAN', 'La Beaujoire Stadium', 'Nantes'),
('NIC', 'Nice Stadium', 'Nice'),
('NPA', 'North Paris Arena', 'Paris'),
('PDP', 'Parc des Princes', 'Paris'),
('RGA', 'Stade Roland-Garros Stadium', 'Paris'),
('SP1', 'South Paris Arena 1', 'Paris'),
('SP4', 'South Paris Arena 4', 'Paris'),
('SP6', 'South Paris Arena 6', 'Paris'),
('STA', 'Stade de France', 'Saint-Denis'),
('STE', 'Geoffroy-Guichard Stadium', 'Saint-Étienne'),
('TAH', 'Teahupo\'o, Tahiti', 'Polynesia'),
('TRO', 'Trocadéro', 'Paris'),
('VE1', 'Saint-Quentin-en-Yvelines Velodrome', 'Saint-Quentin-en-Yvelines'),
('VE2', 'Saint-Quentin-en-Yvelines BMX Stadium', 'Saint-Quentin-en-Yvelines'),
('VER', 'Château de Versailles', 'Versailles'),
('VN1', 'Vaires-sur-Marne Nautical Stadium', 'Vaires-sur-Marne'),
('VN2', 'Vaires-sur-Marne Nautical Stadium', 'Vaires-sur-Marne'),
('YDM', 'Yves-du-Manoir Stadium', 'Yves-du-Manoir');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `venues`
--
ALTER TABLE `venues`
  ADD PRIMARY KEY (`venue_code`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
