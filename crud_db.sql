-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: May 07, 2023 at 10:32 AM
-- Server version: 8.0.27
-- PHP Version: 7.4.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `crud_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `bill`
--

create database crud_db;
use crud_db;

DROP TABLE IF EXISTS `bill`;
CREATE TABLE IF NOT EXISTS `bill` (
  `billno` int NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(30) DEFAULT NULL,
  `amount` decimal(12,2) DEFAULT NULL,
  `bill_date` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`billno`)
) ENGINE=MyISAM AUTO_INCREMENT=46 DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `bill_items`
--

DROP TABLE IF EXISTS `bill_items`;
CREATE TABLE IF NOT EXISTS `bill_items` (
  `billno` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `purchase_qty` int DEFAULT NULL,
  `product_price` decimal(12,2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
CREATE TABLE IF NOT EXISTS `cart` (
  `customer_name` varchar(30) DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `qty` int DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`customer_name`, `product_id`, `qty`) VALUES
('ramu', 203, 1),
('ramu', 202, 1),
('ramu', 90, 1),
('ramu', 203, 1),
('ramu', 214, 1),
('ramu', 216, 4),
('ramu', 221, 3),
('ramu', 227, 1);

-- --------------------------------------------------------

--
-- Table structure for table `login`
--

DROP TABLE IF EXISTS `login`;
CREATE TABLE IF NOT EXISTS `login` (
  `username` varchar(40) DEFAULT NULL,
  `password` varchar(40) DEFAULT NULL,
  `type` varchar(40) DEFAULT NULL,
  `address` varchar(40) DEFAULT NULL,
  `phone` varchar(40) DEFAULT NULL,
  `email` varchar(40) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `login`
--

INSERT INTO `login` (`username`, `password`, `type`, `address`, `phone`, `email`) VALUES
('admin', '12345', 'admin', NULL, NULL, NULL),
('gagan', '22222', 'customer', NULL, NULL, NULL),
('vishal', '420420', 'customer', NULL, NULL, NULL),
(NULL, NULL, 'customer', NULL, NULL, NULL),
('chinu', '1234', 'customer', NULL, NULL, NULL),
('ramu_singh', '123123', 'customer', NULL, NULL, NULL),
('manjitoops@gmail.com', '1234', 'customer', NULL, NULL, NULL),
('harman', 'harman7', NULL, 'hno44', '98766222', 'aaa@gmail.com'),
('rajat', '89833', NULL, 'hno 34322', '987662222', 'bbb@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
CREATE TABLE IF NOT EXISTS `payment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(30) DEFAULT NULL,
  `cardno` varchar(20) DEFAULT NULL,
  `amount` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=50 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`id`, `customer_name`, `cardno`, `amount`) VALUES
(45, 'gagan', '8900', NULL),
(46, 'gagan', '123113', NULL),
(47, 'gagan', '9999', '188.00'),
(48, 'gagan', '', '188.00'),
(49, 'gagan', '1233', '2198.00');

-- --------------------------------------------------------

--
-- Table structure for table `person`
--

DROP TABLE IF EXISTS `person`;
CREATE TABLE IF NOT EXISTS `person` (
  `name` varchar(30) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `person`
--

INSERT INTO `person` (`name`) VALUES
(''),
('amit'),
('ssss');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
CREATE TABLE IF NOT EXISTS `product` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(30) DEFAULT NULL,
  `product_price` int DEFAULT NULL,
  `qty` int NOT NULL,
  `product_image` varchar(30) DEFAULT NULL,
  `category` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=235 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`product_id`, `product_name`, `product_price`, `qty`, `product_image`, `category`) VALUES
(208, 'Shirt M 300', 120, 120, '1683439563339.jpg', 'Shirt'),
(209, 'Shirt F 600', 190, 120, '1683439586611.jpg', 'Shirt'),
(210, 'Shirt R 600', 190, 120, '1683439609245.jpg', 'Shirt'),
(211, 'Shirt XL', 700, 30, '1683439644172.jpg', 'Shirt'),
(212, 'Danem 899', 450, 204, '1683439688075.jpg', 'Shirt'),
(213, 'Tshirt Large', 900, 12, '1683439816290.jpg', 'Tshirt'),
(214, 'Tshirt A class', 908, 160, '1683439853986.jpg', 'Tshirt'),
(215, 'Tshirt DXL', 800, 23, '1683439881324.jpg', 'Tshirt'),
(216, 'Tshirt BNN', 800, 23, '1683439935109.jpg', 'Tshirt'),
(217, 'Tshirt SNN', 700, 90, '1683439960147.jpg', 'Tshirt'),
(219, 'Tshirt S89', 700, 50, '1683440004727.jpg', 'Tshirt'),
(220, 'Trouser U m', 1200, 50, '1683440038850.jpg', 'Trouser'),
(221, 'Trouser SMM', 1200, 50, '1683440054381.jpg', 'Trouser'),
(222, 'Trouser ZT', 1400, 50, '1683440071655.jpg', 'Trouser'),
(223, 'Trouser SPM', 1400, 50, '1683440111251.jpg', 'Trouser'),
(224, 'Trouser UU', 400, 50, '1683440136164.jpg', 'Trouser'),
(225, 'BATA', 1400, 50, '1683440163430.jpg', 'Shoes'),
(226, 'General', 1400, 50, '1683440183787.jpg', 'Shoes'),
(227, 'Lee Cooper', 3400, 50, '1683440204218.jpg', 'Shoes'),
(228, 'Addidas', 3000, 50, '1683440235211.jpg', 'Shoes'),
(229, 'campas', 3000, 50, '1683440260893.jpg', 'Shoes'),
(230, 'cap 78', 300, 50, '1683440286297.jpg', 'Cap'),
(231, 'cap 9', 300, 50, '1683440301766.jpg', 'Cap'),
(232, 'cap upp', 300, 50, '1683440316735.jpg', 'Cap'),
(233, 'cap stt', 300, 50, '1683440330296.jpg', 'Cap'),
(234, 'cap vst', 300, 50, '1683440344691.jpg', 'Cap');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
