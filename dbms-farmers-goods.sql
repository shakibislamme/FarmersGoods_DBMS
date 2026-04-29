-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 06, 2025 at 07:34 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dbms-farmers-goods`
--

-- --------------------------------------------------------

--
-- Table structure for table `batchcertification`
--

CREATE TABLE `batchcertification` (
  `Certification_ID` int(11) NOT NULL,
  `Batch_ID` varchar(40) DEFAULT NULL,
  `Warehouse_ID` int(11) DEFAULT NULL,
  `StoredDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `batchcertification`
--

INSERT INTO `batchcertification` (`Certification_ID`, `Batch_ID`, `Warehouse_ID`, `StoredDate`) VALUES
(1, 'mango-02-02-25', NULL, '2025-02-02'),
(2, 'apple-02-02-2024', NULL, '2025-05-08'),
(3, 'bringal-02-02-2024', NULL, '2025-05-16'),
(4, 'rice-02-02-2024', NULL, '2025-05-19'),
(5, 'lichi-02-02-2024', NULL, '2025-05-08');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `Customer_ID` int(11) NOT NULL,
  `FirstName` varchar(50) DEFAULT NULL,
  `LastName` varchar(50) DEFAULT NULL,
  `C_Address` varchar(255) DEFAULT NULL,
  `MobileNo` varchar(15) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`Customer_ID`, `FirstName`, `LastName`, `C_Address`, `MobileNo`, `Email`, `Password`) VALUES
(1, 'Shimo', 'Hasa', 'dhaka', '', 'shimo@gmail.com', '$2y$10$CeEFVpymCD2ti7cb8WG.B.5yGz7uxiNkVeq.kxzNOma0lqmlGlYc.');

-- --------------------------------------------------------

--
-- Table structure for table `delivery_status`
--

CREATE TABLE `delivery_status` (
  `order_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `driver_id` int(11) DEFAULT NULL,
  `status` enum('pending','picked_up','out_for_delivery','delivered') DEFAULT 'pending',
  `pickup_lat` float DEFAULT NULL,
  `pickup_lng` float DEFAULT NULL,
  `delivery_lat` float DEFAULT NULL,
  `delivery_lng` float DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `driver`
--

CREATE TABLE `driver` (
  `Driver_ID` int(11) NOT NULL,
  `D_FirstName` varchar(50) DEFAULT NULL,
  `D_LastName` varchar(50) DEFAULT NULL,
  `Contact_Info` varchar(100) DEFAULT NULL,
  `D_Address` varchar(255) DEFAULT NULL,
  `Password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `driver`
--

INSERT INTO `driver` (`Driver_ID`, `D_FirstName`, `D_LastName`, `Contact_Info`, `D_Address`, `Password`) VALUES
(1, 'hasan', 'atik', '01951555720', 'dhaka', '$2y$10$16l6B30yUS4kmdf3YEqqMuz6091OfUvqoTngGv90GeVcKrTVVLSne');

-- --------------------------------------------------------

--
-- Table structure for table `farmer`
--

CREATE TABLE `farmer` (
  `Farmer_ID` int(11) NOT NULL,
  `FirstName` varchar(50) DEFAULT NULL,
  `LastName` varchar(50) DEFAULT NULL,
  `Password` varchar(255) NOT NULL,
  `DOB` date DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `RoadNo` varchar(50) DEFAULT NULL,
  `HouseNo` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `farmer`
--

INSERT INTO `farmer` (`Farmer_ID`, `FirstName`, `LastName`, `Password`, `DOB`, `City`, `RoadNo`, `HouseNo`) VALUES
(1, 'Atik', 'Hasan', '$2y$10$H3ihraTGF.B/7JC11bPF/e.NppDpeOGmotc64Vn1P29SjjoPsZEJK', '1999-02-02', 'dhaka', '22', 'Admin');

-- --------------------------------------------------------

--
-- Table structure for table `farmercontact`
--

CREATE TABLE `farmercontact` (
  `Farmer_ID` int(11) NOT NULL,
  `ContactNo` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `farmercontact`
--

INSERT INTO `farmercontact` (`Farmer_ID`, `ContactNo`) VALUES
(1, '1951555720');

-- --------------------------------------------------------

--
-- Table structure for table `grade`
--

CREATE TABLE `grade` (
  `Protein_Content` decimal(5,2) DEFAULT NULL,
  `Nutrition_Level` decimal(5,2) DEFAULT NULL,
  `QCO_ID` int(11) DEFAULT NULL,
  `Size` varchar(50) DEFAULT NULL,
  `Shape` varchar(50) DEFAULT NULL,
  `Color` varchar(50) DEFAULT NULL,
  `Moisture_Content` decimal(5,2) DEFAULT NULL,
  `Ripeness_Level` decimal(5,2) DEFAULT NULL,
  `Physical_Defects` varchar(255) DEFAULT NULL,
  `BatchID` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `grade`
--

INSERT INTO `grade` (`Protein_Content`, `Nutrition_Level`, `QCO_ID`, `Size`, `Shape`, `Color`, `Moisture_Content`, `Ripeness_Level`, `Physical_Defects`, `BatchID`) VALUES
(10.00, 20.00, 2, 'big', 'round', 'red', 10.00, 70.00, 'none', 'mango-02-02-25'),
(12.00, 20.00, 2, 'big', 'round', 'green', 12.00, 30.00, 'none', 'apple-02-02-2024'),
(12.00, 12.00, 2, 'small', 'well', 'purple', 12.00, 12.00, 'none', 'bringal-02-02-2024'),
(12.00, 12.00, 2, 'small', 'well', 'purple', 12.00, 12.00, 'none', 'bringal-02-02-2024'),
(45.00, 30.00, 2, 'okay', 'usual', 'good', 12.00, 12.00, 'none', 'rice-02-02-2024'),
(10.00, 10.00, 2, 'small', 'round', 'red', 10.00, 30.00, 'none', 'lichi-02-02-2024');

-- --------------------------------------------------------

--
-- Table structure for table `gradecertification`
--

CREATE TABLE `gradecertification` (
  `Certification_ID` int(11) NOT NULL,
  `Protein_Content` decimal(5,2) DEFAULT NULL,
  `Nutrition_Level` decimal(5,2) DEFAULT NULL,
  `Warehouse_ID` int(11) DEFAULT NULL,
  `GradedDateCompleted` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `harvestbatch`
--

CREATE TABLE `harvestbatch` (
  `Batch_ID` varchar(40) NOT NULL,
  `BatchName` varchar(100) DEFAULT NULL,
  `BatchType` varchar(50) DEFAULT NULL,
  `Date` date DEFAULT NULL,
  `Farmer_ID` int(11) DEFAULT NULL,
  `Product_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `harvestbatch`
--

INSERT INTO `harvestbatch` (`Batch_ID`, `BatchName`, `BatchType`, `Date`, `Farmer_ID`, `Product_ID`) VALUES
('mango-02-02-25', 'mango', 'Fruit', '2025-02-02', 1, 2),
('apple-02-02-2024', 'applebatch', 'Fruit', '2025-05-08', 1, 4),
('bringal-02-02-2024', 'bringal', 'Vegetable', '2025-05-16', 1, 5),
('rice-02-02-2024', 'rice', 'Grain', '2025-05-19', 1, 6),
('lichi-02-02-2024', 'rice', 'Fruit', '2025-05-08', 1, 7);

-- --------------------------------------------------------

--
-- Table structure for table `ordertable`
--

CREATE TABLE `ordertable` (
  `Order_ID` int(11) NOT NULL,
  `Order_Status` varchar(50) DEFAULT NULL,
  `Order_Date` date DEFAULT NULL,
  `Order_Pickup` varchar(255) DEFAULT NULL,
  `Order_Destination` varchar(255) DEFAULT NULL,
  `Warehouse_ID` int(11) DEFAULT NULL,
  `Product_ID` int(11) NOT NULL,
  `Customer_ID` int(11) NOT NULL,
  `Driver_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ordertable`
--

INSERT INTO `ordertable` (`Order_ID`, `Order_Status`, `Order_Date`, `Order_Pickup`, `Order_Destination`, `Warehouse_ID`, `Product_ID`, `Customer_ID`, `Driver_ID`) VALUES
(1, 'Delivered', '2025-05-15', 'Uttara', 'dhaka', 1, 2, 1, 1),
(2, 'Delivered', '2025-05-14', 'shylet', 'shylet', 2, 3, 1, 1),
(3, 'Delivered', '2025-05-16', 'dhaka', 'dhaka', 3, 7, 1, 1),
(4, 'In Transit', '2025-05-22', 'shylet', 'dhaka', 2, 6, 1, 1),
(5, 'In Process', '2025-05-15', NULL, 'khulna', NULL, 4, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `package`
--

CREATE TABLE `package` (
  `Package_ID` int(11) NOT NULL,
  `PackageType` varchar(50) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Packaging_Date` date DEFAULT NULL,
  `Order_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package`
--

INSERT INTO `package` (`Package_ID`, `PackageType`, `Description`, `Packaging_Date`, `Order_ID`) VALUES
(1, 'Cartoon', 'Paper cartoon', '2025-02-12', 1),
(2, 'Cartoon', 'Paper cartoon', '2025-02-07', 2),
(3, 'box', 'plastic box', '2025-02-07', 3),
(4, 'box', 'plastic box', '2025-02-07', 4);

-- --------------------------------------------------------

--
-- Table structure for table `packagingstaff`
--

CREATE TABLE `packagingstaff` (
  `Staff_ID` int(11) NOT NULL,
  `FirstName` varchar(50) DEFAULT NULL,
  `LastName` varchar(50) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `DOB` date DEFAULT NULL,
  `Contact_Info` varchar(100) DEFAULT NULL,
  `Password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `packagingstaff`
--

INSERT INTO `packagingstaff` (`Staff_ID`, `FirstName`, `LastName`, `Address`, `DOB`, `Contact_Info`, `Password`) VALUES
(1, 'Atik', 'Hasan', 'dhaka', '2000-05-08', 'shimo@gmail.com', '$2y$10$iW0do20FwvtaBaEHAgKpR.g4ZnxY3UP17RfIktsADDIOXSMzmFwiK');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `Product_ID` int(11) NOT NULL,
  `Product_Name` varchar(100) DEFAULT NULL,
  `Product_Type` varchar(50) DEFAULT NULL,
  `Date` date DEFAULT NULL,
  `Farmer_ID` int(11) NOT NULL,
  `BatchID` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`Product_ID`, `Product_Name`, `Product_Type`, `Date`, `Farmer_ID`, `BatchID`) VALUES
(2, 'Mango', 'Fruit', '2025-02-02', 1, 'mango-02-02-25'),
(3, 'orange', 'Fruit', '2022-02-02', 1, 'mango-02-02-25'),
(4, 'Apple', 'Fruit', '2025-05-08', 1, 'apple-02-02-2024'),
(5, 'Bringal', 'Vegetable', '2025-05-09', 1, 'bringal-02-02-2024'),
(6, 'Rice', 'Grain', '2025-05-14', 1, 'rice-02-02-2024'),
(7, 'Lichi', 'Fruit', '2025-05-17', 1, 'lichi-02-02-2024');

-- --------------------------------------------------------

--
-- Table structure for table `qcofficer`
--

CREATE TABLE `qcofficer` (
  `QCO_ID` int(11) NOT NULL,
  `FirstName` varchar(50) DEFAULT NULL,
  `LastName` varchar(50) DEFAULT NULL,
  `Password` varchar(255) NOT NULL,
  `SIM1` varchar(15) DEFAULT NULL,
  `SIM2` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `qcofficer`
--

INSERT INTO `qcofficer` (`QCO_ID`, `FirstName`, `LastName`, `Password`, `SIM1`, `SIM2`) VALUES
(2, 'Shahariar', 'Hosen', '$2y$10$ioUD950pu3IUn1ckq4jmSuPbe5pgcgc7epta54R7A0o/hUmVr.2tK', '015555', '12333');

-- --------------------------------------------------------

--
-- Table structure for table `qcofficercontact`
--

CREATE TABLE `qcofficercontact` (
  `QCO_ID` int(11) NOT NULL,
  `SIM` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transportation`
--

CREATE TABLE `transportation` (
  `Transport_ID` int(11) NOT NULL,
  `Shipment_Destination` varchar(255) DEFAULT NULL,
  `Shipment_Dimension` varchar(50) DEFAULT NULL,
  `Shipment_Status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transportationreport`
--

CREATE TABLE `transportationreport` (
  `Report_ID` int(11) NOT NULL,
  `Package_ID` int(11) DEFAULT NULL,
  `Transport_ID` int(11) DEFAULT NULL,
  `Route_Path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `User_ID` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Role` enum('Admin','Farmer','QC Officer','Warehouse Manager') NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vehicle`
--

CREATE TABLE `vehicle` (
  `Vehicle_RegNo` varchar(50) NOT NULL,
  `V_Name` varchar(50) DEFAULT NULL,
  `V_Capacity` int(11) DEFAULT NULL,
  `Transport_ID` int(11) DEFAULT NULL,
  `Driver_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vehicletype`
--

CREATE TABLE `vehicletype` (
  `VehicleType_ID` int(11) NOT NULL,
  `Vehicle_RegNo` varchar(50) DEFAULT NULL,
  `Vehicle_Type` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `warehouse`
--

CREATE TABLE `warehouse` (
  `Warehouse_ID` int(11) NOT NULL,
  `Location` varchar(255) DEFAULT NULL,
  `Storage_Capacity` int(11) DEFAULT NULL,
  `MFG` date DEFAULT NULL,
  `EXP` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `warehouse`
--

INSERT INTO `warehouse` (`Warehouse_ID`, `Location`, `Storage_Capacity`, `MFG`, `EXP`) VALUES
(1, 'Dhaka', 10000, '2025-05-10', '2025-05-16'),
(2, 'Cumilla', 500, '2025-05-15', '2025-05-16'),
(3, 'Chittagong', 5000, '2025-05-21', '2025-05-16');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `batchcertification`
--
ALTER TABLE `batchcertification`
  ADD PRIMARY KEY (`Certification_ID`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`Customer_ID`);

--
-- Indexes for table `delivery_status`
--
ALTER TABLE `delivery_status`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `driver`
--
ALTER TABLE `driver`
  ADD PRIMARY KEY (`Driver_ID`);

--
-- Indexes for table `farmer`
--
ALTER TABLE `farmer`
  ADD PRIMARY KEY (`Farmer_ID`);

--
-- Indexes for table `ordertable`
--
ALTER TABLE `ordertable`
  ADD PRIMARY KEY (`Order_ID`);

--
-- Indexes for table `package`
--
ALTER TABLE `package`
  ADD PRIMARY KEY (`Package_ID`);

--
-- Indexes for table `packagingstaff`
--
ALTER TABLE `packagingstaff`
  ADD PRIMARY KEY (`Staff_ID`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`Product_ID`);

--
-- Indexes for table `qcofficer`
--
ALTER TABLE `qcofficer`
  ADD PRIMARY KEY (`QCO_ID`);

--
-- Indexes for table `qcofficercontact`
--
ALTER TABLE `qcofficercontact`
  ADD PRIMARY KEY (`QCO_ID`);

--
-- Indexes for table `transportation`
--
ALTER TABLE `transportation`
  ADD PRIMARY KEY (`Transport_ID`);

--
-- Indexes for table `transportationreport`
--
ALTER TABLE `transportationreport`
  ADD PRIMARY KEY (`Report_ID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`User_ID`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `warehouse`
--
ALTER TABLE `warehouse`
  ADD PRIMARY KEY (`Warehouse_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `batchcertification`
--
ALTER TABLE `batchcertification`
  MODIFY `Certification_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `Customer_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `driver`
--
ALTER TABLE `driver`
  MODIFY `Driver_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `farmer`
--
ALTER TABLE `farmer`
  MODIFY `Farmer_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ordertable`
--
ALTER TABLE `ordertable`
  MODIFY `Order_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `package`
--
ALTER TABLE `package`
  MODIFY `Package_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `packagingstaff`
--
ALTER TABLE `packagingstaff`
  MODIFY `Staff_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `Product_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `qcofficer`
--
ALTER TABLE `qcofficer`
  MODIFY `QCO_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `qcofficercontact`
--
ALTER TABLE `qcofficercontact`
  MODIFY `QCO_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transportation`
--
ALTER TABLE `transportation`
  MODIFY `Transport_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transportationreport`
--
ALTER TABLE `transportationreport`
  MODIFY `Report_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `User_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `warehouse`
--
ALTER TABLE `warehouse`
  MODIFY `Warehouse_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
