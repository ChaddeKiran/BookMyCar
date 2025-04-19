-- BookMyCar rentel application database schema information:

drop database bookmycar_db;
create database bookmycar_db;
use bookmycar_db;
DROP TABLE IF EXISTS `categories`;

CREATE TABLE `categories` (
  `cat_id` int NOT NULL AUTO_INCREMENT,
  `cat_name` varchar(20) NOT NULL,
  PRIMARY KEY (`cat_id`),
  UNIQUE KEY `cat_name` (`cat_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (2,'Hatchback'),(4,'Luxury'),(1,'Sedan'),(3,'SUV');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

DROP TABLE IF EXISTS `cities`;
CREATE TABLE `cities` (
  `city_id` int NOT NULL AUTO_INCREMENT,
  `city_name` varchar(30) NOT NULL,
  PRIMARY KEY (`city_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


DROP TABLE IF EXISTS `fuel_types`;
CREATE TABLE `fuel_types` (
  `fuel_id` int NOT NULL AUTO_INCREMENT,
  `fuel_type` varchar(10) NOT NULL,
  PRIMARY KEY (`fuel_id`),
  UNIQUE KEY `fuel_type` (`fuel_type`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `fuel_types` WRITE;
INSERT INTO `fuel_types` VALUES (4,'CNG'),(2,'Diesel'),(3,'Electric'),(1,'Petrol');
UNLOCK TABLES;







//-----------------------------------\
 

DROP TABLE IF EXISTS `packages`;
CREATE TABLE `packages` (
  `package_id` int NOT NULL AUTO_INCREMENT,
  `hours` int NOT NULL,
  `kilometers` int NOT NULL,
  PRIMARY KEY (`package_id`),
  UNIQUE KEY `hours` (`hours`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `packages` WRITE;
/*!40000 ALTER TABLE `packages` DISABLE KEYS */;
INSERT INTO `packages` VALUES (1,6,50),(2,12,200),(3,24,300);
/*!40000 ALTER TABLE `packages` ENABLE KEYS */;
UNLOCK TABLES;
----------------------------------------------
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `role` varchar(30) NOT NULL,
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'ADMIN'),(2,'HOST'),(3,'CUSTOMER');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;


DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `username` varchar(30) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role_id` int DEFAULT NULL,
  `status` bit(1) DEFAULT NULL,
  PRIMARY KEY (`uid`),
  UNIQUE KEY `username_UNIQUE` (`username`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=90 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` 
VALUES (1,'adityam','aditya123',1,_binary ''),(21,'john_doe','password123',3,_binary '\0'),
(47,'ajaypatil','Ajay@123',2,_binary ''),(49,'omkar12','Omkar@123',3,_binary ''),
(51,'Sandesh12','Sandesh@123',2,_binary ''),(53,'rajat2','Rajat@123',3,_binary ''),
(55,'adityaa','Aditya@123',3,_binary ''),(57,'vishwajit123','Vishwajit@123',3,_binary ''),
(67,'rajat_patil','$2a$10$5NjSd1sQAJcU5dwqdMumq.W9nxFnIzGgUKVwnxVIW9bRH6EogASm2',3,_binary ''),
(68,'rohit123','Rohit@123',3,_binary ''),(69,'omkarm','Omkar@123',3,_binary '\0'),
(70,'rajat_patil1','$2a$10$6BKftQz0T5CkDVFNVTEvKerX6PxtXxOvITrWP5mhthNJfs4rTLDp.',3,_binary '\0'),
(71,'vaibhav12','$2a$10$CdZt1hRI4otXDNTH9bplc.altGZx7HDP6dSN750QfVpNdqUjT3Kmq',3,_binary '\0'),
(73,'nilay_waghde','pass123',2,_binary '\0'),(74,'rushi12','Rushi@123',2,_binary '\0'),
(76,'aniketc','$2a$10$OQdFiMbF8nr8fFcLqfdrs.pVfhPhcTkue8znfmHeQUW9khqmXM8BC',2,_binary '\0'),
(77,'adityaam','$2a$10$RcYf.L06PU/HtRWDTxEnk.hoOSfhEpT4P9pHwj1Q91Ew9hwPDZLjy',3,_binary '\0'),
(78,'vijay','$2a$10$yLaRPSvbpc2H05DWjgF9s.eZT.lZ4PSiCZyKKtrVFUYWY8.oge8xy',2,_binary '\0'),
(79,'','$2a$10$/0yJU5M6UI6.qAgv/ZVOy.x.KWXvS.q7Djdg0bK15bR/ci0e0nOca',3,_binary '\0'),
(80,'Adityaaa','$2a$10$YnwUZAZdISW0dessvt7eLeBIJFzOhYxICAz8e2fI8zYhXz0PtTwre',3,_binary '\0'),
(81,'Rajat__','$2a$10$cwo5w1RAtdLpi2SU4hJj/Oh87b16nCbN6k/naRToUGnAq/IaetLbu',2,_binary '\0');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
--------------------------------------
DROP TABLE IF EXISTS `brands`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brands` (
  `brand_id` int NOT NULL AUTO_INCREMENT,
  `brand_name` varchar(30) NOT NULL,
  PRIMARY KEY (`brand_id`),
  UNIQUE KEY `brand_name` (`brand_name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


LOCK TABLES `brands` WRITE;
/*!40000 ALTER TABLE `brands` DISABLE KEYS */;
INSERT INTO `brands` VALUES (10,'Audi'),(7,'BMW'),(6,'Honda'),(5,'Hyundai'),(4,'Mahindra'),(9,'Mercedes-Benz'),(2,'Suzuki'),(1,'Tata'),(3,'Toyota'),(8,'Volkswagen');
/*!40000 ALTER TABLE `brands` ENABLE KEYS */;
UNLOCK TABLES;

DROP TABLE IF EXISTS `car_models`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `car_models` (
  `model_id` int NOT NULL AUTO_INCREMENT,
  `category` varchar(255) DEFAULT NULL,
  `fuel_type` varchar(255) DEFAULT NULL,
  `model_name` varchar(255) DEFAULT NULL,
  `package_a` int DEFAULT NULL,
  `package_b` int DEFAULT NULL,
  `seats` int DEFAULT NULL,
  `transmission` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`model_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `car_models`
--

LOCK TABLES `car_models` WRITE;
/*!40000 ALTER TABLE `car_models` DISABLE KEYS */;
/*!40000 ALTER TABLE `car_models` ENABLE KEYS */;
UNLOCK TABLES;

DROP TABLE IF EXISTS `customers`;

CREATE TABLE `customers` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `fname` varchar(30) NOT NULL,
  `lname` varchar(30) NOT NULL,
  `license_no` varchar(20) NOT NULL,
  `contact` varchar(15) NOT NULL,
  `emergency_contact` varchar(15) NOT NULL,
  `dob` date NOT NULL,
  `reg_date` date DEFAULT NULL,
  `pancard_no` varchar(20) NOT NULL,
  `adhar_card` varchar(20) NOT NULL,
  `uid` int DEFAULT NULL,
  `area_id` int DEFAULT NULL,
  `address` text,
  `email_id` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `license_no` (`license_no`),
  UNIQUE KEY `contact` (`contact`),
  UNIQUE KEY `pancard_no` (`pancard_no`),
  UNIQUE KEY `adhar_card` (`adhar_card`),
  KEY `uid` (`uid`),
  KEY `area_id` (`area_id`),
  CONSTRAINT `customers_ibfk_1` FOREIGN KEY (`uid`) REFERENCES `users` (`uid`),
  CONSTRAINT `customers_ibfk_2` FOREIGN KEY (`area_id`) REFERENCES `area` (`area_id`)
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `customers` VALUES
(22, 'John', 'Doe', '123456', '1234567890', '9876543210', '1990-01-01', '2022-01-01', 'ABCDE1234F', '1234-5678-9012', 21, 1, '123 Main Street', 'john@gmail.com'),
(48, 'Ajay', 'Patil', '7635353532', '6875236897', '8768378762', '1999-12-31', '2024-02-11', 'BDCSW5643G', '876876865345', 47, 1, 'jkgjk', 'ajay@gmail.com'),
(50, 'Omkar', 'Balwe', '7635353512', '9878564311', '8966754367', '1990-11-24', '2024-02-12', 'BDCSA5643H', '988755575464', 49, 1, 'Near Gym', 'omkar@gmail.com'),
(54, 'Rajat', 'Patil', '7532465756', '8757986755', '9866567656', '1981-10-25', '2024-02-12', 'BDCSW5643A', '878979798676', 53, 2, 'Near PG', 'rajat@gmail.com'),
(56, 'Aditya', 'Fand', '7635353515', '9866567656', '7858557454', '2024-01-01', '2024-02-12', 'BDCSW5643Z', '876876865344', 55, 2, 'jhsxajh', 'aditya@gmail.com'),
(58, 'Vishwajit', 'Shinde', '7635353556', '5675876578', '9867787896', '2001-07-02', '2024-02-13', 'BDCSW5640A', '678969966576', 57, 2, 'near goodluck cafe', 'vishwajit@gmail.com'),
(68, 'Rajat1', 'Patil1', '123456789012', '9876543210', '9876543210', '1990-01-01', '2024-02-13', 'ABCYX1234F', '892176538976', 67, 2, '123 Main Street', 'rajat@gmail.com'),
(69, 'Rohit', 'Jadhav', '8978768756', '9067576511', '8765984388', '1990-10-25', '2024-02-13', 'JDCSW5643Z', '567567655775', 68, 1, 'Pune, Maharashtra', 'rohit@gmail.com'),
(70, 'Omkar', 'Mohite', '90988877793', '9988734567', '9768432387', '1984-10-12', '2024-02-13', 'BDCSW5643S', '345423445535', 69, 2, 'kjbnjg', 'omkarm@gmail.com'),
(71, 'Rajat2', 'Patil2', '153456789012', '9877543210', '9870543210', '1990-01-01', '2024-02-13', 'AwcYX1234F', '899176538976', 70, 2, '123 Main Street', 'rajat1@gmail.com'),
(72, 'Vaibhav', 'Kale', '7635353531', '7987967877', '8898779778', '1992-07-26', '2024-02-13', 'BDCNW5643H', '876876865905', 71, 1, 'kjjjbm', 'vaibhav@gmail.com'),
(77, 'Aditya', 'Madhavi', '6879678678', '5675757674', '8968765755', '1999-09-24', '2024-02-14', 'BDCSW5649Z', '567575476647', 77, 1, 'jhvcs', 'aditya1@gmail.com'),
(79, 'Aditya', 'Patil', '7635353588', '9878564353', '7858517454', '1998-11-29', '2024-02-14', 'BDCSA5647J', '878979798341', 80, 2, 'near college', 'aditya11@gmail.com');

DROP TABLE IF EXISTS `hosts`;

CREATE TABLE `hosts` (
  `host_id` int NOT NULL AUTO_INCREMENT,
  `uid` int DEFAULT NULL,
  `fname` varchar(30) NOT NULL,
  `lname` varchar(30) NOT NULL,
  `area_id` int DEFAULT NULL,
  `email_id` varchar(30) NOT NULL,
  `contact` varchar(15) NOT NULL,
  `dob` date DEFAULT NULL,
  `pancard_number` varchar(20) NOT NULL,
  `adharcard_number` varchar(20) NOT NULL,
  `upi_id` varchar(40) NOT NULL,
  `reg_date` date DEFAULT NULL,
  `address` text,
  PRIMARY KEY (`host_id`),
  UNIQUE KEY `email_id` (`email_id`),
  UNIQUE KEY `contact` (`contact`),
  UNIQUE KEY `pancard_number` (`pancard_number`),
  UNIQUE KEY `adharcard_number` (`adharcard_number`),
  KEY `area_id` (`area_id`),
  KEY `uid` (`uid`),
  CONSTRAINT `hosts_ibfk_1` FOREIGN KEY (`area_id`) REFERENCES `area` (`area_id`),
  CONSTRAINT `hosts_ibfk_2` FOREIGN KEY (`uid`) REFERENCES `users` (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `hosts` VALUES
(1, 1, 'Smith', 'L', 1, 'abcd@gmail.com', '1234567890', '2001-12-06', 'NSIFO6783F', '123454326785', '123456789', NULL, 'Delhi'),
(52, 51, 'Sandesh', 'Kshirsagar', 2, 'sandesh@gmail.com', '7823875237', '1999-11-28', 'AHEKS4165V', '987887677676', '', '2024-02-12', 'near Iscon Temple'),
(74, 73, 'Nilay', 'Waghde', 1, 'nilayw@gmail.com', '9894567356', '1997-01-01', 'ABCDE1234F', '123456789', 'nulay.w@upi', '2024-02-13', '123 Main Street'),
(75, 74, 'Rushi', 'Kadam', 2, 'rushi@gmail.com', '9876877787', '1997-05-30', 'AHENF4165V', '987887677675', 'rushii@ybl', '2024-02-13', 'jhc'),
(76, 76, 'Aniket', 'Chopade', 1, 'aniket@gmail.com', '', '1995-05-14', 'AHEKF4165V', '789274894646', 'rushii@ybl', '2024-02-14', 'karve road'),
(78, 78, 'Vijay', 'Patil', 1, 'vijay@gmail.com', '9877876668', '1998-12-31', 'AHEKF4165', '789766786667', 'vijay@ybl', '2024-02-14', 'kjcknkn'),
(80, 81, 'Rajat1', 'Patil', 1, 'raja1t@gmail.com', '4578123123', '1997-11-30', 'AHEKF4168B', '987561234657', 'rajat@ybl', '2024-02-14', 'Near Gym');

DROP TABLE IF EXISTS `cars`;

CREATE TABLE `cars` (
  `car_id` int NOT NULL AUTO_INCREMENT,
  `model_id` int NOT NULL,
  `host_id` int DEFAULT NULL,
  `fuel_id` int DEFAULT NULL,
  `mileage` decimal(5,2) NOT NULL,
  `price_per_hour` decimal(5,2) NOT NULL,
  `color` varchar(30) DEFAULT NULL,
  `rc_no` varchar(20) NOT NULL,
  `reg_date` date DEFAULT NULL,
  `insurance_type` varchar(30) DEFAULT NULL,
  `insurance_exp_date` date DEFAULT NULL,
  `music_system` tinyint(1) DEFAULT NULL,
  `ac` tinyint(1) DEFAULT NULL,
  `car_image` longblob,
  `status` int DEFAULT '0',
  `car_img` longblob,
  PRIMARY KEY (`car_id`),
  UNIQUE KEY `rc_no` (`rc_no`),
  KEY `host_id` (`host_id`),
  KEY `model_id` (`model_id`),
  KEY `fuel_id` (`fuel_id`),
  CONSTRAINT `cars_ibfk_1` FOREIGN KEY (`host_id`) REFERENCES `hosts` (`host_id`),
  CONSTRAINT `cars_ibfk_2` FOREIGN KEY (`model_id`) REFERENCES `car_models` (`model_id`),
  CONSTRAINT `cars_ibfk_3` FOREIGN KEY (`fuel_id`) REFERENCES `fuel_types` (`fuel_id`),
  CONSTRAINT `cars_chk_1` CHECK ((`status` between 0 and 2))
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


DROP TABLE IF EXISTS `booking_requests`;

CREATE TABLE `booking_requests` (
  `req_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `car_id` int DEFAULT NULL,
  `package_id` int DEFAULT NULL,
  `journey_date_time` datetime DEFAULT NULL,
  `status` int DEFAULT '0',
  `expected_return_date` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`req_id`),
  KEY `customer_id` (`customer_id`),
  KEY `car_id` (`car_id`),
  KEY `package_id` (`package_id`),
  CONSTRAINT `booking_requests_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `booking_requests_ibfk_2` FOREIGN KEY (`car_id`) REFERENCES `cars` (`car_id`),
  CONSTRAINT `booking_requests_ibfk_3` FOREIGN KEY (`package_id`) REFERENCES `packages` (`package_id`),
  CONSTRAINT `booking_requests_chk_1` CHECK (((`status` >= 0) and (`status` <= 3)))
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `booking_requests` VALUES
(6, 69, 10, 2, '2024-02-20 06:11:00', 3, NULL),
(7, 69, 9, 2, '2024-02-16 01:29:00', 3, NULL),
(8, 69, 9, 2, '2024-02-16 01:29:00', 3, NULL),
(9, 69, 10, 1, '2024-02-16 06:33:00', 0, NULL),
(10, 69, 35, 1, '2024-02-20 03:30:00', 3, NULL),
(11, 69, 12, 2, '2024-02-20 04:37:00', 3, NULL),
(12, 69, 10, 2, '2024-02-22 21:00:00', 0, NULL),
(13, 69, 14, 1, '2024-02-20 11:48:00', 3, NULL),
(14, 69, 9, 1, '2024-02-23 12:54:00', 3, '2024-02-23 18:54:00.000000'),
(15, 69, 10, 1, '2024-02-25 12:00:00', 3, '2024-02-25 18:00:00.000000'),
(16, 69, 10, 1, '2024-02-24 16:00:00', 3, '2024-02-24 22:00:00.000000');

DROP TABLE IF EXISTS `bookings`;

CREATE TABLE `bookings` (
  `booking_id` int NOT NULL AUTO_INCREMENT,
  `req_id` int DEFAULT NULL,
  `actual_pickup_date` datetime DEFAULT NULL,
  `actual_return_date` datetime DEFAULT NULL,
  `amount` decimal(7,2) DEFAULT NULL,
  `payment_mode` varchar(20) DEFAULT NULL,
  `payment_date` datetime DEFAULT NULL,
  `transaction_id` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`booking_id`),
  KEY `req_id` (`req_id`),
  CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`req_id`) REFERENCES `booking_requests` (`req_id`)
) ENGINE=InnoDB AUTO_INCREMENT=314 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `bookings` VALUES
(303, 7, NULL, NULL, 3120.00, 'Credit Card', '2024-02-20 00:00:00', 'aaaaaaaaaaaaaaaaa'),
(304, 6, NULL, NULL, 3120.00, 'Credit Card', '2024-02-20 00:00:00', 'bbbbbbbbbb'),
(305, 8, NULL, NULL, 3120.00, '', '2024-02-20 00:00:00', ''),
(306, 7, NULL, NULL, 3120.00, '', '2024-02-20 00:00:00', ''),
(307, 10, NULL, NULL, 1560.00, 'Credit Card', '2024-02-21 00:00:00', 'ccccccccccccc'),
(308, 11, NULL, NULL, 3120.00, 'Credit Card', '2024-02-21 00:00:00', 'zzzzzzzzz'),
(309, 16, NULL, NULL, 1560.00, '', '2024-02-21 00:00:00', ''),
(310, 13, NULL, NULL, 1560.00, '', '2024-02-21 00:00:00', ''),
(311, 14, NULL, NULL, 1560.00, '', '2024-02-21 00:00:00', ''),
(312, 15, NULL, NULL, 1560.00, '', '2024-02-21 00:00:00', ''),
(313, 16, NULL, NULL, 1560.00, '', '2024-02-21 00:00:00', '');


show tables;

