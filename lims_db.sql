-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 05 أغسطس 2025 الساعة 19:46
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
-- Database: `lims_db`
--

-- --------------------------------------------------------

--
-- بنية الجدول `audit_log`
--

CREATE TABLE `audit_log` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(50) DEFAULT NULL,
  `entity_id` int(11) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `chemicals`
--

CREATE TABLE `chemicals` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `chemical_formula` varchar(100) DEFAULT NULL,
  `cas_number` varchar(50) DEFAULT NULL,
  `concentration` varchar(50) DEFAULT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `quantity` float DEFAULT NULL,
  `quantity_unit` varchar(50) DEFAULT NULL,
  `supplier` varchar(100) DEFAULT NULL,
  `date_received` date DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `storage_location` varchar(100) DEFAULT NULL,
  `hazard_information` text DEFAULT NULL,
  `msds_file` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `chemical_consumption`
--

CREATE TABLE `chemical_consumption` (
  `id` int(11) NOT NULL,
  `chemical_id` int(11) NOT NULL,
  `quantity_used` float NOT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `used_by` int(11) DEFAULT NULL,
  `used_date` date DEFAULT NULL,
  `purpose` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `permissions`
--

CREATE TABLE `permissions` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `description`) VALUES
(1, 'إدارة المستخدمين', 'إضافة وتعديل وحذف المستخدمين'),
(2, 'إدارة العينات', 'إضافة وتعديل وحذف العينات'),
(3, 'إدارة النتائج', 'إضافة وتعديل وحذف نتائج التحاليل');

-- --------------------------------------------------------

--
-- بنية الجدول `results`
--

CREATE TABLE `results` (
  `id` int(11) NOT NULL,
  `sample_id` int(11) NOT NULL,
  `test_id` int(11) NOT NULL,
  `value` varchar(100) DEFAULT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `is_within_range` tinyint(1) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `analyst_id` int(11) DEFAULT NULL,
  `test_date` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`) VALUES
(1, 'مدير', 'مدير النظام مع كامل الصلاحيات'),
(2, 'محلل', 'محلل مختبر'),
(3, 'فني', 'فني مختبر');

-- --------------------------------------------------------

--
-- بنية الجدول `role_permissions`
--

CREATE TABLE `role_permissions` (
  `role_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `role_permissions`
--

INSERT INTO `role_permissions` (`role_id`, `permission_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 2),
(2, 3),
(3, 2);

-- --------------------------------------------------------

--
-- بنية الجدول `samples`
--

CREATE TABLE `samples` (
  `id` int(11) NOT NULL,
  `sample_code` varchar(50) NOT NULL,
  `sample_type_id` int(11) DEFAULT NULL,
  `water_type_id` int(11) DEFAULT NULL,
  `location` text DEFAULT NULL,
  `collection_date` date DEFAULT NULL,
  `collection_time` time DEFAULT NULL,
  `received_date` date DEFAULT NULL,
  `collected_by` int(11) DEFAULT NULL,
  `analyst_id` int(11) DEFAULT NULL,
  `analysis_request_date` date DEFAULT NULL,
  `priority` varchar(20) DEFAULT 'عادية',
  `notes` text DEFAULT NULL,
  `status` varchar(50) DEFAULT 'جديدة',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `sample_types`
--

CREATE TABLE `sample_types` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `code_prefix` varchar(10) DEFAULT 'SP'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `sample_types`
--

INSERT INTO `sample_types` (`id`, `name`, `description`, `code_prefix`) VALUES
(1, 'مياه شرب', 'عينات مياه الشرب', 'DR'),
(2, 'مياه صناعية', 'عينات المياه الصناعية', 'IN'),
(3, 'مياه الصرف', 'عينات مياه الصرف الصحي', 'WW');

-- --------------------------------------------------------

--
-- بنية الجدول `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `settings`
--

INSERT INTO `settings` (`id`, `setting_key`, `setting_value`, `description`, `updated_at`) VALUES
(1, 'lab_name', 'مختبر تحاليل المياه', 'اسم المختبر', '2025-08-05 01:55:11'),
(2, 'lab_address', 'العنوان، المدينة، البلد', 'عنوان المختبر', '2025-08-05 01:55:11'),
(3, 'lab_phone', '+123456789', 'رقم هاتف المختبر', '2025-08-05 01:55:11'),
(4, 'lab_email', 'info@waterlab.com', 'البريد الإلكتروني للمختبر', '2025-08-05 01:55:11'),
(5, 'report_footer', 'جميع الحقوق محفوظة © مختبر تحاليل المياه', 'تذييل التقارير', '2025-08-05 01:55:11'),
(6, 'default_language', 'ar', 'اللغة الافتراضية للنظام', '2025-08-05 01:55:11');

-- --------------------------------------------------------

--
-- بنية الجدول `standards`
--

CREATE TABLE `standards` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `issuing_body` varchar(100) DEFAULT NULL,
  `issue_date` date DEFAULT NULL,
  `version` varchar(50) DEFAULT NULL,
  `document_file` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `tests`
--

CREATE TABLE `tests` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `min_value` float DEFAULT NULL,
  `max_value` float DEFAULT NULL,
  `active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `tests`
--

INSERT INTO `tests` (`id`, `name`, `description`, `category`, `unit`, `min_value`, `max_value`, `active`) VALUES
(1, 'درجة الحرارة', 'قياس درجة حرارة العينة', 'فيزيائية', '°C', NULL, NULL, 1),
(2, 'العكارة', 'قياس عكارة الماء', 'فيزيائية', 'NTU', NULL, NULL, 1),
(3, 'اللون', 'قياس لون الماء', 'فيزيائية', 'TCU', NULL, NULL, 1),
(4, 'الرائحة', 'تقييم رائحة الماء', 'فيزيائية', '', NULL, NULL, 1),
(5, 'الطعم', 'تقييم طعم الماء', 'فيزيائية', '', NULL, NULL, 1),
(6, 'الأس الهيدروجيني (pH)', 'قياس درجة الحموضة', 'كيميائية', 'pH', NULL, NULL, 1),
(7, 'التوصيل الكهربائي', 'قياس التوصيل الكهربائي للماء', 'كيميائية', 'µS/cm', NULL, NULL, 1),
(8, 'المواد الصلبة الذائبة', 'قياس المواد الصلبة الذائبة', 'كيميائية', 'mg/L', NULL, NULL, 1),
(9, 'العسر الكلي', 'قياس العسر الكلي للماء', 'كيميائية', 'mg/L as CaCO3', NULL, NULL, 1),
(10, 'القلوية', 'قياس القلوية الكلية', 'كيميائية', 'mg/L as CaCO3', NULL, NULL, 1),
(11, 'الكلوريد', 'قياس تركيز الكلوريد', 'كيميائية', 'mg/L', NULL, NULL, 1),
(12, 'الكبريتات', 'قياس تركيز الكبريتات', 'كيميائية', 'mg/L', NULL, NULL, 1),
(13, 'النترات', 'قياس تركيز النترات', 'كيميائية', 'mg/L', NULL, NULL, 1),
(14, 'النتريت', 'قياس تركيز النتريت', 'كيميائية', 'mg/L', NULL, NULL, 1),
(15, 'الأمونيا', 'قياس تركيز الأمونيا', 'كيميائية', 'mg/L', NULL, NULL, 1),
(16, 'الحديد', 'قياس تركيز الحديد', 'كيميائية', 'mg/L', NULL, NULL, 1),
(17, 'المنجنيز', 'قياس تركيز المنجنيز', 'كيميائية', 'mg/L', NULL, NULL, 1),
(18, 'الفلوريد', 'قياس تركيز الفلوريد', 'كيميائية', 'mg/L', NULL, NULL, 1),
(19, 'الكلور المتبقي', 'قياس تركيز الكلور المتبقي', 'كيميائية', 'mg/L', NULL, NULL, 1),
(20, 'البكتيريا القولونية الكلية', 'قياس البكتيريا القولونية الكلية', 'بكتريولوجية', 'CFU/100mL', NULL, NULL, 1),
(21, 'البكتيريا القولونية البرازية', 'قياس البكتيريا القولونية البرازية', 'بكتريولوجية', 'CFU/100mL', NULL, NULL, 1),
(22, 'الإشريكية القولونية', 'قياس بكتيريا الإشريكية القولونية', 'بكتريولوجية', 'CFU/100mL', NULL, NULL, 1),
(23, 'العدد الكلي للبكتيريا', 'قياس العدد الكلي للبكتيريا', 'بكتريولوجية', 'CFU/mL', NULL, NULL, 1);

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` varchar(50) DEFAULT NULL,
  `active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password_hash`, `role`, `active`, `created_at`) VALUES
(1, 'أحمد محمد', 'ahmed@lab.com', '', 'محلل', 1, '2025-08-05 01:55:10'),
(2, 'فاطمة علي', 'fatima@lab.com', '', 'محلل', 1, '2025-08-05 01:55:10'),
(3, 'محمد حسن', 'mohamed@lab.com', '', 'فني', 1, '2025-08-05 01:55:10');

-- --------------------------------------------------------

--
-- بنية الجدول `water_types`
--

CREATE TABLE `water_types` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `sample_type_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `water_types`
--

INSERT INTO `water_types` (`id`, `name`, `description`, `sample_type_id`) VALUES
(1, 'مياه الحنفية', 'مياه الشرب من الحنفية', NULL),
(2, 'مياه معبأة', 'مياه الشرب المعبأة', NULL),
(3, 'مياه الآبار', 'مياه الآبار الجوفية', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `chemicals`
--
ALTER TABLE `chemicals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chemical_consumption`
--
ALTER TABLE `chemical_consumption`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chemical_id` (`chemical_id`),
  ADD KEY `used_by` (`used_by`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `results`
--
ALTER TABLE `results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sample_id` (`sample_id`),
  ADD KEY `test_id` (`test_id`),
  ADD KEY `analyst_id` (`analyst_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`role_id`,`permission_id`),
  ADD KEY `permission_id` (`permission_id`);

--
-- Indexes for table `samples`
--
ALTER TABLE `samples`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sample_code` (`sample_code`),
  ADD KEY `sample_type_id` (`sample_type_id`),
  ADD KEY `water_type_id` (`water_type_id`),
  ADD KEY `collected_by` (`collected_by`),
  ADD KEY `analyst_id` (`analyst_id`);

--
-- Indexes for table `sample_types`
--
ALTER TABLE `sample_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `standards`
--
ALTER TABLE `standards`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tests`
--
ALTER TABLE `tests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `water_types`
--
ALTER TABLE `water_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sample_type_id` (`sample_type_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chemicals`
--
ALTER TABLE `chemicals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chemical_consumption`
--
ALTER TABLE `chemical_consumption`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `results`
--
ALTER TABLE `results`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `samples`
--
ALTER TABLE `samples`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sample_types`
--
ALTER TABLE `sample_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `standards`
--
ALTER TABLE `standards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tests`
--
ALTER TABLE `tests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `water_types`
--
ALTER TABLE `water_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- قيود الجداول المُلقاة.
--

--
-- قيود الجداول `audit_log`
--
ALTER TABLE `audit_log`
  ADD CONSTRAINT `audit_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- قيود الجداول `chemical_consumption`
--
ALTER TABLE `chemical_consumption`
  ADD CONSTRAINT `chemical_consumption_ibfk_1` FOREIGN KEY (`chemical_id`) REFERENCES `chemicals` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `chemical_consumption_ibfk_2` FOREIGN KEY (`used_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- قيود الجداول `results`
--
ALTER TABLE `results`
  ADD CONSTRAINT `results_ibfk_1` FOREIGN KEY (`sample_id`) REFERENCES `samples` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `results_ibfk_2` FOREIGN KEY (`test_id`) REFERENCES `tests` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `results_ibfk_3` FOREIGN KEY (`analyst_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- قيود الجداول `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `role_permissions_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_permissions_ibfk_2` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `samples`
--
ALTER TABLE `samples`
  ADD CONSTRAINT `samples_ibfk_1` FOREIGN KEY (`sample_type_id`) REFERENCES `sample_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `samples_ibfk_2` FOREIGN KEY (`water_type_id`) REFERENCES `water_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `samples_ibfk_3` FOREIGN KEY (`collected_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `samples_ibfk_4` FOREIGN KEY (`analyst_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- قيود الجداول `water_types`
--
ALTER TABLE `water_types`
  ADD CONSTRAINT `water_types_ibfk_1` FOREIGN KEY (`sample_type_id`) REFERENCES `sample_types` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
