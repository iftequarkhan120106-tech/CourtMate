-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 03, 2025 at 07:47 PM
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
-- Database: `courtmate_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `activity_type` varchar(100) NOT NULL,
  `entity_type` varchar(100) DEFAULT NULL,
  `entity_id` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  `success` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `activity_type`, `entity_type`, `entity_id`, `description`, `ip_address`, `user_agent`, `session_id`, `success`, `created_at`) VALUES
(1, 3, 'USER_REGISTERED', NULL, NULL, '{\"email\":\"sahat@email.com\",\"role\":\"user\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'nbrp22fuseu13rjfpsvvfl1d1s', 1, '2025-08-20 01:04:48'),
(2, 3, 'USER_LOGIN', NULL, NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/139.0.0.0 Safari\\/537.36 Edg\\/139.0.0.0\",\"remember_me\":true}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'jjoag5878mr9h99ap4me3kh4fb', 1, '2025-08-20 01:10:50'),
(3, 3, 'FIR_CREATED', 'FIR', 1, '{\"fir_id\":\"1\",\"fir_number\":\"CM-2025-000001\",\"status\":\"submitted\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'jjoag5878mr9h99ap4me3kh4fb', 1, '2025-08-20 01:17:37'),
(4, 3, 'AUTO_LOGIN', NULL, NULL, '{\"method\":\"remember_me\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'mgkl8jleg5vvcmoc0tlaot6qkt', 1, '2025-08-20 21:28:29'),
(5, 3, 'AUTO_LOGIN', NULL, NULL, '{\"method\":\"remember_me\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'don53ne8attett9998ajso6755', 1, '2025-08-20 23:43:40'),
(6, 3, 'AUTO_LOGIN', NULL, NULL, '{\"method\":\"remember_me\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'afnv050sdqcm5dqoob6gnplibq', 1, '2025-08-21 12:36:36'),
(7, 3, 'FIR_CREATED', 'FIR', 2, '{\"fir_id\":\"2\",\"fir_number\":\"CM-2025-002026\",\"status\":\"submitted\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'afnv050sdqcm5dqoob6gnplibq', 1, '2025-08-21 13:00:37'),
(8, 3, 'AUTO_LOGIN', NULL, NULL, '{\"method\":\"remember_me\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'buuamnh5m21tcq0l9vkafh0p1i', 1, '2025-08-21 20:14:42'),
(9, 3, 'FAILED_LOGIN', NULL, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'buuamnh5m21tcq0l9vkafh0p1i', 1, '2025-08-21 22:15:51'),
(10, 3, 'USER_LOGIN', NULL, NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/139.0.0.0 Safari\\/537.36 Edg\\/139.0.0.0\",\"remember_me\":false}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'bn91q7ahfjlkvb29mmmv77e9f8', 1, '2025-08-21 22:16:06'),
(11, 3, 'AUTO_LOGIN', NULL, NULL, '{\"method\":\"remember_me\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', '6jcl2irlgncajqqag84nfs7a79', 1, '2025-08-22 17:31:44'),
(12, 3, 'AUTO_LOGIN', NULL, NULL, '{\"method\":\"remember_me\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'ba0dk9kb4agfb4qhdfsv7f9ihv', 1, '2025-08-23 23:22:27'),
(13, 3, 'AUTO_LOGIN', NULL, NULL, '{\"method\":\"remember_me\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', '0br1eok4jl943qdp55ob431gqg', 1, '2025-08-31 10:20:07'),
(14, 3, 'LOGOUT', NULL, NULL, '{\"logout_method\":\"manual_logout\",\"user_role\":\"user\",\"session_duration\":2664}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', '0br1eok4jl943qdp55ob431gqg', 1, '2025-08-31 11:04:31'),
(15, 1, 'FAILED_LOGIN', NULL, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 's7q3s8a1hhalv9dslb5eb0hcpk', 1, '2025-08-31 11:04:57'),
(16, 1, 'FAILED_LOGIN', NULL, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 's7q3s8a1hhalv9dslb5eb0hcpk', 1, '2025-08-31 11:05:28'),
(17, 3, 'FAILED_LOGIN', NULL, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 's7q3s8a1hhalv9dslb5eb0hcpk', 1, '2025-08-31 11:07:51'),
(18, 3, 'USER_LOGIN', NULL, NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/139.0.0.0 Safari\\/537.36 Edg\\/139.0.0.0\",\"remember_me\":true}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'knrt5l9jik6esnqjiciggo866r', 1, '2025-08-31 11:07:59'),
(19, 3, 'PROFILE_UPDATED', NULL, NULL, '{\"updated_fields\":[\"name\",\"phone\",\"address\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'knrt5l9jik6esnqjiciggo866r', 1, '2025-08-31 11:08:33'),
(20, 3, 'LOGOUT', NULL, NULL, '{\"logout_method\":\"manual_logout\",\"user_role\":\"user\",\"session_duration\":642}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'knrt5l9jik6esnqjiciggo866r', 1, '2025-08-31 11:18:41'),
(21, 3, 'USER_LOGIN', NULL, NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/139.0.0.0 Safari\\/537.36 Edg\\/139.0.0.0\",\"remember_me\":false}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'l460u4bascttqhbbe0vom5mum6', 1, '2025-08-31 12:04:16'),
(22, 3, 'LOGOUT', NULL, NULL, '{\"logout_method\":\"manual_logout\",\"user_role\":\"user\",\"session_duration\":1386}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'l460u4bascttqhbbe0vom5mum6', 1, '2025-08-31 12:27:22'),
(23, 3, 'USER_LOGIN', NULL, NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/139.0.0.0 Safari\\/537.36 Edg\\/139.0.0.0\",\"remember_me\":false}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'mbts4157469u6318tec333vm93', 1, '2025-08-31 12:29:29'),
(24, 3, 'LOGOUT', NULL, NULL, '{\"logout_method\":\"manual_logout\",\"user_role\":\"user\",\"session_duration\":3}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'mbts4157469u6318tec333vm93', 1, '2025-08-31 12:29:32'),
(25, 3, 'AUTO_LOGIN', NULL, NULL, '{\"method\":\"remember_me\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'bsgjlmltnqbf52pmb518pc0u1t', 1, '2025-08-31 12:29:36'),
(26, 3, 'LOGOUT', NULL, NULL, '{\"logout_method\":\"manual_logout\",\"user_role\":\"user\",\"session_duration\":3}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'bsgjlmltnqbf52pmb518pc0u1t', 1, '2025-08-31 12:29:39'),
(27, 3, 'AUTO_LOGIN', NULL, NULL, '{\"method\":\"remember_me\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'k72i4rpcnkng9pue2a52uc1far', 1, '2025-08-31 12:29:42'),
(28, 3, 'LOGOUT', NULL, NULL, '{\"logout_method\":\"manual_logout\",\"user_role\":\"user\",\"session_duration\":3}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'k72i4rpcnkng9pue2a52uc1far', 1, '2025-08-31 12:29:45'),
(29, 3, 'USER_LOGIN', NULL, NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/139.0.0.0 Safari\\/537.36 Edg\\/139.0.0.0\",\"remember_me\":false}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'lvttsha63tcg23csg4c74homp7', 1, '2025-08-31 13:18:11'),
(30, 3, 'USER_LOGIN', NULL, NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/139.0.0.0 Safari\\/537.36 Edg\\/139.0.0.0\",\"remember_me\":false}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'n5lpgc3tshlgkrk4en3kh41o8b', 1, '2025-08-31 16:05:12'),
(31, 3, 'USER_LOGIN', NULL, NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/139.0.0.0 Safari\\/537.36 Edg\\/139.0.0.0\",\"remember_me\":false}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'isrpe6vevkeuhudmfgilh039m7', 1, '2025-08-31 18:19:12'),
(32, 3, 'USER_LOGIN', NULL, NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/139.0.0.0 Safari\\/537.36 Edg\\/139.0.0.0\",\"remember_me\":false}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', '4t3d1tli8n5meq13uu46e69ft5', 1, '2025-08-31 20:32:38'),
(33, 3, 'AUTO_LOGIN', NULL, NULL, '{\"method\":\"remember_me\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'se29kths4eh8nf21aj8dku1ocp', 1, '2025-09-03 09:09:09'),
(34, 3, 'AUTO_LOGIN', NULL, NULL, '{\"method\":\"remember_me\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'v22a1urr3m6o3jrlc7bdj411tf', 1, '2025-09-03 16:53:17');

-- --------------------------------------------------------

--
-- Table structure for table `admin_actions`
--

CREATE TABLE `admin_actions` (
  `id` int(11) NOT NULL,
  `admin_user_id` int(11) NOT NULL,
  `action_type` varchar(100) NOT NULL,
  `target_user_id` int(11) DEFAULT NULL,
  `action_details` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faq_answers`
--

CREATE TABLE `faq_answers` (
  `id` int(11) NOT NULL,
  `question_id` int(11) NOT NULL,
  `volunteer_id` int(11) NOT NULL,
  `answer_content` text NOT NULL,
  `is_verified` tinyint(1) DEFAULT 0,
  `helpful_votes` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faq_questions`
--

CREATE TABLE `faq_questions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `question_title` varchar(500) NOT NULL,
  `question_content` text NOT NULL,
  `category` varchar(100) DEFAULT 'General',
  `is_published` tinyint(1) DEFAULT 1,
  `view_count` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fir_applications`
--

CREATE TABLE `fir_applications` (
  `id` int(11) NOT NULL,
  `fir_number` varchar(50) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `police_station_name` varchar(200) NOT NULL,
  `police_station_code` varchar(20) DEFAULT NULL,
  `district` varchar(100) NOT NULL,
  `state` varchar(50) DEFAULT 'Maharashtra',
  `complainant_name` varchar(255) NOT NULL,
  `complainant_father_name` varchar(255) DEFAULT NULL,
  `complainant_age` int(11) DEFAULT NULL,
  `complainant_gender` enum('Male','Female','Other') DEFAULT NULL,
  `complainant_occupation` varchar(100) DEFAULT NULL,
  `complainant_nationality` varchar(50) DEFAULT 'Indian',
  `complainant_address` text NOT NULL,
  `complainant_phone` varchar(15) NOT NULL,
  `complainant_email` varchar(255) DEFAULT NULL,
  `occurrence_date` date DEFAULT NULL,
  `occurrence_time_from` time DEFAULT NULL,
  `occurrence_place` text DEFAULT NULL,
  `incident_type` varchar(100) NOT NULL,
  `incident_description` text NOT NULL,
  `accused_known` varchar(20) DEFAULT 'unknown',
  `property_details` text DEFAULT NULL,
  `estimated_loss` decimal(15,2) DEFAULT 0.00,
  `ipc_sections` varchar(500) DEFAULT NULL,
  `other_acts` varchar(500) DEFAULT NULL,
  `accused_status` enum('Known','Unknown','Suspected') NOT NULL DEFAULT 'Unknown',
  `accused_details` text DEFAULT NULL,
  `witness_details` text DEFAULT NULL,
  `previous_report_details` text DEFAULT NULL,
  `action_taken_by_complainant` text DEFAULT NULL,
  `relief_sought` text DEFAULT NULL,
  `any_other_information` text DEFAULT NULL,
  `status` enum('draft','submitted','under_review','approved','rejected','filed') DEFAULT 'draft',
  `priority` enum('low','medium','high','urgent') DEFAULT 'medium',
  `submitted_at` timestamp NULL DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `reviewed_by` int(11) DEFAULT NULL,
  `review_comments` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `complainant_birth_year` int(11) DEFAULT NULL,
  `complainant_uid` varchar(12) DEFAULT NULL,
  `complainant_id_type` varchar(50) DEFAULT NULL,
  `complainant_id_number` varchar(100) DEFAULT NULL,
  `occurrence_time_to` time DEFAULT NULL,
  `occurrence_direction` enum('North','South','East','West') DEFAULT NULL,
  `occurrence_distance` decimal(5,2) DEFAULT NULL,
  `beat_number` varchar(20) DEFAULT NULL,
  `acts_sections` text DEFAULT NULL,
  `accused_count` int(11) DEFAULT 0,
  `property_stolen` enum('yes','no') DEFAULT 'no',
  `delay_reason` text DEFAULT NULL,
  `property_value` decimal(10,2) DEFAULT 0.00,
  `previous_report` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fir_applications`
--

INSERT INTO `fir_applications` (`id`, `fir_number`, `user_id`, `police_station_name`, `police_station_code`, `district`, `state`, `complainant_name`, `complainant_father_name`, `complainant_age`, `complainant_gender`, `complainant_occupation`, `complainant_nationality`, `complainant_address`, `complainant_phone`, `complainant_email`, `occurrence_date`, `occurrence_time_from`, `occurrence_place`, `incident_type`, `incident_description`, `accused_known`, `property_details`, `estimated_loss`, `ipc_sections`, `other_acts`, `accused_status`, `accused_details`, `witness_details`, `previous_report_details`, `action_taken_by_complainant`, `relief_sought`, `any_other_information`, `status`, `priority`, `submitted_at`, `reviewed_at`, `reviewed_by`, `review_comments`, `created_at`, `updated_at`, `complainant_birth_year`, `complainant_uid`, `complainant_id_type`, `complainant_id_number`, `occurrence_time_to`, `occurrence_direction`, `occurrence_distance`, `beat_number`, `acts_sections`, `accused_count`, `property_stolen`, `delay_reason`, `property_value`, `previous_report`) VALUES
(1, 'CM-2025-000001', 3, 'Connaught Place Police Station', NULL, 'New Delhi', 'Maharashtra', 'Rajesh Kumar Sharma', 'Mohan Lal Sharma', 34, 'Male', 'Software Engineer', 'Indian', 'Flat 304, Silver Heights Apartment, Sector 18, Near Metro Station', '9876543210', 'rajesh.test@gmail.com', '2025-08-19', '14:30:00', 'DLF Phase 2 Metro Station, Gurgaon, near Gate No. 3, parking area', 'Theft', 'I parked my motorcycle (Honda Activa, registration number DL-8C-AB-1234) at DLF Phase 2 Metro Station parking at around 2:30 PM. When I returned at 6:00 PM, I found that my vehicle was missing. The parking attendant informed me that he saw two unknown persons pushing a similar vehicle around 4:00 PM. I immediately searched the area and asked nearby shopkeepers but could not locate my vehicle.', 'unknown', 'Honda Activa 6G scooter, Black color, Registration number DL-8C-AB-1234, Engine number ME4JF501234, Chassis number ME4PC5012345', 85000.00, '379 (Theft)', '', 'Unknown', '', 'Parking attendant Suresh Kumar (Mobile: 9988776655) who saw two unknown persons around 4:00 PM', '', '', 'Recovery of stolen vehicle and legal action against the culprits', '', 'submitted', 'medium', '2025-08-19 21:47:37', NULL, NULL, NULL, '2025-08-20 01:17:37', '2025-08-20 01:17:37', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 'no', NULL, 0.00, NULL),
(2, 'CM-2025-002026', 3, 'Andheri Police Station', NULL, 'Mumbai Suburban', 'Maharashtra', 'Rajesh Kumar Sharma', 'Mohan Lal Sharma', 34, 'Male', 'Software Engineer', 'Indian', 'Flat 202, Sunshine Apartments\r\nNear Metro Station, Andheri West\r\nMumbai - 400053\r\nMaharashtra', '9876543210', 'rajesh.sharma@email.com', '2025-08-15', '14:30:00', 'Parking area of Infinity Mall\r\nMalad West, Mumbai\r\nNear Food Court entrance', 'Theft', 'I had parked my motorcycle (Registration: MH-02-AB-1234) in the designated parking area of Infinity Mall at around 2:00 PM. When I returned at approximately 2:30 PM after shopping, I found that my motorcycle was missing. The security guard informed me that he noticed some suspicious individuals near the parking area around 2:15 PM. The motorcycle is a black Honda Activa 6G, purchased in March 2024. I immediately checked with mall security and reviewed CCTV footage which shows two unknown persons taking the vehicle.', 'unknown', 'Property Details:\r\n1. Honda Activa 6G Motorcycle - Black Color\r\n2. Registration Number: MH-02-AB-1234\r\n3. Engine Number: HA10E1234567\r\n4. Chassis Number: ME4HA1234H5678901\r\n5. Insurance Policy: HDFC ERGO Policy No. 12345678\r\n6. Helmet (Black ISI marked) - Rs. 2,000\r\n7. Mobile phone charger - Rs. 500', 85000.00, '379, 380, 381', '', 'Unknown', 'Two unknown male persons as seen in CCTV footage:\r\n1. Person 1: Approximately 25-30 years old, wearing blue jeans and white t-shirt, medium height\r\n2. Person 2: Approximately 30-35 years old, wearing black shirt and dark pants, tall height\r\nBoth persons appeared to have planned the theft as they came directly to my vehicle and left quickly.', '1. Security Guard - Ram Singh (Contact: 9123456789)\r\n   Present at mall entrance, noticed suspicious activity\r\n2. Parking Attendant - Suresh Kumar (Contact: 9234567890)\r\n   Was on duty during the incident time', 'None', '1. Immediately informed mall security\r\n2. Checked CCTV footage with security team\r\n3. Contacted vehicle insurance company\r\n4. Informed family members and employer', '1. Recovery of stolen motorcycle\r\n2. Arrest and punishment of the accused persons\r\n3. Compensation for mental harassment and loss of work time\r\n4. Ensure such incidents don&#039;t happen in future at the mall', 'The mall security has assured full cooperation in the investigation. CCTV footage has been preserved and can be provided to investigating officer. I have all original documents of the vehicle including RC book, insurance papers, and purchase receipt. This is my primary mode of transport for daily office commute.', 'submitted', 'medium', '2025-08-21 09:30:37', NULL, NULL, NULL, '2025-08-21 13:00:37', '2025-08-21 13:00:37', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 'no', NULL, 0.00, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `incident_types`
--

CREATE TABLE `incident_types` (
  `id` int(11) NOT NULL,
  `type_code` varchar(50) DEFAULT NULL,
  `type_name_en` varchar(100) DEFAULT NULL,
  `type_name_mr` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `incident_types`
--

INSERT INTO `incident_types` (`id`, `type_code`, `type_name_en`, `type_name_mr`, `is_active`, `created_at`) VALUES
(1, 'theft', 'Theft', 'चोरी', 1, '2025-08-31 13:17:27'),
(2, 'robbery', 'Robbery', 'लुटमार', 1, '2025-08-31 13:17:27'),
(3, 'assault', 'Assault', 'हल्ला', 1, '2025-08-31 13:17:27'),
(4, 'fraud', 'Fraud', 'फसवणूक', 1, '2025-08-31 13:17:27'),
(5, 'domestic_violence', 'Domestic Violence', 'घरगुती हिंसाचार', 1, '2025-08-31 13:17:27'),
(6, 'kidnapping', 'Kidnapping', 'अपहरण', 1, '2025-08-31 13:17:27'),
(7, 'rape', 'Rape', 'बलात्कार', 1, '2025-08-31 13:17:27'),
(8, 'murder', 'Murder', 'खून', 1, '2025-08-31 13:17:27'),
(9, 'dowry', 'Dowry Related', 'हुंडा संबंधी', 1, '2025-08-31 13:17:27'),
(10, 'cybercrime', 'Cyber Crime', 'सायबर गुन्हा', 1, '2025-08-31 13:17:27'),
(11, 'other', 'Other', 'इतर', 1, '2025-08-31 13:17:27');

-- --------------------------------------------------------

--
-- Table structure for table `password_history`
--

CREATE TABLE `password_history` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_history`
--

INSERT INTO `password_history` (`id`, `user_id`, `password_hash`, `created_at`) VALUES
(1, 3, '$2y$10$u3iZo1B1Nhvu7T6je8C42.W5FtZbAVRfVwaidtu8FS/BAfW831JtW', '2025-08-20 01:04:48');

-- --------------------------------------------------------

--
-- Table structure for table `police_stations`
--

CREATE TABLE `police_stations` (
  `id` int(11) NOT NULL,
  `station_code` varchar(50) DEFAULT NULL,
  `station_name_en` varchar(100) DEFAULT NULL,
  `station_name_mr` varchar(100) DEFAULT NULL,
  `district` varchar(100) DEFAULT 'Chhatrapati Sambhajinagar',
  `state` varchar(50) DEFAULT 'Maharashtra',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `police_stations`
--

INSERT INTO `police_stations` (`id`, `station_code`, `station_name_en`, `station_name_mr`, `district`, `state`, `is_active`, `created_at`) VALUES
(1, 'pundlik_nagar', 'Pundlik Nagar', 'पुंडलीक नगर', 'Chhatrapati Sambhajinagar', 'Maharashtra', 1, '2025-08-31 13:17:27'),
(2, 'midc_chikalthana', 'MIDC Chikalthana', 'एमआयडीसी चिकलठाना', 'Chhatrapati Sambhajinagar', 'Maharashtra', 1, '2025-08-31 13:17:27'),
(3, 'hudco', 'Hudco', 'हुडको', 'Chhatrapati Sambhajinagar', 'Maharashtra', 1, '2025-08-31 13:17:27'),
(4, 'begumpura', 'Begumpura', 'बेगमपुरा', 'Chhatrapati Sambhajinagar', 'Maharashtra', 1, '2025-08-31 13:17:27'),
(5, 'city_chowk', 'City Chowk', 'सिटी चौक', 'Chhatrapati Sambhajinagar', 'Maharashtra', 1, '2025-08-31 13:17:27'),
(6, 'kranti_chowk', 'Kranti Chowk', 'क्रांती चौक', 'Chhatrapati Sambhajinagar', 'Maharashtra', 1, '2025-08-31 13:17:27'),
(7, 'jinsi', 'Jinsi', 'जिन्सी', 'Chhatrapati Sambhajinagar', 'Maharashtra', 1, '2025-08-31 13:17:27'),
(8, 'mukundwadi', 'Mukundwadi', 'मुकुंदवाडी', 'Chhatrapati Sambhajinagar', 'Maharashtra', 1, '2025-08-31 13:17:27');

-- --------------------------------------------------------

--
-- Table structure for table `saved_credentials`
--

CREATE TABLE `saved_credentials` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `credential_token` varchar(255) NOT NULL,
  `encrypted_data` text NOT NULL,
  `device_fingerprint` varchar(255) DEFAULT NULL,
  `expires_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `saved_credentials`
--

INSERT INTO `saved_credentials` (`id`, `user_id`, `credential_token`, `encrypted_data`, `device_fingerprint`, `expires_at`, `created_at`) VALUES
(1, 3, '6b46696d08673db50cb8664df11739d643c4df095c02f3af78b530fd411b8a8a', 'wt14gxPHXzPD9eFMW+x5HWZjZ1EvL1ZiWGk3eWZwZk90N1VWM29aUGtiSGZHNU5KVm1Kb3RSUVZqMEc0T1NMSUpIK3NUbWwrUGNWSDZjeE0=', '4edd1713478d3e822832259129f4d53be59df4e33c47d74e6bcf71d0ef52bf3f', '2025-09-30 11:07:59', '2025-08-20 01:10:50');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text NOT NULL,
  `setting_type` enum('string','integer','boolean','json') DEFAULT 'string',
  `description` text DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `setting_key`, `setting_value`, `setting_type`, `description`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'site_name', 'CourtMate', 'string', 'Application name', NULL, '2025-08-20 00:42:59', '2025-08-20 00:42:59'),
(2, 'max_admin_users', '2', 'integer', 'Maximum number of admin users allowed', NULL, '2025-08-20 00:42:59', '2025-08-20 00:42:59'),
(3, 'allow_user_registration', 'true', 'boolean', 'Allow new user self-registration', NULL, '2025-08-20 00:42:59', '2025-08-20 00:42:59'),
(4, 'require_volunteer_verification', 'true', 'boolean', 'Require admin verification for new volunteers', NULL, '2025-08-20 00:42:59', '2025-08-20 00:42:59'),
(5, 'max_login_attempts', '5', 'integer', 'Maximum login attempts before lockout', NULL, '2025-08-20 00:42:59', '2025-08-20 00:42:59'),
(6, 'lockout_duration_minutes', '30', 'integer', 'Account lockout duration in minutes', NULL, '2025-08-20 00:42:59', '2025-08-20 00:42:59'),
(7, 'password_min_length', '8', 'integer', 'Minimum password length required', NULL, '2025-08-20 00:42:59', '2025-08-20 00:42:59'),
(8, 'session_timeout_minutes', '120', 'integer', 'User session timeout in minutes', NULL, '2025-08-20 00:42:59', '2025-08-20 00:42:59'),
(9, 'fir_auto_number_prefix', 'CM', 'string', 'Prefix for auto-generated FIR numbers', NULL, '2025-08-20 00:42:59', '2025-08-20 00:42:59'),
(10, 'faq_require_approval', 'false', 'boolean', 'Require approval for FAQ answers', NULL, '2025-08-20 00:42:59', '2025-08-20 00:42:59'),
(11, 'enable_public_faq', 'true', 'boolean', 'Enable public FAQ visibility', NULL, '2025-08-20 00:42:59', '2025-08-20 00:42:59'),
(12, 'fir_auto_number_format', 'PREFIX-YYYY-NNNNNN', 'string', 'Format for FIR number generation', NULL, '2025-08-31 13:17:27', '2025-08-31 13:17:27'),
(13, 'max_fir_per_day_per_user', '3', 'integer', 'Maximum FIRs a user can file per day', NULL, '2025-08-31 13:17:27', '2025-08-31 13:17:27');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','volunteer','user') NOT NULL DEFAULT 'user',
  `phone` varchar(15) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `is_verified` tinyint(1) DEFAULT 1,
  `is_active` tinyint(1) DEFAULT 1,
  `email_verified_at` timestamp NULL DEFAULT current_timestamp(),
  `last_login` timestamp NULL DEFAULT NULL,
  `login_attempts` int(11) DEFAULT 0,
  `locked_until` timestamp NULL DEFAULT NULL,
  `remember_credentials` tinyint(1) DEFAULT 0,
  `last_credential_save` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `last_logout` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `username`, `password_hash`, `role`, `phone`, `address`, `is_verified`, `is_active`, `email_verified_at`, `last_login`, `login_attempts`, `locked_until`, `remember_credentials`, `last_credential_save`, `created_at`, `updated_at`, `last_logout`) VALUES
(1, 'System Admin', 'admin@courtmate.local', 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', '9999999999', NULL, 1, 1, '2025-08-20 00:42:59', NULL, 2, NULL, 0, NULL, '2025-08-20 00:42:59', '2025-08-31 11:05:28', NULL),
(2, 'CourtMate Admin', 'admin2@courtmate.local', 'admin2', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', '9999999998', NULL, 1, 1, '2025-08-20 00:42:59', NULL, 0, NULL, 0, NULL, '2025-08-20 00:42:59', '2025-08-20 00:42:59', NULL),
(3, 'Syed Sahat Maroof', 'sahat@email.com', 'sahatsayed', '$2y$10$u3iZo1B1Nhvu7T6je8C42.W5FtZbAVRfVwaidtu8FS/BAfW831JtW', 'user', '8432848859', 'Kaiser Colony', 1, 1, '2025-08-20 01:04:48', '2025-08-31 20:32:38', 0, NULL, 0, NULL, '2025-08-20 01:04:48', '2025-08-31 20:32:38', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_sessions`
--

CREATE TABLE `user_sessions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `session_token` varchar(255) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `expires_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `volunteers`
--

CREATE TABLE `volunteers` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `specialization` varchar(255) DEFAULT NULL,
  `bar_registration_number` varchar(100) DEFAULT NULL,
  `experience_years` int(11) DEFAULT 0,
  `languages_spoken` text DEFAULT NULL,
  `availability_status` enum('available','busy','offline') DEFAULT 'available',
  `total_cases_handled` int(11) DEFAULT 0,
  `rating` decimal(3,2) DEFAULT 0.00,
  `is_verified` tinyint(1) DEFAULT 0,
  `added_by_admin` int(11) NOT NULL,
  `verification_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_activity_type` (`activity_type`),
  ADD KEY `idx_entity` (`entity_type`,`entity_id`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `admin_actions`
--
ALTER TABLE `admin_actions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_admin_user` (`admin_user_id`),
  ADD KEY `idx_action_type` (`action_type`),
  ADD KEY `idx_target_user` (`target_user_id`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `faq_answers`
--
ALTER TABLE `faq_answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_question_id` (`question_id`),
  ADD KEY `idx_volunteer_id` (`volunteer_id`),
  ADD KEY `idx_verified` (`is_verified`);

--
-- Indexes for table `faq_questions`
--
ALTER TABLE `faq_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_category` (`category`),
  ADD KEY `idx_published` (`is_published`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_faq_category_published` (`category`,`is_published`);

--
-- Indexes for table `fir_applications`
--
ALTER TABLE `fir_applications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `fir_number` (`fir_number`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_date` (`occurrence_date`),
  ADD KEY `idx_district` (`district`),
  ADD KEY `idx_reviewed_by` (`reviewed_by`),
  ADD KEY `idx_fir_status_date` (`status`,`created_at`),
  ADD KEY `idx_fir_number` (`fir_number`),
  ADD KEY `idx_police_station` (`police_station_name`),
  ADD KEY `idx_complainant_phone` (`complainant_phone`);

--
-- Indexes for table `incident_types`
--
ALTER TABLE `incident_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `type_code` (`type_code`);

--
-- Indexes for table `password_history`
--
ALTER TABLE `password_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `police_stations`
--
ALTER TABLE `police_stations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `station_code` (`station_code`);

--
-- Indexes for table `saved_credentials`
--
ALTER TABLE `saved_credentials`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_user_device` (`user_id`,`device_fingerprint`),
  ADD KEY `idx_token` (`credential_token`),
  ADD KEY `idx_expires` (`expires_at`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`),
  ADD KEY `idx_setting_key` (`setting_key`),
  ADD KEY `fk_system_settings_user` (`updated_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `idx_role_active` (`role`,`is_active`),
  ADD KEY `idx_email_active` (`email`,`is_active`);

--
-- Indexes for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `session_token` (`session_token`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_expires` (`expires_at`);

--
-- Indexes for table `volunteers`
--
ALTER TABLE `volunteers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_status` (`availability_status`),
  ADD KEY `idx_verified` (`is_verified`),
  ADD KEY `idx_added_by` (`added_by_admin`),
  ADD KEY `idx_volunteers_active` (`is_verified`,`availability_status`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `admin_actions`
--
ALTER TABLE `admin_actions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faq_answers`
--
ALTER TABLE `faq_answers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faq_questions`
--
ALTER TABLE `faq_questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fir_applications`
--
ALTER TABLE `fir_applications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `incident_types`
--
ALTER TABLE `incident_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `password_history`
--
ALTER TABLE `password_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `police_stations`
--
ALTER TABLE `police_stations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `saved_credentials`
--
ALTER TABLE `saved_credentials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_sessions`
--
ALTER TABLE `user_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `volunteers`
--
ALTER TABLE `volunteers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `fk_activity_logs_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `admin_actions`
--
ALTER TABLE `admin_actions`
  ADD CONSTRAINT `fk_admin_actions_admin` FOREIGN KEY (`admin_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_admin_actions_target` FOREIGN KEY (`target_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `faq_answers`
--
ALTER TABLE `faq_answers`
  ADD CONSTRAINT `fk_faq_answers_question` FOREIGN KEY (`question_id`) REFERENCES `faq_questions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_faq_answers_volunteer` FOREIGN KEY (`volunteer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `faq_questions`
--
ALTER TABLE `faq_questions`
  ADD CONSTRAINT `fk_faq_questions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fir_applications`
--
ALTER TABLE `fir_applications`
  ADD CONSTRAINT `fk_fir_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_fir_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `password_history`
--
ALTER TABLE `password_history`
  ADD CONSTRAINT `fk_password_history_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `saved_credentials`
--
ALTER TABLE `saved_credentials`
  ADD CONSTRAINT `fk_saved_credentials_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD CONSTRAINT `fk_system_settings_user` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD CONSTRAINT `fk_user_sessions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `volunteers`
--
ALTER TABLE `volunteers`
  ADD CONSTRAINT `fk_volunteers_admin` FOREIGN KEY (`added_by_admin`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_volunteers_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
