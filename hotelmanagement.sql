-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 31, 2024 at 05:27 AM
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
-- Database: `hotelmanagement`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `getAllRooms` ()   BEGIN
    SELECT * FROM room;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `customer_name` varchar(50) NOT NULL,
  `room_no` int(11) NOT NULL,
  `customer_roomType` varchar(50) NOT NULL,
  `customer_checkInDate` varchar(50) NOT NULL,
  `customer_checkOutDate` varchar(50) NOT NULL,
  `customer_totalPayment` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`customer_name`, `room_no`, `customer_roomType`, `customer_checkInDate`, `customer_checkOutDate`, `customer_totalPayment`) VALUES
('darshan', 1, 'normal', '01-02-2024', '03-02-2024', 4000),
('ixit', 3, 'normal', '12-12-2023', '14-12-2023', 2000),
('dhruval', 4, 'normal', '01-01-2024', '03-02-2024', 33000),
('sahil', 5, 'normal', '01-01-2024', '03-01-2024', 2000);

-- --------------------------------------------------------

--
-- Table structure for table `customer_registration`
--

CREATE TABLE `customer_registration` (
  `c_id` int(50) NOT NULL,
  `c_fname` varchar(50) NOT NULL,
  `c_lname` varchar(50) NOT NULL,
  `c_gender` varchar(50) NOT NULL,
  `c_birthdate` date NOT NULL,
  `c_phone_no` int(10) NOT NULL,
  `c_email` varchar(50) NOT NULL,
  `c_address` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `room`
--

CREATE TABLE `room` (
  `room_no` int(10) NOT NULL,
  `room_type` varchar(50) NOT NULL,
  `room_available` int(10) NOT NULL,
  `room_price` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `room`
--

INSERT INTO `room` (`room_no`, `room_type`, `room_available`, `room_price`) VALUES
(2, 'normal', 1, 1000),
(3, 'normal', 1, 1000),
(4, 'normal', 1, 1000),
(5, 'normal', 1, 1000),
(6, 'normal', 1, 1000),
(7, 'medium', 1, 2000),
(8, 'medium', 1, 2000),
(9, 'medium', 1, 2000),
(10, 'medium', 1, 2000),
(11, 'medium', 1, 2000),
(12, 'executive', 1, 3000),
(13, 'executive', 1, 3000),
(14, 'executive', 1, 3000),
(15, 'executive', 1, 3000),
(16, 'executive', 1, 3000),
(17, 'executive', 1, 3000);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`room_no`);

--
-- Indexes for table `customer_registration`
--
ALTER TABLE `customer_registration`
  ADD PRIMARY KEY (`c_id`);

--
-- Indexes for table `room`
--
ALTER TABLE `room`
  ADD PRIMARY KEY (`room_no`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `room_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `customer_registration`
--
ALTER TABLE `customer_registration`
  MODIFY `c_id` int(50) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `room`
--
ALTER TABLE `room`
  MODIFY `room_no` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
