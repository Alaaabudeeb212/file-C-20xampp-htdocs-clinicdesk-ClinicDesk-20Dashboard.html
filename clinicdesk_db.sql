-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 06 يونيو 2026 الساعة 15:38
-- إصدار الخادم: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `clinicdesk_db`
--

-- --------------------------------------------------------

--
-- بنية الجدول `appointments`
--

CREATE TABLE `appointments` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `appointment_date` datetime NOT NULL,
  `status` enum('pending','confirmed','completed','cancelled') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `appointments`
--

INSERT INTO `appointments` (`id`, `patient_id`, `doctor_id`, `appointment_date`, `status`, `created_at`) VALUES
(1, 9, 2, '2026-05-25 10:00:00', 'completed', '2026-05-23 06:44:25'),
(2, 9, 2, '2026-05-25 10:00:00', '', '2026-05-23 06:47:28'),
(3, 9, 2, '2026-05-25 10:00:00', '', '2026-05-23 06:48:11'),
(5, 1, 2, '2026-05-25 10:00:00', 'completed', '2026-05-23 15:22:01'),
(6, 1, 2, '2026-05-25 10:00:00', 'completed', '2026-05-23 15:22:27'),
(7, 1, 2, '2026-05-26 14:00:00', 'pending', '2026-05-23 15:22:27'),
(8, 1, 2, '2026-05-27 09:00:00', 'cancelled', '2026-05-23 15:22:27'),
(10, 1, 1, '2026-05-20 10:00:00', 'completed', '2026-05-23 17:12:40'),
(12, 40, 2, '2026-05-24 09:30:00', 'completed', '2026-05-23 17:26:01'),
(13, 40, 2, '2026-05-24 09:30:00', 'completed', '2026-05-23 17:26:26'),
(14, 1, 1, '2026-05-20 09:00:00', 'completed', '2026-05-23 18:10:19'),
(15, 2, 1, '2026-05-21 10:00:00', 'completed', '2026-05-23 18:10:19'),
(16, 3, 1, '2026-05-22 11:00:00', 'completed', '2026-05-23 18:10:19'),
(17, 4, 1, '2026-05-23 12:00:00', 'completed', '2026-05-23 18:10:19'),
(18, 1, 1, '2026-05-20 09:00:00', 'completed', '2026-05-23 18:11:18'),
(19, 2, 1, '2026-05-21 10:00:00', 'completed', '2026-05-23 18:11:18'),
(20, 3, 1, '2026-05-22 11:00:00', 'completed', '2026-05-23 18:11:18'),
(21, 4, 1, '2026-05-23 12:00:00', 'completed', '2026-05-23 18:11:18'),
(22, 1, 1, '2026-05-20 09:00:00', 'completed', '2026-05-23 18:13:26'),
(23, 2, 1, '2026-05-21 10:00:00', 'completed', '2026-05-23 18:13:26'),
(24, 3, 1, '2026-05-22 11:00:00', 'completed', '2026-05-23 18:13:26'),
(25, 4, 1, '2026-05-23 12:00:00', 'completed', '2026-05-23 18:13:26');

-- --------------------------------------------------------

--
-- Stand-in structure for view `completion_rate_report`
-- (See below for the actual view)
--
CREATE TABLE `completion_rate_report` (
`prescription_completion_rate` decimal(27,4)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `daily_appointments`
-- (See below for the actual view)
--
CREATE TABLE `daily_appointments` (
`day` date
,`completed_appointments` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `daily_doctor_patient_summary`
-- (See below for the actual view)
--
CREATE TABLE `daily_doctor_patient_summary` (
`day` date
,`doctor_name` varchar(100)
,`patient_name` varchar(100)
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `daily_doctor_prescriptions`
-- (See below for the actual view)
--
CREATE TABLE `daily_doctor_prescriptions` (
`day` date
,`doctor_name` varchar(100)
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `daily_patient_prescriptions`
-- (See below for the actual view)
--
CREATE TABLE `daily_patient_prescriptions` (
`day` date
,`patient_name` varchar(100)
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `daily_prescriptions`
-- (See below for the actual view)
--
CREATE TABLE `daily_prescriptions` (
`day` date
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `daily_summary`
-- (See below for the actual view)
--
CREATE TABLE `daily_summary` (
`day` date
,`completed_appointments` bigint(21)
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- بنية الجدول `doctors`
--

CREATE TABLE `doctors` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `specialization_id` int(10) UNSIGNED NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `consultation_fee` decimal(10,2) DEFAULT NULL,
  `available_days` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `doctors`
--

INSERT INTO `doctors` (`id`, `user_id`, `name`, `specialization`, `specialization_id`, `phone`, `email`, `bio`, `consultation_fee`, `available_days`, `created_at`) VALUES
(1, 8, '', NULL, 2, NULL, NULL, 'Cardiologist with 10 years experience', 150.00, 'Sun,Mon,Tue,Wed,Thu', '2026-05-23 06:40:25'),
(2, 8, 'Dr. Ahmed', 'Cardiology', 2, '0501234567', 'ahmed@clinic.local', 'Cardiologist with 10 years experience', 150.00, 'Sun,Mon,Tue,Wed,Thu', '2026-05-23 06:41:54'),
(3, 9, 'Dr. Sara', 'Dermatology', 3, '0509876543', 'sara@test.com', 'Dermatologist with 5 years experience', 200.00, 'Sun, Mon, Tue, Wed, Thu', '2026-05-23 07:19:02'),
(4, 9, 'Dr. Sara', 'Dermatology', 3, '0509876543', 'sara2@test.com', 'Dermatologist with 5 years experience', 200.00, 'Sun, Mon, Tue, Wed, Thu', '2026-05-23 07:28:22'),
(5, 5, 'Dr. Ahmed', 'Cardiology', 0, '0501234567', 'doctor5@test.com', NULL, NULL, NULL, '2026-05-23 17:14:49'),
(6, 10, 'Dr. Ali', 'Pediatrics', 4, '0502223334', 'ali@test.com', 'Pediatrician with 7 years experience', 180.00, 'Mon, Tue, Wed', '2026-05-23 15:09:54'),
(7, 11, 'Dr. Ali', 'Pediatrics', 4, '0502223334', 'ali2@test.com', 'Pediatrician with 7 years experience', 180.00, 'Mon, Tue, Wed', '2026-05-23 15:13:54'),
(8, 11, 'Dr. Ali', 'Pediatrics', 4, '0502223334', 'ali3@test.com', 'Pediatrician with 7 years experience', 180.00, 'Mon, Tue, Wed', '2026-05-23 15:16:09'),
(9, 35, 'Dr. Ahmed', 'Cardiology', 0, '0501234567', 'doctor_ahmed2030@test.com', NULL, NULL, NULL, '2026-05-23 17:21:42');

-- --------------------------------------------------------

--
-- Stand-in structure for view `doctor_monthly_report`
-- (See below for the actual view)
--
CREATE TABLE `doctor_monthly_report` (
`doctor_name` varchar(100)
,`month` varchar(7)
,`total_prescriptions` bigint(21)
,`percentage` decimal(27,4)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `doctor_report`
-- (See below for the actual view)
--
CREATE TABLE `doctor_report` (
`id` int(10) unsigned
,`doctor_name` varchar(100)
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `full_report`
-- (See below for the actual view)
--
CREATE TABLE `full_report` (
`report_type` varchar(15)
,`name` varchar(100)
,`total` decimal(27,4)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `medicine_monthly_report`
-- (See below for the actual view)
--
CREATE TABLE `medicine_monthly_report` (
`medicine` varchar(100)
,`month` varchar(7)
,`total_prescriptions` bigint(21)
,`percentage` decimal(27,4)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `monthly_appointments`
-- (See below for the actual view)
--
CREATE TABLE `monthly_appointments` (
`month` varchar(7)
,`completed_appointments` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `monthly_doctor_patient_summary`
-- (See below for the actual view)
--
CREATE TABLE `monthly_doctor_patient_summary` (
`month` varchar(7)
,`doctor_name` varchar(100)
,`patient_name` varchar(100)
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- بنية الجدول `monthly_doctor_patient_summary_copy`
--

CREATE TABLE `monthly_doctor_patient_summary_copy` (
  `month` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doctor_name` varchar(100) NOT NULL,
  `patient_name` varchar(100) NOT NULL,
  `total_prescriptions` bigint(21) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `monthly_doctor_patient_summary_copy`
--

INSERT INTO `monthly_doctor_patient_summary_copy` (`month`, `doctor_name`, `patient_name`, `total_prescriptions`) VALUES
('Jan', 'Dr. Ali', 'Patient A', 15),
('Jan', 'Dr. Sara', 'Patient B', 20),
('Feb', 'Dr. Ali', 'Patient C', 10);

-- --------------------------------------------------------

--
-- Stand-in structure for view `monthly_prescriptions`
-- (See below for the actual view)
--
CREATE TABLE `monthly_prescriptions` (
`month` varchar(7)
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `monthly_summary`
-- (See below for the actual view)
--
CREATE TABLE `monthly_summary` (
`month` varchar(7)
,`completed_appointments` bigint(21)
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- بنية الجدول `patients`
--

CREATE TABLE `patients` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `patients`
--

INSERT INTO `patients` (`id`, `name`, `phone`, `email`, `created_at`) VALUES
(1, 'Mohammed', '0591234567', 'mohammed@test.com', '2026-05-23 15:18:49');

-- --------------------------------------------------------

--
-- Stand-in structure for view `patient_monthly_report`
-- (See below for the actual view)
--
CREATE TABLE `patient_monthly_report` (
`patient_name` varchar(100)
,`month` varchar(7)
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `patient_report`
-- (See below for the actual view)
--
CREATE TABLE `patient_report` (
`id` int(11)
,`patient_name` varchar(100)
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- بنية الجدول `prescriptions`
--

CREATE TABLE `prescriptions` (
  `id` int(10) UNSIGNED NOT NULL,
  `appointment_id` int(10) UNSIGNED NOT NULL,
  `medicine` varchar(100) NOT NULL,
  `dosage` varchar(50) DEFAULT 'N/A',
  `instructions` text DEFAULT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `prescription_text` text DEFAULT 'No instructions',
  `description` text DEFAULT 'No description',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `prescriptions`
--

INSERT INTO `prescriptions` (`id`, `appointment_id`, `medicine`, `dosage`, `instructions`, `doctor_id`, `patient_id`, `prescription_text`, `description`, `created_at`) VALUES
(1, 1, '', '', NULL, 2, 9, 'Take one tablet of Aspirin daily after meals for 7 days.', '', '2026-05-23 06:51:33'),
(4, 1, 'Paracetamol', '500mg', 'Take twice daily after meals', 2, 1, 'Paracetamol 500mg prescription', 'General pain relief prescription', '2026-05-23 15:26:29'),
(5, 1, 'Paracetamol', '500mg', 'Take twice daily after meals', 2, 1, 'Paracetamol 500mg prescription', 'General pain relief prescription', '2026-05-23 15:26:57'),
(6, 1, 'Paracetamol', '500mg', 'Take twice daily after meals', 2, 1, 'Paracetamol 500mg prescription', 'General pain relief prescription', '2026-05-23 15:27:30'),
(7, 2, 'Amoxicillin', '250mg', 'Take three times daily for 7 days', 2, 1, 'Amoxicillin antibiotic prescription', 'Treatment for bacterial infection', '2026-05-23 15:27:30'),
(8, 3, 'Ibuprofen', '400mg', 'Take once daily after meals', 2, 1, 'Ibuprofen anti-inflammatory prescription', 'Relief for inflammation and pain', '2026-05-23 15:27:30'),
(10, 10, 'Paracetamol', '500mg', 'Take twice daily after meals', 1, 1, '', '', '2026-05-20 07:00:00'),
(11, 13, 'Paracetamol', '500mg', 'Take twice daily after meals', 2, 40, '', '', '2026-05-23 17:28:42'),
(12, 13, 'Paracetamol', '500mg', 'Take twice daily after meals', 2, 40, '', '', '2026-05-23 17:30:57'),
(13, 13, 'Paracetamol', '500mg', 'Take twice daily after meals', 2, 40, '', '', '2026-05-23 17:31:22'),
(14, 13, 'Paracetamol', '500mg', 'Take twice daily after meals', 2, 40, '', '', '2026-05-23 17:31:40'),
(16, 13, 'Ibuprofen', '200mg', 'Take after breakfast and dinner', 2, 40, '', '', '2026-05-23 17:33:17'),
(17, 13, 'Paracetamol', '500mg', 'Take twice daily after meals', 2, 40, '', '', '2026-05-23 17:33:56'),
(18, 12, 'Ibuprofen', '200mg', 'Take after breakfast and dinner', 2, 40, '', '', '2026-05-23 17:34:04'),
(19, 7, 'Amoxicillin', '250mg', 'Take three times daily after meals', 1, 7, '', '', '2026-05-23 17:34:13'),
(20, 8, 'Vitamin D', '1000 IU', 'Take once daily in the morning', 2, 1, '', '', '2026-05-23 17:34:21'),
(21, 13, 'Paracetamol', '500mg', 'Take twice daily after meals', 2, 40, '', '', '2026-05-23 17:35:14'),
(22, 12, 'Ibuprofen', '200mg', 'Take after breakfast and dinner', 2, 40, '', '', '2026-05-23 17:35:22'),
(23, 7, 'Amoxicillin', '250mg', 'Take three times daily after meals', 1, 7, '', '', '2026-05-23 17:35:29'),
(24, 8, 'Vitamin D', '1000 IU', 'Take once daily in the morning', 2, 1, '', '', '2026-05-23 17:35:38'),
(29, 7, 'Paracetamol', '', NULL, 1, 1, '', '', '2026-05-20 07:00:00'),
(30, 8, 'Ibuprofen', '', NULL, 1, 2, '', '', '2026-05-21 08:00:00'),
(31, 12, 'Amoxicillin', '', NULL, 1, 3, '', '', '2026-05-22 09:00:00'),
(32, 13, 'Vitamin D', '', NULL, 1, 4, '', '', '2026-05-23 10:00:00'),
(37, 12, 'Paracetamol', '', NULL, 1, 1, '', '', '2026-05-20 07:00:00'),
(38, 13, 'Ibuprofen', '', NULL, 1, 2, '', '', '2026-05-21 08:00:00'),
(39, 14, 'Amoxicillin', '', NULL, 1, 3, '', '', '2026-05-22 09:00:00'),
(40, 15, 'Vitamin D', '', NULL, 1, 4, '', '', '2026-05-23 10:00:00'),
(41, 5, 'Paracetamol', '', NULL, 1, 1, '', '', '2026-05-20 07:00:00'),
(42, 6, 'Ibuprofen', '', NULL, 1, 2, '', '', '2026-05-21 08:00:00'),
(43, 7, 'Amoxicillin', '', NULL, 1, 3, '', '', '2026-05-22 09:00:00'),
(44, 8, 'Vitamin D', '', NULL, 1, 4, '', '', '2026-05-23 10:00:00'),
(49, 5, 'Paracetamol', '', NULL, 1, 1, '', '', '2026-05-20 07:00:00'),
(50, 6, 'Ibuprofen', '', NULL, 1, 2, '', '', '2026-05-21 08:00:00'),
(51, 7, 'Amoxicillin', '', NULL, 1, 3, '', '', '2026-05-22 09:00:00'),
(52, 8, 'Vitamin D', '', NULL, 1, 4, '', '', '2026-05-23 10:00:00'),
(53, 5, 'Paracetamol', '500mg', NULL, 1, 1, 'Take one tablet daily after meals', 'Test prescription for Paracetamol', '2026-05-20 07:00:00'),
(54, 5, 'Paracetamol', '500mg', NULL, 1, 1, 'Take one tablet daily after meals', 'Prescription for Paracetamol', '2026-05-20 07:00:00'),
(55, 6, 'Ibuprofen', '200mg', NULL, 1, 2, 'Take one tablet twice daily', 'Prescription for Ibuprofen', '2026-05-21 08:00:00'),
(56, 7, 'Amoxicillin', '250mg', NULL, 1, 3, 'Take one capsule every 8 hours', 'Prescription for Amoxicillin', '2026-05-22 09:00:00'),
(57, 8, 'Vitamin D', '1000 IU', NULL, 1, 4, 'Take one capsule daily', 'Prescription for Vitamin D', '2026-05-23 10:00:00'),
(58, 5, 'Paracetamol', '500mg', NULL, 1, 1, 'Take one tablet daily after meals', 'Prescription for Paracetamol', '2026-05-20 07:00:00'),
(59, 6, 'Ibuprofen', '200mg', NULL, 1, 2, 'Take one tablet twice daily', 'Prescription for Ibuprofen', '2026-05-21 08:00:00'),
(60, 7, 'Amoxicillin', '250mg', NULL, 1, 3, 'Take one capsule every 8 hours', 'Prescription for Amoxicillin', '2026-05-22 09:00:00'),
(61, 8, 'Vitamin D', '1000 IU', NULL, 1, 4, 'Take one capsule daily', 'Prescription for Vitamin D', '2026-05-23 10:00:00');

-- --------------------------------------------------------

--
-- بنية الجدول `specializations`
--

CREATE TABLE `specializations` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `specializations`
--

INSERT INTO `specializations` (`id`, `name`) VALUES
(2, 'Cardiology'),
(3, 'Dermatology'),
(8, 'ENT'),
(1, 'General Practice'),
(6, 'Neurology'),
(7, 'Ophthalmology'),
(5, 'Orthopedics'),
(4, 'Pediatrics'),
(9, 'Psychiatry');

-- --------------------------------------------------------

--
-- Stand-in structure for view `unified_monthly_report`
-- (See below for the actual view)
--
CREATE TABLE `unified_monthly_report` (
`category` varchar(8)
,`name` varchar(100)
,`month` varchar(7)
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `unified_monthly_report_with_percentage`
-- (See below for the actual view)
--
CREATE TABLE `unified_monthly_report_with_percentage` (
`category` varchar(8)
,`name` varchar(100)
,`month` varchar(7)
,`total_prescriptions` bigint(21)
,`percentage` decimal(27,4)
);

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','doctor','patient') DEFAULT 'patient',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'Test Patient', 'patient@test.com', '123456', 'patient', '2026-05-23 07:13:10'),
(2, 'Mohammed Ali', 'mohammed@test.com', '123456', 'patient', '2026-05-23 17:13:25'),
(3, 'admin@clinic.com', 'ali@clinic.com', 'ahmed@clinic.com', 'admin', '2026-05-13 07:34:42'),
(4, 'Admin User', 'Admin User', 'admin123', 'admin', '2026-05-13 07:34:42'),
(5, 'Dr. Ahmed', 'doctor5@test.com', '123456', 'doctor', '2026-05-23 17:14:41'),
(7, 'Admin User', 'admin@clinic.local', '$2y$10$dnjd86o/Y9rJh8ouW22F3.AVWd4AKdvq3GSn5d6g7xBqHVH9fFpLm\r\n', 'admin', '2026-05-23 06:16:22'),
(8, 'Dr. Ahmed', 'ahmed@clinic.local', '$2y$10$dnjd86o/Y9rJh8ouW22F3.AVWd4AKdvq3GSn5d6g7xBqHVH9fFpLm', 'doctor', '2026-05-23 06:28:56'),
(9, 'Patient Ali', 'ali@clinic.local', '$2y$10$dnjd86o/Y9rJh8ouW22F3.AVWd4AKdvq3GSn5d6g7xBqHVH9fFpLm', 'patient', '2026-05-23 06:43:23'),
(10, 'Ali', 'ali@test.com', '', 'doctor', '2026-05-23 15:09:42'),
(11, 'Ali', 'ali2@test.com', '', 'doctor', '2026-05-23 15:12:45'),
(30, 'Dr. Ahmed', 'doctor30@test.com', '123456', 'doctor', '2026-05-23 17:15:37'),
(31, 'Dr. Ahmed', 'doctor_new@test.com', '123456', 'doctor', '2026-05-23 17:15:46'),
(33, 'Dr. Ahmed', 'doctor_unique@test.com', '123456', 'doctor', '2026-05-23 17:16:30'),
(35, 'Dr. Ahmed', '675', '123456', 'doctor', '2026-05-23 17:17:32'),
(36, 'Dr. Ahmed', 'doctor_ahmed2026@test.com', '123456', 'doctor', '2026-05-23 17:17:41'),
(39, 'Dr. Ahmed', '19', '123456', 'doctor', '2026-05-23 17:19:22'),
(40, 'Dr. Ahmed', 'doctor_ahmed2027@test.com', '123456', 'doctor', '2026-05-23 17:19:30'),
(41, 'Dr. Ahmed', 'doctor_ahmed2028@test.com', '123456', 'doctor', '2026-05-23 17:19:50'),
(42, 'Mohammed Ali', 'patient_ali2026@test.com', '123456', 'patient', '2026-05-23 17:22:05');

-- --------------------------------------------------------

--
-- Stand-in structure for view `weekly_appointments`
-- (See below for the actual view)
--
CREATE TABLE `weekly_appointments` (
`week` int(6)
,`completed_appointments` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `weekly_prescriptions`
-- (See below for the actual view)
--
CREATE TABLE `weekly_prescriptions` (
`week` int(6)
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `weekly_summary`
-- (See below for the actual view)
--
CREATE TABLE `weekly_summary` (
`week` int(6)
,`completed_appointments` bigint(21)
,`total_prescriptions` bigint(21)
);

-- --------------------------------------------------------

--
-- Structure for view `completion_rate_report`
--
DROP TABLE IF EXISTS `completion_rate_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `completion_rate_report`  AS SELECT count(distinct `p`.`appointment_id`) / count(distinct `a`.`id`) * 100 AS `prescription_completion_rate` FROM (`appointments` `a` left join `prescriptions` `p` on(`a`.`id` = `p`.`appointment_id`)) WHERE `a`.`status` = 'completed' ;

-- --------------------------------------------------------

--
-- Structure for view `daily_appointments`
--
DROP TABLE IF EXISTS `daily_appointments`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `daily_appointments`  AS SELECT cast(`appointments`.`created_at` as date) AS `day`, count(0) AS `completed_appointments` FROM `appointments` WHERE `appointments`.`status` = 'completed' GROUP BY cast(`appointments`.`created_at` as date) ORDER BY cast(`appointments`.`created_at` as date) ASC ;

-- --------------------------------------------------------

--
-- Structure for view `daily_doctor_patient_summary`
--
DROP TABLE IF EXISTS `daily_doctor_patient_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `daily_doctor_patient_summary`  AS SELECT cast(`p`.`created_at` as date) AS `day`, `d`.`name` AS `doctor_name`, `pa`.`name` AS `patient_name`, count(`p`.`id`) AS `total_prescriptions` FROM ((`prescriptions` `p` join `doctors` `d` on(`p`.`doctor_id` = `d`.`id`)) join `patients` `pa` on(`p`.`patient_id` = `pa`.`id`)) GROUP BY cast(`p`.`created_at` as date), `d`.`name`, `pa`.`name` ORDER BY cast(`p`.`created_at` as date) ASC, `d`.`name` ASC, count(`p`.`id`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `daily_doctor_prescriptions`
--
DROP TABLE IF EXISTS `daily_doctor_prescriptions`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `daily_doctor_prescriptions`  AS SELECT cast(`p`.`created_at` as date) AS `day`, `d`.`name` AS `doctor_name`, count(`p`.`id`) AS `total_prescriptions` FROM (`prescriptions` `p` join `doctors` `d` on(`p`.`doctor_id` = `d`.`id`)) GROUP BY cast(`p`.`created_at` as date), `d`.`name` ORDER BY cast(`p`.`created_at` as date) ASC, count(`p`.`id`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `daily_patient_prescriptions`
--
DROP TABLE IF EXISTS `daily_patient_prescriptions`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `daily_patient_prescriptions`  AS SELECT cast(`p`.`created_at` as date) AS `day`, `pa`.`name` AS `patient_name`, count(`p`.`id`) AS `total_prescriptions` FROM (`prescriptions` `p` join `patients` `pa` on(`p`.`patient_id` = `pa`.`id`)) GROUP BY cast(`p`.`created_at` as date), `pa`.`name` ORDER BY cast(`p`.`created_at` as date) ASC, count(`p`.`id`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `daily_prescriptions`
--
DROP TABLE IF EXISTS `daily_prescriptions`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `daily_prescriptions`  AS SELECT cast(`prescriptions`.`created_at` as date) AS `day`, count(0) AS `total_prescriptions` FROM `prescriptions` GROUP BY cast(`prescriptions`.`created_at` as date) ORDER BY cast(`prescriptions`.`created_at` as date) ASC ;

-- --------------------------------------------------------

--
-- Structure for view `daily_summary`
--
DROP TABLE IF EXISTS `daily_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `daily_summary`  AS SELECT cast(`a`.`created_at` as date) AS `day`, count(distinct `a`.`id`) AS `completed_appointments`, count(distinct `p`.`id`) AS `total_prescriptions` FROM (`appointments` `a` left join `prescriptions` `p` on(`a`.`id` = `p`.`appointment_id`)) WHERE `a`.`status` = 'completed' GROUP BY cast(`a`.`created_at` as date) ORDER BY cast(`a`.`created_at` as date) ASC ;

-- --------------------------------------------------------

--
-- Structure for view `doctor_monthly_report`
--
DROP TABLE IF EXISTS `doctor_monthly_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `doctor_monthly_report`  AS SELECT `d`.`name` AS `doctor_name`, date_format(`a`.`appointment_date`,'%Y-%m') AS `month`, count(`pr`.`id`) AS `total_prescriptions`, count(`pr`.`id`) / (select count(0) from (`prescriptions` `pr2` join `appointments` `a2` on(`pr2`.`appointment_id` = `a2`.`id`)) where date_format(`a2`.`appointment_date`,'%Y-%m') = date_format(`a`.`appointment_date`,'%Y-%m')) * 100 AS `percentage` FROM ((`prescriptions` `pr` join `doctors` `d` on(`pr`.`doctor_id` = `d`.`id`)) join `appointments` `a` on(`pr`.`appointment_id` = `a`.`id`)) GROUP BY `d`.`name`, date_format(`a`.`appointment_date`,'%Y-%m') ORDER BY date_format(`a`.`appointment_date`,'%Y-%m') ASC, count(`pr`.`id`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `doctor_report`
--
DROP TABLE IF EXISTS `doctor_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `doctor_report`  AS SELECT `d`.`id` AS `id`, `d`.`name` AS `doctor_name`, count(`p`.`id`) AS `total_prescriptions` FROM (`doctors` `d` left join `prescriptions` `p` on(`d`.`id` = `p`.`doctor_id`)) GROUP BY `d`.`id`, `d`.`name` ORDER BY count(`p`.`id`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `full_report`
--
DROP TABLE IF EXISTS `full_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `full_report`  AS SELECT 'Doctor Report' AS `report_type`, `doctor_report`.`doctor_name` AS `name`, `doctor_report`.`total_prescriptions` AS `total` FROM `doctor_report`union all select 'Patient Report' AS `report_type`,`patient_report`.`patient_name` AS `name`,`patient_report`.`total_prescriptions` AS `total` from `patient_report` union all select 'Completion Rate' AS `report_type`,'' AS `name`,`completion_rate_report`.`prescription_completion_rate` AS `total` from `completion_rate_report`  ;

-- --------------------------------------------------------

--
-- Structure for view `medicine_monthly_report`
--
DROP TABLE IF EXISTS `medicine_monthly_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `medicine_monthly_report`  AS SELECT `pr`.`medicine` AS `medicine`, date_format(`a`.`appointment_date`,'%Y-%m') AS `month`, count(`pr`.`id`) AS `total_prescriptions`, count(`pr`.`id`) / (select count(0) from (`prescriptions` `pr2` join `appointments` `a2` on(`pr2`.`appointment_id` = `a2`.`id`)) where date_format(`a2`.`appointment_date`,'%Y-%m') = date_format(`a`.`appointment_date`,'%Y-%m')) * 100 AS `percentage` FROM (`prescriptions` `pr` join `appointments` `a` on(`pr`.`appointment_id` = `a`.`id`)) GROUP BY `pr`.`medicine`, date_format(`a`.`appointment_date`,'%Y-%m') ORDER BY date_format(`a`.`appointment_date`,'%Y-%m') ASC, count(`pr`.`id`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `monthly_appointments`
--
DROP TABLE IF EXISTS `monthly_appointments`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `monthly_appointments`  AS SELECT date_format(`appointments`.`created_at`,'%Y-%m') AS `month`, count(0) AS `completed_appointments` FROM `appointments` WHERE `appointments`.`status` = 'completed' GROUP BY date_format(`appointments`.`created_at`,'%Y-%m') ORDER BY date_format(`appointments`.`created_at`,'%Y-%m') ASC ;

-- --------------------------------------------------------

--
-- Structure for view `monthly_doctor_patient_summary`
--
DROP TABLE IF EXISTS `monthly_doctor_patient_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `monthly_doctor_patient_summary`  AS SELECT date_format(`p`.`created_at`,'%Y-%m') AS `month`, `d`.`name` AS `doctor_name`, `pa`.`name` AS `patient_name`, count(`p`.`id`) AS `total_prescriptions` FROM ((`prescriptions` `p` join `doctors` `d` on(`p`.`doctor_id` = `d`.`id`)) join `patients` `pa` on(`p`.`patient_id` = `pa`.`id`)) GROUP BY date_format(`p`.`created_at`,'%Y-%m'), `d`.`name`, `pa`.`name` ORDER BY date_format(`p`.`created_at`,'%Y-%m') ASC, `d`.`name` ASC, count(`p`.`id`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `monthly_prescriptions`
--
DROP TABLE IF EXISTS `monthly_prescriptions`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `monthly_prescriptions`  AS SELECT date_format(`prescriptions`.`created_at`,'%Y-%m') AS `month`, count(0) AS `total_prescriptions` FROM `prescriptions` GROUP BY date_format(`prescriptions`.`created_at`,'%Y-%m') ORDER BY date_format(`prescriptions`.`created_at`,'%Y-%m') ASC ;

-- --------------------------------------------------------

--
-- Structure for view `monthly_summary`
--
DROP TABLE IF EXISTS `monthly_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `monthly_summary`  AS SELECT date_format(`a`.`created_at`,'%Y-%m') AS `month`, count(distinct `a`.`id`) AS `completed_appointments`, count(distinct `p`.`id`) AS `total_prescriptions` FROM (`appointments` `a` left join `prescriptions` `p` on(`a`.`id` = `p`.`appointment_id`)) WHERE `a`.`status` = 'completed' GROUP BY date_format(`a`.`created_at`,'%Y-%m') ORDER BY date_format(`a`.`created_at`,'%Y-%m') ASC ;

-- --------------------------------------------------------

--
-- Structure for view `patient_monthly_report`
--
DROP TABLE IF EXISTS `patient_monthly_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `patient_monthly_report`  AS SELECT `u`.`name` AS `patient_name`, date_format(`a`.`appointment_date`,'%Y-%m') AS `month`, count(`pr`.`id`) AS `total_prescriptions` FROM ((`prescriptions` `pr` join `users` `u` on(`pr`.`patient_id` = `u`.`id`)) join `appointments` `a` on(`pr`.`appointment_id` = `a`.`id`)) GROUP BY `u`.`name`, date_format(`a`.`appointment_date`,'%Y-%m') ORDER BY date_format(`a`.`appointment_date`,'%Y-%m') ASC, count(`pr`.`id`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `patient_report`
--
DROP TABLE IF EXISTS `patient_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `patient_report`  AS SELECT `pa`.`id` AS `id`, `pa`.`name` AS `patient_name`, count(`p`.`id`) AS `total_prescriptions` FROM (`patients` `pa` left join `prescriptions` `p` on(`pa`.`id` = `p`.`patient_id`)) GROUP BY `pa`.`id`, `pa`.`name` ORDER BY count(`p`.`id`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `unified_monthly_report`
--
DROP TABLE IF EXISTS `unified_monthly_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `unified_monthly_report`  AS SELECT 'Doctor' AS `category`, `d`.`name` AS `name`, date_format(`a`.`appointment_date`,'%Y-%m') AS `month`, count(`pr`.`id`) AS `total_prescriptions` FROM ((`prescriptions` `pr` join `doctors` `d` on(`pr`.`doctor_id` = `d`.`id`)) join `appointments` `a` on(`pr`.`appointment_id` = `a`.`id`)) GROUP BY `d`.`name`, date_format(`a`.`appointment_date`,'%Y-%m')union all select 'Patient' AS `category`,`u`.`name` AS `name`,date_format(`a`.`appointment_date`,'%Y-%m') AS `month`,count(`pr`.`id`) AS `total_prescriptions` from ((`prescriptions` `pr` join `users` `u` on(`pr`.`patient_id` = `u`.`id`)) join `appointments` `a` on(`pr`.`appointment_id` = `a`.`id`)) group by `u`.`name`,date_format(`a`.`appointment_date`,'%Y-%m') union all select 'Medicine' AS `category`,`pr`.`medicine` AS `name`,date_format(`a`.`appointment_date`,'%Y-%m') AS `month`,count(`pr`.`id`) AS `total_prescriptions` from (`prescriptions` `pr` join `appointments` `a` on(`pr`.`appointment_id` = `a`.`id`)) group by `pr`.`medicine`,date_format(`a`.`appointment_date`,'%Y-%m')  ;

-- --------------------------------------------------------

--
-- Structure for view `unified_monthly_report_with_percentage`
--
DROP TABLE IF EXISTS `unified_monthly_report_with_percentage`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `unified_monthly_report_with_percentage`  AS SELECT 'Doctor' AS `category`, `d`.`name` AS `name`, date_format(`a`.`appointment_date`,'%Y-%m') AS `month`, count(`pr`.`id`) AS `total_prescriptions`, count(`pr`.`id`) / (select count(0) from (`prescriptions` `pr2` join `appointments` `a2` on(`pr2`.`appointment_id` = `a2`.`id`)) where date_format(`a2`.`appointment_date`,'%Y-%m') = date_format(`a`.`appointment_date`,'%Y-%m')) * 100 AS `percentage` FROM ((`prescriptions` `pr` join `doctors` `d` on(`pr`.`doctor_id` = `d`.`id`)) join `appointments` `a` on(`pr`.`appointment_id` = `a`.`id`)) GROUP BY `d`.`name`, date_format(`a`.`appointment_date`,'%Y-%m')union all select 'Patient' AS `category`,`u`.`name` AS `name`,date_format(`a`.`appointment_date`,'%Y-%m') AS `month`,count(`pr`.`id`) AS `total_prescriptions`,count(`pr`.`id`) / (select count(0) from (`prescriptions` `pr2` join `appointments` `a2` on(`pr2`.`appointment_id` = `a2`.`id`)) where date_format(`a2`.`appointment_date`,'%Y-%m') = date_format(`a`.`appointment_date`,'%Y-%m')) * 100 AS `percentage` from ((`prescriptions` `pr` join `users` `u` on(`pr`.`patient_id` = `u`.`id`)) join `appointments` `a` on(`pr`.`appointment_id` = `a`.`id`)) group by `u`.`name`,date_format(`a`.`appointment_date`,'%Y-%m') union all select 'Medicine' AS `category`,`pr`.`medicine` AS `name`,date_format(`a`.`appointment_date`,'%Y-%m') AS `month`,count(`pr`.`id`) AS `total_prescriptions`,count(`pr`.`id`) / (select count(0) from (`prescriptions` `pr2` join `appointments` `a2` on(`pr2`.`appointment_id` = `a2`.`id`)) where date_format(`a2`.`appointment_date`,'%Y-%m') = date_format(`a`.`appointment_date`,'%Y-%m')) * 100 AS `percentage` from (`prescriptions` `pr` join `appointments` `a` on(`pr`.`appointment_id` = `a`.`id`)) group by `pr`.`medicine`,date_format(`a`.`appointment_date`,'%Y-%m')  ;

-- --------------------------------------------------------

--
-- Structure for view `weekly_appointments`
--
DROP TABLE IF EXISTS `weekly_appointments`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `weekly_appointments`  AS SELECT yearweek(`appointments`.`created_at`,1) AS `week`, count(0) AS `completed_appointments` FROM `appointments` WHERE `appointments`.`status` = 'completed' GROUP BY yearweek(`appointments`.`created_at`,1) ORDER BY yearweek(`appointments`.`created_at`,1) ASC ;

-- --------------------------------------------------------

--
-- Structure for view `weekly_prescriptions`
--
DROP TABLE IF EXISTS `weekly_prescriptions`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `weekly_prescriptions`  AS SELECT yearweek(`prescriptions`.`created_at`,1) AS `week`, count(0) AS `total_prescriptions` FROM `prescriptions` GROUP BY yearweek(`prescriptions`.`created_at`,1) ORDER BY yearweek(`prescriptions`.`created_at`,1) ASC ;

-- --------------------------------------------------------

--
-- Structure for view `weekly_summary`
--
DROP TABLE IF EXISTS `weekly_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `weekly_summary`  AS SELECT yearweek(`a`.`created_at`,1) AS `week`, count(distinct `a`.`id`) AS `completed_appointments`, count(distinct `p`.`id`) AS `total_prescriptions` FROM (`appointments` `a` left join `prescriptions` `p` on(`a`.`id` = `p`.`appointment_id`)) WHERE `a`.`status` = 'completed' GROUP BY yearweek(`a`.`created_at`,1) ORDER BY yearweek(`a`.`created_at`,1) ASC ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_doctor_user` (`user_id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `appointment_id` (`appointment_id`),
  ADD KEY `doctor_id` (`doctor_id`),
  ADD KEY `patient_id` (`patient_id`);

--
-- Indexes for table `specializations`
--
ALTER TABLE `specializations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `specializations`
--
ALTER TABLE `specializations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- قيود الجداول المُلقاة.
--

--
-- قيود الجداول `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`);

--
-- قيود الجداول `doctors`
--
ALTER TABLE `doctors`
  ADD CONSTRAINT `fk_doctor_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- قيود الجداول `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD CONSTRAINT `prescriptions_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`id`),
  ADD CONSTRAINT `prescriptions_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`),
  ADD CONSTRAINT `prescriptions_ibfk_3` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
