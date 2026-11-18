-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 15, 2026 at 09:23 AM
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
-- Database: `adfc_onecampus`
--
CREATE DATABASE IF NOT EXISTS `adfc_onecampus` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `adfc_onecampus`;

-- --------------------------------------------------------

--
-- Table structure for table `academic_classes`
--

CREATE TABLE `academic_classes` (
  `class_id` bigint(20) UNSIGNED NOT NULL,
  `class_uid` varchar(40) DEFAULT NULL,
  `program_id` int(10) UNSIGNED DEFAULT NULL,
  `subject_id` int(10) UNSIGNED DEFAULT NULL,
  `period_id` int(10) UNSIGNED DEFAULT NULL,
  `instructor_id` int(10) UNSIGNED DEFAULT NULL,
  `class_code` varchar(60) NOT NULL,
  `section` varchar(60) DEFAULT NULL,
  `year_level` tinyint(3) UNSIGNED DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `academic_classes`
--

INSERT INTO `academic_classes` (`class_id`, `class_uid`, `program_id`, `subject_id`, `period_id`, `instructor_id`, `class_code`, `section`, `year_level`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 2, 4, 1, NULL, 'BA101-BA-2A', 'BA-2A', 2, 'Active', '2026-11-12 09:10:24', '2026-11-12 09:10:24'),
(2, NULL, 3, 5, 1, 1, 'ED101-ED-3B', 'ED-3B', 3, 'Active', '2026-11-12 09:10:24', '2026-11-14 08:01:59'),
(3, NULL, 2, 3, 1, NULL, 'GE101-BA-2A', 'BA-2A', 2, 'Active', '2026-11-12 09:10:24', '2026-11-12 09:10:24'),
(4, NULL, 3, 3, 1, NULL, 'GE101-ED-3B', 'ED-3B', 3, 'Active', '2026-11-12 09:10:24', '2026-11-12 09:10:24'),
(5, NULL, 1, 3, 1, NULL, 'GE101-IT-1A', 'IT-1A', 1, 'Active', '2026-11-12 09:10:24', '2026-11-12 09:10:24'),
(6, NULL, 1, 1, 1, NULL, 'IT101-IT-1A', 'IT-1A', 1, 'Active', '2026-11-12 09:10:24', '2026-11-12 09:10:24'),
(7, NULL, 1, 2, 1, 1, 'IT102-IT-1A', 'IT-1A', 1, 'Active', '2026-11-12 09:10:24', '2026-11-15 08:21:24'),
(8, NULL, 1, 3, 1, NULL, 'GE101-IT-2B', 'IT-2B', 2, 'Active', '2026-11-12 10:01:58', '2026-11-12 10:01:58'),
(9, NULL, 1, 1, 1, NULL, 'IT101-IT-2B', 'IT-2B', 2, 'Active', '2026-11-12 10:01:58', '2026-11-12 10:01:58'),
(11, NULL, 2, 4, 1, 1, 'BA101-BA-1B', 'BA-1B', 1, 'Active', '2026-11-14 08:00:53', '2026-11-14 08:00:53'),
(12, NULL, 2, 5, 1, 1, 'ED101-BA-1B', 'BA-1B', 1, 'Active', '2026-11-14 08:01:27', '2026-11-14 08:01:27');

-- --------------------------------------------------------

--
-- Table structure for table `academic_periods`
--

CREATE TABLE `academic_periods` (
  `period_id` int(10) UNSIGNED NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `semester` enum('1st','2nd','Summer') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `starts_on` date DEFAULT NULL,
  `ends_on` date DEFAULT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `academic_periods`
--

INSERT INTO `academic_periods` (`period_id`, `academic_year`, `semester`, `created_at`, `starts_on`, `ends_on`, `is_current`) VALUES
(1, '2026-2027', '1st', '2026-11-12 06:47:58', NULL, NULL, 0),
(2, '2026-2027', '2nd', '2026-11-12 06:47:58', NULL, NULL, 0),
(3, '2025-2026', '2nd', '2026-11-12 06:47:58', NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `access_permissions`
--

CREATE TABLE `access_permissions` (
  `permission_id` int(10) UNSIGNED NOT NULL,
  `permission_code` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `access_permissions`
--

INSERT INTO `access_permissions` (`permission_id`, `permission_code`, `description`, `is_active`) VALUES
(1, 'FE_VIEW_DASHBOARD', 'View the Faculty Evaluation dashboard.', 1),
(2, 'FE_MASTER_READ', 'Read permitted academic master data within Faculty Evaluation.', 1),
(3, 'FE_GRADE_READINESS_VIEW', 'View grade publication readiness for the permitted academic scope.', 1),
(4, 'FE_SCHEDULE_VIEW', 'View evaluation schedules within the permitted academic scope.', 1),
(5, 'FE_SCHEDULE_MANAGE_DEPARTMENT', 'Create and manage department-wide evaluation schedules.', 1),
(6, 'FE_SCHEDULE_MANAGE_PROGRAM', 'Create and manage program-specific evaluation schedules within the assigned department.', 1),
(7, 'FE_QUESTION_MANAGE', 'Create and manage questions for schedules within the permitted scope.', 1),
(8, 'FE_SCHEDULE_OPEN_CLOSE', 'Open or close evaluation schedules after grade readiness checks.', 1),
(9, 'FE_INSTRUCTOR_GRADE_VIEW', 'View assigned teaching duties and final-grade publication status.', 1),
(10, 'FE_STUDENT_ACCESS', 'Access student-specific Faculty Evaluation features.', 1),
(11, 'FE_STUDENT_GRADE_VIEW', 'View the signed-in student published semester grades.', 1),
(12, 'FE_FACULTY_EVALUATE', 'Submit anonymous evaluations for eligible instructors and subjects.', 1),
(13, 'FE_STUDENT_PROFILE_MANAGE', 'Update permitted student profile fields in OneCampus.', 1),
(14, 'FE_REPORT_GENERATE', 'Generate aggregate reports for closed evaluation schedules in the permitted scope.', 1),
(15, 'FE_REPORT_VIEW', 'View released aggregate Faculty Evaluation reports within the permitted scope.', 1),
(16, 'FE_REPORT_APPROVE_RELEASE', 'Approve, withhold, and release Faculty Evaluation reports.', 1),
(17, 'FE_REPORT_VIEW_OWN', 'View released reports for the instructor own teaching assignments.', 1),
(18, 'FE_ANNOUNCEMENTS_VIEW', 'View published OneCampus announcements relevant to the account.', 1),
(19, 'FE_ANNOUNCEMENT_MANAGE', 'Manage Faculty Evaluation announcements where supported by the connected OneCampus module.', 1),
(20, 'FE_AUDIT_VIEW', 'View Faculty Evaluation subsystem audit events.', 1),
(21, 'FE_ACCOUNT_ROLE_MANAGE', 'Assign or remove Faculty Evaluation subsystem roles for eligible existing OneCampus accounts.', 1),
(22, 'FE_MFA_ACCESS', 'Use TOTP multi-factor authentication enrollment and verification.', 1);

-- --------------------------------------------------------

--
-- Table structure for table `access_roles`
--

CREATE TABLE `access_roles` (
  `role_id` int(10) UNSIGNED NOT NULL,
  `role_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `access_roles`
--

INSERT INTO `access_roles` (`role_id`, `role_name`, `description`, `is_active`) VALUES
(1, 'Administrator', 'ADFC OneCampus role; access is scoped through user_access_roles.module_code', 1),
(2, 'EventTrack Administrator', 'EventTrack: manage representatives, course representatives, device requests, settings and audit', 1),
(3, 'EventTrack Representative', 'EventTrack: create and run events for the assigned courses', 1),
(4, 'Readmission Evaluator', 'Can review and verify readmission applications.', 1),
(5, 'Readmission Decision Authority', 'Can approve or deny readmission applications.', 1),
(14, 'Instructor', 'Grade kiosk role', 1),
(101, 'Applicant', 'ETEEAP applicant', 1),
(102, 'Coordinator', 'ETEEAP coordinator', 1),
(103, 'Assessor', 'ETEEAP assessor', 1),
(104, 'Finance', 'Finance personnel', 1),
(105, 'Academic Head', 'Academic head', 1),
(106, 'Registrar', 'Registrar personnel', 1),
(107, 'Cashier', 'Billing or kiosk cashier', 1),
(108, 'Student', 'Student account', 1),
(109, 'Evaluator', 'Grade kiosk evaluator', 1),
(110, 'ID Card Staff', 'ID-card staff member', 1),
(111, 'Librarian', 'Library Management System: circulation desk and catalog', 1),
(112, 'Security Guard', 'Visitor Management System: gate check-in and check-out', 1),
(113, 'Checkpoint Officer', 'Visitor Management System: checkpoint QR scanning', 1),
(114, 'Visitor Host', 'Visitor Management System: faculty or staff that visitors come to see', 1),
(115, 'Teacher', 'Faculty role (used by the Visitor Management System as a host)', 1),
(116, 'Substitute Teacher', 'Faculty role (used by the Visitor Management System as a host)', 1),
(117, 'Professor', 'Faculty role (used by the Visitor Management System as a host)', 1),
(118, 'Department Head', 'Faculty role (used by the Visitor Management System as a host)', 1),
(119, 'Staff', 'Campus staff (used by the Visitor Management System as a host)', 1),
(120, 'FE System Administrator', 'Full administration of the Faculty Evaluation subsystem.', 1),
(121, 'FE Department Head', 'Department-scoped Faculty Evaluation management and program schedules.', 1),
(122, 'FE Instructor', 'Instructor access to own assigned classes, grade publication status, and permitted reports.', 1),
(123, 'FE Student', 'Student access to own published grades and eligible anonymous faculty evaluations.', 1),
(127, 'Attendance Super Administrator', 'Attendance: security monitoring, activity log and backups of the attendance data', 1),
(128, 'Queue Staff', 'QueueSmart: serves the queue at a window of one office', 1),
(129, 'Queue Kiosk', 'QueueSmart: ticket kiosk account (issues queue numbers only)', 1),
(130, 'Guidance Counselor', 'Guidance Office counselor (module_code guidance) - given in Employee Management', 1),
(131, 'Registrar Staff', 'Document Tracking: receive, verify, route, prepare and release requested documents', 1);

-- --------------------------------------------------------

--
-- Table structure for table `access_role_permissions`
--

CREATE TABLE `access_role_permissions` (
  `role_id` int(10) UNSIGNED NOT NULL,
  `permission_id` int(10) UNSIGNED NOT NULL,
  `assigned_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `access_role_permissions`
--

INSERT INTO `access_role_permissions` (`role_id`, `permission_id`, `assigned_at`) VALUES
(120, 1, '2026-11-14 12:51:34'),
(120, 2, '2026-11-14 12:51:34'),
(120, 3, '2026-11-14 12:51:34'),
(120, 4, '2026-11-14 12:51:34'),
(120, 5, '2026-11-14 12:51:34'),
(120, 7, '2026-11-14 12:51:34'),
(120, 8, '2026-11-14 12:51:34'),
(120, 14, '2026-11-14 12:51:34'),
(120, 15, '2026-11-14 12:51:34'),
(120, 16, '2026-11-14 12:51:34'),
(120, 18, '2026-11-14 12:51:34'),
(120, 19, '2026-11-14 12:51:34'),
(120, 20, '2026-11-14 12:51:34'),
(120, 21, '2026-11-14 12:51:34'),
(120, 22, '2026-11-14 12:51:34'),
(121, 1, '2026-11-14 12:51:34'),
(121, 2, '2026-11-14 12:51:34'),
(121, 3, '2026-11-14 12:51:34'),
(121, 4, '2026-11-14 12:51:34'),
(121, 6, '2026-11-14 12:51:34'),
(121, 7, '2026-11-14 12:51:34'),
(121, 8, '2026-11-14 12:51:34'),
(121, 14, '2026-11-14 12:51:34'),
(121, 15, '2026-11-14 12:51:34'),
(121, 18, '2026-11-14 12:51:34'),
(121, 20, '2026-11-14 12:51:34'),
(121, 22, '2026-11-14 12:51:34'),
(122, 1, '2026-11-14 12:51:34'),
(122, 2, '2026-11-14 12:51:34'),
(122, 3, '2026-11-14 12:51:34'),
(122, 4, '2026-11-14 12:51:34'),
(122, 9, '2026-11-14 12:51:34'),
(122, 17, '2026-11-14 12:51:34'),
(122, 18, '2026-11-14 12:51:34'),
(123, 1, '2026-11-14 12:51:34'),
(123, 10, '2026-11-14 12:51:34'),
(123, 11, '2026-11-14 12:51:34'),
(123, 12, '2026-11-14 12:51:34'),
(123, 13, '2026-11-14 12:51:34'),
(123, 18, '2026-11-14 12:51:34');

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `module_code` varchar(40) NOT NULL DEFAULT 'enrollment',
  `details_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details_json`)),
  `old_values_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`old_values_json`)),
  `new_values_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`new_values_json`)),
  `log_id` bigint(20) UNSIGNED NOT NULL,
  `admin_user_id` int(10) UNSIGNED DEFAULT NULL,
  `action` varchar(60) NOT NULL,
  `record_type` varchar(60) DEFAULT NULL,
  `record_id` int(10) UNSIGNED DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `legacy_source` varchar(75) DEFAULT NULL,
  `legacy_event_id` bigint(20) UNSIGNED DEFAULT NULL,
  `details_text` longtext DEFAULT NULL,
  `actor_role` varchar(40) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`module_code`, `details_json`, `old_values_json`, `new_values_json`, `log_id`, `admin_user_id`, `action`, `record_type`, `record_id`, `description`, `ip_address`, `created_at`, `legacy_source`, `legacy_event_id`, `details_text`, `actor_role`, `user_agent`) VALUES
('enrollment', NULL, NULL, NULL, 1, 1, 'Login', 'admin_users', 1, NULL, '192.168.109.141', '2026-11-12 06:48:17', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 2, 1, 'Logout', 'admin_users', 1, NULL, '192.168.109.141', '2026-11-12 06:48:21', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 3, 1, 'Login', 'admin_users', 1, NULL, '192.168.109.198', '2026-11-12 08:52:14', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 4, NULL, 'login_failed', 'login', NULL, '857120bf0b53cddd683c954cb092e8dd267ca93e', '::1', '2026-11-12 09:01:12', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 5, NULL, 'login_failed', 'login', NULL, '857120bf0b53cddd683c954cb092e8dd267ca93e', '::1', '2026-11-12 09:01:12', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 6, NULL, 'login_failed', 'login', NULL, '857120bf0b53cddd683c954cb092e8dd267ca93e', '::1', '2026-11-12 09:01:12', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 7, NULL, 'login_failed', 'login', NULL, '857120bf0b53cddd683c954cb092e8dd267ca93e', '::1', '2026-11-12 09:01:12', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 8, NULL, 'login_failed', 'login', NULL, '857120bf0b53cddd683c954cb092e8dd267ca93e', '::1', '2026-11-12 09:01:12', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 9, NULL, 'login_failed', 'login', NULL, '8ee65bded83343f3a8c881a655c7003511b88217', '::1', '2026-11-12 09:09:57', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 10, NULL, 'login_failed', 'login', NULL, '8ee65bded83343f3a8c881a655c7003511b88217', '::1', '2026-11-12 09:10:01', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 11, 1, 'login', 'staff', NULL, 'Staff login (admin)', '192.168.109.198', '2026-11-12 09:10:10', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 12, NULL, 'login_failed', 'login', NULL, '8ee65bded83343f3a8c881a655c7003511b88217', '::1', '2026-11-12 09:10:17', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 13, NULL, 'login_failed', 'login', NULL, '8ee65bded83343f3a8c881a655c7003511b88217', '::1', '2026-11-12 09:10:19', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 14, NULL, 'login_failed', 'login', NULL, '8ee65bded83343f3a8c881a655c7003511b88217', '::1', '2026-11-12 09:10:20', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 15, NULL, 'login_failed', 'login', NULL, '0b2572024fb85d5b64f1d59df6af1d92f1b3e526', '::1', '2026-11-12 09:11:14', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 16, NULL, 'login_failed', 'login', NULL, '0b2572024fb85d5b64f1d59df6af1d92f1b3e526', '::1', '2026-11-12 09:11:16', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 17, NULL, 'login_failed', 'login', NULL, '0b2572024fb85d5b64f1d59df6af1d92f1b3e526', '::1', '2026-11-12 09:11:16', NULL, NULL, NULL, NULL, NULL),
('readmission', NULL, NULL, NULL, 18, NULL, 'login_failed', 'login', NULL, '0b2572024fb85d5b64f1d59df6af1d92f1b3e526', '::1', '2026-11-12 09:17:38', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 19, 1, 'logout', 'staff', NULL, 'Signed out', '192.168.109.198', '2026-11-12 09:27:33', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 26, 1, 'Review pre-enrollment', 'pre_enrollments', 6, 'Cleared', '192.168.109.198', '2026-11-12 09:36:30', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 27, 1, 'Save official enrollment', 'enrollments', 4, 'Pre-Enrollment / Confirmed', '192.168.109.198', '2026-11-12 09:37:16', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 28, 1, 'Save official enrollment', 'enrollments', 2, 'Pre-Enrollment / Confirmed', '192.168.109.198', '2026-11-12 09:38:09', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 29, 1, 'Export report', 'report_exports', 1, 'PDF (4 rows)', '192.168.109.198', '2026-11-12 09:38:31', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"evaluator\",\"actor_name\":\"Allen\"}', NULL, NULL, 32, NULL, 'logout', 'staff', 4, 'Signed out', '192.168.109.198', '2026-11-12 09:49:25', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 33, NULL, 'login_failed', 'login', NULL, 'evaluator', '192.168.109.198', '2026-11-12 09:49:51', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 34, NULL, 'login_reset', 'login', NULL, 'evaluator', '192.168.109.198', '2026-11-12 09:50:08', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"evaluator\",\"actor_name\":\"Allen\"}', NULL, NULL, 36, NULL, 'login', 'staff', 4, 'Staff login (evaluator)', '192.168.109.198', '2026-11-12 09:50:08', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"evaluator\",\"actor_name\":\"Allen\"}', NULL, NULL, 38, NULL, 'honors_view', 'staff', 4, 'Opened the Latin honors page', '192.168.109.198', '2026-11-12 09:50:36', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"evaluator\",\"actor_name\":\"Allen\"}', NULL, NULL, 40, NULL, 'logout', 'staff', 4, 'Signed out', '192.168.109.222', '2026-11-12 09:51:37', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 41, 1, 'login', 'staff', NULL, 'Staff login (admin)', '192.168.109.222', '2026-11-12 09:53:43', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 42, 1, 'user_reset', 'staff', NULL, 'Reset a staff password', '192.168.109.222', '2026-11-12 09:54:17', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 43, 1, 'logout', 'staff', NULL, 'Signed out', '192.168.109.222', '2026-11-12 09:54:31', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 44, NULL, 'login_failed', 'login', NULL, 'rivas', '192.168.109.222', '2026-11-12 09:54:43', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 45, NULL, 'login_failed', 'login', NULL, 'rivas', '192.168.109.222', '2026-11-12 09:54:52', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 46, 1, 'login', 'staff', NULL, 'Staff login (admin)', '192.168.109.222', '2026-11-12 09:55:08', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 47, 1, 'user_reset', 'staff', NULL, 'Reset a staff password', '192.168.109.222', '2026-11-12 09:55:42', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 48, 1, 'logout', 'staff', NULL, 'Signed out', '192.168.109.222', '2026-11-12 09:55:59', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 49, NULL, 'login_failed', 'login', NULL, 'rivas', '192.168.109.222', '2026-11-12 09:56:15', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 50, NULL, 'login_failed', 'login', NULL, 'instructor1', '192.168.109.222', '2026-11-12 09:56:32', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 51, NULL, 'login_failed', 'login', NULL, 'instructor1', '192.168.109.222', '2026-11-12 09:56:42', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 52, 1, 'login', 'staff', NULL, 'Staff login (admin)', '192.168.109.222', '2026-11-12 09:58:17', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 53, 1, 'user_add', 'staff', NULL, 'Added instructor Ahron', '192.168.109.222', '2026-11-12 09:59:12', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 54, 1, 'logout', 'staff', NULL, 'Signed out', '192.168.109.222', '2026-11-12 09:59:25', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 55, NULL, 'login_failed', 'login', NULL, 'ahron', '192.168.109.222', '2026-11-12 09:59:39', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 56, NULL, 'login_failed', 'login', NULL, 'admin', '192.168.109.222', '2026-11-12 09:59:58', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 57, NULL, 'login_reset', 'login', NULL, 'admin', '192.168.109.222', '2026-11-12 10:00:10', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 58, 1, 'login', 'staff', NULL, 'Staff login (admin)', '192.168.109.222', '2026-11-12 10:00:10', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 59, 1, 'logout', 'staff', NULL, 'Signed out', '192.168.109.222', '2026-11-12 10:01:05', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 60, NULL, 'login_failed', 'login', NULL, 'rivas', '192.168.109.222', '2026-11-12 10:01:16', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 61, 1, 'login', 'staff', NULL, 'Staff login (admin)', '192.168.109.222', '2026-11-12 10:01:36', NULL, NULL, NULL, NULL, NULL),
('maintenance', '{\"record_key\":\"4\",\"details\":\"User signed in.\",\"actor_employee_id\":\"ADM-9912558F6CF9\"}', NULL, NULL, 62, 4, 'Login', 'users', 4, 'User signed in.', '::1', '2026-11-12 10:03:08', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 63, 1, 'Logout', 'admin_users', 1, NULL, '192.168.109.198', '2026-11-12 10:06:47', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 64, 1, 'Login', 'admin_users', 1, NULL, '192.168.109.198', '2026-11-12 10:06:55', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 65, 1, 'logout', 'staff', NULL, 'Signed out', '192.168.109.222', '2026-11-12 10:11:36', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 66, NULL, 'login_failed', 'login', NULL, 'ahron', '192.168.109.222', '2026-11-12 10:11:51', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 67, 1, 'login', 'staff', NULL, 'Staff login (admin)', '192.168.109.222', '2026-11-12 10:12:02', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 68, 1, 'user_remove', 'staff', NULL, 'Removed kiosk access of user 3', '192.168.109.222', '2026-11-12 10:12:16', NULL, NULL, NULL, NULL, NULL),
('billing', NULL, NULL, NULL, 69, 300001, 'Signed in', 'billing', 1, 'Signed in', NULL, '2026-11-12 09:48:31', 'audit_log', 1, 'Signed in', NULL, NULL),
('billing', NULL, NULL, NULL, 70, 300001, 'Signed out', 'billing', 2, 'Signed out', NULL, '2026-11-12 09:48:36', 'audit_log', 2, 'Signed out', NULL, NULL),
('billing', NULL, NULL, NULL, 71, 300001, 'Signed in', 'billing', 3, 'Signed in', NULL, '2026-11-12 09:49:12', 'audit_log', 3, 'Signed in', NULL, NULL),
('billing', NULL, NULL, NULL, 72, 300001, 'Signed out', 'billing', 4, 'Signed out', NULL, '2026-11-12 09:50:11', 'audit_log', 4, 'Signed out', NULL, NULL),
('billing', NULL, NULL, NULL, 73, 300001, 'Signed in', 'billing', 5, 'Signed in', NULL, '2026-11-12 09:50:27', 'audit_log', 5, 'Signed in', NULL, NULL),
('billing', NULL, NULL, NULL, 74, 300001, 'Signed in', 'billing', 6, 'Signed in', NULL, '2026-11-12 10:04:29', 'audit_log', 6, 'Signed in', NULL, NULL),
('billing', NULL, NULL, NULL, 75, 300001, 'Signed in', 'billing', 7, 'Signed in', NULL, '2026-11-12 10:07:00', 'audit_log', 7, 'Signed in', NULL, NULL),
('billing', NULL, NULL, NULL, 76, 300001, 'Loaded sample fee schedule (13)', 'billing', 8, 'Loaded sample fee schedule (13)', NULL, '2026-11-12 10:07:54', 'audit_log', 8, 'Loaded sample fee schedule (13)', NULL, NULL),
('billing', NULL, NULL, NULL, 77, 300001, 'Reprocessed feed entry for 2026-0019', 'billing', 9, 'Reprocessed feed entry for 2026-0019', NULL, '2026-11-12 10:08:02', 'audit_log', 9, 'Reprocessed feed entry for 2026-0019', NULL, NULL),
('billing', NULL, NULL, NULL, 78, 300001, 'Reprocessed feed entry for 2026-0016', 'billing', 10, 'Reprocessed feed entry for 2026-0016', NULL, '2026-11-12 10:08:04', 'audit_log', 10, 'Reprocessed feed entry for 2026-0016', NULL, NULL),
('billing', NULL, NULL, NULL, 79, 300001, 'Reprocessed feed entry for 2026-0015', 'billing', 11, 'Reprocessed feed entry for 2026-0015', NULL, '2026-11-12 10:08:06', 'audit_log', 11, 'Reprocessed feed entry for 2026-0015', NULL, NULL),
('billing', NULL, NULL, NULL, 80, 300001, 'Reprocessed feed entry for 2026-0014', 'billing', 12, 'Reprocessed feed entry for 2026-0014', NULL, '2026-11-12 10:08:07', 'audit_log', 12, 'Reprocessed feed entry for 2026-0014', NULL, NULL),
('billing', NULL, NULL, NULL, 81, 300001, 'Received enrollment 2026-0014 (enrolled), 0 bill(s)', 'billing', 13, 'Received enrollment 2026-0014 (enrolled), 0 bill(s)', NULL, '2026-11-12 10:08:09', 'audit_log', 13, 'Received enrollment 2026-0014 (enrolled), 0 bill(s)', NULL, NULL),
('billing', NULL, NULL, NULL, 82, 300001, 'Received enrollment 2026-0015 (enrolled), 0 bill(s)', 'billing', 14, 'Received enrollment 2026-0015 (enrolled), 0 bill(s)', NULL, '2026-11-12 10:08:09', 'audit_log', 14, 'Received enrollment 2026-0015 (enrolled), 0 bill(s)', NULL, NULL),
('billing', NULL, NULL, NULL, 83, 300001, 'Received enrollment 2026-0016 (enrolled), 0 bill(s)', 'billing', 15, 'Received enrollment 2026-0016 (enrolled), 0 bill(s)', NULL, '2026-11-12 10:08:09', 'audit_log', 15, 'Received enrollment 2026-0016 (enrolled), 0 bill(s)', NULL, NULL),
('billing', NULL, NULL, NULL, 84, 300001, 'Received enrollment 2026-0019 (enrolled), 0 bill(s)', 'billing', 16, 'Received enrollment 2026-0019 (enrolled), 0 bill(s)', NULL, '2026-11-12 10:08:09', 'audit_log', 16, 'Received enrollment 2026-0019 (enrolled), 0 bill(s)', NULL, NULL),
('billing', NULL, NULL, NULL, 85, 300014, 'Signed in (student number)', 'billing', 17, 'Signed in (student number)', NULL, '2026-11-12 10:09:33', 'audit_log', 17, 'Signed in (student number)', NULL, NULL),
('billing', NULL, NULL, NULL, 86, 300014, 'Signed out', 'billing', 18, 'Signed out', NULL, '2026-11-12 10:10:07', 'audit_log', 18, 'Signed out', NULL, NULL),
('billing', NULL, NULL, NULL, 87, 300001, 'Signed in', 'billing', 19, 'Signed in', NULL, '2026-11-12 10:10:16', 'audit_log', 19, 'Signed in', NULL, NULL),
('billing', NULL, NULL, NULL, 88, 300001, 'Automatic billing of all students on', 'billing', 20, 'Automatic billing of all students on', NULL, '2026-11-12 10:11:09', 'audit_log', 20, 'Automatic billing of all students on', NULL, NULL),
('eteeap', NULL, NULL, NULL, 100, 100001, 'register', 'eteeap_application', 1, 'Applicant account created', NULL, '2026-10-16 04:57:33', 'audit_logs', 1, 'Applicant account created', NULL, NULL),
('eteeap', NULL, NULL, NULL, 101, 100001, 'application.saved', 'eteeap_application', 1, 'Personal information updated', NULL, '2026-10-16 06:44:53', 'audit_logs', 2, 'Personal information updated', NULL, NULL),
('eteeap', NULL, NULL, NULL, 102, 100001, 'file.uploaded', 'eteeap_application', 1, 'document: Transcript of Records', NULL, '2026-10-16 06:45:03', 'audit_logs', 3, 'document: Transcript of Records', NULL, NULL),
('eteeap', NULL, NULL, NULL, 103, 100001, 'file.uploaded', 'eteeap_application', 1, 'document: Employment Certificate', NULL, '2026-10-16 06:45:10', 'audit_logs', 4, 'document: Employment Certificate', NULL, NULL),
('eteeap', NULL, NULL, NULL, 104, 100001, 'file.uploaded', 'eteeap_application', 1, 'document: Training Certificates', NULL, '2026-10-16 06:45:16', 'audit_logs', 5, 'document: Training Certificates', NULL, NULL),
('eteeap', NULL, NULL, NULL, 105, 100001, 'file.uploaded', 'eteeap_application', 1, 'document: Updated Resume', NULL, '2026-10-16 06:45:28', 'audit_logs', 6, 'document: Updated Resume', NULL, NULL),
('eteeap', NULL, NULL, NULL, 106, 100001, 'file.uploaded', 'eteeap_application', 1, 'document: Valid Government ID', NULL, '2026-10-16 06:45:35', 'audit_logs', 7, 'document: Valid Government ID', NULL, NULL),
('eteeap', NULL, NULL, NULL, 107, 100003, 'file.reviewed', 'eteeap_application', 1, 'verified', NULL, '2026-10-16 06:47:12', 'audit_logs', 8, 'verified', NULL, NULL),
('eteeap', NULL, NULL, NULL, 108, 100003, 'file.reviewed', 'eteeap_application', 1, 'verified', NULL, '2026-10-16 06:47:16', 'audit_logs', 9, 'verified', NULL, NULL),
('eteeap', NULL, NULL, NULL, 109, 100003, 'file.reviewed', 'eteeap_application', 1, 'verified', NULL, '2026-10-16 06:47:21', 'audit_logs', 10, 'verified', NULL, NULL),
('eteeap', NULL, NULL, NULL, 110, 100003, 'file.reviewed', 'eteeap_application', 1, 'verified', NULL, '2026-10-16 06:47:26', 'audit_logs', 11, 'verified', NULL, NULL),
('eteeap', NULL, NULL, NULL, 111, 100003, 'file.reviewed', 'eteeap_application', 1, 'revision', NULL, '2026-10-16 06:47:36', 'audit_logs', 12, 'revision', NULL, NULL),
('eteeap', NULL, NULL, NULL, 112, 100001, 'file.uploaded', 'eteeap_application', 1, 'document: Transcript of Records', NULL, '2026-10-16 06:48:34', 'audit_logs', 13, 'document: Transcript of Records', NULL, NULL),
('eteeap', NULL, NULL, NULL, 113, 100003, 'file.reviewed', 'eteeap_application', 1, 'verified', NULL, '2026-10-16 06:48:53', 'audit_logs', 14, 'verified', NULL, NULL),
('eteeap', NULL, NULL, NULL, 114, 100001, 'application.saved', 'eteeap_application', 1, 'Personal information updated', NULL, '2026-10-16 06:51:14', 'audit_logs', 15, 'Personal information updated', NULL, NULL),
('eteeap', NULL, NULL, NULL, 115, 100001, 'education.added', 'eteeap_application', 1, '', NULL, '2026-10-16 06:51:28', 'audit_logs', 16, '', NULL, NULL),
('eteeap', NULL, NULL, NULL, 116, 100001, 'employment.added', 'eteeap_application', 1, '', NULL, '2026-10-16 06:52:05', 'audit_logs', 17, '', NULL, NULL),
('eteeap', NULL, NULL, NULL, 117, 100001, 'application.submitted', 'eteeap_application', 1, '', NULL, '2026-10-16 06:52:18', 'audit_logs', 18, '', NULL, NULL),
('eteeap', NULL, NULL, NULL, 118, 100003, 'file.reviewed', 'eteeap_application', 1, 'verified', NULL, '2026-10-16 06:52:33', 'audit_logs', 19, 'verified', NULL, NULL),
('eteeap', NULL, NULL, NULL, 119, 100001, 'message.sent', 'eteeap_application', 1, 'Channel: coordinator', NULL, '2026-10-16 06:53:16', 'audit_logs', 20, 'Channel: coordinator', NULL, NULL),
('eteeap', NULL, NULL, NULL, 120, 100001, 'message.sent', 'eteeap_application', 1, 'Channel: assessor', NULL, '2026-10-16 06:53:23', 'audit_logs', 21, 'Channel: assessor', NULL, NULL),
('eteeap', NULL, NULL, NULL, 121, 100003, 'status.changed', 'eteeap_application', 1, 'assessment', NULL, '2026-10-16 06:53:44', 'audit_logs', 22, 'assessment', NULL, NULL),
('eteeap', NULL, NULL, NULL, 122, 100004, 'evaluation.submitted', 'eteeap_application', 1, '', NULL, '2026-10-16 06:54:37', 'audit_logs', 23, '', NULL, NULL),
('eteeap', NULL, NULL, NULL, 123, 100004, 'credit.recommended', 'eteeap_application', 1, 'ITP 001', NULL, '2026-10-16 06:54:54', 'audit_logs', 24, 'ITP 001', NULL, NULL),
('eteeap', NULL, NULL, NULL, 124, 100004, 'grade.saved', 'eteeap_application', 1, 'ITP 001 (published)', NULL, '2026-10-16 06:55:13', 'audit_logs', 25, 'ITP 001 (published)', NULL, NULL),
('eteeap', NULL, NULL, NULL, 125, 100003, 'credit.decided', 'eteeap_application', 1, 'approved: ITP 001', NULL, '2026-10-16 06:56:19', 'audit_logs', 26, 'approved: ITP 001', NULL, NULL),
('eteeap', NULL, NULL, NULL, 126, 100003, 'assessment.assigned', 'eteeap_application', 1, 'Assigned assessor #4; 2026-10-29 10:14', NULL, '2026-10-28 12:14:56', 'audit_logs', 27, 'Assigned assessor #4; 2026-10-29 10:14', NULL, NULL),
('eteeap', NULL, NULL, NULL, 127, 100001, 'additional_form_submit', 'eteeap_application', 1, 'pla record 1', NULL, '2026-10-28 14:17:21', 'audit_logs', 28, 'pla record 1', NULL, NULL),
('eteeap', NULL, NULL, NULL, 128, 100001, 'additional_form_submit', 'eteeap_application', 1, 'pla record 2', NULL, '2026-10-28 15:13:58', 'audit_logs', 29, 'pla record 2', NULL, NULL),
('eteeap', NULL, NULL, NULL, 129, 100005, 'register', 'eteeap_application', 2, 'Applicant account created', NULL, '2026-11-10 20:25:28', 'audit_logs', 30, 'Applicant account created', NULL, NULL),
('eteeap', NULL, NULL, NULL, 130, 100002, 'user.role.changed', 'eteeap_application', NULL, 'User 5 → finance', NULL, '2026-11-10 20:27:30', 'audit_logs', 31, 'User 5 → finance', NULL, NULL),
('eteeap', NULL, NULL, NULL, 131, 100006, 'register', 'eteeap_application', 3, 'Applicant account created', NULL, '2026-11-10 20:28:43', 'audit_logs', 32, 'Applicant account created', NULL, NULL),
('eteeap', NULL, NULL, NULL, 132, 100002, 'user.role.changed', 'eteeap_application', NULL, 'User 6 → academic_head', NULL, '2026-11-10 20:29:15', 'audit_logs', 33, 'User 6 → academic_head', NULL, NULL),
('eteeap', NULL, NULL, NULL, 133, 100007, 'register', 'eteeap_application', 4, 'Applicant account created', NULL, '2026-11-10 20:30:54', 'audit_logs', 34, 'Applicant account created', NULL, NULL),
('eteeap', NULL, NULL, NULL, 134, 100002, 'user.role.changed', 'eteeap_application', NULL, 'User 7 → registrar', NULL, '2026-11-10 20:31:17', 'audit_logs', 35, 'User 7 → registrar', NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 163, NULL, 'setup', 'kiosk', NULL, 'Grade kiosk tables added to the OneCampus database', '', '2026-11-12 16:05:33', 'kiosk_audit_log', 1, 'Grade kiosk tables added to the OneCampus database', 'system', NULL),
('enrollment', NULL, NULL, NULL, 164, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 04:16:33', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 165, 1, 'Save program', 'programs', 7, NULL, '::1', '2026-11-14 04:17:10', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 166, 1, 'Logout', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 04:24:59', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 167, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 04:25:08', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 168, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '192.168.1.79', '2026-11-14 04:25:37', NULL, NULL, NULL, NULL, NULL),
('billing', NULL, NULL, NULL, 169, 300001, 'Signed in', 'billing', NULL, 'Signed in', '::1', '2026-11-14 04:34:41', NULL, NULL, 'Signed in', 'admin', NULL),
('billing', NULL, NULL, NULL, 170, 300001, 'Signed out', 'billing', NULL, 'Signed out', '::1', '2026-11-14 04:35:51', NULL, NULL, 'Signed out', 'admin', NULL),
('billing', NULL, NULL, NULL, 171, 300013, 'Signed in (student number)', 'billing', NULL, 'Signed in (student number)', '::1', '2026-11-14 04:36:02', NULL, NULL, 'Signed in (student number)', 'student', NULL),
('billing', NULL, NULL, NULL, 172, 300013, 'Started online payment ADFC-A6F30CB0 6,250.00', 'billing', NULL, 'Started online payment ADFC-A6F30CB0 6,250.00', '::1', '2026-11-14 04:36:13', NULL, NULL, 'Started online payment ADFC-A6F30CB0 6,250.00', 'student', NULL),
('billing', NULL, NULL, NULL, 173, 300013, 'Submitted payment request 6250 via GCash', 'billing', NULL, 'Submitted payment request 6250 via GCash', '::1', '2026-11-14 04:36:43', NULL, NULL, 'Submitted payment request 6250 via GCash', 'student', NULL),
('billing', NULL, NULL, NULL, 174, 300013, 'Signed out', 'billing', NULL, 'Signed out', '::1', '2026-11-14 04:36:48', NULL, NULL, 'Signed out', 'student', NULL),
('billing', NULL, NULL, NULL, 175, 300001, 'Signed in', 'billing', NULL, 'Signed in', '::1', '2026-11-14 04:37:34', NULL, NULL, 'Signed in', 'admin', NULL),
('billing', NULL, NULL, NULL, 176, 300001, 'Approved payment request #1 6250.00', 'billing', NULL, 'Approved payment request #1 6250.00', '::1', '2026-11-14 04:37:48', NULL, NULL, 'Approved payment request #1 6250.00', 'admin', NULL),
('billing', NULL, NULL, NULL, 177, 300001, 'Saved user cashier', 'billing', NULL, 'Saved user cashier', '::1', '2026-11-14 04:38:22', NULL, NULL, 'Saved user cashier', 'admin', NULL),
('billing', NULL, NULL, NULL, 178, 300001, 'Signed out', 'billing', NULL, 'Signed out', '::1', '2026-11-14 04:38:57', NULL, NULL, 'Signed out', 'admin', NULL),
('billing', NULL, NULL, NULL, 179, 300016, 'Signed in', 'billing', NULL, 'Signed in', '::1', '2026-11-14 04:39:06', NULL, NULL, 'Signed in', 'cashier', NULL),
('gradekiosk', NULL, NULL, NULL, 180, NULL, 'login_failed', 'login', NULL, 'kiosk-1', '192.168.1.79', '2026-11-14 04:42:22', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 181, 200001, 'login', 'staff', NULL, 'Staff login (admin)', '192.168.1.79', '2026-11-14 04:42:28', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 182, 200001, 'logout', 'staff', NULL, 'Signed out', '192.168.1.79', '2026-11-14 04:43:28', NULL, NULL, NULL, NULL, NULL),
('billing', NULL, NULL, NULL, 183, 300016, 'Signed out', 'billing', NULL, 'Signed out', '::1', '2026-11-14 04:44:23', NULL, NULL, 'Signed out', 'cashier', NULL),
('billing', NULL, NULL, NULL, 184, 300013, 'Signed in (student number)', 'billing', NULL, 'Signed in (student number)', '::1', '2026-11-14 04:44:49', NULL, NULL, 'Signed in (student number)', 'student', NULL),
('gradekiosk', '{\"actor_type\":\"system\",\"actor_name\":\"System\"}', NULL, NULL, 185, NULL, 'scan_unpaid', 'system', NULL, 'Kiosk scan, not paid yet: 2026-0016', '192.168.1.79', '2026-11-14 04:57:48', NULL, NULL, NULL, NULL, NULL),
('billing', NULL, NULL, NULL, 186, 300001, 'Signed in', 'billing', NULL, 'Signed in', '192.168.1.79', '2026-11-14 05:00:21', NULL, NULL, 'Signed in', 'admin', NULL),
('billing', NULL, NULL, NULL, 187, 300001, 'Set grade evaluation fee', 'billing', NULL, 'Set grade evaluation fee', '192.168.1.79', '2026-11-14 05:02:47', NULL, NULL, 'Set grade evaluation fee', 'admin', NULL),
('billing', NULL, NULL, NULL, 188, 300001, 'Re-assessed enrollment #3', 'billing', NULL, 'Re-assessed enrollment #3', '192.168.1.79', '2026-11-14 05:03:26', NULL, NULL, 'Re-assessed enrollment #3', 'admin', NULL),
('billing', NULL, NULL, NULL, 189, 300001, 'Billed grade evaluation student #3 300', 'billing', NULL, 'Billed grade evaluation student #3 300', '192.168.1.79', '2026-11-14 05:03:33', NULL, NULL, 'Billed grade evaluation student #3 300', 'admin', NULL),
('billing', NULL, NULL, NULL, 190, 300001, 'Signed out', 'billing', NULL, 'Signed out', '192.168.1.79', '2026-11-14 05:03:37', NULL, NULL, 'Signed out', 'admin', NULL),
('billing', NULL, NULL, NULL, 191, 300013, 'Signed in (student number)', 'billing', NULL, 'Signed in (student number)', '192.168.1.79', '2026-11-14 05:03:48', NULL, NULL, 'Signed in (student number)', 'student', NULL),
('billing', NULL, NULL, NULL, 192, 300013, 'Submitted payment request 300 via GCash', 'billing', NULL, 'Submitted payment request 300 via GCash', '192.168.1.79', '2026-11-14 05:04:10', NULL, NULL, 'Submitted payment request 300 via GCash', 'student', NULL),
('billing', NULL, NULL, NULL, 193, 300013, 'Signed out', 'billing', NULL, 'Signed out', '192.168.1.79', '2026-11-14 05:04:23', NULL, NULL, 'Signed out', 'student', NULL),
('billing', NULL, NULL, NULL, 194, 300016, 'Signed in', 'billing', NULL, 'Signed in', '192.168.1.79', '2026-11-14 05:04:33', NULL, NULL, 'Signed in', 'cashier', NULL),
('billing', NULL, NULL, NULL, 195, 300016, 'Approved payment request #2 300.00', 'billing', NULL, 'Approved payment request #2 300.00', '192.168.1.79', '2026-11-14 05:04:38', NULL, NULL, 'Approved payment request #2 300.00', 'cashier', NULL),
('billing', NULL, NULL, NULL, 196, 300016, 'Signed out', 'billing', NULL, 'Signed out', '192.168.1.79', '2026-11-14 05:04:42', NULL, NULL, 'Signed out', 'cashier', NULL),
('billing', NULL, NULL, NULL, 197, 300013, 'Signed in (student number)', 'billing', NULL, 'Signed in (student number)', '192.168.1.79', '2026-11-14 05:04:51', NULL, NULL, 'Signed in (student number)', 'student', NULL),
('gradekiosk', '{\"actor_type\":\"system\",\"actor_name\":\"System\"}', NULL, NULL, 198, NULL, 'scan_unpaid', 'system', NULL, 'Kiosk scan, not paid yet: 2026-0016', '192.168.1.79', '2026-11-14 05:05:28', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"system\",\"actor_name\":\"System\"}', NULL, NULL, 199, NULL, 'scan_unpaid', 'system', NULL, 'Kiosk scan, not paid yet: 2026-0016', '192.168.1.79', '2026-11-14 05:05:49', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"student\",\"actor_name\":\"Casey Cruz\"}', NULL, NULL, 200, NULL, 'login', 'student', 3, 'Student scanned ID at kiosk', '192.168.1.79', '2026-11-14 05:10:33', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"student\",\"actor_name\":\"Casey Cruz\"}', NULL, NULL, 201, NULL, 'print', 'student', 3, 'Printed grades: 1st Semester, SY 2026-2027', '192.168.1.79', '2026-11-14 05:10:41', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"student\",\"actor_name\":\"Casey Cruz\"}', NULL, NULL, 202, NULL, 'print', 'student', 3, 'Printed grades: 1st Semester, SY 2026-2027', '192.168.1.79', '2026-11-14 05:11:13', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 203, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '192.168.1.79', '2026-11-14 05:12:00', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"student\",\"actor_name\":\"Casey Cruz\"}', NULL, NULL, 204, NULL, 'logout', 'student', 3, 'Signed out', '192.168.1.79', '2026-11-14 05:12:12', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"student\",\"actor_name\":\"Casey Cruz\"}', NULL, NULL, 205, NULL, 'login', 'student', 3, 'Student scanned ID at kiosk', '192.168.1.79', '2026-11-14 05:13:12', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"student\",\"actor_name\":\"Casey Cruz\"}', NULL, NULL, 206, NULL, 'logout', 'student', 3, 'Signed out', '192.168.1.79', '2026-11-14 05:14:12', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 207, 1, 'Logout', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 05:29:15', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 208, NULL, 'CREATE', 'user', 300017, 'EMS local administrator: Created campus account for teacher Rivas', NULL, '2026-11-14 07:36:22', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 209, NULL, 'CREATE', 'instructor', 300017, 'EMS local administrator: Linked faculty profile for campus user #300017', NULL, '2026-11-14 07:36:22', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 210, 200001, 'login', 'staff', NULL, 'Staff login (admin)', '192.168.1.79', '2026-11-14 06:19:53', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 211, NULL, 'login_failed', 'login', NULL, 'scan@192.168.1.94', '192.168.1.94', '2026-11-14 06:21:35', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 212, NULL, 'login_failed', 'login', NULL, 'scan@192.168.1.94', '192.168.1.94', '2026-11-14 06:21:54', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 213, NULL, 'login_failed', 'login', NULL, 'scan@192.168.1.94', '192.168.1.94', '2026-11-14 06:22:09', NULL, NULL, NULL, NULL, NULL),
('scheduling', NULL, NULL, NULL, 214, 300018, 'Login', 'users', 0, 'Signed in to Class Scheduling as Administrator', '192.168.1.79', '2026-11-14 06:24:08', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('enrollment', NULL, NULL, NULL, 215, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '192.168.1.79', '2026-11-14 06:39:22', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 216, 1, 'Logout', 'vw_enrollment_admin_accounts', 1, NULL, '192.168.1.79', '2026-11-14 06:42:12', NULL, NULL, NULL, NULL, NULL),
('scheduling', NULL, NULL, NULL, 217, 300018, 'Login', 'users', 0, 'Signed in to Class Scheduling as Administrator', '192.168.1.79', '2026-11-14 06:44:40', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 218, 300018, 'Login', 'users', 0, 'Signed in to Class Scheduling as Administrator', '192.168.1.56', '2026-11-14 07:02:12', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 219, 300018, 'Login', 'users', 0, 'Signed in to Class Scheduling as Administrator', '192.168.1.56', '2026-11-14 07:03:01', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('enrollment', NULL, NULL, NULL, 220, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '192.168.1.56', '2026-11-14 07:04:29', NULL, NULL, NULL, NULL, NULL),
('scheduling', NULL, NULL, NULL, 221, 300018, 'Logout', 'users', 0, 'Signed out of Class Scheduling', '192.168.1.56', '2026-11-14 07:05:03', NULL, NULL, 'Signed out of Class Scheduling', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 222, 300018, 'Login', 'users', 0, 'Signed in to Class Scheduling as Administrator', '::1', '2026-11-14 07:36:50', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 223, 300018, 'Logout', 'users', 0, 'Signed out of Class Scheduling', '::1', '2026-11-14 07:37:01', NULL, NULL, 'Signed out of Class Scheduling', 'Administrator', NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 224, 200001, 'login', 'staff', NULL, 'Staff login (admin)', '::1', '2026-11-14 07:37:23', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 225, 200001, 'honors_view', 'staff', NULL, 'Opened the Latin honors page', '::1', '2026-11-14 07:37:42', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 226, 200001, 'user_remove', 'staff', NULL, 'Removed kiosk access of user 200003', '::1', '2026-11-14 07:37:52', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 227, 200001, 'logout', 'staff', NULL, 'Signed out', '::1', '2026-11-14 07:38:01', NULL, NULL, NULL, NULL, NULL),
('billing', NULL, NULL, NULL, 228, 300016, 'Signed in', 'billing', NULL, 'Signed in', '::1', '2026-11-14 07:38:21', NULL, NULL, 'Signed in', 'cashier', NULL),
('enrollment', NULL, NULL, NULL, 229, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 07:39:18', NULL, NULL, NULL, NULL, NULL),
('scheduling', NULL, NULL, NULL, 230, 300017, 'Login', 'users', 300017, 'Signed in to Class Scheduling as Faculty', '192.168.1.56', '2026-11-14 07:39:59', NULL, NULL, 'Signed in to Class Scheduling as Faculty', 'Faculty', NULL),
('scheduling', NULL, NULL, NULL, 231, 300017, 'Logout', 'users', 300017, 'Signed out of Class Scheduling', '192.168.1.56', '2026-11-14 07:40:07', NULL, NULL, 'Signed out of Class Scheduling', 'Faculty', NULL),
('billing', NULL, NULL, NULL, 232, 300001, 'Signed in', 'billing', NULL, 'Signed in', '192.168.1.56', '2026-11-14 07:40:23', NULL, NULL, 'Signed in', 'admin', NULL),
('enrollment', NULL, NULL, NULL, 233, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '192.168.1.56', '2026-11-14 07:41:10', NULL, NULL, NULL, NULL, NULL),
('billing', NULL, NULL, NULL, 234, 300001, 'Signed out', 'billing', NULL, 'Signed out', '192.168.1.56', '2026-11-14 07:42:02', NULL, NULL, 'Signed out', 'admin', NULL),
('billing', NULL, NULL, NULL, 235, 300016, 'Signed in', 'billing', NULL, 'Signed in', '192.168.1.56', '2026-11-14 07:45:01', NULL, NULL, 'Signed in', 'cashier', NULL),
('enrollment', NULL, NULL, NULL, 236, 1, 'Logout', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 07:47:31', NULL, NULL, NULL, NULL, NULL),
('scheduling', NULL, NULL, NULL, 237, 300018, 'Login', 'users', 0, 'Signed in to Class Scheduling as Administrator', '::1', '2026-11-14 07:48:04', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('billing', NULL, NULL, NULL, 238, 300016, 'Signed in', 'billing', NULL, 'Signed in', '::1', '2026-11-14 07:49:49', NULL, NULL, 'Signed in', 'cashier', NULL),
('billing', NULL, NULL, NULL, 239, 300016, 'Signed out', 'billing', NULL, 'Signed out', '::1', '2026-11-14 07:50:20', NULL, NULL, 'Signed out', 'cashier', NULL),
('billing', NULL, NULL, NULL, 240, 300001, 'Signed in', 'billing', NULL, 'Signed in', '::1', '2026-11-14 07:50:26', NULL, NULL, 'Signed in', 'admin', NULL),
('scheduling', NULL, NULL, NULL, 241, 300018, 'Login', 'users', 0, 'Signed in to Class Scheduling as Administrator', '::1', '2026-11-14 07:53:37', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 242, 300018, 'Login', 'users', 0, 'Signed in to Class Scheduling as Administrator', '::1', '2026-11-14 07:54:10', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 243, 300018, 'Login', 'users', 0, 'Signed in to Class Scheduling as Administrator', '::1', '2026-11-14 07:56:52', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 244, 300018, 'Logout', 'users', 0, 'Signed out of Class Scheduling', '::1', '2026-11-14 08:00:41', NULL, NULL, 'Signed out of Class Scheduling', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 245, 300018, 'Login', 'users', 0, 'Signed in to Class Scheduling as Administrator', '::1', '2026-11-14 08:00:48', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 246, 300018, 'Create schedule', 'class_meetings', 0, 'Assigned BA101 (BA-1B) to ComLab 1 (Monday 07:30 AM–09:00 AM)', '::1', '2026-11-14 08:00:53', NULL, NULL, 'Assigned BA101 (BA-1B) to ComLab 1 (Monday 07:30 AM–09:00 AM)', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 247, 300018, 'Create schedule', 'class_meetings', 0, 'Assigned BA101 (BA-1B) to ComLab 1 (Tuesday 07:30 AM–09:00 AM)', '::1', '2026-11-14 08:01:27', NULL, NULL, 'Assigned BA101 (BA-1B) to ComLab 1 (Tuesday 07:30 AM–09:00 AM)', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 248, 300018, 'Create schedule', 'class_meetings', 0, 'Assigned ED101 (ED-3B) to ComLab 1 (Wednesday 07:30 AM–09:00 AM)', '::1', '2026-11-14 08:01:59', NULL, NULL, 'Assigned ED101 (ED-3B) to ComLab 1 (Wednesday 07:30 AM–09:00 AM)', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 249, 300018, 'Logout', 'users', 0, 'Signed out of Class Scheduling', '::1', '2026-11-14 08:04:31', NULL, NULL, 'Signed out of Class Scheduling', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 250, 300017, 'Login', 'users', 300017, 'Signed in to Class Scheduling as Faculty', '::1', '2026-11-14 08:04:42', NULL, NULL, 'Signed in to Class Scheduling as Faculty', 'Faculty', NULL),
('billing', NULL, NULL, NULL, 273, 300001, 'Signed out', 'billing', NULL, 'Signed out', '::1', '2026-11-14 08:26:55', NULL, NULL, 'Signed out', 'admin', NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 274, 200001, 'login', 'staff', NULL, 'Staff login (admin)', '::1', '2026-11-14 08:27:16', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 275, 200001, 'honors_view', 'staff', NULL, 'Opened the Latin honors page', '::1', '2026-11-14 08:27:37', NULL, NULL, NULL, NULL, NULL),
('billing', NULL, NULL, NULL, 276, 300001, 'Signed in', 'billing', NULL, 'Signed in', '::1', '2026-11-14 08:30:25', NULL, NULL, 'Signed in', 'admin', NULL),
('billing', NULL, NULL, NULL, 277, 300001, 'Signed out', 'billing', NULL, 'Signed out', '::1', '2026-11-14 08:38:11', NULL, NULL, 'Signed out', 'admin', NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 278, 200001, 'logout', 'staff', NULL, 'Signed out', '::1', '2026-11-14 08:40:08', NULL, NULL, NULL, NULL, NULL),
('billing', NULL, NULL, NULL, 279, 300016, 'Signed in', 'billing', NULL, 'Signed in', '::1', '2026-11-14 08:40:38', NULL, NULL, 'Signed in', 'cashier', NULL),
('billing', NULL, NULL, NULL, 280, 300016, 'Signed out', 'billing', NULL, 'Signed out', '::1', '2026-11-14 08:40:56', NULL, NULL, 'Signed out', 'cashier', NULL),
('gradekiosk', NULL, NULL, NULL, 281, NULL, 'login_failed', 'login', NULL, 'kiosk_3', '::1', '2026-11-14 08:41:55', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 282, NULL, 'login_failed', 'login', NULL, 'kiosk_3', '::1', '2026-11-14 08:41:58', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 283, NULL, 'login_failed', 'login', NULL, 'kiosk_1', '::1', '2026-11-14 08:42:02', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 284, NULL, 'login_failed', 'login', NULL, 'kiosk_1', '::1', '2026-11-14 08:42:04', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 285, NULL, 'login_reset', 'login', NULL, 'kiosk_1', '::1', '2026-11-14 08:42:07', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 286, 200001, 'login', 'staff', NULL, 'Staff login (admin)', '::1', '2026-11-14 08:42:07', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 287, 200001, 'logout', 'staff', NULL, 'Signed out', '::1', '2026-11-14 08:45:39', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 288, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 08:45:54', NULL, NULL, NULL, NULL, NULL),
('scheduling', NULL, NULL, NULL, 289, 300018, 'Login', 'users', 300018, 'Signed in to Class Scheduling as Administrator', '::1', '2026-11-14 08:46:25', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 290, 300018, 'Create schedule', 'class_meetings', 4, 'Assigned BA101 (BA-1B) to ComLab 1 (Monday 04:00 PM–05:30 PM)', '::1', '2026-11-14 08:47:13', NULL, NULL, 'Assigned BA101 (BA-1B) to ComLab 1 (Monday 04:00 PM–05:30 PM)', 'Administrator', NULL),
('library', NULL, NULL, NULL, 299, NULL, 'STAFF_LOGIN_FAILED', 'library', NULL, 'Failed library staff sign-in for \"admin\".', '::1', '2026-11-14 09:14:58', NULL, NULL, 'Failed library staff sign-in for \"admin\".', 'System', NULL),
('library', NULL, NULL, NULL, 300, NULL, 'STAFF_LOGIN_FAILED', 'library', NULL, 'Failed library staff sign-in for \"admin\".', '::1', '2026-11-14 09:16:23', NULL, NULL, 'Failed library staff sign-in for \"admin\".', 'System', NULL),
('library', NULL, NULL, NULL, 301, NULL, 'STAFF_LOGIN_FAILED', 'library', NULL, 'Failed library staff sign-in for \"admin\".', '::1', '2026-11-14 09:16:24', NULL, NULL, 'Failed library staff sign-in for \"admin\".', 'System', NULL),
('library', NULL, NULL, NULL, 302, NULL, 'STAFF_LOGIN_FAILED', 'library', NULL, 'Failed library staff sign-in for \"admin\".', '192.168.1.67', '2026-11-14 09:19:20', NULL, NULL, 'Failed library staff sign-in for \"admin\".', 'System', NULL),
('enrollment', NULL, NULL, NULL, 303, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 11:32:10', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 304, 1, 'Logout', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 11:32:18', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 305, 200001, 'login', 'staff', NULL, 'Staff login (admin)', '::1', '2026-11-14 11:33:39', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 306, 200001, 'logout', 'staff', NULL, 'Signed out', '::1', '2026-11-14 12:00:52', NULL, NULL, NULL, NULL, NULL),
('library', NULL, NULL, NULL, 307, NULL, 'STAFF_LOGIN_FAILED', 'library', NULL, 'Failed library staff sign-in for \"admin\".', '::1', '2026-11-14 12:01:14', NULL, NULL, 'Failed library staff sign-in for \"admin\".', 'System', NULL),
('library', NULL, NULL, NULL, 308, NULL, 'STAFF_LOGIN', 'library', NULL, 'Enrollment Management Admin signed in to the library.', '::1', '2026-11-14 12:01:59', NULL, NULL, 'Enrollment Management Admin signed in to the library.', 'Enrollment Management Admin', NULL),
('library', NULL, NULL, NULL, 309, NULL, 'STAFF_LOGIN', 'library', NULL, 'Enrollment Management Admin signed in to the library.', '::1', '2026-11-14 12:02:11', NULL, NULL, 'Enrollment Management Admin signed in to the library.', 'Enrollment Management Admin', NULL),
('library', NULL, NULL, NULL, 310, NULL, 'STAFF_LOGIN', 'library', NULL, 'Head Librarian signed in to the library.', '::1', '2026-11-14 12:04:50', NULL, NULL, 'Head Librarian signed in to the library.', 'Head Librarian', NULL),
('library', NULL, NULL, NULL, 311, NULL, 'STAFF_LOGIN', 'library', NULL, 'Enrollment Management Admin signed in to the library.', '::1', '2026-11-14 12:04:59', NULL, NULL, 'Enrollment Management Admin signed in to the library.', 'Enrollment Management Admin', NULL),
('vms', '{\"module\":\"Authentication\",\"old\":null,\"new\":{\"role\":\"System_Admin\"}}', NULL, '{\"role\":\"System_Admin\"}', 321, 300025, 'LOGIN_SUCCESS', 'Authentication', 300025, 'Authentication: LOGIN_SUCCESS', '::1', '2026-11-14 12:22:08', NULL, NULL, NULL, 'System_Admin', 'curl/8.23.0'),
('enrollment', NULL, NULL, NULL, 322, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 12:22:34', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 323, 1, 'Logout', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 12:22:36', NULL, NULL, NULL, NULL, NULL),
('vms', '{\"module\":\"Authentication\",\"old\":null,\"new\":{\"reason\":\"Bad password\"}}', NULL, '{\"reason\":\"Bad password\"}', 324, NULL, 'LOGIN_FAILED', 'Authentication', 300025, 'Authentication: LOGIN_FAILED', '::1', '2026-11-14 12:29:51', NULL, NULL, NULL, NULL, 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
('vms', '{\"module\":\"Authentication\",\"old\":null,\"new\":{\"role\":\"System_Admin\"}}', NULL, '{\"role\":\"System_Admin\"}', 325, 300025, 'LOGIN_SUCCESS', 'Authentication', 300025, 'Authentication: LOGIN_SUCCESS', '::1', '2026-11-14 12:29:55', NULL, NULL, NULL, 'System_Admin', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
('library', NULL, NULL, NULL, 326, NULL, 'STAFF_LOGIN', 'library', NULL, 'Enrollment Management Admin signed in to the library.', '::1', '2026-11-14 12:30:31', NULL, NULL, 'Enrollment Management Admin signed in to the library.', 'Enrollment Management Admin', NULL),
('vms', '{\"module\":\"Authentication\",\"old\":null,\"new\":{\"role\":\"System_Admin\"}}', NULL, '{\"role\":\"System_Admin\"}', 327, 1, 'LOGIN_SUCCESS', 'Authentication', 1, 'Authentication: LOGIN_SUCCESS', '::1', '2026-11-14 12:30:31', NULL, NULL, NULL, 'System_Admin', 'curl/8.23.0'),
('vms', NULL, NULL, NULL, 328, 300025, 'LOGOUT', 'Authentication', 300025, 'Authentication: LOGOUT', '::1', '2026-11-14 12:30:46', NULL, NULL, NULL, 'System_Admin', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
('vms', '{\"module\":\"Authentication\",\"old\":null,\"new\":{\"role\":\"System_Admin\"}}', NULL, '{\"role\":\"System_Admin\"}', 329, 1, 'LOGIN_SUCCESS', 'Authentication', 1, 'Authentication: LOGIN_SUCCESS', '::1', '2026-11-14 12:30:53', NULL, NULL, NULL, 'System_Admin', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
('enrollment', NULL, NULL, NULL, 340, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 12:39:37', NULL, NULL, NULL, NULL, NULL),
('vms', NULL, NULL, NULL, 344, 1, 'LOGOUT', 'Authentication', 1, 'Authentication: LOGOUT', '::1', '2026-11-14 12:44:18', NULL, NULL, NULL, 'System_Admin', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
('admitflow', NULL, NULL, NULL, 345, 1, 'Signed in', 'user', 1, 'Signed in', '::1', '2026-11-14 12:44:40', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 346, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 12:49:24', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 347, 1, 'Logout', 'vw_enrollment_admin_accounts', 1, NULL, '::1', '2026-11-14 12:49:28', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 348, 200001, 'login', 'staff', NULL, 'Staff login (admin)', '::1', '2026-11-14 13:19:05', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 349, 200001, 'honors_view', 'staff', NULL, 'Opened the Latin honors page', '::1', '2026-11-14 13:20:07', NULL, NULL, NULL, NULL, NULL),
('attendance', '{\"actor\":\"admin\",\"detail\":\"with password\",\"type\":\"login\",\"result\":\"success\",\"label\":\"Sign-in successful\",\"device\":\"Script\",\"sid\":\"24476b8f\"}', NULL, NULL, 350, 1, 'login.ok', 'attendance', NULL, 'Sign-in successful: with password', '::1', '2026-11-14 13:22:17', NULL, NULL, 'with password', 'superadmin', 'Script'),
('attendance', '{\"actor\":\"admin\",\"detail\":\"db_status.php as superadmin\",\"type\":\"security\",\"result\":\"denied\",\"label\":\"Access denied\",\"device\":\"Script\",\"sid\":\"24476b8f\"}', NULL, NULL, 351, 1, 'access.denied', 'attendance', NULL, 'Access denied: db_status.php as superadmin', '::1', '2026-11-14 13:22:18', NULL, NULL, 'db_status.php as superadmin', 'superadmin', 'Script');
INSERT INTO `activity_logs` (`module_code`, `details_json`, `old_values_json`, `new_values_json`, `log_id`, `admin_user_id`, `action`, `record_type`, `record_id`, `description`, `ip_address`, `created_at`, `legacy_source`, `legacy_event_id`, `details_text`, `actor_role`, `user_agent`) VALUES
('attendance', '{\"actor\":\"admin\",\"detail\":\"attendance_list.php as superadmin\",\"type\":\"security\",\"result\":\"denied\",\"label\":\"Access denied\",\"device\":\"Script\",\"sid\":\"24476b8f\"}', NULL, NULL, 352, 1, 'access.denied', 'attendance', NULL, 'Access denied: attendance_list.php as superadmin', '::1', '2026-11-14 13:22:47', NULL, NULL, 'attendance_list.php as superadmin', 'superadmin', 'Script'),
('attendance', '{\"actor\":\"admin\",\"detail\":\"settings_sync.php as superadmin\",\"type\":\"security\",\"result\":\"denied\",\"label\":\"Access denied\",\"device\":\"Script\",\"sid\":\"24476b8f\"}', NULL, NULL, 353, 1, 'access.denied', 'attendance', NULL, 'Access denied: settings_sync.php as superadmin', '::1', '2026-11-14 13:22:47', NULL, NULL, 'settings_sync.php as superadmin', 'superadmin', 'Script'),
('attendance', '{\"actor\":\"admin\",\"detail\":\"db_status.php as superadmin\",\"type\":\"security\",\"result\":\"denied\",\"label\":\"Access denied\",\"device\":\"Script\",\"sid\":\"24476b8f\"}', NULL, NULL, 354, 1, 'access.denied', 'attendance', NULL, 'Access denied: db_status.php as superadmin', '::1', '2026-11-14 13:22:47', NULL, NULL, 'db_status.php as superadmin', 'superadmin', 'Script'),
('attendance', '{\"actor\":\"admin\",\"detail\":\"with password\",\"type\":\"login\",\"result\":\"success\",\"label\":\"Sign-in successful\",\"device\":\"Script\",\"sid\":\"5b5c0626\"}', NULL, NULL, 355, 1, 'login.ok', 'attendance', NULL, 'Sign-in successful: with password', '::1', '2026-11-14 13:23:14', NULL, NULL, 'with password', 'admin', 'Script'),
('attendance', '{\"actor\":\"admin\",\"detail\":\"with password\",\"type\":\"login\",\"result\":\"success\",\"label\":\"Sign-in successful\",\"device\":\"Chrome on Windows\",\"sid\":\"edec2122\"}', NULL, NULL, 356, 1, 'login.ok', 'attendance', NULL, 'Sign-in successful: with password', '::1', '2026-11-14 13:24:56', NULL, NULL, 'with password', 'admin', 'Chrome on Windows'),
('attendance', '{\"actor\":\"admin\",\"detail\":\"school settings: deviceSettings\",\"type\":\"action\",\"result\":\"success\",\"label\":\"Server setting changed\",\"device\":\"Chrome on Windows\",\"sid\":\"edec2122\"}', NULL, NULL, 357, 1, 'settings.set', 'attendance', NULL, 'Server setting changed: school settings: deviceSettings', '::1', '2026-11-14 13:25:00', NULL, NULL, 'school settings: deviceSettings', 'admin', 'Chrome on Windows'),
('attendance', '{\"actor\":\"admin\",\"detail\":\"\",\"type\":\"navigate\",\"result\":\"info\",\"label\":\"Opened Dashboard\",\"device\":\"Chrome on Windows\",\"sid\":\"edec2122\"}', NULL, NULL, 358, 1, 'page.navigate', 'attendance', NULL, 'Opened Dashboard', '::1', '2026-11-14 13:25:00', NULL, NULL, '', 'admin', 'Chrome on Windows'),
('attendance', '{\"actor\":\"admin\",\"detail\":\"\",\"type\":\"navigate\",\"result\":\"info\",\"label\":\"Opened Manage Programs & Offerings\",\"device\":\"Chrome on Windows\",\"sid\":\"edec2122\"}', NULL, NULL, 359, 1, 'page.navigate', 'attendance', NULL, 'Opened Manage Programs & Offerings', '::1', '2026-11-14 13:25:09', NULL, NULL, '', 'admin', 'Chrome on Windows'),
('attendance', '{\"actor\":\"admin\",\"detail\":\"\",\"type\":\"navigate\",\"result\":\"info\",\"label\":\"Opened Manage Blocks & Sections\",\"device\":\"Chrome on Windows\",\"sid\":\"edec2122\"}', NULL, NULL, 360, 1, 'page.navigate', 'attendance', NULL, 'Opened Manage Blocks & Sections', '::1', '2026-11-14 13:25:09', NULL, NULL, '', 'admin', 'Chrome on Windows'),
('attendance', '{\"actor\":\"admin\",\"detail\":\"signed out\",\"type\":\"logout\",\"result\":\"success\",\"label\":\"Signed out\",\"device\":\"Chrome on Windows\",\"sid\":\"edec2122\"}', NULL, NULL, 361, 1, 'logout', 'attendance', NULL, 'Signed out: signed out', '::1', '2026-11-14 13:25:13', NULL, NULL, 'signed out', 'admin', 'Chrome on Windows'),
('gradekiosk', NULL, NULL, NULL, 362, NULL, 'login_failed', 'login', NULL, 'admin', '::1', '2026-11-14 13:31:59', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 363, NULL, 'login_failed', 'login', NULL, 'admin', '::1', '2026-11-14 13:32:06', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"student\",\"actor_name\":\"Preview\"}', NULL, NULL, 364, NULL, 'logout', 'student', 0, 'Signed out', '', '2026-11-14 13:33:16', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"student\",\"actor_name\":\"Casey Cruz\"}', NULL, NULL, 365, NULL, 'login', 'student', 3, 'Student scanned ID at kiosk', '::1', '2026-11-14 13:36:10', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 366, NULL, 'login_failed', 'login', NULL, 'admin', '::1', '2026-11-14 13:37:04', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 367, 200001, 'login', 'staff', NULL, 'Staff login (admin)', '::1', '2026-11-14 13:37:08', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 368, 200001, 'logout', 'staff', NULL, 'Signed out', '::1', '2026-11-14 13:37:31', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 369, 200001, 'login', 'staff', NULL, 'Staff login (admin)', '::1', '2026-11-14 13:44:27', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 376, 200001, 'logout', 'staff', NULL, 'Signed out', '::1', '2026-11-14 13:46:28', NULL, NULL, NULL, NULL, NULL),
('queuesmart', '{\"ticketNo\":\"C-001\",\"token\":\"qehVEgNS\",\"status\":\"waiting\",\"officeId\":2}', NULL, NULL, 377, NULL, 'ticket.issued', 'ticket', 1, 'ticket 1: ticket.issued', NULL, '2026-11-14 13:47:50', NULL, NULL, NULL, NULL, NULL),
('billing', NULL, NULL, NULL, 378, 300001, 'Signed in', 'billing', NULL, 'Signed in', '::1', '2026-11-14 13:52:16', NULL, NULL, 'Signed in', 'admin', NULL),
('billing', NULL, NULL, NULL, 379, 300001, 'Signed out', 'billing', NULL, 'Signed out', '::1', '2026-11-14 13:53:06', NULL, NULL, 'Signed out', 'admin', NULL),
('campusfind', NULL, NULL, NULL, 380, 1, 'login', 'user', 1, '', '::1', '2026-11-14 13:54:55', NULL, NULL, '', 'admin', 'curl/8.23.0'),
('campusfind', NULL, NULL, NULL, 381, 300025, 'login', 'user', 300025, '', '::1', '2026-11-14 13:55:05', NULL, NULL, '', 'student', 'curl/8.23.0'),
('campusfind', NULL, NULL, NULL, 382, 1, 'login', 'user', 1, '', '::1', '2026-11-14 13:55:22', NULL, NULL, '', 'admin', 'curl/8.23.0'),
('campusfind', NULL, NULL, NULL, 383, 1, 'login', 'user', 1, '', '::1', '2026-11-14 13:56:06', NULL, NULL, '', 'admin', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
('enrollment', NULL, NULL, NULL, 384, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '192.168.100.31', '2026-11-14 18:11:32', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 385, 1, 'Logout', 'vw_enrollment_admin_accounts', 1, NULL, '192.168.100.31', '2026-11-14 18:11:56', NULL, NULL, NULL, NULL, NULL),
('campusfind', NULL, NULL, NULL, 386, 1, 'login', 'user', 1, '', '192.168.100.6', '2026-11-14 18:35:08', NULL, NULL, '', 'admin', 'curl/8.23.0'),
('scholar', '{\"user_agent\":\"curl\\/8.23.0\",\"description\":\"User logged in\"}', NULL, NULL, 387, 1, 'login', NULL, NULL, 'User logged in', '::1', '2026-11-14 18:40:38', NULL, NULL, NULL, NULL, NULL),
('billing', NULL, NULL, NULL, 388, 300001, 'Signed in', 'billing', NULL, 'Signed in', '::1', '2026-11-14 18:41:21', NULL, NULL, 'Signed in', 'admin', NULL),
('attendance', '{\"actor\":\"server-pc (::1)\",\"detail\":\"onecampus@127.0.0.1:3306\\/adfc_onecampus: failed\",\"type\":\"security\",\"result\":\"info\",\"label\":\"Database connection tested\",\"device\":\"Script\",\"sid\":\"\"}', NULL, NULL, 389, NULL, 'db.test', 'attendance', NULL, 'Database connection tested: onecampus@127.0.0.1:3306/adfc_onecampus: failed', '::1', '2026-11-14 18:55:01', NULL, NULL, 'onecampus@127.0.0.1:3306/adfc_onecampus: failed', NULL, 'Script'),
('attendance', '{\"actor\":\"server-pc (::1)\",\"detail\":\"root@127.0.0.1:3306\\/adfc_onecampus: OK\",\"type\":\"security\",\"result\":\"info\",\"label\":\"Database connection tested\",\"device\":\"Script\",\"sid\":\"\"}', NULL, NULL, 390, NULL, 'db.test', 'attendance', NULL, 'Database connection tested: root@127.0.0.1:3306/adfc_onecampus: OK', '::1', '2026-11-14 18:55:02', NULL, NULL, 'root@127.0.0.1:3306/adfc_onecampus: OK', NULL, 'Script'),
('attendance', '{\"actor\":\"server-pc (::1)\",\"detail\":\"root@127.0.0.1:3306\\/adfc_onecampus\",\"type\":\"security\",\"result\":\"success\",\"label\":\"Database connection changed\",\"device\":\"Script\",\"sid\":\"\"}', NULL, NULL, 391, NULL, 'db.save', 'attendance', NULL, 'Database connection changed: root@127.0.0.1:3306/adfc_onecampus', '::1', '2026-11-14 18:55:02', NULL, NULL, 'root@127.0.0.1:3306/adfc_onecampus', NULL, 'Script'),
('attendance', '{\"actor\":\"server-pc (::1)\",\"detail\":\"onecampus@192.168.100.6:3306\\/adfc_onecampus\",\"type\":\"security\",\"result\":\"success\",\"label\":\"Database connection changed\",\"device\":\"Chrome on Windows\",\"sid\":\"\"}', NULL, NULL, 392, NULL, 'db.save', 'attendance', NULL, 'Database connection changed: onecampus@192.168.100.6:3306/adfc_onecampus', '::1', '2026-11-14 18:55:08', NULL, NULL, 'onecampus@192.168.100.6:3306/adfc_onecampus', NULL, 'Chrome on Windows'),
('gradekiosk', NULL, NULL, NULL, 393, NULL, 'login_failed', 'login', NULL, 'kiosk_1', '192.168.100.31', '2026-11-14 18:59:28', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 394, NULL, 'login_reset', 'login', NULL, 'kiosk_1', '192.168.100.31', '2026-11-14 18:59:31', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 395, 200001, 'login', 'staff', NULL, 'Staff login (admin)', '192.168.100.31', '2026-11-14 18:59:31', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 396, 200001, 'user_remove', 'staff', NULL, 'Removed kiosk access of user 200003', '192.168.100.31', '2026-11-14 19:00:01', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 397, NULL, 'UPDATE', 'user', 300021, 'EMS local administrator: Granted Grade Kiosk evaluator access for campus user #300021', NULL, '2026-11-14 19:02:31', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 398, NULL, 'UPDATE', 'user', 300021, 'EMS local administrator: Removed Grade Kiosk evaluator access for campus user #300021', NULL, '2026-11-14 19:02:31', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 399, NULL, 'CREATE', 'user', 300026, 'EMS local administrator: Created campus account for teacher Allen', NULL, '2026-11-14 19:04:33', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 400, NULL, 'CREATE', 'instructor', 300026, 'EMS local administrator: Linked faculty profile for campus user #300026', NULL, '2026-11-14 19:04:33', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"admin\",\"actor_name\":\"System Administrator\"}', NULL, NULL, 401, 200001, 'logout', 'staff', NULL, 'Signed out', '192.168.100.31', '2026-11-14 19:05:31', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"instructor\",\"actor_name\":\"Allen Reside\"}', NULL, NULL, 402, 300026, 'login', 'staff', NULL, 'Staff login (instructor)', '192.168.100.31', '2026-11-14 19:05:46', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"instructor\",\"actor_name\":\"Allen Reside\"}', NULL, NULL, 403, 300026, 'logout', 'staff', NULL, 'Signed out', '192.168.100.31', '2026-11-14 19:05:57', NULL, NULL, NULL, NULL, NULL),
('scheduling', NULL, NULL, NULL, 404, 300026, 'Login', 'users', 300026, 'Signed in to Class Scheduling as Faculty', '192.168.100.31', '2026-11-14 19:06:57', NULL, NULL, 'Signed in to Class Scheduling as Faculty', 'Faculty', NULL),
('scheduling', NULL, NULL, NULL, 405, 300026, 'Login', 'users', 300026, 'Signed in to Class Scheduling as Faculty', '192.168.100.31', '2026-11-14 19:06:58', NULL, NULL, 'Signed in to Class Scheduling as Faculty', 'Faculty', NULL),
('scheduling', NULL, NULL, NULL, 406, 300026, 'Logout', 'users', 300026, 'Signed out of Class Scheduling', '192.168.100.31', '2026-11-14 19:07:06', NULL, NULL, 'Signed out of Class Scheduling', 'Faculty', NULL),
('ems', NULL, NULL, NULL, 407, NULL, 'UPDATE', 'user', 300021, 'EMS local administrator: Granted Class Scheduling faculty access for campus user #300021', NULL, '2026-11-14 19:12:34', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 408, NULL, 'UPDATE', 'user', 300021, 'EMS local administrator: Removed Class Scheduling faculty access for campus user #300021', NULL, '2026-11-14 19:12:35', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 409, NULL, 'UPDATE', 'user', 300021, 'EMS local administrator: Gave position Librarian (campus user #300021)', NULL, '2026-11-14 19:21:38', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 410, NULL, 'UPDATE', 'user', 300021, 'EMS local administrator: Removed position Librarian (campus user #300021)', NULL, '2026-11-14 19:21:38', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 411, NULL, 'UPDATE', 'user', 300021, 'EMS local administrator: Gave position Queue Staff (campus user #300021)', NULL, '2026-11-14 19:21:39', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 412, NULL, 'UPDATE', 'user', 300021, 'EMS local administrator: Removed position Queue Staff (campus user #300021)', NULL, '2026-11-14 19:21:40', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 413, NULL, 'login_failed', 'login', NULL, 'allen', '192.168.100.31', '2026-11-14 19:50:52', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 414, NULL, 'login_failed', 'login', NULL, 'allen', '192.168.100.31', '2026-11-14 19:51:03', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 415, NULL, 'login_failed', 'login', NULL, 'allen', '192.168.100.31', '2026-11-14 19:51:08', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 416, NULL, 'login_failed', 'login', NULL, 'allen', '192.168.100.31', '2026-11-14 19:51:13', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 417, NULL, 'SECURITY', 'user', 300026, 'EMS local administrator: Campus password reset from EMS for user #300026', NULL, '2026-11-14 19:52:21', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 418, NULL, 'login_failed', 'login', NULL, 'allen', '192.168.100.31', '2026-11-14 19:52:48', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 419, NULL, 'login_failed', 'login', NULL, 'allen@gmail.com', '192.168.100.31', '2026-11-14 19:54:15', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 420, NULL, 'login_failed', 'login', NULL, 'allen@gmail.com', '192.168.100.31', '2026-11-14 19:54:20', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 421, NULL, 'login_failed', 'login', NULL, '213123', '192.168.100.31', '2026-11-14 19:54:34', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 422, NULL, 'login_failed', 'login', NULL, '213123', '192.168.100.31', '2026-11-14 19:54:38', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 423, NULL, 'login_failed', 'login', NULL, '213123', '192.168.100.31', '2026-11-14 19:54:43', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 424, NULL, 'SECURITY', 'user', 300026, 'EMS local administrator: Campus password reset from EMS for user #300026', NULL, '2026-11-14 19:55:03', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 425, NULL, 'login_failed', 'login', NULL, '213123', '192.168.100.31', '2026-11-14 19:55:16', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 426, NULL, 'login_failed', 'login', NULL, '213123', '192.168.100.31', '2026-11-14 19:55:20', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 427, NULL, 'SECURITY', 'user', 300026, 'EMS local administrator: Campus password reset from EMS for user #300026', NULL, '2026-11-14 19:55:44', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 428, NULL, 'login_failed', 'login', NULL, '213123', '192.168.100.6', '2026-11-14 20:11:27', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 429, NULL, 'login_failed', 'login', NULL, '213123', '192.168.100.6', '2026-11-14 20:11:27', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 430, NULL, 'login_failed', 'login', NULL, 'register@192.168.100.31', '192.168.100.31', '2026-11-14 20:11:52', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 431, NULL, 'login_failed', 'login', NULL, 'register@192.168.100.31', '192.168.100.31', '2026-11-14 20:12:12', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 432, NULL, 'login_failed', 'login', NULL, '213123', '192.168.100.31', '2026-11-14 20:12:24', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 433, NULL, 'UPDATE', 'instructor', 300026, 'EMS local administrator: Updated faculty profile for campus user #300026', NULL, '2026-11-14 20:13:23', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 434, NULL, 'login_failed', 'login', NULL, 'kiosk_4', '192.168.100.31', '2026-11-14 20:14:09', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 435, NULL, 'UPDATE', 'user', 300026, 'EMS local administrator: Gave position Grade Evaluator (campus user #300026)', NULL, '2026-11-14 20:14:47', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 436, NULL, 'SECURITY', 'user', 300026, 'EMS local administrator: Campus password reset from EMS for user #300026', NULL, '2026-11-14 20:15:08', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 437, NULL, 'SECURITY', 'user', 300026, 'EMS local administrator: Campus password reset from EMS for user #300026', NULL, '2026-11-14 20:15:13', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 438, NULL, 'UPDATE', 'instructor', 300026, 'EMS local administrator: Updated faculty profile for campus user #300026', NULL, '2026-11-14 20:15:26', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 439, NULL, 'login_failed', 'login', NULL, '123123123', '192.168.100.31', '2026-11-14 20:15:37', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 440, NULL, 'UPDATE', 'instructor', 300026, 'EMS local administrator: Updated faculty profile for campus user #300026', NULL, '2026-11-14 20:15:50', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"evaluator\",\"actor_name\":\"Allen Reside\"}', NULL, NULL, 441, 300026, 'login', 'staff', NULL, 'Staff login (evaluator)', '192.168.100.31', '2026-11-14 20:16:15', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 442, NULL, 'UPDATE', 'user', 300017, 'EMS local administrator: Gave position Teacher (campus user #300017)', NULL, '2026-11-14 20:17:27', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 443, NULL, 'SECURITY', 'user', 300017, 'EMS local administrator: Campus password reset from EMS for user #300017', NULL, '2026-11-14 20:17:44', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"evaluator\",\"actor_name\":\"Allen Reside\"}', NULL, NULL, 444, 300026, 'logout', 'staff', NULL, 'Signed out', '192.168.100.31', '2026-11-14 20:17:47', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"instructor\",\"actor_name\":\"Fransisco Rivas\"}', NULL, NULL, 445, 300017, 'login', 'staff', NULL, 'Staff login (instructor)', '192.168.100.31', '2026-11-14 20:17:57', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 446, 1, 'Login', 'vw_enrollment_admin_accounts', 1, NULL, '192.168.100.6', '2026-11-14 20:18:44', NULL, NULL, NULL, NULL, NULL),
('enrollment', NULL, NULL, NULL, 447, 1, 'Logout', 'vw_enrollment_admin_accounts', 1, NULL, '192.168.100.6', '2026-11-14 20:19:02', NULL, NULL, NULL, NULL, NULL),
('scheduling', NULL, NULL, NULL, 448, 1, 'Login', 'users', 1, 'Signed in to Class Scheduling as Administrator', '192.168.100.6', '2026-11-14 20:19:31', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('gradekiosk', '{\"actor_type\":\"instructor\",\"actor_name\":\"Fransisco Rivas\"}', NULL, NULL, 449, 300017, 'logout', 'staff', NULL, 'Signed out', '192.168.100.31', '2026-11-14 20:21:22', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 450, NULL, 'login_failed', 'login', NULL, 'allen', '192.168.100.31', '2026-11-14 20:21:30', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 451, NULL, 'login_failed', 'login', NULL, 'allen', '192.168.100.31', '2026-11-14 20:21:39', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 452, NULL, 'DEACTIVATE', 'faculty', 300026, 'EMS local administrator: Employment status changed; shared user account is unchanged', NULL, '2026-11-14 20:23:00', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 453, NULL, 'SECURITY', 'user', 300026, 'EMS local administrator: Campus password reset from EMS for user #300026', NULL, '2026-11-14 20:23:48', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 454, NULL, 'login_reset', 'login', NULL, 'allen', '192.168.100.31', '2026-11-14 20:23:53', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"evaluator\",\"actor_name\":\"Allen Reside\"}', NULL, NULL, 455, 300026, 'login', 'staff', NULL, 'Staff login (evaluator)', '192.168.100.31', '2026-11-14 20:23:53', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 456, NULL, 'CREATE', 'user', 300027, 'EMS local administrator: Created campus account for employee Grez', NULL, '2026-11-14 20:25:56', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 457, NULL, 'CREATE', 'instructor', 300027, 'EMS local administrator: Linked faculty profile for campus user #300027', NULL, '2026-11-14 20:25:56', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 458, NULL, 'UPDATE', 'user', 300027, 'EMS local administrator: Gave position Teacher (campus user #300027)', NULL, '2026-11-14 20:25:57', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"evaluator\",\"actor_name\":\"Allen Reside\"}', NULL, NULL, 459, 300026, 'logout', 'staff', NULL, 'Signed out', '192.168.100.31', '2026-11-14 20:26:03', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 460, NULL, 'login_failed', 'login', NULL, 'register@192.168.100.31', '192.168.100.31', '2026-11-14 20:26:16', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 461, NULL, 'login_failed', 'login', NULL, 'register@192.168.100.31', '192.168.100.31', '2026-11-14 20:26:21', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 462, NULL, 'login_failed', 'login', NULL, 'register@192.168.100.31', '192.168.100.31', '2026-11-14 20:26:31', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 463, NULL, 'SECURITY', 'user', 300027, 'EMS local administrator: Campus password reset from EMS for user #300027', NULL, '2026-11-14 20:26:54', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 464, NULL, 'login_failed', 'login', NULL, 'register@192.168.100.31', '192.168.100.31', '2026-11-14 20:26:58', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 465, NULL, 'UPDATE', 'instructor', 300027, 'EMS local administrator: Updated faculty profile for campus user #300027', NULL, '2026-11-14 20:27:09', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', NULL, NULL, NULL, 466, NULL, 'login_failed', 'login', NULL, 'register@192.168.100.31', '192.168.100.31', '2026-11-14 20:27:17', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 467, NULL, 'UPDATE', 'instructor', 300027, 'EMS local administrator: Updated faculty profile for campus user #300027', NULL, '2026-11-14 20:27:23', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"instructor\",\"actor_name\":\"Grez Yu\"}', NULL, NULL, 468, 300027, 'login', 'staff', NULL, 'Staff login (instructor)', '192.168.100.31', '2026-11-14 20:27:38', NULL, NULL, NULL, NULL, NULL),
('gradekiosk', '{\"actor_type\":\"instructor\",\"actor_name\":\"Grez Yu\"}', NULL, NULL, 469, 300027, 'logout', 'staff', NULL, 'Signed out', '192.168.100.31', '2026-11-14 20:27:45', NULL, NULL, NULL, NULL, NULL),
('scheduling', NULL, NULL, NULL, 470, 1, 'Login', 'users', 1, 'Signed in to Class Scheduling as Administrator', '192.168.100.31', '2026-11-14 20:28:06', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('ems', NULL, NULL, NULL, 471, NULL, 'UPDATE', 'instructor', 300021, 'EMS local administrator: Updated faculty profile for campus user #300021', NULL, '2026-11-14 20:29:56', NULL, NULL, NULL, NULL, NULL),
('scheduling', NULL, NULL, NULL, 472, 1, 'Logout', 'users', 1, 'Signed out of Class Scheduling', '192.168.100.6', '2026-11-14 20:30:16', NULL, NULL, 'Signed out of Class Scheduling', 'Administrator', NULL),
('faculty_evaluation', NULL, NULL, NULL, 473, 1, 'MFA_ENABLED', NULL, NULL, 'Enabled TOTP multi-factor authentication', NULL, '2026-11-15 04:32:53', NULL, NULL, NULL, NULL, NULL),
('guidance', NULL, NULL, NULL, 474, NULL, 'login', 'student', 4, 'Guidance student sign-in', '::1', '2026-11-15 05:06:36', NULL, NULL, NULL, 'student', NULL),
('ems', NULL, NULL, NULL, 475, NULL, 'UPDATE', 'employee', 300021, 'EMS local administrator: Employment status set to On leave for campus user #300021', NULL, '2026-11-15 06:49:05', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 476, NULL, 'UPDATE', 'employee', 300021, 'EMS local administrator: Employment status set to Inactive (terminated / deactivated) for campus user #300021 - signed out and blocked in all OneCampus subsystems', NULL, '2026-11-15 06:49:06', NULL, NULL, NULL, NULL, NULL),
('ems', NULL, NULL, NULL, 477, NULL, 'UPDATE', 'employee', 300021, 'EMS local administrator: Employment status set to Active for campus user #300021', NULL, '2026-11-15 06:49:06', NULL, NULL, NULL, NULL, NULL),
('guidance', NULL, NULL, NULL, 478, 300015, 'login', 'student', 1, 'Guidance student sign-in', '::1', '2026-11-15 07:25:56', NULL, NULL, NULL, 'student', NULL),
('library', NULL, NULL, NULL, 479, NULL, 'STAFF_LOGIN', 'library', NULL, 'Head Librarian signed in to the library.', '192.168.109.254', '2026-11-15 08:08:07', NULL, NULL, 'Head Librarian signed in to the library.', 'Head Librarian', NULL),
('scheduling', NULL, NULL, NULL, 480, 1, 'Login', 'users', 1, 'Signed in to Class Scheduling as Administrator', '192.168.109.197', '2026-11-15 08:08:09', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('guidance', NULL, NULL, NULL, 481, 1, 'login', 'user', 1, 'Guidance staff sign-in (admin)', '192.168.109.117', '2026-11-15 08:13:53', NULL, NULL, NULL, 'admin', NULL),
('guidance', NULL, NULL, NULL, 482, 1, 'logout', NULL, NULL, 'Guidance sign-out', '192.168.109.117', '2026-11-15 08:13:58', NULL, NULL, NULL, 'admin', NULL),
('doctracking', NULL, NULL, NULL, 483, 300013, 'LOGIN', 'tbl_users', 1, 'User \'2026-0016\' (Requester) signed in via OneCampus (student).', '192.168.109.197', '2026-11-15 08:15:23', NULL, NULL, NULL, 'Requester', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
('library', NULL, NULL, NULL, 484, NULL, 'STAFF_LOGIN', 'library', NULL, 'Head Librarian signed in to the library.', '192.168.109.254', '2026-11-15 08:16:06', NULL, NULL, 'Head Librarian signed in to the library.', 'Head Librarian', NULL),
('scheduling', NULL, NULL, NULL, 485, 1, 'Logout', 'users', 1, 'Signed out of Class Scheduling', '192.168.109.197', '2026-11-15 08:17:54', NULL, NULL, 'Signed out of Class Scheduling', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 486, 1, 'Login', 'users', 1, 'Signed in to Class Scheduling as Administrator', '192.168.109.197', '2026-11-15 08:18:00', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 487, 1, 'Logout', 'users', 1, 'Signed out of Class Scheduling', '192.168.109.197', '2026-11-15 08:18:20', NULL, NULL, 'Signed out of Class Scheduling', 'Administrator', NULL),
('library', NULL, NULL, NULL, 488, NULL, 'BOOK_RESERVED', 'library', NULL, 'Student Alex Rivera (2026-0014) submitted reservation for \"Introduction to Algorithms (4th Edition)\".', '192.168.109.254', '2026-11-15 08:18:35', NULL, NULL, 'Student Alex Rivera (2026-0014) submitted reservation for \"Introduction to Algorithms (4th Edition)\".', 'Student: Alex Rivera', NULL),
('library', NULL, NULL, NULL, 489, NULL, 'STAFF_LOGIN', 'library', NULL, 'Head Librarian signed in to the library.', '192.168.109.254', '2026-11-15 08:18:41', NULL, NULL, 'Head Librarian signed in to the library.', 'Head Librarian', NULL),
('scheduling', NULL, NULL, NULL, 490, 300015, 'Login', 'users', 300015, 'Signed in to Class Scheduling as Student', '192.168.109.197', '2026-11-15 08:18:47', NULL, NULL, 'Signed in to Class Scheduling as Student', 'Student', NULL),
('scheduling', NULL, NULL, NULL, 491, 300015, 'Logout', 'users', 300015, 'Signed out of Class Scheduling', '192.168.109.197', '2026-11-15 08:18:52', NULL, NULL, 'Signed out of Class Scheduling', 'Student', NULL),
('scheduling', NULL, NULL, NULL, 492, 1, 'Login', 'users', 1, 'Signed in to Class Scheduling as Administrator', '192.168.109.197', '2026-11-15 08:19:02', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('doctracking', NULL, NULL, NULL, 493, 300013, 'LOGOUT', 'tbl_users', 1, 'User \'2026-0016\' logged out.', '192.168.109.197', '2026-11-15 08:19:19', NULL, NULL, NULL, 'Requester', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
('library', NULL, NULL, NULL, 494, NULL, 'BOOK_RESERVED', 'library', NULL, 'Student Alex Rivera (2026-0014) submitted reservation for \"NoSQL Distilled: A Brief Guide to Polyglot Persistence\".', '192.168.109.254', '2026-11-15 08:19:51', NULL, NULL, 'Student Alex Rivera (2026-0014) submitted reservation for \"NoSQL Distilled: A Brief Guide to Polyglot Persistence\".', 'Student: Alex Rivera', NULL),
('library', NULL, NULL, NULL, 495, NULL, 'STAFF_LOGIN', 'library', NULL, 'Head Librarian signed in to the library.', '192.168.109.254', '2026-11-15 08:20:12', NULL, NULL, 'Head Librarian signed in to the library.', 'Head Librarian', NULL),
('scheduling', NULL, NULL, NULL, 496, 1, 'Logout', 'users', 1, 'Signed out of Class Scheduling', '192.168.109.197', '2026-11-15 08:20:43', NULL, NULL, 'Signed out of Class Scheduling', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 497, 300015, 'Login', 'users', 300015, 'Signed in to Class Scheduling as Student', '192.168.109.197', '2026-11-15 08:20:50', NULL, NULL, 'Signed in to Class Scheduling as Student', 'Student', NULL),
('scheduling', NULL, NULL, NULL, 498, 300015, 'Logout', 'users', 300015, 'Signed out of Class Scheduling', '192.168.109.197', '2026-11-15 08:20:53', NULL, NULL, 'Signed out of Class Scheduling', 'Student', NULL),
('scheduling', NULL, NULL, NULL, 499, 1, 'Login', 'users', 1, 'Signed in to Class Scheduling as Administrator', '192.168.109.197', '2026-11-15 08:20:59', NULL, NULL, 'Signed in to Class Scheduling as Administrator', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 500, 1, 'Create schedule', 'class_meetings', 5, 'Assigned IT102 (IT-1A) to ComLab 2 (Wednesday 09:30 AM–11:00 AM)', '192.168.109.197', '2026-11-15 08:21:24', NULL, NULL, 'Assigned IT102 (IT-1A) to ComLab 2 (Wednesday 09:30 AM–11:00 AM)', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 501, 1, 'Logout', 'users', 1, 'Signed out of Class Scheduling', '192.168.109.197', '2026-11-15 08:21:26', NULL, NULL, 'Signed out of Class Scheduling', 'Administrator', NULL),
('scheduling', NULL, NULL, NULL, 502, 300015, 'Login', 'users', 300015, 'Signed in to Class Scheduling as Student', '192.168.109.197', '2026-11-15 08:21:34', NULL, NULL, 'Signed in to Class Scheduling as Student', 'Student', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `adjustments`
--

CREATE TABLE `adjustments` (
  `id` int(11) NOT NULL,
  `uid` char(36) DEFAULT NULL,
  `student_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `reason` varchar(150) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `enrollment_id` int(11) DEFAULT NULL,
  `ref_key` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admission_applicants`
--

CREATE TABLE `admission_applicants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `reference_code` varchar(24) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(190) NOT NULL,
  `program` varchar(150) NOT NULL,
  `birth_date` date DEFAULT NULL,
  `phone` varchar(40) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `status` varchar(40) NOT NULL DEFAULT 'For evaluation',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `program_id` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admission_exam_results`
--

CREATE TABLE `admission_exam_results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `applicant_id` bigint(20) UNSIGNED NOT NULL,
  `evaluator_id` int(10) UNSIGNED DEFAULT NULL,
  `exam_date` date NOT NULL,
  `score` decimal(5,2) NOT NULL,
  `decision` enum('Pending','Qualified','Not qualified') NOT NULL DEFAULT 'Pending',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admission_interviews`
--

CREATE TABLE `admission_interviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `applicant_id` bigint(20) UNSIGNED NOT NULL,
  `interviewer_id` int(10) UNSIGNED DEFAULT NULL,
  `slot_id` bigint(20) UNSIGNED DEFAULT NULL,
  `scheduled_at` datetime NOT NULL,
  `location` varchar(190) NOT NULL,
  `status` enum('Scheduled','Completed','Cancelled','No show') NOT NULL DEFAULT 'Scheduled',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admission_interview_slots`
--

CREATE TABLE `admission_interview_slots` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `interviewer_id` int(10) UNSIGNED DEFAULT NULL,
  `starts_at` datetime NOT NULL,
  `ends_at` datetime NOT NULL,
  `capacity` smallint(5) UNSIGNED NOT NULL DEFAULT 1,
  `location` varchar(190) NOT NULL DEFAULT 'ADFC Admissions Office',
  `status` enum('open','closed') NOT NULL DEFAULT 'open'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `announcement_id` bigint(20) UNSIGNED NOT NULL,
  `module_code` varchar(40) NOT NULL,
  `class_id` bigint(20) UNSIGNED DEFAULT NULL,
  `program_id` int(10) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `body` longtext NOT NULL,
  `audience` varchar(120) DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 0,
  `published_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `applications`
--

CREATE TABLE `applications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `reference_no` varchar(30) DEFAULT NULL,
  `program` varchar(30) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` varchar(30) DEFAULT NULL,
  `civil_status` varchar(30) DEFAULT NULL,
  `nationality` varchar(70) DEFAULT 'Filipino',
  `address_line` varchar(255) DEFAULT NULL,
  `province` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `status` enum('draft','submitted','screening','portfolio_review','assessment','for_decision','approved','revision_required','completed') NOT NULL DEFAULT 'draft',
  `submitted_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `applications`
--

INSERT INTO `applications` (`id`, `user_id`, `reference_no`, `program`, `date_of_birth`, `gender`, `civil_status`, `nationality`, `address_line`, `province`, `city`, `status`, `submitted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'ET-2026-00001', 'BSIT', '2003-06-17', 'Male', 'Single', 'Filipino', 'Cabacungan', 'Samar', 'Sta.Rita', 'assessment', '2026-10-16 14:52:18', '2026-10-16 04:57:33', '2026-10-28 12:14:56'),
(2, 5, 'ET-2026-00002', NULL, NULL, NULL, NULL, 'Filipino', NULL, NULL, NULL, 'draft', NULL, '2026-11-10 20:25:28', '2026-11-10 20:25:28'),
(3, 6, 'ET-2026-00003', NULL, NULL, NULL, NULL, 'Filipino', NULL, NULL, NULL, 'draft', NULL, '2026-11-10 20:28:43', '2026-11-10 20:28:43'),
(4, 7, 'ET-2026-00004', NULL, NULL, NULL, NULL, 'Filipino', NULL, NULL, NULL, 'draft', NULL, '2026-11-10 20:30:54', '2026-11-10 20:30:54');

-- --------------------------------------------------------

--
-- Table structure for table `application_enrollment_links`
--

CREATE TABLE `application_enrollment_links` (
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `enrollment_reference` varchar(100) NOT NULL,
  `academic_year` varchar(9) NOT NULL,
  `enrolled_on` date NOT NULL,
  `verified_by` bigint(20) UNSIGNED NOT NULL,
  `verified_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `enrollment_id` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `appointments_preregistrations`
--

CREATE TABLE `appointments_preregistrations` (
  `pre_reg_id` int(10) UNSIGNED NOT NULL,
  `pre_reg_code` varchar(32) NOT NULL,
  `visitor_id` int(10) UNSIGNED NOT NULL,
  `host_user_id` int(10) UNSIGNED NOT NULL,
  `destination_id` int(10) UNSIGNED NOT NULL,
  `purpose_of_visit` text NOT NULL,
  `expected_arrival_date` date NOT NULL,
  `expected_arrival_time` time NOT NULL,
  `approval_status` enum('Pending','Approved','Rejected','Cancelled') NOT NULL DEFAULT 'Pending',
  `rejection_reason` text DEFAULT NULL,
  `approved_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `approval_timestamp` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assessments`
--

CREATE TABLE `assessments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `assessor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(150) NOT NULL,
  `scheduled_at` datetime NOT NULL,
  `mode` enum('Onsite','Online') NOT NULL DEFAULT 'Onsite',
  `venue` varchar(255) NOT NULL,
  `status` enum('scheduled','completed','cancelled') NOT NULL DEFAULT 'scheduled',
  `feedback` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assessments`
--

INSERT INTO `assessments` (`id`, `application_id`, `assessor_id`, `title`, `scheduled_at`, `mode`, `venue`, `status`, `feedback`, `created_at`) VALUES
(1, 1, 4, 'Competency Interview', '2026-10-29 10:14:00', 'Onsite', 'jjjkk', 'scheduled', NULL, '2026-10-28 12:14:56');

-- --------------------------------------------------------

--
-- Table structure for table `assets`
--

CREATE TABLE `assets` (
  `asset_id` int(10) UNSIGNED NOT NULL,
  `location_id` int(10) UNSIGNED NOT NULL,
  `asset_name` varchar(150) NOT NULL,
  `asset_type` varchar(20) NOT NULL,
  `asset_tag` varchar(50) DEFAULT NULL,
  `serial_number` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `asset_inspections`
--

CREATE TABLE `asset_inspections` (
  `inspection_id` int(10) UNSIGNED NOT NULL,
  `inspection_title` varchar(150) NOT NULL,
  `inspection_date` date NOT NULL,
  `personnel_employee_id` varchar(64) NOT NULL,
  `created_by_employee_id` varchar(64) NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'Scheduled',
  `reviewed_by_employee_id` varchar(64) DEFAULT NULL,
  `review_remarks` text DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `asset_locations`
--

CREATE TABLE `asset_locations` (
  `location_id` int(10) UNSIGNED NOT NULL,
  `building_name` varchar(100) NOT NULL,
  `floor_name` varchar(50) DEFAULT NULL,
  `room_or_area` varchar(100) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `asset_locations`
--

INSERT INTO `asset_locations` (`location_id`, `building_name`, `floor_name`, `room_or_area`, `is_active`) VALUES
(101, 'Academic Building', 'Ground Floor', 'ComLab 1', 1),
(102, 'Academic Building', 'Ground Floor', 'ComLab 2', 1),
(103, 'Academic Building', 'Ground Floor', 'ComLab 3', 1),
(104, 'Academic Building', '2nd Floor', 'Room 201', 1),
(105, 'Academic Building', '2nd Floor', 'Room 202', 1),
(106, 'Academic Building', '2nd Floor', 'Room 203', 1),
(107, 'Academic Building', '2nd Floor', 'Room 204', 1),
(108, 'Academic Building', '2nd Floor', 'Room 205', 1),
(109, 'Academic Building', '2nd Floor', 'Room 206', 1),
(110, 'Academic Building', '2nd Floor', 'Room 207', 1),
(111, 'Academic Building', '2nd Floor', 'Room 208', 1),
(112, 'Academic Building', '3rd Floor', 'Room 3SR', 1),
(113, 'Academic Building', '3rd Floor', 'Room 301', 1),
(114, 'Academic Building', '3rd Floor', 'Room 302', 1),
(115, 'Academic Building', '3rd Floor', 'Room 303', 1),
(116, 'Academic Building', '3rd Floor', 'Room 304', 1),
(117, 'Academic Building', '3rd Floor', 'Room 305', 1),
(118, 'Academic Building', '3rd Floor', 'Room 306', 1),
(119, 'Academic Building', '3rd Floor', 'Room 307', 1),
(120, 'Academic Building', '3rd Floor', 'Room 308', 1),
(121, 'Academic Building', '4th Floor', 'Room 401', 1),
(122, 'Academic Building', '4th Floor', 'Room 402', 1),
(123, 'Academic Building', '4th Floor', 'Room 403', 1),
(124, 'Academic Building', '4th Floor', 'Room 404', 1),
(125, 'Academic Building', '4th Floor', 'Room 405', 1),
(126, 'Academic Building', '4th Floor', 'Room 406', 1),
(127, 'Academic Building', '4th Floor', 'Room 407', 1),
(128, 'Academic Building', '4th Floor', 'Room 408', 1),
(129, 'Academic Building', '5th Floor', 'Room 501', 1),
(130, 'Academic Building', '5th Floor', 'Room 502', 1),
(131, 'Academic Building', '5th Floor', 'Room 503', 1),
(132, 'Academic Building', '5th Floor', 'Room 504', 1),
(133, 'Academic Building', '5th Floor', 'Room 505', 1),
(134, 'Academic Building', '5th Floor', 'Room 506', 1),
(135, 'Academic Building', '5th Floor', 'Room 507', 1),
(136, 'Academic Building', '5th Floor', 'Room 508', 1),
(137, 'Academic Building', '5th Floor', 'Room 5SR', 1),
(138, 'Academic Building', '6th Floor', 'PE Room (6th Floor)', 1);

-- --------------------------------------------------------

--
-- Table structure for table `assignment_submissions`
--

CREATE TABLE `assignment_submissions` (
  `id` char(36) NOT NULL,
  `assignment_id` char(36) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `content` text DEFAULT NULL,
  `file_path` varchar(500) DEFAULT NULL,
  `status` enum('draft','submitted','graded') NOT NULL DEFAULT 'submitted',
  `submitted_at` datetime NOT NULL DEFAULT current_timestamp(),
  `grade` decimal(10,2) DEFAULT NULL,
  `feedback` text DEFAULT NULL,
  `graded_by` int(10) UNSIGNED DEFAULT NULL,
  `graded_at` datetime DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance_change_requests`
--

CREATE TABLE `attendance_change_requests` (
  `id` varchar(40) NOT NULL,
  `type` varchar(20) NOT NULL DEFAULT 'name',
  `requested_by_user_id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED DEFAULT NULL,
  `old_value` varchar(160) NOT NULL DEFAULT '',
  `new_value` varchar(160) NOT NULL DEFAULT '',
  `reason` varchar(250) NOT NULL DEFAULT '',
  `status` varchar(12) NOT NULL DEFAULT 'pending',
  `requested_at` datetime NOT NULL DEFAULT current_timestamp(),
  `decided_at` datetime DEFAULT NULL,
  `decided_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `note` varchar(250) NOT NULL DEFAULT '',
  `seen` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance_email_receipts`
--

CREATE TABLE `attendance_email_receipts` (
  `attendance_id` bigint(20) UNSIGNED DEFAULT NULL,
  `record_id` varchar(40) NOT NULL,
  `to_addr` varchar(120) NOT NULL,
  `sent_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance_face_templates`
--

CREATE TABLE `attendance_face_templates` (
  `student_id` int(10) UNSIGNED NOT NULL,
  `descriptor` text NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance_member_files`
--

CREATE TABLE `attendance_member_files` (
  `subject_id` int(10) UNSIGNED NOT NULL,
  `kind` varchar(10) NOT NULL,
  `data` mediumtext NOT NULL,
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `subject_type` varchar(20) NOT NULL DEFAULT 'student'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance_notification_history`
--

CREATE TABLE `attendance_notification_history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `channel` varchar(10) NOT NULL DEFAULT 'email',
  `to_addr` varchar(120) NOT NULL DEFAULT '',
  `student_id` int(10) UNSIGNED NOT NULL,
  `subject` varchar(160) NOT NULL DEFAULT '',
  `status` varchar(12) NOT NULL DEFAULT '',
  `reason` varchar(250) NOT NULL DEFAULT '',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance_notification_queue`
--

CREATE TABLE `attendance_notification_queue` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `channel` varchar(10) NOT NULL,
  `record_id` varchar(40) NOT NULL,
  `attendance_id` bigint(20) UNSIGNED DEFAULT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `att_status` varchar(10) NOT NULL DEFAULT '',
  `recipient` varchar(10) NOT NULL DEFAULT 'parent',
  `to_addr` varchar(120) NOT NULL DEFAULT '',
  `subject` varchar(160) NOT NULL DEFAULT '',
  `message` text NOT NULL,
  `state` varchar(12) NOT NULL DEFAULT 'Queued',
  `note` varchar(250) NOT NULL DEFAULT '',
  `due_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `sent_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance_records`
--

CREATE TABLE `attendance_records` (
  `attendance_id` bigint(20) UNSIGNED NOT NULL,
  `client_record_id` varchar(40) DEFAULT NULL,
  `module_code` varchar(40) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `class_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event_id` int(11) DEFAULT NULL,
  `schedule_id` varchar(60) DEFAULT NULL,
  `attendance_date` date NOT NULL,
  `time_in` datetime DEFAULT NULL,
  `time_out` datetime DEFAULT NULL,
  `status` varchar(30) NOT NULL,
  `recorded_by` int(10) UNSIGNED DEFAULT NULL,
  `notes_json` longtext DEFAULT NULL CHECK (json_valid(`notes_json`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `source_schedule_id` varchar(60) DEFAULT NULL,
  `source_subject_text` varchar(160) DEFAULT NULL,
  `source_block_text` varchar(80) DEFAULT NULL,
  `source_instructor_text` varchar(120) DEFAULT NULL,
  `source_time_in_text` varchar(20) DEFAULT NULL,
  `is_test` tinyint(1) NOT NULL DEFAULT 0,
  `source_event_timestamp` bigint(20) DEFAULT NULL,
  `source_extra` mediumtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance_sessions`
--

CREATE TABLE `attendance_sessions` (
  `session_id` bigint(20) UNSIGNED NOT NULL,
  `class_id` bigint(20) UNSIGNED DEFAULT NULL,
  `meeting_id` bigint(20) UNSIGNED DEFAULT NULL,
  `schedule_id` varchar(60) DEFAULT NULL,
  `att_date` date NOT NULL,
  `instructor` varchar(120) NOT NULL DEFAULT '',
  `subject` varchar(160) NOT NULL DEFAULT '',
  `start_time` varchar(10) NOT NULL DEFAULT '',
  `end_time` varchar(10) NOT NULL DEFAULT '',
  `started_at` bigint(20) NOT NULL DEFAULT 0,
  `closed_at` bigint(20) DEFAULT NULL,
  `opened_by` int(10) UNSIGNED DEFAULT NULL,
  `closed_by` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_password_resets`
--

CREATE TABLE `auth_password_resets` (
  `reset_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `module_code` varchar(40) NOT NULL,
  `token_hash` varchar(255) DEFAULT NULL,
  `status` varchar(25) NOT NULL DEFAULT 'Pending',
  `expires_at` datetime DEFAULT NULL,
  `attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `requested_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `resolved_at` datetime DEFAULT NULL,
  `resolved_by` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_sessions`
--

CREATE TABLE `auth_sessions` (
  `session_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `token_hash` varchar(255) NOT NULL,
  `module_code` varchar(40) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` datetime DEFAULT NULL,
  `revoked_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_sessions`
--

INSERT INTO `auth_sessions` (`session_id`, `user_id`, `token_hash`, `module_code`, `ip_address`, `user_agent`, `created_at`, `expires_at`, `revoked_at`) VALUES
(1, 300001, '32be53fc9ea08528173ac38c5437ee935288cac5ae7f83a664060eba2c53594b', 'billing', '192.168.1.56', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-14 07:41:56', '2026-11-15 15:41:56', NULL),
(2, 300016, 'd4c79364ee5317e6485a216d3ca08bdcc127ae2d93b41503596368032b84906e', 'billing', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-14 07:49:50', '2026-11-15 15:49:50', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ballots`
--

CREATE TABLE `ballots` (
  `ballot_id` bigint(20) NOT NULL,
  `candidate_id` int(11) NOT NULL,
  `cast_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `billing_enrollment_details`
--

CREATE TABLE `billing_enrollment_details` (
  `enrollment_id` int(10) UNSIGNED NOT NULL,
  `legacy_billing_enrollment_id` int(11) NOT NULL,
  `billing_uid` char(36) NOT NULL,
  `external_reference` varchar(60) DEFAULT NULL,
  `billing_status` enum('pre_enrolled','enrolled','dropped','withdrawn','cancelled') NOT NULL DEFAULT 'enrolled',
  `plan` enum('full','installment') NOT NULL DEFAULT 'installment',
  `units_snapshot` decimal(5,1) NOT NULL DEFAULT 0.0,
  `lab_units_snapshot` decimal(5,1) NOT NULL DEFAULT 0.0,
  `year_level_snapshot` tinyint(4) DEFAULT NULL,
  `course_snapshot` varchar(60) DEFAULT NULL,
  `student_type_snapshot` varchar(12) DEFAULT NULL,
  `source_label` varchar(30) DEFAULT NULL,
  `feed_signature` char(32) DEFAULT NULL,
  `assessed_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `billing_enrollment_details`
--

INSERT INTO `billing_enrollment_details` (`enrollment_id`, `legacy_billing_enrollment_id`, `billing_uid`, `external_reference`, `billing_status`, `plan`, `units_snapshot`, `lab_units_snapshot`, `year_level_snapshot`, `course_snapshot`, `student_type_snapshot`, `source_label`, `feed_signature`, `assessed_at`, `created_at`, `updated_at`) VALUES
(1, 14, '8d00ad4c-fc14-dc56-1f10-f57139a1f73f', 'onecampus-1', 'enrolled', 'installment', 9.0, 0.0, 1, 'BSIT', 'new', 'enrollment-system', 'afed994a7f2673e799b751aa5691833d', '2026-11-12 18:08:07', '2026-11-12 10:08:07', '2026-11-14 04:15:57'),
(2, 13, 'c625e41e-43a4-18e4-6d60-8172d2675946', 'onecampus-2', 'enrolled', 'installment', 6.0, 0.0, 2, 'BSBA', 'continuing', 'enrollment-system', 'e78e73c801bd7bf80c8966de3093cd00', '2026-11-12 18:08:06', '2026-11-12 10:08:06', '2026-11-14 04:15:57'),
(3, 12, 'af50443e-282d-09e8-4bec-79790fe2ef39', 'onecampus-3', 'enrolled', 'installment', 6.0, 0.0, 3, 'BSED', 'continuing', 'enrollment-system', '5fc59b8dea07c8f8d4535b7ce641bf4f', '2026-11-14 13:03:26', '2026-11-12 10:08:04', '2026-11-14 05:03:26'),
(4, 11, 'd8053b0e-ce9b-08f7-64da-7a32b798e81b', 'onecampus-4', 'enrolled', 'installment', 6.0, 0.0, 2, 'BSIT', 'continuing', 'enrollment-system', '76e437c5ffd4ad4799b9a5ea8c0c2371', '2026-11-12 18:08:02', '2026-11-12 10:08:02', '2026-11-14 04:15:57');

-- --------------------------------------------------------

--
-- Table structure for table `billing_invoices`
--

CREATE TABLE `billing_invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `invoice_no` varchar(32) DEFAULT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `fee_id` int(11) NOT NULL,
  `description` varchar(160) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `status` enum('issued','part_paid','paid','voided') NOT NULL DEFAULT 'issued',
  `due_on` date DEFAULT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `void_reason` varchar(250) DEFAULT NULL,
  `voided_by` int(10) UNSIGNED DEFAULT NULL,
  `voided_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `module_code` varchar(40) NOT NULL DEFAULT 'eteeap',
  `enrollment_id` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `billing_period_settings`
--

CREATE TABLE `billing_period_settings` (
  `period_id` int(10) UNSIGNED NOT NULL,
  `legacy_billing_term_id` int(11) NOT NULL,
  `due_prelim` date DEFAULT NULL,
  `due_midterm` date DEFAULT NULL,
  `due_prefinal` date DEFAULT NULL,
  `due_final` date DEFAULT NULL,
  `is_current_billing` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `billing_period_settings`
--

INSERT INTO `billing_period_settings` (`period_id`, `legacy_billing_term_id`, `due_prelim`, `due_midterm`, `due_prefinal`, `due_final`, `is_current_billing`) VALUES
(1, 1000001, NULL, NULL, NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `blocks`
--

CREATE TABLE `blocks` (
  `block_id` int(10) UNSIGNED NOT NULL,
  `program_id` int(10) UNSIGNED NOT NULL,
  `period_id` int(10) UNSIGNED NOT NULL,
  `year_level` tinyint(3) UNSIGNED NOT NULL,
  `block_code` varchar(30) NOT NULL,
  `capacity` int(10) UNSIGNED DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blocks`
--

INSERT INTO `blocks` (`block_id`, `program_id`, `period_id`, `year_level`, `block_code`, `capacity`, `status`) VALUES
(1, 1, 1, 1, 'IT-1A', 40, 'Active'),
(2, 1, 1, 2, 'IT-2B', 40, 'Active'),
(3, 2, 1, 2, 'BA-2A', 40, 'Active'),
(4, 2, 1, 1, 'BA-1B', 40, 'Active'),
(5, 3, 1, 3, 'ED-3B', 40, 'Active'),
(6, 4, 1, 1, 'EE-1A', 40, 'Active'),
(7, 5, 1, 4, 'CR-4A', 40, 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `id` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `year` int(11) NOT NULL,
  `category` varchar(100) NOT NULL,
  `isbn` varchar(50) DEFAULT NULL,
  `call_number` varchar(100) DEFAULT NULL,
  `shelf` varchar(150) DEFAULT NULL,
  `total_copies` int(11) NOT NULL DEFAULT 1,
  `available_copies` int(11) NOT NULL DEFAULT 1,
  `cover` text DEFAULT NULL,
  `synopsis` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT 550.00,
  `sale_stock` int(11) NOT NULL DEFAULT 5,
  `condition_grade` varchar(100) DEFAULT 'Brand New Official Edition',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `title`, `author`, `year`, `category`, `isbn`, `call_number`, `shelf`, `total_copies`, `available_copies`, `cover`, `synopsis`, `price`, `sale_stock`, `condition_grade`, `created_at`) VALUES
('BK-00101', 'Introduction to Algorithms (4th Edition)', 'Thomas H. Cormen, Charles E. Leiserson, Ronald L. Rivest, Clifford Stein', 2022, 'Information Technology', '978-0262046305', 'QA76.6.I585 2022', 'Shelf IT-01: Algorithms & Data Structures', 4, 4, 'https://images.unsplash.com/photo-1532012164546-f432f2e3edd4?w=300&q=80', 'Comprehensive foundation of algorithms, sorting, graph theory, dynamic programming, and computational complexity.', 650.00, 3, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00102', 'Data Structures and Algorithm Analysis in C++ (4th Global Ed)', 'Mark Allen Weiss', 2021, 'Information Technology', '978-0132847377', 'QA76.73.C153 W45 2021', 'Shelf IT-01: Algorithms & Data Structures', 4, 4, 'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?w=300&q=80', 'Rigorous exploration of abstract data types, balanced search trees, hashing algorithms, and asymptotic complexity in C++.', 667.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00103', 'Grokking Algorithms: Illustrated Guide for Programmers (2nd Ed)', 'Aditya Y. Bhargava', 2024, 'Information Technology', '978-1633438538', 'QA76.9.A43 B43 2024', 'Shelf IT-01: Algorithms & Data Structures', 5, 5, 'https://images.unsplash.com/photo-1516259762381-22954d7d3ad2?w=300&q=80', 'Visual and conceptual guide to binary search, Dijkstra algorithm, dynamic programming, and k-nearest neighbors.', 684.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00104', 'Advanced Data Structures and Competitive Programming', 'Steven Halim, Felix Halim', 2023, 'Information Technology', '978-9811438318', 'QA76.6.H355 2023', 'Shelf IT-01: Algorithms & Data Structures', 3, 3, 'https://images.unsplash.com/photo-1509228468518-180dd4864904?w=300&q=80', 'Segment trees, Fenwick trees, suffix automata, and optimization strategies for programming contests and technical interviews.', 701.00, 4, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00105', 'Python Algorithms: Mastering Basic Algorithms in Python 3', 'Magnus Lie Hetland', 2025, 'Information Technology', '978-1484295281', 'QA76.73.P98 H48 2025', 'Shelf IT-01: Algorithms & Data Structures', 4, 4, 'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=300&q=80', 'Algorithm design and graph traversal paradigms utilizing modern idiomatic Python data structures and generators.', 718.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00106', 'Fundamentals of Database Systems (7th Edition / Updated)', 'Ramez Elmasri, Shamkant B. Navathe', 2021, 'Information Technology', '978-0133970777', 'QA76.9.D3 E43 2021', 'Shelf IT-02: Database Systems & Big Data', 5, 5, 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=300&q=80', 'In-depth treatment of relational databases, SQL optimization, normal forms, transaction ACID properties, and indexing.', 735.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00107', 'Fundamentals of Data Engineering & Real-Time Analytics', 'Joe Reis, Matt Housley', 2026, 'Information Technology', '978-1098108304', 'QA76.9.B45 R45 2026', 'Shelf IT-02: Database Systems & Big Data', 3, 3, 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=300&q=80', 'End-to-end data pipeline lifecycle, stream processing, data warehousing, lakehouses, orchestration, and big data governance.', 752.00, 5, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00108', 'Designing Data-Intensive Applications: Reliable Systems', 'Martin Kleppmann', 2022, 'Information Technology', '978-1449373320', 'QA76.9.D3 K54 2022', 'Shelf IT-02: Database Systems & Big Data', 4, 4, 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=300&q=80', 'Key principles of replication, partitioning, transactions, consensus, batch processing, and streaming data architectures.', 769.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00109', 'Learning SQL: Generate, Manipulate, and Retrieve Data (3rd Ed)', 'Alan Beaulieu', 2023, 'Information Technology', '978-1492057611', 'QA76.73.S67 B43 2023', 'Shelf IT-02: Database Systems & Big Data', 4, 4, 'https://images.unsplash.com/photo-1544383835-bda2bc66a55d?w=300&q=80', 'Comprehensive tutorial on SQL queries, joins, subqueries, grouping, analytic window functions, and transaction control.', 786.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00110', 'NoSQL Distilled: A Brief Guide to Polyglot Persistence', 'Pramod J. Sadalage, Martin Fowler', 2024, 'Information Technology', '978-0321826626', 'QA76.9.D3 S24 2024', 'Shelf IT-02: Database Systems & Big Data', 3, 3, 'https://images.unsplash.com/photo-1507842229451-7f01be8610ce?w=300&q=80', 'Architecture and selection criteria for document stores, key-value databases, wide-column families, and graph engines.', 803.00, 6, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00111', 'Modern Operating Systems (5th Global Edition)', 'Andrew S. Tanenbaum, Herbert Bos', 2023, 'Information Technology', '978-0137588831', 'QA76.76.O63 T35 2023', 'Shelf IT-03: Operating Systems & Infrastructure', 4, 4, 'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=300&q=80', 'Explores process synchronization, memory virtualization, distributed file systems, kernel architecture, and security.', 820.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00112', 'Cloud Infrastructure, DevOps & Containerization', 'Thomas Erl, Zaigham Mahmood, Richard Puttick', 2025, 'Information Technology', '978-0133858563', 'QA76.585.E75 2025', 'Shelf IT-03: Operating Systems & Infrastructure', 4, 4, 'https://images.unsplash.com/photo-1544197150-b99a580bb7a8?w=300&q=80', 'Cloud-native microservices, Docker container orchestration, Kubernetes, CI/CD automated deployment pipelines, and resilience.', 657.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00113', 'Operating System Concepts (10th Enhanced Edition)', 'Abraham Silberschatz, Peter Baer Galvin, Greg Gagne', 2021, 'Information Technology', '978-1119800361', 'QA76.76.O63 S55 2021', 'Shelf IT-03: Operating Systems & Infrastructure', 4, 4, 'https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=300&q=80', 'The foundational dinosaur book covering thread scheduling, deadlocks, virtual memory page replacement, and storage systems.', 674.00, 7, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00114', 'Linux Kernel Development (4th Updated Ed)', 'Robert Love', 2022, 'Information Technology', '978-0672329463', 'QA76.76.O63 L68 2022', 'Shelf IT-03: Operating Systems & Infrastructure', 3, 3, 'https://images.unsplash.com/photo-1629654297299-c8506221ca97?w=300&q=80', 'Hands-on guide to Linux kernel architecture, system calls, interrupt handlers, memory allocators, and VFS file systems.', 691.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00115', 'The DevOps Handbook: World-Class Agility & Reliability (2nd Ed)', 'Gene Kim, Jez Humble, Patrick Debois, John Willis', 2024, 'Information Technology', '978-1950508402', 'HD30.2.K56 2024', 'Shelf IT-03: Operating Systems & Infrastructure', 4, 4, 'https://images.unsplash.com/photo-1461749280684-dccba630e2f6?w=300&q=80', 'Implementing fast flow, feedback loops, automated testing, telemetry monitoring, and continuous learning culture.', 708.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00116', 'Clean Architecture: A Craftsman\'s Guide to Software Structure', 'Robert C. Martin', 2022, 'Information Technology', '978-0134494166', 'QA76.76.C64 M37 2022', 'Shelf IT-04: Software Engineering & Agile Design', 4, 4, 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=300&q=80', 'Universal rules of software architecture, separation of concerns, dependency inversion, and enterprise design.', 725.00, 8, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00117', 'Design Patterns: Elements of Reusable Object-Oriented Software', 'Erich Gamma, Richard Helm, Ralph Johnson, John Vlissides', 2021, 'Information Technology', '978-0201633610', 'QA76.64.D47 2021', 'Shelf IT-04: Software Engineering & Agile Design', 4, 4, 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=300&q=80', 'The Gang of Four classic covering creational, structural, and behavioral design patterns for maintainable object systems.', 742.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00118', 'Refactoring: Improving the Design of Existing Code (2nd Ed)', 'Martin Fowler', 2023, 'Information Technology', '978-0134757599', 'QA76.76.R42 F69 2023', 'Shelf IT-04: Software Engineering & Agile Design', 3, 3, 'https://images.unsplash.com/photo-1522071820081-009f0129c71c?w=300&q=80', 'Catalog of refactoring techniques, code smell identification, unit testing harnesses, and incremental code quality improvement.', 759.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00119', 'Domain-Driven Design: Tackling Complexity in Software Heart', 'Eric Evans', 2024, 'Information Technology', '978-0321125217', 'QA76.76.D47 E93 2024', 'Shelf IT-04: Software Engineering & Agile Design', 3, 3, 'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=300&q=80', 'Ubiquitous language, bounded contexts, entities, value objects, aggregates, and domain model mapping in enterprise apps.', 776.00, 9, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00120', 'Software Engineering: A Practitioner\'s Approach (9th Global Ed)', 'Roger S. Pressman, Bruce R. Maxim', 2025, 'Information Technology', '978-1260548006', 'QA76.758.P74 2025', 'Shelf IT-04: Software Engineering & Agile Design', 5, 5, 'https://images.unsplash.com/photo-1531403009284-440f080d1e12?w=300&q=80', 'Comprehensive text spanning Agile frameworks, requirement elicitation, software testing, DevSecOps, and project metrics.', 793.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00121', 'Computer Networking: A Top-Down Approach (8th Edition)', 'James F. Kurose, Keith W. Ross', 2022, 'Information Technology', '978-0136681557', 'TK5105.5.K87 2022', 'Shelf IT-05: Computer Networks & Cyber Defense', 4, 4, 'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?w=300&q=80', 'Layer-by-layer exploration of TCP/IP, wireless and mobile networking, SDN, routing algorithms, and end-to-end security.', 810.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00122', 'Cybersecurity Defense & Incident Response Essentials', 'Charles J. Brooks, Christopher Grow, Philip Craig', 2023, 'Information Technology', '978-1119362395', 'QA76.9.A25 B76 2023', 'Shelf IT-05: Computer Networks & Cyber Defense', 3, 3, 'https://images.unsplash.com/photo-1563986768609-322da13575f3?w=300&q=80', 'Practical defensive security techniques, perimeter firewalls, penetration testing fundamentals, encryption, and forensic audit.', 827.00, 10, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00123', 'Network Security Essentials: Applications and Standards (6th Ed)', 'William Stallings', 2021, 'Information Technology', '978-0134444956', 'TK5105.59.S72 2021', 'Shelf IT-05: Computer Networks & Cyber Defense', 4, 4, 'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=300&q=80', 'Applied cryptography, TLS protocol specifications, IPsec VPNs, wireless security standards, and malicious software countermeasures.', 664.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00124', 'Practical Malware Analysis: Dissecting Malicious Software', 'Michael Sikorski, Andrew Honig', 2024, 'Information Technology', '978-1593272906', 'QA76.76.C68 S55 2024', 'Shelf IT-05: Computer Networks & Cyber Defense', 3, 3, 'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?w=300&q=80', 'Dynamic and static analysis in sandboxes, x86 assembly debugging, IDA Pro reverse engineering, and threat intelligence extraction.', 681.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00125', 'Cloud Security and Privacy: Ethical Hacking in Enterprise Cloud', 'Tim Mather, Subra Kumaraswamy, Shahed Latif', 2025, 'Information Technology', '978-1492095439', 'QA76.585.M38 2025', 'Shelf IT-05: Computer Networks & Cyber Defense', 4, 4, 'https://images.unsplash.com/photo-1544197150-b99a580bb7a8?w=300&q=80', 'Zero trust architecture, IAM role enforcement, Kubernetes pod security, cloud compliance standards, and automated vulnerability scanning.', 698.00, 3, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00126', 'Systems Analysis and Design (10th Edition)', 'Kenneth E. Kendall, Julie E. Kendall', 2023, 'Information Technology', '978-0134817743', 'QA76.9.S88 K45 2023', 'Shelf IT-06: Systems Analysis & Integration', 4, 4, 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=300&q=80', 'Agile, object-oriented, and classical methods for systems modeling, user requirements elicitation, and enterprise integration.', 715.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00127', 'Full-Stack Web Application Integration with React & Node', 'Alex Banks, Eve Porcello', 2024, 'Information Technology', '978-1492051725', 'QA76.73.J39 B36 2024', 'Shelf IT-06: Systems Analysis & Integration', 4, 4, 'https://images.unsplash.com/photo-1507238691740-187a5b1d37b8?w=300&q=80', 'Modern full-stack web integration patterns, REST & GraphQL APIs, client-side state caching, and responsive web systems.', 732.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00128', 'Enterprise Integration Patterns: Designing Messaging Systems', 'Gregor Hohpe, Bobby Woolf', 2021, 'Information Technology', '978-0321200686', 'TK5105.5.H64 2021', 'Shelf IT-06: Systems Analysis & Integration', 3, 3, 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=300&q=80', 'Message routing, transformation, message endpoints, asynchronous RPC, and event-driven architecture blueprints.', 749.00, 4, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00129', 'Microservices Patterns: With Examples in Java', 'Chris Richardson', 2022, 'Information Technology', '978-1617294549', 'QA76.76.A65 R53 2022', 'Shelf IT-06: Systems Analysis & Integration', 4, 4, 'https://images.unsplash.com/photo-1519389950473-47ba0277781c?w=300&q=80', 'Saga pattern, API gateways, CQRS, event sourcing, transaction outbox, and service mesh integration.', 766.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00130', 'Building Evolutionary Architectures: Automated Governance', 'Neal Ford, Rebecca Parsons, Patrick Kua', 2025, 'Information Technology', '978-1492097549', 'QA76.76.D47 F67 2025', 'Shelf IT-06: Systems Analysis & Integration', 3, 3, 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=300&q=80', 'Architectural fitness functions, incremental change governance, continuous verification, and evolutionary systems design.', 783.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00131', 'Artificial Intelligence: A Modern Approach (4th Edition)', 'Stuart Russell, Peter Norvig', 2022, 'Information Technology', '978-0134610993', 'Q335.R87 2022', 'Shelf IT-07: Artificial Intelligence & Machine Learning', 3, 3, 'https://images.unsplash.com/photo-1620712943543-bcc4688e7485?w=300&q=80', 'Definitive guide covering intelligent agents, automated reasoning, deep learning, NLP, computer vision, and AI ethics.', 800.00, 5, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00132', 'Hands-On Machine Learning with Scikit-Learn, Keras, and TF (3rd Ed)', 'Aurélien Géron', 2023, 'Information Technology', '978-1098125974', 'Q325.5.G47 2023', 'Shelf IT-07: Artificial Intelligence & Machine Learning', 4, 4, 'https://images.unsplash.com/photo-1677442136019-21780efad99a?w=300&q=80', 'Practical machine learning workflows, convolutional neural networks, transformers, generative models, and reinforcement learning.', 817.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00133', 'Deep Learning (Adaptive Computation and Machine Learning)', 'Ian Goodfellow, Yoshua Bengio, Aaron Courville', 2021, 'Information Technology', '978-0262035613', 'Q325.5.G66 2021', 'Shelf IT-07: Artificial Intelligence & Machine Learning', 3, 3, 'https://images.unsplash.com/photo-1507146426996-ef05306b995a?w=300&q=80', 'Mathematical foundations of linear algebra, probability, backpropagation, autoencoders, and deep generative architectures.', 654.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00134', 'Natural Language Processing with Transformers (2nd Edition)', 'Lewis Tunstall, Leandro von Werra, Thomas Wolf', 2024, 'Information Technology', '978-1098136796', 'QA76.9.N38 T86 2024', 'Shelf IT-07: Artificial Intelligence & Machine Learning', 4, 4, 'https://images.unsplash.com/photo-1534972195531-a756b1126f24?w=300&q=80', 'Fine-tuning BERT, GPT, and RoBERTa models using Hugging Face Transformers for sentiment analysis, QA, and summarization.', 671.00, 6, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00135', 'Generative AI and Large Language Models in Enterprise', 'Benjamin Cowen, Priya Sharma', 2026, 'Information Technology', '978-1492099321', 'QA76.9.A43 C69 2026', 'Shelf IT-07: Artificial Intelligence & Machine Learning', 3, 3, 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=300&q=80', 'Retrieval-Augmented Generation (RAG), vector embeddings, agentic reasoning loops, prompt engineering, and LLM governance.', 688.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00136', 'Human-Computer Interaction: Design & UX Evaluation', 'Alan Dix, Janet Finlay, Gregory D. Abowd', 2024, 'Information Technology', '978-0130461094', 'QA76.9.H85 D59 2024', 'Shelf IT-08: Human-Computer Interaction & UI/UX', 3, 3, 'https://images.unsplash.com/photo-1581291518857-4e27b48ff24e?w=300&q=80', 'Principles of interaction design, usability engineering, heuristic evaluation, cognitive walkthroughs, and modern UI architectures.', 705.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00137', 'Don\'t Make Me Think, Revisited: Usability Web and Mobile (3rd Ed)', 'Steve Krug', 2021, 'Information Technology', '978-0321965516', 'QA76.9.U83 K78 2021', 'Shelf IT-08: Human-Computer Interaction & UI/UX', 5, 5, 'https://images.unsplash.com/photo-1586717791821-3f44a563fa4c?w=300&q=80', 'Common sense approach to web usability, visual hierarchy, billboarding design, and user-testing navigation ergonomics.', 722.00, 7, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00138', 'The Design of Everyday Things (Revised & Expanded Ed)', 'Don Norman', 2022, 'Information Technology', '978-0465050659', 'TS171.4.N67 2022', 'Shelf IT-08: Human-Computer Interaction & UI/UX', 4, 4, 'https://images.unsplash.com/photo-1507238691740-187a5b1d37b8?w=300&q=80', 'Psychology of cognitive affordances, signifiers, mapping, feedback, and human-centered design failures.', 739.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00139', 'About Face: The Essentials of Interaction Design (4th Edition)', 'Alan Cooper, Robert Reimann, David Cronin, Christopher Noessel', 2023, 'Information Technology', '978-1118766576', 'QA76.9.H85 C66 2023', 'Shelf IT-08: Human-Computer Interaction & UI/UX', 3, 3, 'https://images.unsplash.com/photo-1551836022-d5d88e9218df?w=300&q=80', 'Goal-directed design methodology, persona creation, scenario modeling, form factors, and interactive wireframing.', 756.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00140', 'Design Systems: A Practical Guide to Creating Scalable UI', 'Alla Kholmatova', 2025, 'Information Technology', '978-3945749586', 'QA76.9.U83 K46 2025', 'Shelf IT-08: Human-Computer Interaction & UI/UX', 4, 4, 'https://images.unsplash.com/photo-1542744094-3a3172720a4a?w=300&q=80', 'Building modular design tokens, accessible UI components, documentation style guides, and Figma-to-code synchronizations.', 773.00, 8, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00141', 'Intermediate Accounting (Vol 1, 2022 Edition)', 'Conrado T. Valix, Christian Aris M. Valix', 2022, 'Accountancy', '978-9710165848', 'HF5635.V35 2022', 'Stack F • Shelf 1: Financial & Cost Accounting', 4, 4, 'https://images.unsplash.com/photo-1554224155-8d04cb21cd6c?w=400&q=80', 'PFRS/IFRS compliant financial reporting, asset measurement, receivables, inventories, and property, plant & equipment.', 720.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00142', 'Cost Accounting & Control (2023 Edition)', 'Pedro P. Guerrero, Jose F. Peralta', 2023, 'Accountancy', '978-9710165923', 'HF5686.C8 G84 2023', 'Stack F • Shelf 1: Financial & Cost Accounting', 4, 4, 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=400&q=80', 'Job order costing, process costing, activity-based costing (ABC), joint product costing, and standard cost variance analysis.', 737.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00143', 'Financial Accounting and Reporting (2024 Edition)', 'Zeus Vernon B. Millan', 2024, 'Accountancy', '978-9710166104', 'HF5636.M55 2024', 'Stack F • Shelf 1: Financial & Cost Accounting', 5, 5, 'https://images.unsplash.com/photo-1450133064473-71024230f91b?w=400&q=80', 'Conceptual framework for financial reporting, statement of financial position, statement of comprehensive income, and cash flows.', 754.00, 9, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00144', 'Advanced Financial Accounting and Reporting (2021 Edition)', 'Antonio J. Dayag', 2021, 'Accountancy', '978-9710165701', 'HF5635.D39 2021', 'Stack F • Shelf 1: Financial & Cost Accounting', 3, 3, 'https://images.unsplash.com/photo-1554224154-26032ffc0d07?w=400&q=80', 'Partnership accounting, corporate liquidations, business combinations, consolidated financial statements, and foreign currency transactions.', 591.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00145', 'Management Accounting: Concepts & Empirical Applications (2025 Ed)', 'Franklin T. Agamata', 2025, 'Accountancy', '978-9710166227', 'HF5657.4.A33 2025', 'Stack F • Shelf 1: Financial & Cost Accounting', 4, 4, 'https://images.unsplash.com/photo-1554224155-6726b3ff858f?w=400&q=80', 'Cost-volume-profit analysis, financial statement analysis, operating leverage, operational budgeting, and performance measurement.', 608.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00146', 'Auditing and Assurance Services: An Integrated Approach (17th Ed)', 'Alvin A. Arens, Randal J. Elder, Mark S. Beasley', 2021, 'Accountancy', '978-0135443705', 'HF5667.A69 2021', 'Stack F • Shelf 2: Auditing, Assurance & Internal Control', 4, 4, 'https://images.unsplash.com/photo-1590283603385-17ffb3a7f29f?w=400&q=80', 'Auditing standards, evidence gathering, audit sampling techniques, internal control over financial reporting, and audit reports.', 625.00, 10, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00147', 'Auditing Theory: Philippine Standards on Auditing (2023 Edition)', 'Gerardo S. Roque', 2023, 'Accountancy', '978-9710165930', 'HF5667.R67 2023', 'Stack F • Shelf 2: Auditing, Assurance & Internal Control', 4, 4, 'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=400&q=80', 'Comprehensive review of PSAs, risk assessment procedures, auditor responsibilities regarding fraud, and quality control.', 642.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00148', 'Auditing Problems: Practical Reviewers for CPALE (2022 Edition)', 'Gerardo S. Roque', 2022, 'Accountancy', '978-9710165855', 'HF5667.15.R67 2022', 'Stack F • Shelf 2: Auditing, Assurance & Internal Control', 3, 3, 'https://images.unsplash.com/photo-1563986768609-322da13575f3?w=400&q=80', 'Comprehensive problem solving for audit of cash, receivables, inventories, investments, liabilities, and stockholders equity.', 659.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00149', 'Information Systems Auditing & Internal Control (2024 Edition)', 'David C. Yang, Maria Elena Ramos', 2024, 'Accountancy', '978-9710166111', 'HF5668.25.Y36 2024', 'Stack F • Shelf 2: Auditing, Assurance & Internal Control', 3, 3, 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=400&q=80', 'IT governance, COBIT framework, general controls, application controls, cybersecurity audits, and computer-assisted audit tools (CAATs).', 676.00, 3, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00150', 'Forensic Accounting and Fraud Examination (3rd Edition)', 'William S. Hopwood, Jay J. Leiner, George R. Young', 2025, 'Accountancy', '978-1260247343', 'HF5668.25.H67 2025', 'Stack F • Shelf 2: Auditing, Assurance & Internal Control', 4, 4, 'https://images.unsplash.com/photo-1579532537598-459ecdaf39cc?w=400&q=80', 'Fraud prevention, detection, investigation methodologies, digital evidence analysis, and expert witness testimony standards.', 693.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00151', 'Income Taxation with Special Laws and TRAIN Act (2022 Edition)', 'Enrico D. Tabag, Earl Jimson R. Garcia', 2022, 'Accountancy', '978-9710165862', 'HJ4781.T33 2022', 'Stack F • Shelf 3: Philippine Taxation & Regulatory Framework', 5, 5, 'https://images.unsplash.com/photo-1618042164219-62c820f10723?w=400&q=80', 'Individual and corporate income tax computations under the National Internal Revenue Code and CREATE Act reforms.', 710.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00152', 'Transfer and Business Taxation (2023 Edition)', 'Enrico D. Tabag, Earl Jimson R. Garcia', 2023, 'Accountancy', '978-9710165947', 'HJ5815.P6 T33 2023', 'Stack F • Shelf 3: Philippine Taxation & Regulatory Framework', 4, 4, 'https://images.unsplash.com/photo-1520607164069-c5b03dd77535?w=400&q=80', 'Estate tax, donor tax, Value-Added Tax (VAT), percentage taxes, documentary stamp taxes, and local business taxation.', 727.00, 4, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00153', 'The Law on Obligations and Contracts (2021 Edition)', 'Hector S. De Leon, Hector M. De Leon Jr.', 2021, 'Accountancy', '978-9716918809', 'KPM810.D45 2021', 'Stack F • Shelf 3: Philippine Taxation & Regulatory Framework', 5, 5, 'https://images.unsplash.com/photo-1559526324-4b87b5e36e44?w=400&q=80', 'Civil code provisions governing legal obligations, essential elements of contracts, defective contracts, and remedies for breach.', 744.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00154', 'Regulatory Framework for Business Transactions (2024 Edition)', 'Kenneth Manuel, Christian Dela Cruz', 2024, 'Accountancy', '978-9710166128', 'KPM856.M36 2024', 'Stack F • Shelf 3: Philippine Taxation & Regulatory Framework', 4, 4, 'https://images.unsplash.com/photo-1444653614773-995cb1ef9028?w=400&q=80', 'Revised Corporation Code of the Philippines (RA 11232), Securities Regulation Code, Banking Laws, and Data Privacy Act (RA 10173).', 581.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00155', 'Strategic Business Tax Planning and Ethical Compliance (2026 Edition)', 'Arthur C. Reyes, CPA', 2026, 'Accountancy', '978-9710166302', 'HJ2321.R49 2026', 'Stack F • Shelf 3: Philippine Taxation & Regulatory Framework', 4, 4, 'https://images.unsplash.com/photo-1512428559087-560fa5ceab42?w=400&q=80', 'Corporate tax management, tax minimization vs evasion, transfer pricing guidelines, and professional accounting code of ethics.', 598.00, 5, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00156', 'Structural Analysis (10th Global Edition in SI Units)', 'Russell C. Hibbeler', 2022, 'Civil Engineering', '978-1292247137', 'TA645.H53 2022', 'Stack G • Shelf 1: Structural Analysis & Steel Design', 4, 4, 'https://images.unsplash.com/photo-1503387762-592deb58ef4e?w=400&q=80', 'Theory and application of structural analysis for beams, trusses, and frames, displacement methods, and moment distribution.', 755.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00157', 'Design of Reinforced Concrete (10th Edition / SI Version)', 'Jack C. McCormac, Russell H. Brown', 2021, 'Civil Engineering', '978-1118879108', 'TA683.2.M38 2021', 'Stack G • Shelf 1: Structural Analysis & Steel Design', 4, 4, 'https://images.unsplash.com/photo-1541888946425-d0fbb186f5f7?w=400&q=80', 'ACI 318 and NSCP compliant flexural design, shear design of reinforced concrete beams, columns, footings, and retaining walls.', 772.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00158', 'Steel Structures: Design and Behavior (5th Updated Edition)', 'Charles G. Salmon, John E. Johnson, Faris A. Malhas', 2023, 'Civil Engineering', '978-0131885561', 'TA684.S24 2023', 'Stack G • Shelf 1: Structural Analysis & Steel Design', 3, 3, 'https://images.unsplash.com/photo-1513694203232-719a280e022f?w=400&q=80', 'Load and Resistance Factor Design (LRFD) of tension members, compression columns, beams, bolted and welded structural connections.', 789.00, 6, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00159', 'Earthquake Engineering & Seismic Design of Buildings (2024 Ed)', 'Anil K. Chopra', 2024, 'Civil Engineering', '978-0134555126', 'TA654.6.C48 2024', 'Stack G • Shelf 1: Structural Analysis & Steel Design', 3, 3, 'https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=400&q=80', 'Structural dynamics of single- and multi-degree-of-freedom systems, response spectrum analysis, and NSCP seismic load provisions.', 806.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00160', 'Modern Timber and Composite Structures Engineering', 'David E. Breyer, Kenneth J. Fridley, Kelly E. Cobeen', 2025, 'Civil Engineering', '978-1260128673', 'TA666.B74 2025', 'Stack G • Shelf 1: Structural Analysis & Steel Design', 4, 4, 'https://images.unsplash.com/photo-1581092335397-9583fe92d232?w=400&q=80', 'Engineered wood products, cross-laminated timber (CLT), hybrid composite beams, and modern wind-load structural resistance.', 823.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00161', 'Principles of Geotechnical Engineering (9th Edition / SI Version)', 'Braja M. Das, Khaled Sobhan', 2022, 'Civil Engineering', '978-1305970939', 'TA710.D348 2022', 'Stack G • Shelf 2: Geotechnical Engineering & Fluid Mechanics', 4, 4, 'https://images.unsplash.com/photo-1504307651254-35680f356dfd?w=400&q=80', 'Soil composition, grain size distribution, Atterberg limits, permeability, seepage, consolidation, and shear strength of soils.', 840.00, 7, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00162', 'Foundation Design: Principles and Practices (3rd Global Edition)', 'Donald P. Coduto, William A. Kitch, Man-chu Ronald Yeung', 2021, 'Civil Engineering', '978-0133411898', 'TA775.C63 2021', 'Stack G • Shelf 2: Geotechnical Engineering & Fluid Mechanics', 4, 4, 'https://images.unsplash.com/photo-1584467735871-8e85353a8413?w=400&q=80', 'Bearing capacity of shallow foundations, spread footings, mat foundations, deep piles, drilled shafts, and slope stability.', 857.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00163', 'Fluid Mechanics for Civil and Environmental Engineers', 'Robert L. Mott, Joseph A. Untener', 2023, 'Civil Engineering', '978-0134446936', 'TA357.M68 2023', 'Stack G • Shelf 2: Geotechnical Engineering & Fluid Mechanics', 4, 4, 'https://images.unsplash.com/photo-1508873696983-2df5293cb32f?w=400&q=80', 'Fluid statics, continuity equation, Bernoulli theorem, laminar and turbulent pipe flow, energy losses, and open channel hydraulics.', 874.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00164', 'Hydrology and Water Resources Engineering (2024 Edition)', 'Patra K. C.', 2024, 'Civil Engineering', '978-9389583199', 'TC145.P38 2024', 'Stack G • Shelf 2: Geotechnical Engineering & Fluid Mechanics', 3, 3, 'https://images.unsplash.com/photo-1581092580497-e0d23cbdf1dc?w=400&q=80', 'Precipitation analysis, hydrograph theory, flood routing, groundwater hydrology, reservoir planning, and drainage design.', 891.00, 8, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00165', 'Environmental Engineering & Wastewater Treatment Systems', 'Mackenzie L. Davis', 2025, 'Civil Engineering', '978-1260570755', 'TD145.D38 2025', 'Stack G • Shelf 2: Geotechnical Engineering & Fluid Mechanics', 4, 4, 'https://images.unsplash.com/photo-1516156008625-3a9d6067fab5?w=400&q=80', 'Water quality engineering, biological wastewater treatment, sludge digestion, air pollution dispersion, and solid waste landfills.', 728.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00166', 'Elementary Surveying: An Introduction to Geomatics (16th Ed)', 'Charles D. Ghilani', 2022, 'Civil Engineering', '978-0136822837', 'TA545.G45 2022', 'Stack G • Shelf 3: Surveying & Transportation', 5, 5, 'https://images.unsplash.com/photo-1581094794329-c8112a89af12?w=400&q=80', 'Distance measurement, leveling, total station traverse surveys, topographic mapping, GNSS/GPS positioning, and photogrammetry.', 745.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00167', 'Highway Engineering and Traffic Analysis (7th Edition)', 'Fred L. Mannering, Scott S. Washburn', 2021, 'Civil Engineering', '978-1119493709', 'TE145.M36 2021', 'Stack G • Shelf 3: Surveying & Transportation', 4, 4, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400&q=80', 'Geometric design of highways, horizontal and vertical alignment, sight distance, pavement materials, and traffic flow theory.', 762.00, 9, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00168', 'Construction Planning, Equipment, and Methods (9th Edition)', 'Robert L. Peurifoy, Clifford J. Schexnayder, Aviad Shapira', 2023, 'Civil Engineering', '978-1260108804', 'TH438.P48 2023', 'Stack G • Shelf 3: Surveying & Transportation', 4, 4, 'https://images.unsplash.com/photo-1581092795360-fd1ca04f0952?w=400&q=80', 'Earthmoving calculations, heavy equipment productivity, crane operations, concrete batching, and construction safety protocols.', 779.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00169', 'Project Management for Civil Engineers: CPM & PERT Scheduling', 'Max B. Hendrickson, Chris T. Hendrickson', 2024, 'Civil Engineering', '978-0133496925', 'TA190.H46 2024', 'Stack G • Shelf 3: Surveying & Transportation', 3, 3, 'https://images.unsplash.com/photo-1513836279014-a89f7a76ae86?w=400&q=80', 'Critical path method, Gantt scheduling, cost estimation, cash flow forecasting, bid preparation, and construction contracts.', 796.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00170', 'Transportation Systems Engineering & Smart Mobility Infrastructure', 'C. S. Papacostas, P. D. Prevedouros', 2026, 'Civil Engineering', '978-0135808771', 'HE151.P37 2026', 'Stack G • Shelf 3: Surveying & Transportation', 4, 4, 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=400&q=80', 'Urban transit planning, Intelligent Transportation Systems (ITS), traffic simulation modeling, and sustainable pedestrian corridors.', 813.00, 10, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00171', 'Entrepreneurship: Successfully Launching New Ventures (6th Global Ed)', 'Bruce R. Barringer, R. Duane Ireland', 2022, 'Entrepreneurship', '978-0134729534', 'HB615.B37 2022', 'Stack H • Shelf 1: Innovation & Venture Planning', 4, 4, 'https://images.unsplash.com/photo-1519389950473-47ba0277781c?w=400&q=80', 'Opportunity recognition, industry and competitor analysis, business model canvas formulation, and feasibility studies.', 590.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00172', 'Disciplined Entrepreneurship: 24 Steps to a Successful Startup', 'Bill Aulet', 2021, 'Entrepreneurship', '978-1118692288', 'HD62.5.A95 2021', 'Stack H • Shelf 1: Innovation & Venture Planning', 5, 5, 'https://images.unsplash.com/photo-1553877522-43269d4ea984?w=400&q=80', 'Systematic framework for customer segmentation, TAM estimation, persona development, and product value proposition design.', 607.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00173', 'The Lean Startup: Continuous Innovation for Radical Success', 'Eric Ries', 2023, 'Entrepreneurship', '978-0307887894', 'HD62.5.R54 2023', 'Stack H • Shelf 1: Innovation & Venture Planning', 4, 4, 'https://images.unsplash.com/photo-1499750310107-5fef28a66643?w=400&q=80', 'Build-Measure-Learn feedback loops, Minimum Viable Product (MVP) testing, validated learning, and agile pivoting.', 624.00, 3, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00174', 'Business Model Generation: A Handbook for Visionaries', 'Alexander Osterwalder, Yves Pigneur', 2024, 'Entrepreneurship', '978-0470876411', 'HD30.28.O78 2024', 'Stack H • Shelf 1: Innovation & Venture Planning', 5, 5, 'https://images.unsplash.com/photo-1559136555-9303baea8ebd?w=400&q=80', 'Visual canvas mapping of value propositions, customer relationships, revenue streams, key resources, and cost structures.', 641.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00175', 'Design Thinking for Enterprise Innovation and Tech Ventures', 'Tim Brown, Barry Katz', 2025, 'Entrepreneurship', '978-0061766084', 'HD58.8.B76 2025', 'Stack H • Shelf 1: Innovation & Venture Planning', 4, 4, 'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=400&q=80', 'Empathy-driven ideation, rapid prototyping, user observation, and scaling breakthrough human-centered enterprise concepts.', 658.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00176', 'Small Business Management: Launching & Growing Ventures (20th Ed)', 'Justin G. Longenecker, J. William Petty, Leslie E. Palich', 2022, 'Entrepreneurship', '978-0357718919', 'HD62.7.L66 2022', 'Stack H • Shelf 2: Small Business Operations & Financing', 4, 4, 'https://images.unsplash.com/photo-1556742049-0a67c5574f73?w=400&q=80', 'Operational leadership, franchising, location selection, inventory control, human resource staffing, and risk mitigation.', 495.00, 4, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00177', 'Entrepreneurial Finance: Strategy, Valuation, and Financing', 'J. Chris Leach, Ronald W. Melicher', 2021, 'Entrepreneurship', '978-0357442081', 'HG4027.6.L43 2021', 'Stack H • Shelf 2: Small Business Operations & Financing', 4, 4, 'https://images.unsplash.com/photo-1556740758-90de374c12ad?w=400&q=80', 'Early-stage cash burn rates, venture capital funding, angel investor pitching, bootstrapping, and exit strategies.', 512.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00178', 'Philippine MSME Laws, Incentives and BMBE Registration', 'Vicente B. Ramos, JD', 2023, 'Entrepreneurship', '978-9710115027', 'KPM856.R36 2023', 'Stack H • Shelf 2: Small Business Operations & Financing', 4, 4, 'https://images.unsplash.com/photo-1542744173-8e7e53415bb0?w=400&q=80', 'Barangay Micro Business Enterprises (BMBE) Act (RA 9178), Go Negosyo Act, DTI registration, and tax exemptions for local ventures.', 529.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00179', 'Supply Chain Management for Startups and Growing SMEs', 'Sunil Chopra, Peter Meindl', 2024, 'Entrepreneurship', '978-0133800203', 'HD38.5.C46 2024', 'Stack H • Shelf 2: Small Business Operations & Financing', 3, 3, 'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=400&q=80', 'Supplier relationships, vendor negotiations, procurement cycles, warehousing ergonomics, and distribution logistics.', 546.00, 5, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00180', 'Social Entrepreneurship: Creating Sustainable Community Impact', 'David Bornstein, Susan Davis', 2025, 'Entrepreneurship', '978-0195396331', 'HD60.B67 2025', 'Stack H • Shelf 2: Small Business Operations & Financing', 4, 4, 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=400&q=80', 'Triple bottom line (people, planet, profit), cooperative governance, microfinance schemes, and community development.', 563.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00181', 'E-Commerce 2022: Business, Technology, Society (17th Edition)', 'Kenneth C. Laudon, Carol Guercio Traver', 2022, 'Entrepreneurship', '978-0136931775', 'HF5548.32.L38 2022', 'Stack H • Shelf 3: Digital Enterprise & E-Commerce Marketing', 4, 4, 'https://images.unsplash.com/photo-1522071820081-009f0129c71c?w=400&q=80', 'Digital marketplaces, mobile payments, social commerce, affiliate ecosystems, e-commerce security, and online consumer behavior.', 580.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00182', 'Digital Marketing Analytics: Making Sense of Consumer Data', 'Chuck Hemann, Ken Burbary', 2021, 'Entrepreneurship', '978-0789759603', 'HF5415.127.H46 2021', 'Stack H • Shelf 3: Digital Enterprise & E-Commerce Marketing', 4, 4, 'https://images.unsplash.com/photo-1531403009284-440f080d1e12?w=400&q=80', 'Web analytics, conversion rate optimization (CRO), Google Analytics 4, customer acquisition cost (CAC), and customer lifetime value (LTV).', 597.00, 6, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00183', 'Social Media Marketing: Strategies for Modern Brands', 'Tracy L. Tuten, Michael R. Solomon', 2023, 'Entrepreneurship', '978-1529731989', 'HF5415.1265.T88 2023', 'Stack H • Shelf 3: Digital Enterprise & E-Commerce Marketing', 4, 4, 'https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=400&q=80', 'Content marketing, influencer partnerships, viral community management, TikTok/Instagram business campaigns, and ad retargeting.', 614.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00184', 'Traction: How Any Startup Can Achieve Explosive Customer Growth', 'Gabriel Weinberg, Justin Mares', 2024, 'Entrepreneurship', '978-1591848363', 'HD62.5.W45 2024', 'Stack H • Shelf 3: Digital Enterprise & E-Commerce Marketing', 3, 3, 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=400&q=80', 'The Bullseye framework across 19 customer acquisition channels: SEO, content, PR, unbundling, and viral loops.', 631.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00185', 'AI-Powered Entrepreneurship: Automating Sales & Operations', 'Marcus Vance, Claire Underwood', 2026, 'Entrepreneurship', '978-1492088417', 'HF5548.2.V36 2026', 'Stack H • Shelf 3: Digital Enterprise & E-Commerce Marketing', 4, 4, 'https://images.unsplash.com/photo-1521737711867-e3b97375f902?w=400&q=80', 'Leveraging AI chatbots, automated copywriting, CRM workflows, personalized recommendations, and autonomous fulfillment systems.', 648.00, 7, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00186', 'Introduction to Hospitality Management (6th Global Edition)', 'John R. Walker', 2022, 'Hospitality Management', '978-0135209844', 'TX911.W34 2022', 'Stack I • Shelf 1: Hotel, Resort & Front Office Operations', 5, 5, 'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=400&q=80', 'Comprehensive survey of lodging, cruise operations, club management, guest service culture, and international hospitality careers.', 525.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00187', 'Managing Front Office Operations (10th Edition)', 'Michael L. Kasavana, Richard M. Brooks', 2021, 'Hospitality Management', '978-0866125505', 'TX911.3.F75 K37 2021', 'Stack I • Shelf 1: Hotel, Resort & Front Office Operations', 4, 4, 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=400&q=80', 'Property management systems (PMS), room reservations, front desk registration, night audit accounting, and guest billing.', 542.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00188', 'Hotel Accommodation Management & Housekeeping Systems', 'Roy C. Wood', 2023, 'Hospitality Management', '978-0415787741', 'TX911.3.M27 W66 2023', 'Stack I • Shelf 1: Hotel, Resort & Front Office Operations', 4, 4, 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=400&q=80', 'Housekeeping department organization, laundry chemistry, room inspection standards, hygiene protocols, and linen inventory control.', 559.00, 8, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00189', 'Resort Management & Operations: Sustainable Eco-Tourism', 'Robert Christie Mill', 2024, 'Hospitality Management', '978-0470643716', 'TX911.3.M27 M55 2024', 'Stack I • Shelf 1: Hotel, Resort & Front Office Operations', 3, 3, 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=400&q=80', 'Island and beach resort planning, spa amenities, recreational activities coordination, environmental sustainability, and guest retention.', 576.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00190', 'Smart Hotel Technologies & Revenue Management (2025 Edition)', 'David K. Hayes, Allisha A. Miller', 2025, 'Hospitality Management', '978-1119777519', 'TX911.3.M27 H39 2025', 'Stack I • Shelf 1: Hotel, Resort & Front Office Operations', 4, 4, 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=400&q=80', 'Dynamic pricing algorithms, RevPAR calculation, yield management, contactless mobile key check-in, and guest profiling.', 593.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00191', 'Food and Beverage Service (9th Global Edition)', 'John Cousins, Dennis Lillicrap, Suzanne Weekes', 2021, 'Hospitality Management', '978-1471807954', 'TX943.C68 2021', 'Stack I • Shelf 2: Food & Beverage Service Management', 4, 4, 'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=400&q=80', 'Table service techniques, French/Russian/American styles, bar service, wine pairing, banquet arrangement, and barista foundations.', 610.00, 9, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00192', 'Food Safety and Sanitation Management: ServSafe Standards (7th Ed)', 'National Restaurant Association', 2022, 'Hospitality Management', '978-0134812359', 'TX537.N38 2022', 'Stack I • Shelf 2: Food & Beverage Service Management', 5, 5, 'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=400&q=80', 'HACCP food safety system, personal hygiene, temperature danger zones, cross-contamination prevention, and sanitary pest control.', 627.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00193', 'Quantity Food Production, Menu Engineering & Culinary Arts', 'Lita S. Santos, CHE', 2023, 'Hospitality Management', '978-9710115126', 'TX820.S26 2023', 'Stack I • Shelf 2: Food & Beverage Service Management', 4, 4, 'https://images.unsplash.com/photo-1511795409834-ef04bbd61622?w=400&q=80', 'Commercial kitchen workflow, recipe standardization, portion costing, menu psychology, and high-volume banquet cooking.', 644.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00194', 'Beverage Management: Bar Operations, Mixology & Wine Studies', 'Costas Katsigris, Chris Thomas', 2024, 'Hospitality Management', '978-0470564141', 'TX950.7.K38 2024', 'Stack I • Shelf 2: Food & Beverage Service Management', 4, 4, 'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=400&q=80', 'Distillation sciences, craft cocktails, cellar management, liquor licensing laws, and responsible beverage service.', 661.00, 10, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00195', 'Restaurant Operations Management: Principles and Financial Controls', 'Jack D. Ninemeier, David K. Hayes', 2025, 'Hospitality Management', '978-0131100909', 'TX911.3.M27 N56 2025', 'Stack I • Shelf 2: Food & Beverage Service Management', 3, 3, 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=400&q=80', 'POS terminal integration, food cost variance analysis, prime cost benchmarks, staff scheduling, and customer dining satisfaction.', 678.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00196', 'Special Events: Creating and Sustaining a New World for Celebration', 'Joe Goldblatt', 2021, 'Hospitality Management', '978-1118626771', 'GT3405.G65 2021', 'Stack I • Shelf 3: Event Tourism & Hospitality Laws', 4, 4, 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400&q=80', 'Event design, theme conceptualization, vendor contract negotiation, crowd safety management, and event ROI evaluation.', 695.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00197', 'Convention, Meeting, and Exhibition Management (MICE Industry)', 'Patti J. Shock, Cheryl M. Hargrove', 2023, 'Hospitality Management', '978-0470879610', 'TX911.2.S56 2023', 'Stack I • Shelf 3: Event Tourism & Hospitality Laws', 4, 4, 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=400&q=80', 'Corporate meeting planning, exhibition booth layout, AV production logistics, RFP bidding, and registration desk technology.', 532.00, 3, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00198', 'Philippine Tourism and Hospitality Laws with Special Case Studies', 'Danny B. Valenzuela, JD', 2022, 'Hospitality Management', '978-9710115041', 'KPM890.V35 2022', 'Stack I • Shelf 3: Event Tourism & Hospitality Laws', 4, 4, 'https://images.unsplash.com/photo-1488521787991-ed7bbaae773c?w=400&q=80', 'DOT accreditation guidelines, innkeeper legal liabilities, guest privacy, consumer protection, and labor regulations in hotels.', 549.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00');
INSERT INTO `books` (`id`, `title`, `author`, `year`, `category`, `isbn`, `call_number`, `shelf`, `total_copies`, `available_copies`, `cover`, `synopsis`, `price`, `sale_stock`, `condition_grade`, `created_at`) VALUES
('BK-00199', 'Tourism Planning and Destination Development (3rd Edition)', 'Clare A. Gunn, Turgut Var', 2024, 'Hospitality Management', '978-0415932684', 'G155.A1 G86 2024', 'Stack I • Shelf 3: Event Tourism & Hospitality Laws', 3, 3, 'https://images.unsplash.com/photo-1507676184212-d03ab07a01bf?w=400&q=80', 'Eco-tourism carrying capacity, cultural heritage preservation, regional tourism master planning, and community participation.', 566.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00200', 'Global Trends in Sustainable Tourism & Heritage Hospitality', 'Harold Goodwin', 2026, 'Hospitality Management', '978-1911396246', 'G156.5.S87 G66 2026', 'Stack I • Shelf 3: Event Tourism & Hospitality Laws', 4, 4, 'https://images.unsplash.com/photo-1556742502-ec7c0e9f34b1?w=400&q=80', 'Carbon-neutral tourism initiatives, zero-waste hotel certifications, cultural sensitivity, and regenerative travel models.', 583.00, 4, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00201', 'Psychology (13th Global Edition in SI Units)', 'David G. Myers, C. Nathan DeWall', 2021, 'Psychology', '978-1319132101', 'BF121.M94 2021', 'Stack J • Shelf 1: General & Cognitive Psychology', 5, 5, 'https://images.unsplash.com/photo-1507413245164-6160d8298b31?w=400&q=80', 'Foundational scientific survey of brain biology, developmental psychology, sensory perception, memory, and social interactions.', 570.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00202', 'Cognitive Psychology: Mind and Brain (2nd Edition)', 'Edward E. Smith, Stephen M. Kosslyn', 2022, 'Psychology', '978-0131825086', 'BF201.S65 2022', 'Stack J • Shelf 1: General & Cognitive Psychology', 4, 4, 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=400&q=80', 'Neuroscience of attention, working memory architectures, problem solving, decision making heuristics, and language comprehension.', 587.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00203', 'Theories of Personality (10th Edition)', 'Jess Feist, Gregory J. Feist, Tomi-Ann Roberts', 2023, 'Psychology', '978-1260575446', 'BF698.F45 2023', 'Stack J • Shelf 1: General & Cognitive Psychology', 4, 4, 'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=400&q=80', 'Psychodynamic, humanistic, behavioral, cognitive, and trait theories of personality from Freud and Rogers to Bandura and Costa.', 604.00, 5, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00204', 'Sikolohiyang Pilipino: Teorya, Metodo at Aplikasyon', 'Virgilio G. Enriquez, Rogelia Pe-Pua', 2024, 'Psychology', '978-9718781033', 'BF108.P6 E57 2024', 'Stack J • Shelf 1: General & Cognitive Psychology', 5, 5, 'https://images.unsplash.com/photo-1499209974431-9dddcece7f88?w=400&q=80', 'Indigenous Filipino psychology concepts: Kapwa, Pakikipagkapwa, Hiya, Utang na Loob, and Pakiramdam in behavioral research.', 621.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00205', 'Social Psychology: Cross-Cultural Perspectives (14th Edition)', 'Robert A. Baron, Nyla R. Branscombe', 2025, 'Psychology', '978-0134410968', 'HM1031.B37 2025', 'Stack J • Shelf 1: General & Cognitive Psychology', 4, 4, 'https://images.unsplash.com/photo-1516534775068-ba3e7458af70?w=400&q=80', 'Social cognition, conformity, obedience, prejudice, prosocial behavior, group dynamics, and cultural dimensions of identity.', 638.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00206', 'Abnormal Psychology: Clinical Perspectives on Psychological Disorders (9th Ed)', 'Susan Krauss Whitbourne', 2021, 'Psychology', '978-1260570779', 'RC454.W48 2021', 'Stack J • Shelf 2: Clinical & Abnormal Psychology', 4, 4, 'https://images.unsplash.com/photo-1493612276216-ee3925520721?w=400&q=80', 'DSM-5-TR diagnostic criteria for mood disorders, schizophrenia, anxiety, trauma-related conditions, and personality disorders.', 655.00, 6, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00207', 'Introduction to Clinical Psychology (9th Edition)', 'Douglas A. Bernstein, Bethany A. Teachman, Vicky Phares', 2022, 'Psychology', '978-1108484374', 'RC467.B47 2022', 'Stack J • Shelf 2: Clinical & Abnormal Psychology', 4, 4, 'https://images.unsplash.com/photo-1522071820081-009f0129c71c?w=400&q=80', 'Clinical interviewing, evidence-based psychotherapy, cognitive-behavioral therapy (CBT), and forensic psychological practice.', 492.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00208', 'Developmental Psychology: Infancy to Late Adulthood (11th Ed)', 'John W. Santrock', 2023, 'Psychology', '978-1260571455', 'BF713.S26 2023', 'Stack J • Shelf 2: Clinical & Abnormal Psychology', 4, 4, 'https://images.unsplash.com/photo-1544717305-2782549b5136?w=400&q=80', 'Physical, cognitive, and socioemotional growth across the human lifespan, Piagetian stages, attachment theory, and aging.', 509.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00209', 'Counseling and Psychotherapy: Theories and Interventions (7th Ed)', 'David Capuzzi, Mark D. Stauffer', 2024, 'Psychology', '978-1556203589', 'BF637.C6 C37 2024', 'Stack J • Shelf 2: Clinical & Abnormal Psychology', 3, 3, 'https://images.unsplash.com/photo-1517486808906-6ca8b3f04846?w=400&q=80', 'Person-centered therapy, Gestalt, Rational Emotive Behavior Therapy (REBT), family systems, and multicultural counseling competencies.', 526.00, 7, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00210', 'Positive Psychology: The Scientific Exploration of Human Strengths', 'Shane J. Lopez, Jennifer Teramoto Pedrotti, C. R. Snyder', 2025, 'Psychology', '978-1544322926', 'BF204.6.S69 2025', 'Stack J • Shelf 2: Clinical & Abnormal Psychology', 4, 4, 'https://images.unsplash.com/photo-1532012164546-f432f2e3edd4?w=400&q=80', 'Subjective well-being, psychological resilience, emotional intelligence, mindfulness interventions, and flourishing in life.', 543.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00211', 'Psychological Testing and Assessment (10th Global Edition)', 'Ronald Jay Cohen, Mark E. Swerdlik', 2022, 'Psychology', '978-1260597875', 'BF176.C63 2022', 'Stack J • Shelf 3: Psychological Assessment & Biopsychology', 4, 4, 'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?w=400&q=80', 'Test construction principles, psychometric reliability, construct validity, norm-referenced scoring, and ethical test administration.', 560.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00212', 'Biopsychology (11th Global Edition in SI Units)', 'John P. J. Pinel, Steven J. Barnes', 2021, 'Psychology', '978-0135488973', 'QP360.P56 2021', 'Stack J • Shelf 3: Psychological Assessment & Biopsychology', 4, 4, 'https://images.unsplash.com/photo-1518495973542-4542c06a5843?w=400&q=80', 'Neuroanatomy, synaptic transmission, action potentials, hormonal regulation, sleep mechanisms, and biological bases of emotion.', 577.00, 8, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00213', 'Industrial/Organizational Psychology: Understanding Workplace (8th Ed)', 'Paul E. Spector', 2023, 'Psychology', '978-1119805311', 'HF5548.8.S64 2023', 'Stack J • Shelf 3: Psychological Assessment & Biopsychology', 4, 4, 'https://images.unsplash.com/photo-1473448912268-2022ce9509d8?w=400&q=80', 'Personnel selection, job analysis, employee performance appraisal, leadership theories, occupational stress, and organizational culture.', 594.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00214', 'Research Methods in Psychology: Evaluating a World of Information (4th Ed)', 'Beth Morling', 2024, 'Psychology', '978-0393536263', 'BF76.5.M67 2024', 'Stack J • Shelf 3: Psychological Assessment & Biopsychology', 4, 4, 'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=400&q=80', 'Experimental designs, quasi-experiments, correlational research, factorial ANOVA, APA citation style, and research ethics.', 611.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00215', 'Neuropsychological Assessment and Brain-Behavior Diagnostics', 'Muriel D. Lezak, Diane B. Howieson, Erin D. Bigler', 2026, 'Psychology', '978-0195395525', 'RC386.6.N48 L49 2026', 'Stack J • Shelf 3: Psychological Assessment & Biopsychology', 3, 3, 'https://images.unsplash.com/photo-1516726817505-f5ed825624d8?w=400&q=80', 'Evaluating executive dysfunction, memory deficits, traumatic brain injury (TBI), agnosia, and standardized neuropsychological batteries.', 628.00, 9, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00216', 'Principles of Marketing Management (Global 16th Ed)', 'Philip Kotler, Kevin Lane Keller', 2022, 'Business Administration', '978-0133856460', 'HF5415.13.K647 2022', 'General Stack B • Shelf 1 (Business)', 4, 4, 'https://images.unsplash.com/photo-1554415707-9e4c0193af54?w=300&q=80', 'Analyzing market trends, consumer behavior, brand equity, pricing strategies, and omnichannel distribution.', 605.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00217', 'Strategic Management: Concepts and Cases (17th Global Edition)', 'Fred R. David, Forest R. David', 2021, 'Business Administration', '978-0135199978', 'HD30.28.D38 2021', 'General Stack B • Shelf 1 (Business)', 4, 4, 'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=400&q=80', 'Vision and mission statements, Porter five forces, SWOT matrix, BCG matrix, and competitive corporate strategy execution.', 622.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00218', 'Human Resource Management (16th Global Edition)', 'Gary Dessler', 2023, 'Business Administration', '978-0135172780', 'HF5549.D47 2023', 'General Stack B • Shelf 1 (Business)', 4, 4, 'https://images.unsplash.com/photo-1551836022-d5d88e9218df?w=400&q=80', 'Recruitment, employee onboarding, compensation benchmarking, performance appraisal metrics, and labor union relations.', 459.00, 10, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00219', 'Consumer Behavior: Buying, Having, and Being (13th Edition)', 'Michael R. Solomon', 2024, 'Business Administration', '978-0135225691', 'HF5415.32.S65 2024', 'General Stack B • Shelf 1 (Business)', 4, 4, 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=400&q=80', 'Perceptual framing, motivation theory, lifestyle segmentation, cultural influences on purchasing, and brand loyalty loops.', 476.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00220', 'Global Business Today (12th Edition)', 'Charles W. L. Hill, G. Tomas M. Hult', 2025, 'Business Administration', '978-1260575804', 'HD2755.5.H55 2025', 'General Stack B • Shelf 1 (Business)', 3, 3, 'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=400&q=80', 'International trade theories, foreign direct investment (FDI), cross-cultural negotiations, and global monetary systems.', 493.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00221', 'Fundamentals of Financial Management (16th Edition)', 'Eugene F. Brigham, Joel F. Houston', 2022, 'Business Administration', '978-0357517574', 'HG4026.B67 2022', 'General Stack B • Shelf 2 (Business)', 4, 4, 'https://images.unsplash.com/photo-1556742049-0a67c5574f73?w=400&q=80', 'Time value of money, capital budgeting, weighted average cost of capital (WACC), and corporate dividend policies.', 510.00, 3, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00222', 'Corporate Finance (12th Global Edition)', 'Stephen A. Ross, Randolph W. Westerfield, Jeffrey Jaffe', 2021, 'Business Administration', '978-1260565539', 'HG4026.R67 2021', 'General Stack B • Shelf 2 (Business)', 4, 4, 'https://images.unsplash.com/photo-1556740758-90de374c12ad?w=400&q=80', 'Modigliani-Miller theorems, capital structure trade-offs, bond valuation, stock pricing models, and merger acquisitions.', 527.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00223', 'Managerial Economics and Business Strategy (10th Edition)', 'Michael R. Baye, Jeffrey T. Prince', 2023, 'Business Administration', '978-1260571349', 'HD30.22.B39 2023', 'General Stack B • Shelf 2 (Business)', 3, 3, 'https://images.unsplash.com/photo-1542744173-8e7e53415bb0?w=400&q=80', 'Elasticity of demand, game theory, oligopoly pricing, production functions, and antitrust economics.', 544.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00224', 'Business Research Methods (13th Edition)', 'Pamela S. Schindler', 2024, 'Business Administration', '978-1260575774', 'HD30.4.C66 2024', 'General Stack B • Shelf 2 (Business)', 4, 4, 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=400&q=80', 'Survey design, quantitative hypothesis testing, qualitative focus groups, sampling frames, and thesis report structuring.', 561.00, 4, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00225', 'Quantitative Analysis for Management (14th Edition)', 'Barry Render, Ralph M. Stair Jr., Michael E. Hanna', 2025, 'Business Administration', '978-0137500338', 'HD30.25.R46 2025', 'General Stack B • Shelf 2 (Business)', 4, 4, 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=400&q=80', 'Linear programming, decision analysis under uncertainty, queuing models, simulation, and forecasting equations.', 578.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00226', 'Operations Management: Sustainability and Supply Chain Management', 'Jay Heizer, Barry Render, Chuck Munson', 2023, 'Business Administration', '978-0135228746', 'TS155.H3726 2023', 'General Stack B • Shelf 3 (Business)', 4, 4, 'https://images.unsplash.com/photo-1522071820081-009f0129c71c?w=400&q=80', 'Process design, Total Quality Management (TQM), Six Sigma, capacity planning, MRP, and JIT lean operations.', 595.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00227', 'Supply Chain Logistics Management (5th Edition)', 'Donald J. Bowersox, David J. Closs, M. Bixby Cooper', 2021, 'Business Administration', '978-0078096648', 'HD38.5.B69 2021', 'General Stack B • Shelf 3 (Business)', 4, 4, 'https://images.unsplash.com/photo-1531403009284-440f080d1e12?w=400&q=80', 'Transportation modes, warehouse design, order processing, third-party logistics (3PL), and global reverse logistics.', 612.00, 5, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00228', 'Project Management: The Managerial Process (8th Edition)', 'Erik W. Larson, Clifford F. Gray', 2022, 'Business Administration', '978-1260570434', 'HD69.P75 G73 2022', 'General Stack B • Shelf 3 (Business)', 4, 4, 'https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=400&q=80', 'Work Breakdown Structure (WBS), earned value management (EVM), project risk matrices, and multi-team resource leveling.', 629.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00229', 'Business Analytics: Data Analysis & Decision Making (7th Edition)', 'S. Christian Albright, Wayne L. Winston', 2024, 'Business Administration', '978-0357109953', 'HD30.215.A43 2024', 'General Stack B • Shelf 3 (Business)', 4, 4, 'https://images.unsplash.com/photo-1521737711867-e3b97375f902?w=400&q=80', 'Predictive modeling, regression analysis, data mining with Excel, Monte Carlo simulation, and business intelligence dashboards.', 466.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00230', 'Sustainable Business Operations & Corporate Governance', 'Andrew W. Savitz, Karl Weber', 2026, 'Business Administration', '978-1118676660', 'HD60.S28 2026', 'General Stack B • Shelf 3 (Business)', 3, 3, 'https://images.unsplash.com/photo-1519389950473-47ba0277781c?w=400&q=80', 'Environmental, Social, and Governance (ESG) metrics, carbon accounting, stakeholder capitalism, and ethical leadership.', 483.00, 6, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00231', 'Brunner & Suddarth\'s Textbook of Medical-Surgical Nursing (15th Ed)', 'Janice L. Hinkle, Kerry H. Cheever, Kristen Overbaugh', 2021, 'Nursing & Health Sciences', '978-1975161033', 'RT41.T46 2021', 'General Stack C • Shelf 1 (Nursing)', 4, 4, 'https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=400&q=80', 'Adult health nursing care across body systems, pathophysiological processes, pharmacology, and evidence-based interventions.', 800.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00232', 'Pharmacology and the Nursing Process (10th Edition)', 'Linda Lane Lilley, Shelly Rainforth Collins, Julie S. Snyder', 2022, 'Nursing & Health Sciences', '978-0323827973', 'RM301.L55 2022', 'General Stack C • Shelf 1 (Nursing)', 4, 4, 'https://images.unsplash.com/photo-1584515979956-d9f6e5d09982?w=400&q=80', 'Dosage calculations, drug mechanism of action, therapeutic effects, adverse reactions, and safe medication administration.', 817.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00233', 'Physical Examination & Health Assessment (8th Edition)', 'Carolyn Jarvis, Ann L. Eckhardt', 2023, 'Nursing & Health Sciences', '978-0323510806', 'RT48.J37 2023', 'General Stack C • Shelf 1 (Nursing)', 4, 4, 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=400&q=80', 'Head-to-toe physical assessment techniques, vital signs, developmental considerations, and clinical diagnostic findings.', 834.00, 7, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00234', 'Critical Care Nursing: Diagnosis and Management (9th Edition)', 'Linda D. Urden, Kathleen M. Stacy, Mary E. Lough', 2024, 'Nursing & Health Sciences', '978-0323642958', 'RT120.I5 U73 2024', 'General Stack C • Shelf 1 (Nursing)', 3, 3, 'https://images.unsplash.com/photo-1532938911079-1b06ac7ceec7?w=400&q=80', 'Hemodynamic monitoring, mechanical ventilation protocols, shock management, and acute cardiac life support in the ICU.', 851.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00235', 'Gerontological Nursing: Promoting Successful Aging (10th Edition)', 'Charlotte Eliopoulos', 2025, 'Nursing & Health Sciences', '978-1975125325', 'RC954.E45 2025', 'General Stack C • Shelf 1 (Nursing)', 4, 4, 'https://images.unsplash.com/photo-1516549655169-df83a0774514?w=400&q=80', 'Comprehensive geriatric care, chronic illness management, fall prevention, dementia nursing care, and palliative comfort.', 868.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00236', 'Fundamentals of Nursing: Concepts & Clinical Practice (10th Ed)', 'Patricia A. Potter, Anne Griffin Perry, Patricia A. Stockert', 2021, 'Nursing & Health Sciences', '978-0323677721', 'RT41.P66 2021', 'General Stack C • Shelf 2 (Nursing)', 4, 4, 'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=300&q=80', 'Foundational clinical nursing skills, critical thinking in patient care, communication, aseptic technique, and patient safety.', 885.00, 8, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00237', 'Nursing Leadership and Management: Patient-Centered Care', 'Patricia S. Yoder-Wise', 2022, 'Nursing & Health Sciences', '978-0323449137', 'RT89.Y63 2022', 'General Stack C • Shelf 2 (Nursing)', 4, 4, 'https://images.unsplash.com/photo-1505751172876-fa1923c5c528?w=400&q=80', 'Ward delegation, team collaboration, quality improvement metrics, healthcare economics, and nurse burnout management.', 902.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00238', 'Psychiatric-Mental Health Nursing: Evidence-Based Concepts (9th Ed)', 'Sheila L. Videbeck', 2023, 'Nursing & Health Sciences', '978-1975184773', 'RC440.V53 2023', 'General Stack C • Shelf 2 (Nursing)', 4, 4, 'https://images.unsplash.com/photo-1588776814546-1ffcf47267a5?w=400&q=80', 'Therapeutic nurse-client communication, crisis intervention, psychopharmacology, bipolar and anxiety disorder nursing interventions.', 919.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00239', 'Community & Public Health Nursing: Promoting the Public\'s Health', 'Cherie Rector, Judith A. Allender', 2024, 'Nursing & Health Sciences', '978-1975123048', 'RT98.A44 2024', 'General Stack C • Shelf 2 (Nursing)', 5, 5, 'https://images.unsplash.com/photo-1583912267670-6575ad362e49?w=400&q=80', 'Epidemiology, maternal and child community outreach, immunization campaigns, disaster triage, and Philippine rural health units.', 756.00, 9, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00240', 'Evidence-Based Practice in Nursing & Healthcare (5th Edition)', 'Bernadette Mazurek Melnyk, Ellen Fineout-Overholt', 2025, 'Nursing & Health Sciences', '978-1975185725', 'RT42.M45 2025', 'General Stack C • Shelf 2 (Nursing)', 3, 3, 'https://images.unsplash.com/photo-1579684385127-1ef15d508118?w=400&q=80', 'Formulating PICOT research questions, critical appraisal of clinical trials, meta-analyses, and translational bedside practice.', 773.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00241', 'Maternal Child Nursing Care (7th Edition)', 'Shannon E. Perry, Marilyn J. Hockenberry, Kitty Cashion', 2022, 'Nursing & Health Sciences', '978-0323776714', 'RG951.M36 2022', 'General Stack C • Shelf 3 (Nursing)', 4, 4, 'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=400&q=80', 'Prenatal care, labor and delivery stages, postpartum assessment, neonatal resuscitation, and pediatric developmental health.', 790.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00242', 'Wong\'s Essentials of Pediatric Nursing (11th Edition)', 'Marilyn J. Hockenberry, David Wilson, Cheryl C. Rodgers', 2021, 'Nursing & Health Sciences', '978-0323624190', 'RJ245.W66 2021', 'General Stack C • Shelf 3 (Nursing)', 4, 4, 'https://images.unsplash.com/photo-1584515933487-779824d29309?w=400&q=80', 'Pediatric medication safety, fluid and electrolyte maintenance, pediatric congenital anomalies, and family-centered care.', 807.00, 10, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00243', 'Pathophysiology: The Biologic Basis for Disease in Adults & Children', 'Kathryn L. McCance, Sue E. Huether', 2023, 'Nursing & Health Sciences', '978-0323583473', 'RB120.M38 2023', 'General Stack C • Shelf 3 (Nursing)', 3, 3, 'https://images.unsplash.com/photo-1530497610245-94d3c16cda28?w=400&q=80', 'Cellular biology, genetic alterations, inflammation and immunity, cardiovascular dysfunction, and renal pathophysiological mechanisms.', 824.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00244', 'Nursing Care Plans: Guidelines for Individualizing Client Care (10th Ed)', 'Marilynn E. Doenges, Mary Frances Moorhouse, Alice C. Murr', 2024, 'Nursing & Health Sciences', '978-0803660861', 'RT49.D64 2024', 'General Stack C • Shelf 3 (Nursing)', 5, 5, 'https://images.unsplash.com/photo-1581595220892-b0739db3ba8c?w=400&q=80', 'NANDA-I nursing diagnoses, NOC outcomes, NIC interventions, and individualized bedside clinical documentation templates.', 841.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00245', 'Nursing Informatics and the Foundation of Knowledge (5th Edition)', 'Dee McGonigle, Kathleen Mastrian', 2026, 'Nursing & Health Sciences', '978-1284220469', 'RT23.M34 2026', 'General Stack C • Shelf 3 (Nursing)', 4, 4, 'https://images.unsplash.com/photo-1576086213369-97a306d36557?w=400&q=80', 'Electronic Health Records (EHR), clinical decision support systems, telehealth technologies, and nursing data privacy ethics.', 858.00, 3, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00246', 'Philippine Criminal Justice System & Modern Criminology', 'Eduardo T. Gomez, PhD', 2023, 'Criminology', '978-9710114921', 'HV9960.P6 G65 2023', 'General Stack D • Shelf 1 (Criminology)', 5, 5, 'https://images.unsplash.com/photo-1589829545856-d10d557cf95f?w=300&q=80', 'Detailed analysis of law enforcement, prosecution, the courts, correctional institutions, and community policing in the Philippines.', 665.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00247', 'Criminal Law: Book 1 of the Revised Penal Code (2021 Edition)', 'Luis B. Reyes', 2021, 'Criminology', '978-9716918847', 'KPM3800.R49 2021', 'General Stack D • Shelf 1 (Criminology)', 5, 5, 'https://images.unsplash.com/photo-1453733197781-704fa5988275?w=400&q=80', 'General principles of criminal liability, justifying, exempting, mitigating, and aggravating circumstances, and penalties.', 682.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00248', 'Criminal Law: Book 2 of the Revised Penal Code (2022 Edition)', 'Luis B. Reyes', 2022, 'Criminology', '978-9716918854', 'KPM3800.R492 2022', 'General Stack D • Shelf 1 (Criminology)', 5, 5, 'https://images.unsplash.com/photo-1505664194779-8beaceb93744?w=400&q=80', 'Specific crimes against national security, fundamental laws of the state, public order, morals, persons, and property.', 699.00, 4, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00249', 'Police Organization, Administration and Patrol Operations', 'Rogelio B. Puno, PhD', 2024, 'Criminology', '978-9710115089', 'HV8255.A2 P86 2024', 'General Stack D • Shelf 1 (Criminology)', 4, 4, 'https://images.unsplash.com/photo-1589994965851-a8f479c573a9?w=400&q=80', 'PNP organizational structure, RA 6975, RA 8551, community-oriented policing system (COPS), and tactical patrol strategies.', 716.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00250', 'Comparative Police Systems & International Law Enforcement', 'Armando M. Santos, MS Crim', 2025, 'Criminology', '978-9710115218', 'HV7921.S26 2025', 'General Stack D • Shelf 1 (Criminology)', 4, 4, 'https://images.unsplash.com/photo-1479142506502-19b3a3b7ff33?w=400&q=80', 'Comparative analysis of ASEAN police forces, INTERPOL red notices, Europol operations, and transnational organized crime.', 553.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00251', 'Criminology: The Core (8th Edition)', 'Larry J. Siegel', 2022, 'Criminology', '978-0357624760', 'HV6025.S487 2022', 'General Stack D • Shelf 2 (Criminology)', 4, 4, 'https://images.unsplash.com/photo-1576086213369-97a306d36557?w=400&q=80', 'Theories of crime causation: biological trait, psychological, social structure, social process, and conflict criminology.', 570.00, 5, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00252', 'Victimology: Theories, Research, and Policy (3rd Edition)', 'Leah E. Daigle', 2021, 'Criminology', '978-1544362144', 'HV6250.3.U5 D35 2021', 'General Stack D • Shelf 2 (Criminology)', 4, 4, 'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=400&q=80', 'Victim precipitation theories, recurring victimization patterns, victims rights legislation, and restorative justice programs.', 587.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00253', 'Juvenile Delinquency: Prevention, Assessment, and Intervention (RA 9344)', 'Elena G. Mendoza, MS Crim', 2023, 'Criminology', '978-9710114990', 'HV9069.M46 2023', 'General Stack D • Shelf 2 (Criminology)', 4, 4, 'https://images.unsplash.com/photo-1589391886645-d51941baf7fb?w=400&q=80', 'Juvenile Justice and Welfare Act of 2006, diversion programs, rehabilitation centers, and family risk factor mitigation.', 604.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00254', 'Sociology of Crimes, Ethics and Human Rights for Law Enforcers', 'Dionisio C. Bautista', 2024, 'Criminology', '978-9710115140', 'HV6018.B38 2024', 'General Stack D • Shelf 2 (Criminology)', 4, 4, 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=400&q=80', 'Universal Declaration of Human Rights, anti-torture law (RA 9745), police code of professional conduct, and accountability.', 621.00, 6, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00255', 'Cybercrime, Digital Forensics and Philippine Cyber Laws (RA 10175)', 'Rico M. Velasco, PhD', 2026, 'Criminology', '978-9710115324', 'KPM3800.V45 2026', 'General Stack D • Shelf 2 (Criminology)', 4, 4, 'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=400&q=80', 'Cybercrime Prevention Act of 2012, cyber warrants, digital forensics acquisition, chain of custody, and darknet investigations.', 638.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00256', 'Criminal Investigation (13th Edition)', 'Charles R. Swanson, Neil C. Chamelin, Leonard Territo, Robert W. Taylor', 2024, 'Criminology', '978-1260570533', 'HV8073.S84 2024', 'General Stack D • Shelf 3 (Criminology)', 4, 4, 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=400&q=80', 'Crime scene processing, latent fingerprints, forensic photography, ballistic trajectory, interviewing, and case filing.', 655.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00257', 'Forensic Ballistics & Firearms Identification (2021 Edition)', 'Renato C. Garcia, MS Crim', 2021, 'Criminology', '978-9710114877', 'HV8077.G37 2021', 'General Stack D • Shelf 3 (Criminology)', 4, 4, 'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?w=400&q=80', 'Interior, exterior, and terminal ballistics, rifling characteristics, bullet comparison microscopes, and gunpowder residue tests.', 672.00, 7, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00258', 'Questioned Documents Examination and Handwriting Analysis', 'Felipe A. Dalisay', 2022, 'Criminology', '978-9710114945', 'HV8074.D35 2022', 'General Stack D • Shelf 3 (Criminology)', 4, 4, 'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=400&q=80', 'Signatures and handwriting habits, alterations, erasures, paper and ink analysis, counterfeit currencies, and court presentation.', 689.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00259', 'Lie Detection and Polygraphy: Principles and Techniques', 'Benjamin S. Santos', 2023, 'Criminology', '978-9710115065', 'HV8078.S26 2023', 'General Stack D • Shelf 3 (Criminology)', 3, 3, 'https://images.unsplash.com/photo-1568667256549-094345857637?w=400&q=80', 'Physiological response to deception, pneumograph, galvanograph, cardiosphygmograph calibration, chart interpretation, and ethics.', 706.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00260', 'Forensic Chemistry and Toxicology (2025 Edition)', 'Maria Cecilia G. Ramos, RCh', 2025, 'Criminology', '978-9710115256', 'RA1057.R36 2025', 'General Stack D • Shelf 3 (Criminology)', 4, 4, 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=400&q=80', 'Toxicological blood testing, narcotics identification, gunpowder testing, arson accelerants, and biological fluid serology.', 543.00, 8, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00261', 'Educational Psychology: Active Learning Edition (14th Edition)', 'Anita Woolfolk', 2023, 'Education', '978-0135206300', 'LB1051.W74 2023', 'General Stack E • Shelf 1 (Education)', 4, 4, 'https://images.unsplash.com/photo-1509062522246-3755977927d7?w=400&q=80', 'Constructivism, cognitive development, intrinsic motivation, classroom management, and differentiated learning instruction.', 440.00, 3, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00262', 'The Teaching Profession (5th Edition)', 'Purita P. Bilbao, EdD, Brenda B. Corpuz, PhD', 2021, 'Education', '978-9716857092', 'LB1775.4.P6 B55 2021', 'General Stack E • Shelf 1 (Education)', 5, 5, 'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?w=400&q=80', 'Code of Ethics for Professional Teachers, Philippine Professional Standards for Teachers (PPST), and teacher accountability.', 457.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00263', 'Child and Adolescent Learners and Learning Principles', 'Brenda B. Corpuz, Maria Rita D. Lucas', 2022, 'Education', '978-9716857146', 'LB1115.C67 2022', 'General Stack E • Shelf 1 (Education)', 4, 4, 'https://images.unsplash.com/photo-1427504494785-3a9ca7044f45?w=400&q=80', 'Biological, cognitive, and socio-emotional development of children, Bronfenbrenner ecological model, and Vygotsky scaffolding.', 474.00, 9, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00264', 'Facilitating Learner-Centered Teaching (2024 Edition)', 'Maria Rita D. Lucas, Brenda B. Corpuz', 2024, 'Education', '978-9716857214', 'LB1025.3.L83 2024', 'General Stack E • Shelf 1 (Education)', 4, 4, 'https://images.unsplash.com/photo-1524178232363-1fb2b075b655?w=400&q=80', 'Learner-centered psychological principles, metacognition, experiential learning, and inclusive education for diverse learners.', 491.00, 4, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00265', 'Foundations of Special and Inclusive Education', 'Yolanda S. Quijano, EdD', 2025, 'Education', '978-9716857306', 'LC1200.Q85 2025', 'General Stack E • Shelf 1 (Education)', 4, 4, 'https://images.unsplash.com/photo-1513542789411-b6a5d4f31634?w=400&q=80', 'Accommodations and modifications for learners with exceptionalities, Individualized Education Programs (IEP), and universal design.', 508.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00266', 'Assessment in Learning 1: Cognitive Learning Competencies (4th Ed)', 'Rosita L. Navarro, PhD, Rosita G. Santos, PhD', 2021, 'Education', '978-9716857108', 'LB3051.N38 2021', 'General Stack E • Shelf 2 (Education)', 4, 4, 'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?w=400&q=80', 'Table of Specifications (TOS), objective test construction, item analysis (difficulty and discrimination), and grading scales.', 525.00, 10, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00267', 'Assessment in Learning 2: Authentic and Performance Assessment', 'Rosita L. Navarro, PhD, Rosita G. Santos, PhD', 2022, 'Education', '978-9716857153', 'LB3051.N382 2022', 'General Stack E • Shelf 2 (Education)', 4, 4, 'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=400&q=80', 'Rubric development (analytic and holistic), portfolio assessment, affective domain rating scales, and performance tasks.', 542.00, 5, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00268', 'Curriculum Development for Teachers (3rd Edition)', 'Purita P. Bilbao, EdD, Filomena T. Dayagbil, EdD', 2023, 'Education', '978-9716857184', 'LB2806.15.B55 2023', 'General Stack E • Shelf 2 (Education)', 4, 4, 'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?w=400&q=80', 'Curriculum planning, Tyler model, Taba inductive approach, DepEd Matatag curriculum guidelines, and curriculum evaluation.', 559.00, 8, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00269', 'Building and Enhancing New Literacies Across the Curriculum', 'Purita P. Bilbao, EdD, Brenda B. Corpuz, PhD', 2024, 'Education', '978-9716857221', 'LC149.B55 2024', 'General Stack E • Shelf 2 (Education)', 4, 4, 'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=400&q=80', 'Globalization and multi-cultural literacy, financial literacy, media and cyber literacy, eco-literacy, and arts creativity.', 576.00, 3, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00270', 'Action Research in Education: Practical Inquiries for Teachers', 'Geoffrey E. Mills', 2025, 'Education', '978-0134522777', 'LB1028.24.M55 2025', 'General Stack E • Shelf 2 (Education)', 3, 3, 'https://images.unsplash.com/photo-1544717305-2782549b5136?w=400&q=80', 'Classroom action research cycle, data collection instruments, interventions, reflective teaching practice, and publishing.', 593.00, 6, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00271', 'Educational Technology 2: ICT in 21st Century Education', 'Purita P. Bilbao, EdD, Brenda B. Corpuz, PhD', 2022, 'Education', '978-9716857122', 'LB1028.3.B55 2022', 'General Stack E • Shelf 3 (Education)', 4, 4, 'https://images.unsplash.com/photo-1509062522246-3755977927d7?w=300&q=80', 'Guidelines and methodologies for integrating ICT into modern teaching, multimedia instruction, and digital learning assessment.', 430.00, 9, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00272', 'Technology for Teaching and Learning 1 (2021 Edition)', 'Purita P. Bilbao, EdD, Shirley C. Agpaoa', 2021, 'Education', '978-9716857115', 'LB1028.3.B552 2021', 'General Stack E • Shelf 3 (Education)', 4, 4, 'https://images.unsplash.com/photo-1516534775068-ba3e7458af70?w=400&q=80', 'TPACK framework, SAMR model, open educational resources (OER), and design of digital collaborative learning environments.', 447.00, 4, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00'),
('BK-00273', 'Technology for Teaching and Learning 2: Specialization Courses', 'Purita P. Bilbao, EdD, Filomena T. Dayagbil, EdD', 2023, 'Education', '978-9716857191', 'LB1028.3.B553 2023', 'General Stack E • Shelf 3 (Education)', 4, 4, 'https://images.unsplash.com/photo-1517486808906-6ca8b3f04846?w=400&q=80', 'Discipline-specific software applications, virtual science laboratories, digital math manipulatives, and language learning apps.', 464.00, 7, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00274', 'Classroom Management: Engaging Students in Learning (2024 Edition)', 'C. M. Charles, Gail W. Senter', 2024, 'Education', '978-0134444987', 'LB3013.C47 2024', 'General Stack E • Shelf 3 (Education)', 4, 4, 'https://images.unsplash.com/photo-1522071820081-009f0129c71c?w=400&q=80', 'Establishing classroom routines, positive behavioral interventions and supports (PBIS), conflict de-escalation, and restorative circles.', 481.00, 10, 'Brand New Official Edition', '2026-11-14 09:00:00'),
('BK-00275', 'Artificial Intelligence in Education & Adaptive Tutoring Systems', 'Wayne Holmes, Maya Bialik, Charles Fadel', 2026, 'Education', '978-1733678070', 'LB1028.43.H65 2026', 'General Stack E • Shelf 3 (Education)', 4, 4, 'https://images.unsplash.com/photo-1499209974431-9dddcece7f88?w=400&q=80', 'Personalized adaptive learning pathways, automated formative feedback, ethical use of AI in schools, and digital equity.', 498.00, 5, 'Certified Library Surplus (35% Off)', '2026-11-14 09:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `book_orders`
--

CREATE TABLE `book_orders` (
  `id` varchar(50) NOT NULL,
  `book_id` varchar(50) NOT NULL,
  `book_title` varchar(255) NOT NULL,
  `book_cover` text DEFAULT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `unit_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `order_condition` varchar(100) DEFAULT 'Brand New Official Edition',
  `payment_method` varchar(100) DEFAULT 'ADFC Cashier Over-The-Counter',
  `payment_status` varchar(50) DEFAULT 'Pending',
  `order_status` varchar(50) DEFAULT 'Processing',
  `pickup_location` varchar(150) DEFAULT 'Library Circulation Counter',
  `date_ordered` varchar(100) NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `book_requests`
--

CREATE TABLE `book_requests` (
  `id` varchar(50) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `year` varchar(20) DEFAULT NULL,
  `urgency` varchar(100) DEFAULT 'Normal',
  `date_requested` varchar(100) NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'Under Review',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `campus_buildings`
--

CREATE TABLE `campus_buildings` (
  `building_id` int(10) UNSIGNED NOT NULL,
  `building_code` varchar(20) NOT NULL,
  `building_name` varchar(100) NOT NULL,
  `total_floors` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `description` text DEFAULT NULL,
  `map_image_path` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `campus_buildings`
--

INSERT INTO `campus_buildings` (`building_id`, `building_code`, `building_name`, `total_floors`, `description`, `map_image_path`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'ADFC-MAIN', 'ADFC Main 6-Floor Academic & Administration Complex', 6, 'Complete 6-floor primary campus complex containing administration offices, science laboratories, computer labs, library, classrooms, and PE facility.', 'maps/campus_master_layout.svg', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41');

-- --------------------------------------------------------

--
-- Table structure for table `campus_charge_inbox`
--

CREATE TABLE `campus_charge_inbox` (
  `id` int(11) NOT NULL,
  `source` varchar(40) NOT NULL,
  `ref` varchar(60) NOT NULL,
  `kind` enum('charge','payment','credit') NOT NULL DEFAULT 'charge',
  `student_no` varchar(30) NOT NULL,
  `description` varchar(150) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `category` enum('tuition','lab','misc','other') NOT NULL DEFAULT 'other',
  `status` enum('new','billed','failed') NOT NULL DEFAULT 'new',
  `message` varchar(200) DEFAULT NULL,
  `billing_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `processed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `campus_destinations`
--

CREATE TABLE `campus_destinations` (
  `destination_id` int(10) UNSIGNED NOT NULL,
  `building_id` int(10) UNSIGNED NOT NULL,
  `office_id` int(10) UNSIGNED DEFAULT NULL,
  `destination_name` varchar(100) NOT NULL,
  `destination_type` enum('Administrative_Office','Academic_Department','Laboratory','Classroom','Service_Desk','Campus_Amenity') NOT NULL,
  `floor_level` tinyint(4) NOT NULL DEFAULT 1,
  `room_no` varchar(20) DEFAULT NULL,
  `landmark_description` text NOT NULL,
  `accessibility_notes` text DEFAULT NULL,
  `map_coordinates` varchar(50) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `campus_destinations`
--

INSERT INTO `campus_destinations` (`destination_id`, `building_id`, `office_id`, `destination_name`, `destination_type`, `floor_level`, `room_no`, `landmark_description`, `accessibility_notes`, `map_coordinates`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Admin / Office of the College Registrar', 'Administrative_Office', 1, 'ADMIN-REG', '1st Floor center column below Cashier and above Bottom Staircase.', 'Wheelchair accessible via ground concourse.', 'x:194,y:316', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(2, 1, 2, 'Cashier & Finance Office', 'Service_Desk', 1, 'CASHIER', '1st Floor center column directly above Admin/Registrar.', 'Level ground floor access.', 'x:194,y:261', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(3, 1, 3, 'Computer Laboratory 1 (LAB 1)', 'Laboratory', 1, 'LAB-1', '1st Floor west side directly below Lab 2 with Lady Guard station at top-left.', 'Direct ground concourse access.', 'x:112,y:248', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(4, 1, 4, 'Computer Laboratory 2 (LAB 2)', 'Laboratory', 1, 'LAB-2', '1st Floor north-west block below ID Section and beside Guard House.', 'Ground floor level access.', 'x:136,y:194', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(5, 1, 5, 'Computer Laboratory 3 (LAB 3)', 'Laboratory', 1, 'LAB-3', '1st Floor center column below Top Staircase.', 'Ground floor level access.', 'x:194,y:192', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(6, 1, 6, 'Research Section', 'Service_Desk', 1, 'RESEARCH', '1st Floor north-west block below Garage and above ID Section.', 'Ground floor level access.', 'x:140,y:116', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(7, 1, 8, 'Chua\'s Hall Auditorium', 'Campus_Amenity', 1, 'CHUA-HALL', '1st Floor east compound beside Garden with double doors at south wall.', 'Level pavement ramp available.', 'x:320,y:342', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(8, 1, 9, 'ADFC College Canteen', 'Campus_Amenity', 1, 'CANTEEN', '1st Floor south horizontal pavilion below Lab 1 and Admin/Registrar.', 'Level concrete paved access.', 'x:170,y:406', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(9, 1, 10, 'Physics Laboratory', 'Laboratory', 2, 'PHY-LAB', '2nd Floor north row between Room 206 and Chemistry Lab.', 'Access via 2nd Floor West or East Stairs.', 'x:846,y:182', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(10, 1, 11, 'Chemistry Laboratory', 'Laboratory', 2, 'CHEM-LAB', '2nd Floor north-east corner beside Physics Lab.', 'Access via 2nd Floor East Stairs.', 'x:944,y:182', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(11, 1, NULL, 'Room 201 (Lecture Classroom)', 'Classroom', 2, 'RM-201', '2nd Floor south row immediately right of West Stairs.', 'Access via 2nd Floor West Stairs.', 'x:670,y:368', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(12, 1, NULL, 'Room 202 (Lecture Classroom)', 'Classroom', 2, 'RM-202', '2nd Floor north-west corner facing 2nd Floor Hallway.', 'Access via 2nd Floor West Stairs.', 'x:554,y:182', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(13, 1, 12, 'College Law Library', 'Campus_Amenity', 3, 'LAW-LIB', '3rd Floor north row between Room 302 and Room 306.', 'Access via 3rd Floor West Stairs.', 'x:1138,y:182', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(14, 1, 13, 'College of Nursing Office', 'Administrative_Office', 3, 'NURS-OFFICE', '3rd Floor south-east corner right of East Stairs.', 'Access via 3rd Floor East Stairs.', 'x:1453,y:368', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(15, 1, NULL, 'Room 301 (Lecture Classroom)', 'Classroom', 3, 'RM-301', '3rd Floor south row immediately right of West Stairs.', 'Access via 3rd Floor West Stairs.', 'x:1157,y:368', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(16, 1, 14, 'Student Affair Office', 'Administrative_Office', 4, 'STUD-AFF', '4th Floor south-west corner left of West Stairs.', 'Access via 4th Floor West Stairs.', 'x:1030,y:818', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(17, 1, 15, 'Guidance Office', 'Administrative_Office', 4, 'GUID-OFFICE', '4th Floor south-east corner right of East Stairs.', 'Access via 4th Floor East Stairs.', 'x:1453,y:818', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(18, 1, NULL, 'Room 401 (Lecture Classroom)', 'Classroom', 4, 'RM-401', '4th Floor south row immediately right of West Stairs.', 'Access via 4th Floor West Stairs.', 'x:1157,y:818', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(19, 1, 16, 'ADFC College Central Library', 'Campus_Amenity', 5, 'LIBRARY', '5th Floor north-west corner left of Civil Engineering Office.', 'Access via 5th Floor West Stairs.', 'x:567,y:632', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(20, 1, 17, 'Civil Engineering Office', 'Administrative_Office', 5, 'CIV-OFFICE', '5th Floor north row between Library and Room 504.', 'Access via 5th Floor West Stairs.', 'x:689,y:632', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(21, 1, 17, 'Civil Engineering Lab', 'Laboratory', 5, 'CIV-LAB', '5th/6th Floor west shared wing between Study Area and CR.', 'Access via 5th Floor West Stairs.', 'x:496,y:752', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(22, 1, NULL, 'Room 501 (Lecture Classroom)', 'Classroom', 5, 'RM-501', '5th Floor south row immediately right of West Stairs.', 'Access via 5th Floor West Stairs.', 'x:670,y:818', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(23, 1, 18, 'PE Office (Physical Education)', 'Administrative_Office', 6, 'PE-OFFICE', '6th Floor west wall directly above Stock Room.', 'Access via 6th Floor West Stairs.', 'x:105,y:725', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(24, 1, NULL, '6th Floor Hallway & Activity Deck', 'Campus_Amenity', 6, '6F-HALLWAY', '6th Floor central open activity concourse with 4 north bays and 3 south bays.', 'Access via 6th Floor West or East Stairs.', 'x:268,y:762', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(25, 1, 8, 'Chua\'s Mansion', 'Campus_Amenity', 1, 'CHUA-MANSION', '1st Floor far-east heritage building with pitched roof right of Garden.', 'Level pathway via Archway M.', 'x:412,y:354', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(26, 1, 8, 'Campus Garden', 'Campus_Amenity', 1, 'GARDEN', '1st Floor landscaped court between Chua\'s Hall and Chua\'s Mansion.', 'Level ground pathway.', 'x:369,y:342', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(27, 1, NULL, 'Campus Garage', 'Campus_Amenity', 1, 'GARAGE', '1st Floor north-west vehicular entrance above Research Section.', 'Ground level vehicular gate.', 'x:72,y:86', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(28, 1, 6, 'Student ID Section', 'Service_Desk', 1, 'ID-SECTION', '1st Floor north-west block between Research Section and Lab 2.', 'Ground floor level access.', 'x:140,y:138', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(29, 1, 7, 'New Faculty Room', 'Academic_Department', 1, 'NEW-FACULTY', '1st Floor south-east row right of 1 SR.', 'Ground floor level access.', 'x:278,y:479', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(30, 1, NULL, '1st Floor Stock Room (1 SR)', 'Service_Desk', 1, '1-SR', '1st Floor south row middle room between Old Faculty and New Faculty.', 'Ground floor level access.', 'x:177,y:468', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(31, 1, 7, 'Old Faculty Room', 'Academic_Department', 1, 'OLD-FACULTY', '1st Floor south-west row below Canteen.', 'Ground floor level access.', 'x:77,y:466', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(32, 1, NULL, 'Room 204 (Lecture Classroom)', 'Classroom', 2, 'RM-204', '2nd Floor north row between Room 202 and Room 206.', 'Access via 2nd Floor West Stairs.', 'x:651,y:182', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(33, 1, NULL, 'Room 206 (Lecture Classroom)', 'Classroom', 2, 'RM-206', '2nd Floor north row between Room 204 and Physics Lab.', 'Access via 2nd Floor West Stairs.', 'x:748,y:182', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(34, 1, NULL, '2nd Floor Girls Restroom — CR (Girls)', 'Campus_Amenity', 2, '2F-CR-GIRLS', '2nd Floor south-west corner left of West Stairs.', 'Access via 2nd Floor West Stairs.', 'x:543,y:368', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(35, 1, NULL, 'Room 203 (Lecture Classroom)', 'Classroom', 2, 'RM-203', '2nd Floor south row between Room 201 and Room 205.', 'Access via 2nd Floor West Stairs.', 'x:760,y:368', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(36, 1, NULL, 'Room 205 (Lecture Classroom)', 'Classroom', 2, 'RM-205', '2nd Floor south row between Room 203 and East Stairs.', 'Access via 2nd Floor East Stairs.', 'x:850,y:368', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(37, 1, NULL, '2nd Floor Boys Restroom — CR (Boys)', 'Campus_Amenity', 2, '2F-CR-BOYS', '2nd Floor south-east corner right of East Stairs.', 'Access via 2nd Floor East Stairs.', 'x:966,y:368', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(38, 1, NULL, 'Room 302 (Lecture Classroom)', 'Classroom', 3, 'RM-302', '3rd Floor north-west corner left of Law Library.', 'Access via 3rd Floor West Stairs.', 'x:1041,y:182', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(39, 1, NULL, 'Room 306 (Lecture Classroom)', 'Classroom', 3, 'RM-306', '3rd Floor north row between Law Library and Room 307.', 'Access via 3rd Floor West Stairs.', 'x:1235,y:182', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(40, 1, NULL, 'Room 307 (Lecture Classroom)', 'Classroom', 3, 'RM-307', '3rd Floor north row between Room 306 and Room 308.', 'Access via 3rd Floor East Stairs.', 'x:1333,y:182', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(41, 1, NULL, 'Room 308 (Lecture Classroom)', 'Classroom', 3, 'RM-308', '3rd Floor north-east corner right of Room 307.', 'Access via 3rd Floor East Stairs.', 'x:1431,y:182', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(42, 1, NULL, '3rd Floor Stock Room (3 SR)', 'Service_Desk', 3, '3-SR', '3rd Floor south-west corner left of West Stairs.', 'Access via 3rd Floor West Stairs.', 'x:1030,y:368', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(43, 1, NULL, 'Room 303 (Lecture Classroom)', 'Classroom', 3, 'RM-303', '3rd Floor south row between Room 301 and Room 305.', 'Access via 3rd Floor West Stairs.', 'x:1247,y:368', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(44, 1, NULL, 'Room 305 (Lecture Classroom)', 'Classroom', 3, 'RM-305', '3rd Floor south row between Room 303 and East Stairs.', 'Access via 3rd Floor East Stairs.', 'x:1337,y:368', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(45, 1, 17, 'Civil Engineering Study Area', 'Campus_Amenity', 5, 'CIV-STUDY', '5th/6th Floor shared west column top room above Civil Engineering Lab.', 'Access via 5th Floor West Stairs.', 'x:496,y:590', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(46, 1, NULL, '5th/6th Floor Restroom (CR)', 'Campus_Amenity', 5, '5F-CR', 'Shared west column bottom restroom between 6F Right Stairs and 5 SR.', 'Access via 5th or 6th Floor Stairs.', 'x:496,y:895', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(47, 1, 18, '6th Floor Sports Stock Room', 'Service_Desk', 6, '6F-STOCK', '6th Floor south-west corner directly below PE Office and left of Stairs.', 'Access via 6th Floor West Stairs.', 'x:105,y:885', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(48, 1, NULL, 'Room 504 (Lecture Classroom)', 'Classroom', 5, 'RM-504', '5th Floor north row between Civil Engineering Office and Room 508.', 'Access via 5th Floor West Stairs.', 'x:811,y:632', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(49, 1, NULL, 'Room 508 (Lecture Classroom)', 'Classroom', 5, 'RM-508', '5th Floor north-east corner right of Room 504.', 'Access via 5th Floor East Stairs.', 'x:932,y:632', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(50, 1, NULL, '5th Floor Stock Room (5 SR)', 'Service_Desk', 5, '5-SR', '5th Floor south-west corner left of West Stairs.', 'Access via 5th Floor West Stairs.', 'x:543,y:818', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(51, 1, NULL, 'Room 503 (Lecture Classroom)', 'Classroom', 5, 'RM-503', '5th Floor south row between Room 501 and Room 505.', 'Access via 5th Floor West Stairs.', 'x:760,y:818', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(52, 1, NULL, 'Room 505 (Lecture Classroom)', 'Classroom', 5, 'RM-505', '5th Floor south row between Room 503 and East Stairs.', 'Access via 5th Floor East Stairs.', 'x:850,y:818', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(53, 1, NULL, 'Room 402 (Lecture Classroom)', 'Classroom', 4, 'RM-402', '4th Floor north-west corner facing 4th Floor Hallway.', 'Access via 4th Floor West Stairs.', 'x:1041,y:632', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(54, 1, NULL, 'Room 404 (Lecture Classroom)', 'Classroom', 4, 'RM-404', '4th Floor north row between Room 402 and Room 406.', 'Access via 4th Floor West Stairs.', 'x:1138,y:632', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(55, 1, NULL, 'Room 406 (Lecture Classroom)', 'Classroom', 4, 'RM-406', '4th Floor north row between Room 404 and Room 407.', 'Access via 4th Floor West Stairs.', 'x:1235,y:632', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(56, 1, NULL, 'Room 407 (Lecture Classroom)', 'Classroom', 4, 'RM-407', '4th Floor north row between Room 406 and Room 408.', 'Access via 4th Floor East Stairs.', 'x:1333,y:632', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(57, 1, NULL, 'Room 408 (Lecture Classroom)', 'Classroom', 4, 'RM-408', '4th Floor north-east corner right of Room 407.', 'Access via 4th Floor East Stairs.', 'x:1431,y:632', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(58, 1, NULL, 'Room 403 (Lecture Classroom)', 'Classroom', 4, 'RM-403', '4th Floor south row between Room 401 and Room 405.', 'Access via 4th Floor West Stairs.', 'x:1247,y:818', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(59, 1, NULL, 'Room 405 (Lecture Classroom)', 'Classroom', 4, 'RM-405', '4th Floor south row between Room 403 and East Stairs.', 'Access via 4th Floor East Stairs.', 'x:1337,y:818', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41');

-- --------------------------------------------------------

--
-- Table structure for table `campus_events`
--

CREATE TABLE `campus_events` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `venue_id` int(11) NOT NULL,
  `owner_rep_id` int(11) NOT NULL,
  `starts_at` datetime NOT NULL,
  `ends_at` datetime NOT NULL,
  `checkin_opens_min_before` smallint(6) NOT NULL DEFAULT 15,
  `late_after_min` smallint(6) NOT NULL DEFAULT 15,
  `checkpoint_interval_min` smallint(6) NOT NULL DEFAULT 60,
  `checkpoint_window_min` smallint(6) NOT NULL DEFAULT 10,
  `require_checkout_scan` tinyint(1) NOT NULL DEFAULT 0,
  `required_pass_percent` tinyint(4) NOT NULL DEFAULT 100,
  `partial_pass_percent` tinyint(4) NOT NULL DEFAULT 50,
  `outside_grace_min` smallint(6) NOT NULL DEFAULT 5,
  `offline_grace_min` smallint(6) NOT NULL DEFAULT 5,
  `required_presence_percent` tinyint(4) NOT NULL DEFAULT 80,
  `partial_presence_percent` tinyint(4) NOT NULL DEFAULT 40,
  `status` enum('draft','scheduled','live','ended','finalized','cancelled') NOT NULL DEFAULT 'draft',
  `finalized_at` datetime DEFAULT NULL,
  `reopened_reason` varchar(255) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL,
  `status_before_delete` varchar(20) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `campus_event_audience`
--

CREATE TABLE `campus_event_audience` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `course_id` int(11) DEFAULT NULL,
  `year_level` tinyint(4) DEFAULT NULL,
  `section` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `campus_event_breaks`
--

CREATE TABLE `campus_event_breaks` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `label` varchar(80) NOT NULL,
  `starts_at` datetime NOT NULL,
  `ends_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `campus_event_presence_events`
--

CREATE TABLE `campus_event_presence_events` (
  `id` bigint(20) NOT NULL,
  `event_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `state` enum('inside','outside','stale','out_outside','out_offline','checked_out') NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `candidate_applications`
--

CREATE TABLE `candidate_applications` (
  `candidate_id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `position_id` int(11) NOT NULL,
  `profile` text DEFAULT NULL,
  `platform` text DEFAULT NULL,
  `filing_status` enum('pending','approved','declined') NOT NULL DEFAULT 'pending',
  `review_remarks` text DEFAULT NULL,
  `reviewed_by` int(10) UNSIGNED DEFAULT NULL,
  `review_date` datetime DEFAULT NULL,
  `filed_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `candidate_documents`
--

CREATE TABLE `candidate_documents` (
  `document_id` int(11) NOT NULL,
  `candidate_id` int(11) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `upload_date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `checkpoints`
--

CREATE TABLE `checkpoints` (
  `checkpoint_id` int(10) UNSIGNED NOT NULL,
  `checkpoint_code` varchar(30) NOT NULL,
  `checkpoint_name` varchar(100) NOT NULL,
  `building_id` int(10) UNSIGNED NOT NULL,
  `floor_level` tinyint(4) NOT NULL DEFAULT 1,
  `location_description` text NOT NULL,
  `is_gate_checkpoint` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `checkpoints`
--

INSERT INTO `checkpoints` (`checkpoint_id`, `checkpoint_code`, `checkpoint_name`, `building_id`, `floor_level`, `location_description`, `is_gate_checkpoint`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'CHK-1F-GATE', 'Main Campus Entrance Gate (Guard Station 1)', 1, 1, 'Main vehicle and pedestrian ingress gate beside Garage.', 1, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(2, 'CHK-1F-ADMIN', 'Ground Floor Admin & Cashier Checkpoint', 1, 1, 'Corridor junction facing Registrar and Cashier.', 0, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(3, 'CHK-2F-WEST', '2nd Floor West Stairwell Checkpoint', 1, 2, 'Stairs A landing beside Room 201 and Girls CR.', 0, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(4, 'CHK-2F-EAST', '2nd Floor East Science Labs Checkpoint', 1, 2, 'Corridor junction facing Physics and Chemistry Laboratories.', 0, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(5, 'CHK-3F-WEST', '3rd Floor West Stairwell Checkpoint', 1, 3, 'Stairs A landing beside Room 301 and Law Library.', 0, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(6, 'CHK-3F-EAST', '3rd Floor East Nursing Checkpoint', 1, 3, 'Corridor junction facing Nursing Office.', 0, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(7, 'CHK-4F-WEST', '4th Floor West Student Affairs Checkpoint', 1, 4, 'Stairs A landing beside Student Affairs Office.', 0, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(8, 'CHK-4F-EAST', '4th Floor East Guidance Checkpoint', 1, 4, 'Corridor junction facing Guidance Counseling Office.', 0, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(9, 'CHK-5F-WEST', '5th Floor West Library Checkpoint', 1, 5, 'Stairs A landing leading into Central Library entrance.', 0, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(10, 'CHK-5F-EAST', '5th Floor East Civil Eng Checkpoint', 1, 5, 'Corridor junction beside Civil Engineering Lab.', 0, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(11, 'CHK-6F-WEST', '6th Floor West PE Office Checkpoint', 1, 6, 'Stairs A landing accessing PE Office and Sports Deck.', 0, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41');

-- --------------------------------------------------------

--
-- Table structure for table `class_enrollments`
--

CREATE TABLE `class_enrollments` (
  `enrollment_id` int(11) NOT NULL,
  `enrollment_uid` char(36) DEFAULT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `class_id` bigint(20) UNSIGNED NOT NULL,
  `membership_status` enum('Active','Withdrawn','Completed') NOT NULL DEFAULT 'Active',
  `enrolled_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `class_id_mappings`
--

CREATE TABLE `class_id_mappings` (
  `source_system` varchar(40) NOT NULL,
  `legacy_class_id` bigint(20) UNSIGNED NOT NULL,
  `class_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `class_id_mappings`
--

INSERT INTO `class_id_mappings` (`source_system`, `legacy_class_id`, `class_id`) VALUES
('gradekiosk', 4, 1),
('gradekiosk', 6, 2),
('gradekiosk', 5, 3),
('gradekiosk', 7, 4),
('gradekiosk', 3, 5),
('gradekiosk', 1, 6),
('gradekiosk', 2, 7);

-- --------------------------------------------------------

--
-- Table structure for table `class_meetings`
--

CREATE TABLE `class_meetings` (
  `meeting_id` bigint(20) UNSIGNED NOT NULL,
  `class_id` bigint(20) UNSIGNED NOT NULL,
  `room_id` int(10) UNSIGNED NOT NULL,
  `class_type` enum('LEC','LAB') NOT NULL DEFAULT 'LEC',
  `day_of_week` enum('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday') NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `status` enum('Draft','Published','Conflict','Cancelled') NOT NULL DEFAULT 'Draft',
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `class_meetings`
--

INSERT INTO `class_meetings` (`meeting_id`, `class_id`, `room_id`, `class_type`, `day_of_week`, `start_time`, `end_time`, `status`, `created_by`, `created_at`) VALUES
(1, 11, 1, 'LAB', 'Monday', '07:30:00', '09:00:00', 'Published', 300018, '2026-11-14 08:00:53'),
(2, 12, 1, 'LAB', 'Tuesday', '07:30:00', '09:00:00', 'Published', 300018, '2026-11-14 08:01:27'),
(3, 2, 3, 'LAB', 'Wednesday', '07:30:00', '09:00:00', 'Published', 300018, '2026-11-14 08:01:59'),
(4, 11, 1, 'LAB', 'Monday', '16:00:00', '17:30:00', 'Published', 300018, '2026-11-14 08:47:13'),
(5, 7, 2, 'LAB', 'Wednesday', '09:30:00', '11:00:00', 'Published', 1, '2026-11-15 08:21:24');

-- --------------------------------------------------------

--
-- Table structure for table `competitions`
--

CREATE TABLE `competitions` (
  `event_id` int(10) UNSIGNED NOT NULL,
  `event_name` varchar(150) NOT NULL,
  `event_category` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `status` enum('Upcoming','Ongoing','Completed') NOT NULL DEFAULT 'Upcoming',
  `created_by` int(10) UNSIGNED NOT NULL,
  `record_uuid` char(36) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `is_published` tinyint(1) NOT NULL DEFAULT 0,
  `publication_version` bigint(20) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_attendance_metrics`
--

CREATE TABLE `competition_attendance_metrics` (
  `attendance_id` bigint(20) UNSIGNED NOT NULL,
  `auto_timeout` tinyint(1) NOT NULL DEFAULT 0,
  `minutes_inside` decimal(7,1) NOT NULL DEFAULT 0.0,
  `unverified_minutes` decimal(7,1) NOT NULL DEFAULT 0.0,
  `checkpoints_passed` smallint(6) NOT NULL DEFAULT 0,
  `checkpoints_required` smallint(6) NOT NULL DEFAULT 0,
  `override_status` varchar(20) DEFAULT NULL,
  `override_reason` varchar(255) DEFAULT NULL,
  `override_by` int(10) UNSIGNED DEFAULT NULL,
  `presence_state` varchar(24) DEFAULT NULL,
  `last_ping_at` datetime DEFAULT NULL,
  `last_inside_at` datetime DEFAULT NULL,
  `last_lat` decimal(10,7) DEFAULT NULL,
  `last_lng` decimal(10,7) DEFAULT NULL,
  `last_inside` tinyint(1) DEFAULT NULL,
  `outside_streak` tinyint(4) NOT NULL DEFAULT 0,
  `outside_since` datetime DEFAULT NULL,
  `manual_entry` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_criteria`
--

CREATE TABLE `competition_criteria` (
  `criterion_id` int(10) UNSIGNED NOT NULL,
  `event_id` int(10) UNSIGNED NOT NULL,
  `criterion_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `weight_percentage` decimal(5,2) NOT NULL,
  `maximum_score` decimal(7,2) NOT NULL,
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `record_uuid` char(36) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_entries`
--

CREATE TABLE `competition_entries` (
  `entry_id` int(10) UNSIGNED NOT NULL,
  `event_id` int(10) UNSIGNED NOT NULL,
  `participant_id` int(10) UNSIGNED DEFAULT NULL,
  `team_id` int(10) UNSIGNED DEFAULT NULL,
  `entry_code` varchar(30) NOT NULL,
  `status` enum('Registered','Withdrawn','Disqualified') NOT NULL DEFAULT 'Registered',
  `record_uuid` char(36) NOT NULL,
  `registered_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_judges`
--

CREATE TABLE `competition_judges` (
  `assignment_id` int(10) UNSIGNED NOT NULL,
  `event_id` int(10) UNSIGNED NOT NULL,
  `judge_user_id` int(10) UNSIGNED NOT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `record_uuid` char(36) NOT NULL,
  `assigned_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_participants`
--

CREATE TABLE `competition_participants` (
  `participant_id` int(10) UNSIGNED NOT NULL,
  `student_reference` varchar(100) DEFAULT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `program_section` varchar(150) DEFAULT NULL,
  `participant_type` enum('Individual','Team Member') NOT NULL DEFAULT 'Individual',
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `record_uuid` char(36) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `student_id` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_participant_photos`
--

CREATE TABLE `competition_participant_photos` (
  `participant_id` int(10) UNSIGNED NOT NULL,
  `filename` varchar(80) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_public` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_point_awards`
--

CREATE TABLE `competition_point_awards` (
  `point_award_id` int(10) UNSIGNED NOT NULL,
  `result_id` int(10) UNSIGNED NOT NULL,
  `participant_id` int(10) UNSIGNED DEFAULT NULL,
  `team_id` int(10) UNSIGNED DEFAULT NULL,
  `points_awarded` decimal(8,2) NOT NULL DEFAULT 0.00,
  `approved_by` int(10) UNSIGNED NOT NULL,
  `record_uuid` char(36) NOT NULL,
  `awarded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_point_rules`
--

CREATE TABLE `competition_point_rules` (
  `point_rule_id` int(10) UNSIGNED NOT NULL,
  `event_id` int(10) UNSIGNED NOT NULL,
  `rank_position` int(10) UNSIGNED NOT NULL,
  `points_value` decimal(8,2) NOT NULL DEFAULT 0.00,
  `record_uuid` char(36) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_reports`
--

CREATE TABLE `competition_reports` (
  `report_id` int(10) UNSIGNED NOT NULL,
  `event_id` int(10) UNSIGNED DEFAULT NULL,
  `report_type` varchar(100) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `generated_by` int(10) UNSIGNED NOT NULL,
  `generated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_results`
--

CREATE TABLE `competition_results` (
  `result_id` int(10) UNSIGNED NOT NULL,
  `entry_id` int(10) UNSIGNED NOT NULL,
  `total_score` decimal(10,4) NOT NULL DEFAULT 0.0000,
  `rank_position` int(10) UNSIGNED DEFAULT NULL,
  `result_status` enum('Provisional','Finalized') NOT NULL DEFAULT 'Provisional',
  `calculated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `finalized_at` timestamp NULL DEFAULT NULL,
  `record_uuid` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_scores`
--

CREATE TABLE `competition_scores` (
  `score_id` int(10) UNSIGNED NOT NULL,
  `entry_id` int(10) UNSIGNED NOT NULL,
  `assignment_id` int(10) UNSIGNED NOT NULL,
  `criterion_id` int(10) UNSIGNED NOT NULL,
  `score_value` decimal(7,2) NOT NULL,
  `status` enum('Draft','Submitted','Approved') NOT NULL DEFAULT 'Draft',
  `record_uuid` char(36) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_staff_requests`
--

CREATE TABLE `competition_staff_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `requested_role` varchar(30) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Pending',
  `reviewed_by` int(10) UNSIGNED DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_sync_logs`
--

CREATE TABLE `competition_sync_logs` (
  `integration_log_id` bigint(20) UNSIGNED NOT NULL,
  `service_name` varchar(150) NOT NULL,
  `request_type` varchar(50) NOT NULL,
  `reference_id` varchar(100) DEFAULT NULL,
  `response_status` varchar(50) NOT NULL,
  `error_message` text DEFAULT NULL,
  `requested_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_sync_queue`
--

CREATE TABLE `competition_sync_queue` (
  `sync_id` bigint(20) UNSIGNED NOT NULL,
  `record_uuid` char(36) NOT NULL,
  `table_name` varchar(100) NOT NULL,
  `operation` enum('Create','Update','Delete') NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`payload`)),
  `record_version` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `sync_status` enum('Pending','Processing','Synchronized','Failed','Conflict') NOT NULL DEFAULT 'Pending',
  `attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `synced_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_tabulator_assignments`
--

CREATE TABLE `competition_tabulator_assignments` (
  `event_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `record_uuid` char(36) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_teams`
--

CREATE TABLE `competition_teams` (
  `team_id` int(10) UNSIGNED NOT NULL,
  `team_name` varchar(150) NOT NULL,
  `department` varchar(150) DEFAULT NULL,
  `coach_name` varchar(150) DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `record_uuid` char(36) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `competition_team_members`
--

CREATE TABLE `competition_team_members` (
  `team_member_id` int(10) UNSIGNED NOT NULL,
  `team_id` int(10) UNSIGNED NOT NULL,
  `participant_id` int(10) UNSIGNED NOT NULL,
  `record_uuid` char(36) NOT NULL,
  `joined_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `counseling_appointments`
--

CREATE TABLE `counseling_appointments` (
  `id` int(11) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `staff_id` int(11) NOT NULL,
  `availability_id` int(11) NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `concern_category` varchar(100) NOT NULL,
  `appointment_type` varchar(50) NOT NULL,
  `reason` varchar(500) DEFAULT NULL,
  `status` enum('pending','confirmed','rescheduled','completed','cancelled') NOT NULL DEFAULT 'pending',
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `counseling_follow_ups`
--

CREATE TABLE `counseling_follow_ups` (
  `id` int(11) NOT NULL,
  `record_id` int(11) NOT NULL,
  `staff_id` int(11) NOT NULL,
  `follow_up_date` date NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'pending',
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `counseling_integration_settings`
--

CREATE TABLE `counseling_integration_settings` (
  `id` int(11) NOT NULL,
  `integration_name` varchar(80) NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(30) NOT NULL DEFAULT 'not_configured',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `counseling_integration_settings`
--

INSERT INTO `counseling_integration_settings` (`id`, `integration_name`, `enabled`, `status`, `updated_at`) VALUES
(1, 'onecampus_students (Enrollment: student list, program, year)', 1, 'connected', '2026-11-15 08:04:41'),
(2, 'employee_management (position Guidance Counselor)', 1, 'connected', '2026-11-15 08:04:41'),
(3, 'shared_accounts (users + module_code guidance)', 1, 'connected', '2026-11-15 08:04:41'),
(4, 'shared_notifications (appointment alerts)', 1, 'connected', '2026-11-15 08:04:41'),
(5, 'shared_activity_logs (audit, no confidential content)', 1, 'connected', '2026-11-15 08:04:41'),
(6, 'onecampus_dashboard (heartbeat / url)', 1, 'connected', '2026-11-15 08:04:41');

-- --------------------------------------------------------

--
-- Table structure for table `counseling_records`
--

CREATE TABLE `counseling_records` (
  `id` int(11) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `appointment_id` int(11) NOT NULL,
  `staff_id` int(11) NOT NULL,
  `record_date` date NOT NULL,
  `record_category` varchar(50) NOT NULL,
  `confidential_note` text NOT NULL,
  `record_status` varchar(30) NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `counseling_referrals`
--

CREATE TABLE `counseling_referrals` (
  `id` int(11) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `staff_id` int(11) NOT NULL,
  `referral_date` date NOT NULL,
  `referral_type` varchar(100) NOT NULL,
  `referred_to` varchar(100) NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'pending',
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `counselor_availability`
--

CREATE TABLE `counselor_availability` (
  `id` int(11) NOT NULL,
  `staff_id` int(11) NOT NULL,
  `available_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `status` enum('available','unavailable') NOT NULL DEFAULT 'available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `counselor_profiles`
--

CREATE TABLE `counselor_profiles` (
  `staff_id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `guidance_role` varchar(50) NOT NULL DEFAULT 'Counselor',
  `department` varchar(100) DEFAULT 'Guidance Office',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `credits`
--

CREATE TABLE `credits` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `evaluator_id` bigint(20) UNSIGNED NOT NULL,
  `course_name` varchar(180) NOT NULL,
  `units` tinyint(3) UNSIGNED NOT NULL,
  `status` enum('recommended','approved','rejected') NOT NULL DEFAULT 'recommended',
  `remarks` text DEFAULT NULL,
  `decided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `decided_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `credits`
--

INSERT INTO `credits` (`id`, `application_id`, `evaluator_id`, `course_name`, `units`, `status`, `remarks`, `decided_by`, `decided_at`, `created_at`) VALUES
(1, 1, 100004, 'ITP 001', 3, 'approved', 'good', 100003, '2026-10-16 14:56:19', '2026-10-16 06:54:54');

-- --------------------------------------------------------

--
-- Table structure for table `data_migration_checks`
--

CREATE TABLE `data_migration_checks` (
  `check_key` varchar(90) NOT NULL,
  `source_total` int(11) NOT NULL,
  `mapped_total` int(11) NOT NULL,
  `verified_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_migration_checks`
--

INSERT INTO `data_migration_checks` (`check_key`, `source_total`, `mapped_total`, `verified_at`) VALUES
('billing_enrollments', 4, 4, '2026-11-14 04:15:58'),
('billing_students', 4, 4, '2026-11-14 04:15:58'),
('billing_terms', 1, 1, '2026-11-14 04:15:58'),
('billing_users', 5, 5, '2026-11-14 04:15:58'),
('eteeap_users', 7, 7, '2026-11-14 04:15:58'),
('idcard_users', 1, 1, '2026-11-14 04:15:58'),
('kiosk_users', 4, 4, '2026-11-14 04:15:58');

-- --------------------------------------------------------

--
-- Table structure for table `data_migration_summary`
--

CREATE TABLE `data_migration_summary` (
  `check_name` varchar(100) NOT NULL,
  `expected_count` bigint(20) NOT NULL,
  `actual_count` bigint(20) NOT NULL,
  `checked_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_migration_summary`
--

INSERT INTO `data_migration_summary` (`check_name`, `expected_count`, `actual_count`, `checked_at`) VALUES
('billing_charge_lines', 42, 42, '2026-11-14 04:16:00'),
('billing_user_sources', 5, 5, '2026-11-14 04:16:00'),
('kiosk_class_mappings', 7, 7, '2026-11-14 04:16:00');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `department_id` int(10) UNSIGNED NOT NULL,
  `department_code` varchar(30) NOT NULL,
  `department_name` varchar(150) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`department_id`, `department_code`, `department_name`, `is_active`) VALUES
(1, 'DEP-2DDEAA83D0898C3F', 'Computing', 1),
(2, 'DEP-11D40417959631D3', 'Business', 1),
(3, 'DEP-68BF0109C6F8A87B', 'Education', 1),
(4, 'DEP-6734AC451855CF35', 'Criminal Justice', 1),
(5, 'DEP-0FEAE16D55365ACF', 'General', 1);

-- --------------------------------------------------------

--
-- Table structure for table `departments_offices`
--

CREATE TABLE `departments_offices` (
  `office_id` int(10) UNSIGNED NOT NULL,
  `building_id` int(10) UNSIGNED NOT NULL,
  `office_code` varchar(20) NOT NULL,
  `office_name` varchar(100) NOT NULL,
  `floor_number` tinyint(4) NOT NULL DEFAULT 1,
  `room_number` varchar(20) DEFAULT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `contact_email` varchar(100) DEFAULT NULL,
  `contact_phone` varchar(20) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments_offices`
--

INSERT INTO `departments_offices` (`office_id`, `building_id`, `office_code`, `office_name`, `floor_number`, `room_number`, `contact_person`, `contact_email`, `contact_phone`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'REG-01', 'Office of the College Registrar', 1, 'Admin/Reg', 'Prof. Roberto Mendoza', 'registrar@adfc.edu.ph', '09207778888', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(2, 1, 'CASH-01', 'Cashier & Finance Office', 1, 'Cashier', 'Ms. Lourdes Ramos', 'cashier@adfc.edu.ph', '09207778889', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(3, 1, 'COMPLAB-01', 'Computer Laboratory 1', 1, 'Lab 1', 'Engr. Mark Gomez', 'complab1@adfc.edu.ph', '09219990001', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(4, 1, 'COMPLAB-02', 'Computer Laboratory 2', 1, 'Lab 2', 'Engr. Mark Gomez', 'complab2@adfc.edu.ph', '09219990002', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(5, 1, 'COMPLAB-03', 'Computer Laboratory 3', 1, 'Lab 3', 'Engr. Mark Gomez', 'complab3@adfc.edu.ph', '09219990003', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(6, 1, 'RES-01', 'Research Section & ID Section', 1, 'Research/ID', 'Dr. Victoriano Santos', 'research@adfc.edu.ph', '09219990004', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(7, 1, 'FAC-01', 'Faculty Department (New & Old Faculty)', 1, 'Faculty Hall', 'Prof. Elena Diaz', 'faculty@adfc.edu.ph', '09219990005', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(8, 1, 'CHUA-01', 'Chua Hall Auditorium & Mansion', 1, 'Chua Hall', 'Administration Office', 'events@adfc.edu.ph', '09219990006', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(9, 1, 'CANTEEN-01', 'ADFC College Canteen Pavilion', 1, 'Canteen', 'Canteen Operations', 'canteen@adfc.edu.ph', '09219990007', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(10, 1, 'PHY-LAB', 'Physics Laboratory', 2, 'Physics Lab', 'Prof. Alejandro Reyes', 'physics@adfc.edu.ph', '09221110001', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(11, 1, 'CHEM-LAB', 'Chemistry Laboratory', 2, 'Chem Lab', 'Dr. Maria Salcedo', 'chemistry@adfc.edu.ph', '09221110002', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(12, 1, 'LAW-LIB', 'College Law Library', 3, 'Law Library', 'Atty. Fernando Cruz', 'lawlib@adfc.edu.ph', '09221110003', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(13, 1, 'NURS-01', 'College of Nursing Office', 3, 'Nursing Office', 'Dean Carmela Santos', 'nursing@adfc.edu.ph', '09221110004', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(14, 1, 'STUD-AFF', 'Student Affairs & Services Office', 4, 'Student Affairs', 'Dr. Patricia Flores', 'studentaffairs@adfc.edu.ph', '09221110005', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(15, 1, 'GUID-01', 'Guidance & Counseling Center', 4, 'Guidance Office', 'Mrs. Corazon Lim', 'guidance@adfc.edu.ph', '09221110006', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(16, 1, 'MAIN-LIB', 'ADFC College Central Library', 5, 'Main Library', 'Mrs. Elena Morales', 'library@adfc.edu.ph', '09221113333', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(17, 1, 'CIV-ENG', 'Civil Engineering Department & Labs', 5, 'Civil Eng Office', 'Engr. Daniel Alcantara', 'civileng@adfc.edu.ph', '09221110007', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(18, 1, 'PE-01', 'Physical Education (PE) Department', 6, 'PE Office', 'Coach Gabriel Tan', 'pe@adfc.edu.ph', '09221110008', 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41');

-- --------------------------------------------------------

--
-- Table structure for table `department_heads`
--

CREATE TABLE `department_heads` (
  `department_head_id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `department_id` int(10) UNSIGNED NOT NULL,
  `employee_number` varchar(30) DEFAULT NULL,
  `designation` varchar(100) DEFAULT 'Department Head',
  `appointment_start` date DEFAULT NULL,
  `appointment_end` date DEFAULT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `department_heads`
--

INSERT INTO `department_heads` (`department_head_id`, `user_id`, `department_id`, `employee_number`, `designation`, `appointment_start`, `appointment_end`, `is_current`, `is_active`, `created_at`) VALUES
(1, 300020, 1, 'FES-DEMO-HEAD', 'Department Head', '2026-11-14', NULL, 1, 1, '2026-11-14 09:16:50');

-- --------------------------------------------------------

--
-- Table structure for table `discount_rules`
--

CREATE TABLE `discount_rules` (
  `id` int(11) NOT NULL,
  `name` varchar(60) NOT NULL,
  `kind` enum('percent','amount') NOT NULL DEFAULT 'percent',
  `value` decimal(10,2) NOT NULL,
  `applies_to` varchar(8) NOT NULL DEFAULT 'tuition',
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `education_records`
--

CREATE TABLE `education_records` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `institution` varchar(180) NOT NULL,
  `program_name` varchar(180) NOT NULL,
  `start_year` smallint(5) UNSIGNED DEFAULT NULL,
  `end_year` smallint(5) UNSIGNED DEFAULT NULL,
  `institution_address` varchar(300) DEFAULT NULL,
  `attendance_start_date` date DEFAULT NULL,
  `attendance_end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `education_records`
--

INSERT INTO `education_records` (`id`, `application_id`, `institution`, `program_name`, `start_year`, `end_year`, `institution_address`, `attendance_start_date`, `attendance_end_date`) VALUES
(1, 1, 'Asian', 'Information Technology', 2024, 2025, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `elections`
--

CREATE TABLE `elections` (
  `election_id` int(11) NOT NULL,
  `election_name` varchar(150) NOT NULL,
  `academic_year` varchar(20) DEFAULT NULL,
  `voting_start` datetime NOT NULL,
  `voting_end` datetime NOT NULL,
  `face_match_threshold` decimal(4,3) NOT NULL DEFAULT 0.800,
  `eligibility_criteria` varchar(255) DEFAULT NULL,
  `election_status` enum('draft','scheduled','open','closed','archived') NOT NULL DEFAULT 'draft',
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `election_positions`
--

CREATE TABLE `election_positions` (
  `position_id` int(11) NOT NULL,
  `election_id` int(11) NOT NULL,
  `position_name` varchar(100) NOT NULL,
  `seats` tinyint(4) NOT NULL DEFAULT 1,
  `display_order` tinyint(4) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `election_results`
--

CREATE TABLE `election_results` (
  `result_id` int(11) NOT NULL,
  `candidate_id` int(11) NOT NULL,
  `vote_count` int(11) NOT NULL DEFAULT 0,
  `is_winner` tinyint(1) NOT NULL DEFAULT 0,
  `proclaimed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_details`
--

CREATE TABLE `employee_details` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `employee_code` varchar(20) NOT NULL,
  `contact_number` varchar(30) DEFAULT NULL,
  `employment_status` enum('Active','Inactive','OnLeave','Resigned') NOT NULL DEFAULT 'Active',
  `date_hired` date DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_details`
--

INSERT INTO `employee_details` (`user_id`, `employee_code`, `contact_number`, `employment_status`, `date_hired`, `created_at`, `updated_at`) VALUES
(300017, 'EMP-300017', NULL, 'Active', NULL, '2026-11-15 14:52:09', '2026-11-15 14:52:09'),
(300019, 'FES-DEMO-ADMIN', NULL, 'Active', '2026-11-14', '2026-11-14 17:16:49', '2026-11-14 17:16:49'),
(300020, 'FES-DEMO-HEAD', NULL, 'Active', '2026-11-14', '2026-11-14 17:16:49', '2026-11-14 17:16:49'),
(300021, 'FES-DEMO-INSTRUCTOR', NULL, 'Active', '2026-11-14', '2026-11-14 17:16:49', '2026-11-15 14:49:06'),
(300025, 'EMP-300025', NULL, 'Active', NULL, '2026-11-15 14:52:09', '2026-11-15 14:52:09'),
(300026, '123123123', NULL, 'Inactive', NULL, '2026-11-15 14:52:09', '2026-11-15 14:52:09'),
(300027, '123123', NULL, 'Active', NULL, '2026-11-15 14:52:09', '2026-11-15 14:52:09');

-- --------------------------------------------------------

--
-- Table structure for table `employee_documents`
--

CREATE TABLE `employee_documents` (
  `document_id` bigint(20) UNSIGNED NOT NULL,
  `employee_user_id` int(10) UNSIGNED NOT NULL,
  `category` varchar(50) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `stored_path` varchar(500) NOT NULL,
  `uploaded_by_user_id` int(10) UNSIGNED NOT NULL,
  `uploaded_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employment_records`
--

CREATE TABLE `employment_records` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `company` varchar(180) NOT NULL,
  `job_title` varchar(180) NOT NULL,
  `date_started` date NOT NULL,
  `date_ended` date DEFAULT NULL,
  `responsibilities` text DEFAULT NULL,
  `company_address` varchar(300) DEFAULT NULL,
  `employment_terms_status` varchar(120) DEFAULT NULL,
  `supervisor_name` varchar(180) DEFAULT NULL,
  `supervisor_designation` varchar(180) DEFAULT NULL,
  `reason_for_leaving` text DEFAULT NULL,
  `is_self_employment` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employment_records`
--

INSERT INTO `employment_records` (`id`, `application_id`, `company`, `job_title`, `date_started`, `date_ended`, `responsibilities`, `company_address`, `employment_terms_status`, `supervisor_name`, `supervisor_designation`, `reason_for_leaving`, `is_self_employment`) VALUES
(1, 1, 'asian', 'manager', '2026-01-07', '2026-06-25', '', NULL, NULL, NULL, NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `enrollment_id` int(10) UNSIGNED NOT NULL,
  `enrollment_number` varchar(35) DEFAULT NULL,
  `pre_enrollment_id` int(10) UNSIGNED DEFAULT NULL,
  `enrollment_method` enum('Direct','Pre-Enrollment') NOT NULL DEFAULT 'Pre-Enrollment',
  `student_id` int(10) UNSIGNED NOT NULL,
  `program_id` int(10) UNSIGNED NOT NULL,
  `period_id` int(10) UNSIGNED NOT NULL,
  `year_level` tinyint(3) UNSIGNED NOT NULL,
  `block_id` int(10) UNSIGNED DEFAULT NULL,
  `enrollment_status` enum('Pending','Confirmed','Cancelled') NOT NULL DEFAULT 'Pending',
  `student_load` enum('Regular','Irregular') NOT NULL DEFAULT 'Regular',
  `irregular_details` varchar(255) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `verified_by` int(10) UNSIGNED DEFAULT NULL,
  `confirmed_by` int(10) UNSIGNED DEFAULT NULL,
  `confirmed_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `registration_student_type` enum('New','Old') DEFAULT NULL,
  `major_field` varchar(120) DEFAULT NULL,
  `minor_field` varchar(120) DEFAULT NULL,
  `registration_received_at` datetime DEFAULT NULL,
  `registration_received_by` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`enrollment_id`, `enrollment_number`, `pre_enrollment_id`, `enrollment_method`, `student_id`, `program_id`, `period_id`, `year_level`, `block_id`, `enrollment_status`, `student_load`, `irregular_details`, `remarks`, `verified_by`, `confirmed_by`, `confirmed_at`, `created_at`, `updated_at`, `registration_student_type`, `major_field`, `minor_field`, `registration_received_at`, `registration_received_by`) VALUES
(1, 'ENR-2026-0001', 1, 'Pre-Enrollment', 1, 1, 1, 1, 1, 'Confirmed', 'Regular', NULL, NULL, 1, 1, '2026-11-12 14:47:58', '2026-11-12 06:47:58', '2026-11-12 06:47:58', NULL, NULL, NULL, NULL, NULL),
(2, 'ENR-2026-0002', 2, 'Pre-Enrollment', 2, 2, 1, 2, 3, 'Confirmed', 'Regular', NULL, NULL, 1, 1, '2026-11-12 17:38:09', '2026-11-12 06:47:58', '2026-11-12 09:38:09', NULL, NULL, NULL, NULL, NULL),
(3, 'ENR-2026-0003', 3, 'Pre-Enrollment', 3, 3, 1, 3, 5, 'Confirmed', 'Regular', NULL, NULL, 1, 1, '2026-11-12 14:47:58', '2026-11-12 06:47:58', '2026-11-12 06:47:58', NULL, NULL, NULL, NULL, NULL),
(4, 'ENR-2026-00004', 6, 'Pre-Enrollment', 6, 1, 1, 2, 2, 'Confirmed', 'Regular', NULL, NULL, 1, 1, '2026-11-12 17:37:16', '2026-11-12 09:37:16', '2026-11-12 09:37:16', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_billing_inbox`
--

CREATE TABLE `enrollment_billing_inbox` (
  `id` int(11) NOT NULL,
  `ext_ref` varchar(60) DEFAULT NULL,
  `event` varchar(20) DEFAULT NULL,
  `student_no` varchar(30) DEFAULT NULL,
  `status` varchar(10) NOT NULL,
  `message` varchar(255) DEFAULT NULL,
  `payload` mediumtext DEFAULT NULL,
  `enrollment_id` int(11) DEFAULT NULL,
  `received_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enrollment_billing_inbox`
--

INSERT INTO `enrollment_billing_inbox` (`id`, `ext_ref`, `event`, `student_no`, `status`, `message`, `payload`, `enrollment_id`, `received_at`) VALUES
(7, 'onecampus-1', 'enrolled', '2026-0014', 'retried', 'No active fee in the Fee schedule applies to this student, so no bill could be made. Add fees under Fee schedule, then reprocess it from the Enrollment feed.', '{\"event\":\"enrolled\",\"reference\":\"onecampus-1\",\"student\":{\"student_no\":\"2026-0014\",\"last_name\":\"Rivera\",\"first_name\":\"Alex\",\"middle_name\":\"\",\"course\":\"BSIT\",\"year_level\":\"1\",\"email\":null,\"contact\":null,\"student_type\":\"new\"},\"term\":{\"school_year\":\"2026-2027\",\"semester\":\"1st\"},\"subjects\":[{\"code\":\"IT101\",\"title\":\"Introduction to Computing\",\"units\":3},{\"code\":\"IT102\",\"title\":\"Computer Programming 1\",\"units\":3},{\"code\":\"GE101\",\"title\":\"Purposive Communication\",\"units\":3}]}', NULL, '2026-11-12 10:05:00'),
(8, 'onecampus-2', 'enrolled', '2026-0015', 'retried', 'No active fee in the Fee schedule applies to this student, so no bill could be made. Add fees under Fee schedule, then reprocess it from the Enrollment feed.', '{\"event\":\"enrolled\",\"reference\":\"onecampus-2\",\"student\":{\"student_no\":\"2026-0015\",\"last_name\":\"Santos\",\"first_name\":\"Jamie\",\"middle_name\":\"\",\"course\":\"BSBA\",\"year_level\":\"2\",\"email\":null,\"contact\":null,\"student_type\":\"continuing\"},\"term\":{\"school_year\":\"2026-2027\",\"semester\":\"1st\"},\"subjects\":[{\"code\":\"GE101\",\"title\":\"Purposive Communication\",\"units\":3},{\"code\":\"BA101\",\"title\":\"Fundamentals of Accounting\",\"units\":3}]}', NULL, '2026-11-12 10:05:00'),
(9, 'onecampus-3', 'enrolled', '2026-0016', 'retried', 'No active fee in the Fee schedule applies to this student, so no bill could be made. Add fees under Fee schedule, then reprocess it from the Enrollment feed.', '{\"event\":\"enrolled\",\"reference\":\"onecampus-3\",\"student\":{\"student_no\":\"2026-0016\",\"last_name\":\"Cruz\",\"first_name\":\"Casey\",\"middle_name\":\"\",\"course\":\"BSED\",\"year_level\":\"3\",\"email\":null,\"contact\":null,\"student_type\":\"continuing\"},\"term\":{\"school_year\":\"2026-2027\",\"semester\":\"1st\"},\"subjects\":[{\"code\":\"GE101\",\"title\":\"Purposive Communication\",\"units\":3},{\"code\":\"ED101\",\"title\":\"Foundations of Education\",\"units\":3}]}', NULL, '2026-11-12 10:05:00'),
(10, 'onecampus-4', 'enrolled', '2026-0019', 'retried', 'No active fee in the Fee schedule applies to this student, so no bill could be made. Add fees under Fee schedule, then reprocess it from the Enrollment feed.', '{\"event\":\"enrolled\",\"reference\":\"onecampus-4\",\"student\":{\"student_no\":\"2026-0019\",\"last_name\":\"Garcia\",\"first_name\":\"Jordan\",\"middle_name\":\"\",\"course\":\"BSIT\",\"year_level\":\"2\",\"email\":null,\"contact\":null,\"student_type\":\"continuing\"},\"term\":{\"school_year\":\"2026-2027\",\"semester\":\"1st\"},\"subjects\":[{\"code\":\"IT101\",\"title\":\"Introduction to Computing\",\"units\":3},{\"code\":\"GE101\",\"title\":\"Purposive Communication\",\"units\":3}]}', NULL, '2026-11-12 10:05:00'),
(11, 'onecampus-4', 'enrolled', '2026-0019', 'ok', 'New enrollment, 10 bill(s) created', '{\"event\":\"enrolled\",\"reference\":\"onecampus-4\",\"student\":{\"student_no\":\"2026-0019\",\"last_name\":\"Garcia\",\"first_name\":\"Jordan\",\"middle_name\":\"\",\"course\":\"BSIT\",\"year_level\":\"2\",\"email\":null,\"contact\":null,\"student_type\":\"continuing\"},\"term\":{\"school_year\":\"2026-2027\",\"semester\":\"1st\"},\"subjects\":[{\"code\":\"IT101\",\"title\":\"Introduction to Computing\",\"units\":3},{\"code\":\"GE101\",\"title\":\"Purposive Communication\",\"units\":3}]}', 4, '2026-11-12 10:08:02'),
(12, 'onecampus-3', 'enrolled', '2026-0016', 'ok', 'New enrollment, 10 bill(s) created', '{\"event\":\"enrolled\",\"reference\":\"onecampus-3\",\"student\":{\"student_no\":\"2026-0016\",\"last_name\":\"Cruz\",\"first_name\":\"Casey\",\"middle_name\":\"\",\"course\":\"BSED\",\"year_level\":\"3\",\"email\":null,\"contact\":null,\"student_type\":\"continuing\"},\"term\":{\"school_year\":\"2026-2027\",\"semester\":\"1st\"},\"subjects\":[{\"code\":\"GE101\",\"title\":\"Purposive Communication\",\"units\":3},{\"code\":\"ED101\",\"title\":\"Foundations of Education\",\"units\":3}]}', 3, '2026-11-12 10:08:04'),
(13, 'onecampus-2', 'enrolled', '2026-0015', 'ok', 'New enrollment, 10 bill(s) created', '{\"event\":\"enrolled\",\"reference\":\"onecampus-2\",\"student\":{\"student_no\":\"2026-0015\",\"last_name\":\"Santos\",\"first_name\":\"Jamie\",\"middle_name\":\"\",\"course\":\"BSBA\",\"year_level\":\"2\",\"email\":null,\"contact\":null,\"student_type\":\"continuing\"},\"term\":{\"school_year\":\"2026-2027\",\"semester\":\"1st\"},\"subjects\":[{\"code\":\"GE101\",\"title\":\"Purposive Communication\",\"units\":3},{\"code\":\"BA101\",\"title\":\"Fundamentals of Accounting\",\"units\":3}]}', 2, '2026-11-12 10:08:06'),
(14, 'onecampus-1', 'enrolled', '2026-0014', 'ok', 'New enrollment, 12 bill(s) created', '{\"event\":\"enrolled\",\"reference\":\"onecampus-1\",\"student\":{\"student_no\":\"2026-0014\",\"last_name\":\"Rivera\",\"first_name\":\"Alex\",\"middle_name\":\"\",\"course\":\"BSIT\",\"year_level\":\"1\",\"email\":null,\"contact\":null,\"student_type\":\"new\"},\"term\":{\"school_year\":\"2026-2027\",\"semester\":\"1st\"},\"subjects\":[{\"code\":\"IT101\",\"title\":\"Introduction to Computing\",\"units\":3},{\"code\":\"IT102\",\"title\":\"Computer Programming 1\",\"units\":3},{\"code\":\"GE101\",\"title\":\"Purposive Communication\",\"units\":3}]}', 1, '2026-11-12 10:08:07'),
(15, 'onecampus-1', 'enrolled', '2026-0014', 'ok', 'No changes', '{\"event\":\"enrolled\",\"reference\":\"onecampus-1\",\"student\":{\"student_no\":\"2026-0014\",\"last_name\":\"Rivera\",\"first_name\":\"Alex\",\"middle_name\":\"\",\"course\":\"BSIT\",\"year_level\":\"1\",\"email\":null,\"contact\":null,\"student_type\":\"new\"},\"term\":{\"school_year\":\"2026-2027\",\"semester\":\"1st\"},\"subjects\":[{\"code\":\"IT101\",\"title\":\"Introduction to Computing\",\"units\":3},{\"code\":\"IT102\",\"title\":\"Computer Programming 1\",\"units\":3},{\"code\":\"GE101\",\"title\":\"Purposive Communication\",\"units\":3}]}', 1, '2026-11-12 10:08:09'),
(16, 'onecampus-2', 'enrolled', '2026-0015', 'ok', 'No changes', '{\"event\":\"enrolled\",\"reference\":\"onecampus-2\",\"student\":{\"student_no\":\"2026-0015\",\"last_name\":\"Santos\",\"first_name\":\"Jamie\",\"middle_name\":\"\",\"course\":\"BSBA\",\"year_level\":\"2\",\"email\":null,\"contact\":null,\"student_type\":\"continuing\"},\"term\":{\"school_year\":\"2026-2027\",\"semester\":\"1st\"},\"subjects\":[{\"code\":\"GE101\",\"title\":\"Purposive Communication\",\"units\":3},{\"code\":\"BA101\",\"title\":\"Fundamentals of Accounting\",\"units\":3}]}', 2, '2026-11-12 10:08:09'),
(17, 'onecampus-3', 'enrolled', '2026-0016', 'ok', 'No changes', '{\"event\":\"enrolled\",\"reference\":\"onecampus-3\",\"student\":{\"student_no\":\"2026-0016\",\"last_name\":\"Cruz\",\"first_name\":\"Casey\",\"middle_name\":\"\",\"course\":\"BSED\",\"year_level\":\"3\",\"email\":null,\"contact\":null,\"student_type\":\"continuing\"},\"term\":{\"school_year\":\"2026-2027\",\"semester\":\"1st\"},\"subjects\":[{\"code\":\"GE101\",\"title\":\"Purposive Communication\",\"units\":3},{\"code\":\"ED101\",\"title\":\"Foundations of Education\",\"units\":3}]}', 3, '2026-11-12 10:08:09'),
(18, 'onecampus-4', 'enrolled', '2026-0019', 'ok', 'No changes', '{\"event\":\"enrolled\",\"reference\":\"onecampus-4\",\"student\":{\"student_no\":\"2026-0019\",\"last_name\":\"Garcia\",\"first_name\":\"Jordan\",\"middle_name\":\"\",\"course\":\"BSIT\",\"year_level\":\"2\",\"email\":null,\"contact\":null,\"student_type\":\"continuing\"},\"term\":{\"school_year\":\"2026-2027\",\"semester\":\"1st\"},\"subjects\":[{\"code\":\"IT101\",\"title\":\"Introduction to Computing\",\"units\":3},{\"code\":\"GE101\",\"title\":\"Purposive Communication\",\"units\":3}]}', 4, '2026-11-12 10:08:09');

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_billing_sync_state`
--

CREATE TABLE `enrollment_billing_sync_state` (
  `enrollment_id` int(10) UNSIGNED NOT NULL,
  `sig` char(32) NOT NULL,
  `failed` tinyint(1) NOT NULL DEFAULT 0,
  `seen_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enrollment_billing_sync_state`
--

INSERT INTO `enrollment_billing_sync_state` (`enrollment_id`, `sig`, `failed`, `seen_at`) VALUES
(1, '22775a5bfb85ed2735105f78ae149028', 0, '2026-11-12 10:08:09'),
(2, 'c4a2ee1f4f867da34385b0e654502e12', 0, '2026-11-12 10:08:09'),
(3, 'f9f7e905e65e0ec949867a9b9fa6c5b1', 0, '2026-11-12 10:08:09'),
(4, '9819674bee5dd5c7833ad6925a1c45ce', 0, '2026-11-12 10:08:09');

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_charges`
--

CREATE TABLE `enrollment_charges` (
  `charge_id` bigint(20) UNSIGNED NOT NULL,
  `enrollment_id` int(10) UNSIGNED DEFAULT NULL,
  `fee_id` int(11) DEFAULT NULL,
  `fee_name_snapshot` varchar(150) NOT NULL,
  `amount_snapshot` decimal(12,2) NOT NULL,
  `assessed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `billing_bill_id` int(11) DEFAULT NULL,
  `bill_uid` char(36) DEFAULT NULL,
  `ref_key` varchar(40) DEFAULT NULL,
  `category` varchar(30) DEFAULT NULL,
  `student_id` int(10) UNSIGNED DEFAULT NULL,
  `origin` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enrollment_charges`
--

INSERT INTO `enrollment_charges` (`charge_id`, `enrollment_id`, `fee_id`, `fee_name_snapshot`, `amount_snapshot`, `assessed_at`, `billing_bill_id`, `bill_uid`, `ref_key`, `category`, `student_id`, `origin`) VALUES
(1, 4, 1, 'Tuition (6 units x ₱500.00) - 2026-2027 1st Semester', 3000.00, '2026-11-12 10:08:02', 1, 'fe8c7577-bd55-c3f5-c167-b5aab919a86c', 'fee:1', 'tuition', 6, NULL),
(2, 4, 5, 'Athletics fee - 2026-2027 1st Semester', 250.00, '2026-11-12 10:08:02', 2, '74be4b8b-c710-e247-cb05-fd6e806aa2d3', 'fee:5', 'misc', 6, NULL),
(3, 4, 8, 'Computer / ICT fee - 2026-2027 1st Semester', 800.00, '2026-11-12 10:08:02', 3, 'f9207eaf-3d11-704f-a865-5a14b3a1b383', 'fee:8', 'misc', 6, NULL),
(4, 4, 9, 'Cultural fee - 2026-2027 1st Semester', 200.00, '2026-11-12 10:08:02', 4, '54f5dbbf-71dd-96d2-310f-962c93f9e133', 'fee:9', 'misc', 6, NULL),
(5, 4, 10, 'Development fee - 2026-2027 1st Semester', 600.00, '2026-11-12 10:08:02', 5, '20475339-a448-d1e6-85c9-dfd2d5dc5fef', 'fee:10', 'misc', 6, NULL),
(6, 4, 7, 'Guidance fee - 2026-2027 1st Semester', 200.00, '2026-11-12 10:08:02', 6, 'c29230e3-8c4b-d831-6246-12e42430ff18', 'fee:7', 'misc', 6, NULL),
(7, 4, 4, 'Library fee - 2026-2027 1st Semester', 500.00, '2026-11-12 10:08:02', 7, '947d43d3-23b5-399c-20b2-f1a8ebaac678', 'fee:4', 'misc', 6, NULL),
(8, 4, 6, 'Medical and dental fee - 2026-2027 1st Semester', 300.00, '2026-11-12 10:08:02', 8, 'c2f5e568-6404-b0b0-7c05-c6f9f6703f73', 'fee:6', 'misc', 6, NULL),
(9, 4, 3, 'Registration fee - 2026-2027 1st Semester', 300.00, '2026-11-12 10:08:02', 9, '1862167c-c940-2dd7-3150-0f67a1565640', 'fee:3', 'misc', 6, NULL),
(10, 4, 13, 'Student insurance - 2026-2027 1st Semester', 100.00, '2026-11-12 10:08:02', 10, 'e2c5ec5a-3286-1829-e126-379269e228b1', 'fee:13', 'other', 6, NULL),
(11, 3, 1, 'Tuition (6 units x ₱500.00) - 2026-2027 1st Semester', 3000.00, '2026-11-12 10:08:04', 11, 'bf15d740-1ca7-fbfc-2f33-6c5025b33a3d', 'fee:1', 'tuition', 3, NULL),
(12, 3, 5, 'Athletics fee - 2026-2027 1st Semester', 250.00, '2026-11-12 10:08:04', 12, '4e60faed-bda8-e947-6445-19a33d55f9ce', 'fee:5', 'misc', 3, NULL),
(13, 3, 8, 'Computer / ICT fee - 2026-2027 1st Semester', 800.00, '2026-11-12 10:08:04', 13, '9bf4f18b-be1c-64d6-e679-062f5af0a07c', 'fee:8', 'misc', 3, NULL),
(14, 3, 9, 'Cultural fee - 2026-2027 1st Semester', 200.00, '2026-11-12 10:08:04', 14, '0bdfe5f1-514d-ac49-d73e-1257524411ac', 'fee:9', 'misc', 3, NULL),
(15, 3, 10, 'Development fee - 2026-2027 1st Semester', 600.00, '2026-11-12 10:08:04', 15, 'be0254ee-c675-85aa-4c5b-4315864dba16', 'fee:10', 'misc', 3, NULL),
(16, 3, 7, 'Guidance fee - 2026-2027 1st Semester', 200.00, '2026-11-12 10:08:04', 16, '7bfebd7b-c957-31df-0765-d45902cd695b', 'fee:7', 'misc', 3, NULL),
(17, 3, 4, 'Library fee - 2026-2027 1st Semester', 500.00, '2026-11-12 10:08:04', 17, '63860583-b03a-841d-d63c-1d250548feb1', 'fee:4', 'misc', 3, NULL),
(18, 3, 6, 'Medical and dental fee - 2026-2027 1st Semester', 300.00, '2026-11-12 10:08:04', 18, 'b23d62f1-d28e-f728-2aa2-379a11f9a1a1', 'fee:6', 'misc', 3, NULL),
(19, 3, 3, 'Registration fee - 2026-2027 1st Semester', 300.00, '2026-11-12 10:08:04', 19, '69f867cc-cdb0-f97a-58ca-d7fc435fd3c7', 'fee:3', 'misc', 3, NULL),
(20, 3, 13, 'Student insurance - 2026-2027 1st Semester', 100.00, '2026-11-12 10:08:04', 20, '84d71eb5-d438-11ac-0ae4-40a1a6c954dc', 'fee:13', 'other', 3, NULL),
(21, 2, 1, 'Tuition (6 units x ₱500.00) - 2026-2027 1st Semester', 3000.00, '2026-11-12 10:08:06', 21, 'b46a896a-92c9-0f24-06d1-32cdb52fa0ac', 'fee:1', 'tuition', 2, NULL),
(22, 2, 5, 'Athletics fee - 2026-2027 1st Semester', 250.00, '2026-11-12 10:08:06', 22, '2366ab8c-ecce-1858-1b96-539a7a89724f', 'fee:5', 'misc', 2, NULL),
(23, 2, 8, 'Computer / ICT fee - 2026-2027 1st Semester', 800.00, '2026-11-12 10:08:06', 23, 'f33d1fc2-17a8-9aff-21ba-deda5012117e', 'fee:8', 'misc', 2, NULL),
(24, 2, 9, 'Cultural fee - 2026-2027 1st Semester', 200.00, '2026-11-12 10:08:06', 24, '0992f8d9-06f2-a082-44db-045f551ed8a2', 'fee:9', 'misc', 2, NULL),
(25, 2, 10, 'Development fee - 2026-2027 1st Semester', 600.00, '2026-11-12 10:08:06', 25, '7c98dc46-4800-2c6b-344b-6f5e67b25c95', 'fee:10', 'misc', 2, NULL),
(26, 2, 7, 'Guidance fee - 2026-2027 1st Semester', 200.00, '2026-11-12 10:08:06', 26, 'f25ab90f-8120-c989-04fd-4513c9c7d2c3', 'fee:7', 'misc', 2, NULL),
(27, 2, 4, 'Library fee - 2026-2027 1st Semester', 500.00, '2026-11-12 10:08:06', 27, 'd95fb78a-3f60-9024-52bc-3fd09ab06ea5', 'fee:4', 'misc', 2, NULL),
(28, 2, 6, 'Medical and dental fee - 2026-2027 1st Semester', 300.00, '2026-11-12 10:08:06', 28, 'fae33475-1ee4-abae-08e2-2e6c410bd360', 'fee:6', 'misc', 2, NULL),
(29, 2, 3, 'Registration fee - 2026-2027 1st Semester', 300.00, '2026-11-12 10:08:06', 29, '494306e2-4c66-700a-b773-3ece50b841ce', 'fee:3', 'misc', 2, NULL),
(30, 2, 13, 'Student insurance - 2026-2027 1st Semester', 100.00, '2026-11-12 10:08:06', 30, 'f17a1f1a-416f-03d7-6e6d-b4c243fe3a8c', 'fee:13', 'other', 2, NULL),
(31, 1, 1, 'Tuition (9 units x ₱500.00) - 2026-2027 1st Semester', 4500.00, '2026-11-12 10:08:07', 31, '1c1c3dd6-aa3f-8793-367d-a6bc218057e0', 'fee:1', 'tuition', 1, NULL),
(32, 1, 5, 'Athletics fee - 2026-2027 1st Semester', 250.00, '2026-11-12 10:08:07', 32, '42eddf67-4955-b957-f651-a761b7c634b0', 'fee:5', 'misc', 1, NULL),
(33, 1, 8, 'Computer / ICT fee - 2026-2027 1st Semester', 800.00, '2026-11-12 10:08:07', 33, '34df1f0a-d36b-377b-8774-a80a8a4a2574', 'fee:8', 'misc', 1, NULL),
(34, 1, 9, 'Cultural fee - 2026-2027 1st Semester', 200.00, '2026-11-12 10:08:07', 34, '98cc5027-5092-4eec-542c-b442ed609797', 'fee:9', 'misc', 1, NULL),
(35, 1, 10, 'Development fee - 2026-2027 1st Semester', 600.00, '2026-11-12 10:08:07', 35, 'd298b6c3-1daa-4e32-8405-5846da5133aa', 'fee:10', 'misc', 1, NULL),
(36, 1, 7, 'Guidance fee - 2026-2027 1st Semester', 200.00, '2026-11-12 10:08:07', 36, 'dc160124-65f2-f0d9-a393-bd963b09f9c7', 'fee:7', 'misc', 1, NULL),
(37, 1, 4, 'Library fee - 2026-2027 1st Semester', 500.00, '2026-11-12 10:08:07', 37, 'cca92d20-a54e-988b-a54d-8a543ac6556d', 'fee:4', 'misc', 1, NULL),
(38, 1, 6, 'Medical and dental fee - 2026-2027 1st Semester', 300.00, '2026-11-12 10:08:07', 38, '2c583469-e807-68cd-fc63-2cc8967abe6e', 'fee:6', 'misc', 1, NULL),
(39, 1, 3, 'Registration fee - 2026-2027 1st Semester', 300.00, '2026-11-12 10:08:07', 39, 'de9bb98c-2d86-11d9-4521-56137c704ea7', 'fee:3', 'misc', 1, NULL),
(40, 1, 12, 'Student handbook - 2026-2027 1st Semester', 150.00, '2026-11-12 10:08:07', 40, '9a772847-a43b-ee06-60ec-b56c0917860f', 'fee:12', 'other', 1, NULL),
(41, 1, 11, 'Student ID - 2026-2027 1st Semester', 150.00, '2026-11-12 10:08:07', 41, '7f57c6ec-c685-7297-d42b-8d84f056a224', 'fee:11', 'other', 1, NULL),
(42, 1, 13, 'Student insurance - 2026-2027 1st Semester', 100.00, '2026-11-12 10:08:07', 42, '87b5fc6b-aa06-0c30-509f-d442ce89a0d8', 'fee:13', 'other', 1, NULL),
(64, NULL, NULL, 'Grade evaluation', 300.00, '2026-11-14 05:03:33', NULL, '13f004eb-39cf-da40-ed4b-12bc1c0f07fc', NULL, 'other', 3, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_discounts`
--

CREATE TABLE `enrollment_discounts` (
  `id` int(11) NOT NULL,
  `enrollment_id` int(11) NOT NULL,
  `name` varchar(60) NOT NULL,
  `percent` decimal(5,2) NOT NULL DEFAULT 0.00,
  `amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `applies_to` varchar(8) NOT NULL DEFAULT 'tuition',
  `source` varchar(8) NOT NULL DEFAULT 'staff'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_form_signatures`
--

CREATE TABLE `enrollment_form_signatures` (
  `form_signature_id` bigint(20) UNSIGNED NOT NULL,
  `enrollment_id` int(10) UNSIGNED NOT NULL,
  `signer_role` enum('Enrollee','Dean/Head','Finance Cashier','ID Processor','CMT Processor') NOT NULL,
  `signed_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `signed_name_snapshot` varchar(150) DEFAULT NULL,
  `signature_reference` varchar(255) DEFAULT NULL,
  `signed_at` datetime NOT NULL,
  `certification_accepted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_office_actions`
--

CREATE TABLE `enrollment_office_actions` (
  `office_action_id` bigint(20) UNSIGNED NOT NULL,
  `enrollment_id` int(10) UNSIGNED NOT NULL,
  `office` enum('Finance Office','ID Section','CMT Office') NOT NULL,
  `action_taken` varchar(255) DEFAULT NULL,
  `processor_user_id` int(10) UNSIGNED DEFAULT NULL,
  `processor_name_snapshot` varchar(150) DEFAULT NULL,
  `processed_at` datetime DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_payment_allocations`
--

CREATE TABLE `enrollment_payment_allocations` (
  `allocation_id` bigint(20) UNSIGNED NOT NULL,
  `enrollment_id` int(10) UNSIGNED NOT NULL,
  `payment_id` int(11) NOT NULL,
  `allocated_amount` decimal(12,2) NOT NULL,
  `is_initial_payment` tinyint(1) NOT NULL DEFAULT 0,
  `allocated_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_subjects`
--

CREATE TABLE `enrollment_subjects` (
  `enrollment_subject_id` int(10) UNSIGNED NOT NULL,
  `enrollment_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `subject_status` enum('Enrolled','Dropped') NOT NULL DEFAULT 'Enrolled',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enrollment_subjects`
--

INSERT INTO `enrollment_subjects` (`enrollment_subject_id`, `enrollment_id`, `subject_id`, `subject_status`, `created_at`) VALUES
(1, 1, 1, 'Enrolled', '2026-11-12 06:47:58'),
(2, 1, 2, 'Enrolled', '2026-11-12 06:47:58'),
(3, 1, 3, 'Enrolled', '2026-11-12 06:47:58'),
(6, 3, 5, 'Enrolled', '2026-11-12 06:47:58'),
(7, 3, 3, 'Enrolled', '2026-11-12 06:47:58'),
(8, 4, 3, 'Enrolled', '2026-11-12 09:37:16'),
(9, 4, 1, 'Enrolled', '2026-11-12 09:37:16'),
(10, 2, 4, 'Enrolled', '2026-11-12 09:38:09'),
(11, 2, 3, 'Enrolled', '2026-11-12 09:38:09');

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_subject_approvals`
--

CREATE TABLE `enrollment_subject_approvals` (
  `enrollment_subject_id` int(10) UNSIGNED NOT NULL,
  `approved_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `official_name_snapshot` varchar(150) DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `signature_reference` varchar(255) DEFAULT NULL,
  `approval_note` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment`
--

CREATE TABLE `equipment` (
  `equipment_id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `maintenance_asset_id` int(10) UNSIGNED DEFAULT NULL COMMENT 'Optional link to physical maintenance asset; not an automatic stock sync',
  `equipment_code` varchar(30) NOT NULL,
  `equipment_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `total_quantity` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `available_quantity` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `damaged_quantity` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `condition_status` enum('Good','Fair','Needs Repair','Damaged') NOT NULL DEFAULT 'Good',
  `storage_location` varchar(100) DEFAULT NULL,
  `qr_code_value` varchar(60) NOT NULL,
  `status` enum('Active','Archived') NOT NULL DEFAULT 'Active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_borrowers`
--

CREATE TABLE `equipment_borrowers` (
  `borrower_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `student_id` int(10) UNSIGNED DEFAULT NULL,
  `department_id` int(10) UNSIGNED DEFAULT NULL,
  `borrower_no` varchar(30) NOT NULL,
  `borrower_type` enum('Student','Faculty','Staff','Other') NOT NULL,
  `external_full_name` varchar(100) DEFAULT NULL COMMENT 'For unregistered external borrowers only',
  `external_contact_no` varchar(20) DEFAULT NULL COMMENT 'For unregistered external borrowers only',
  `external_email` varchar(100) DEFAULT NULL COMMENT 'For unregistered external borrowers only',
  `status` enum('Active','Blocked','Inactive') NOT NULL DEFAULT 'Active',
  `qr_code_value` varchar(60) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_categories`
--

CREATE TABLE `equipment_categories` (
  `category_id` int(10) UNSIGNED NOT NULL,
  `category_name` varchar(60) NOT NULL,
  `description` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_loans`
--

CREATE TABLE `equipment_loans` (
  `transaction_id` bigint(20) UNSIGNED NOT NULL,
  `transaction_no` varchar(30) NOT NULL,
  `borrower_id` int(10) UNSIGNED NOT NULL,
  `processed_by` int(10) UNSIGNED DEFAULT NULL,
  `approved_by` int(10) UNSIGNED DEFAULT NULL,
  `date_requested` datetime NOT NULL DEFAULT current_timestamp(),
  `date_borrowed` datetime DEFAULT NULL,
  `expected_return_date` date NOT NULL,
  `status` enum('Pending','Approved','Issued','Partially Returned','Returned','Overdue','Rejected','Cancelled') NOT NULL DEFAULT 'Pending',
  `purpose` varchar(255) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `qr_code_value` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_loan_items`
--

CREATE TABLE `equipment_loan_items` (
  `borrow_item_id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` bigint(20) UNSIGNED NOT NULL,
  `equipment_id` int(10) UNSIGNED NOT NULL,
  `quantity_borrowed` int(10) UNSIGNED NOT NULL,
  `quantity_returned` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `item_status` enum('Borrowed','Partially Returned','Returned','Overdue','Lost') NOT NULL DEFAULT 'Borrowed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_returns`
--

CREATE TABLE `equipment_returns` (
  `return_id` bigint(20) UNSIGNED NOT NULL,
  `borrow_item_id` bigint(20) UNSIGNED NOT NULL,
  `received_by` int(10) UNSIGNED NOT NULL,
  `actual_return_date` datetime NOT NULL DEFAULT current_timestamp(),
  `quantity_returned` int(10) UNSIGNED NOT NULL,
  `quantity_damaged` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `quantity_missing` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `condition_notes` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_scan_logs`
--

CREATE TABLE `equipment_scan_logs` (
  `scan_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `qr_type` enum('Equipment','Borrower','Transaction','Unknown') NOT NULL,
  `qr_value` varchar(100) NOT NULL,
  `scan_context` enum('Borrow','Return','Lookup','Inventory') NOT NULL,
  `result` enum('Matched','Not Found','Invalid') NOT NULL,
  `scanned_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `evaluations`
--

CREATE TABLE `evaluations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `assessor_id` bigint(20) UNSIGNED NOT NULL,
  `authenticity` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `relevance` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `sufficiency` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `currency_score` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `feedback` text DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `evaluations`
--

INSERT INTO `evaluations` (`id`, `application_id`, `assessor_id`, `authenticity`, `relevance`, `sufficiency`, `currency_score`, `feedback`, `submitted_at`, `updated_at`) VALUES
(1, 1, 100004, 5, 5, 5, 5, '', '2026-10-16 14:54:37', '2026-11-14 04:15:57');

-- --------------------------------------------------------

--
-- Table structure for table `event_attendance_appeals`
--

CREATE TABLE `event_attendance_appeals` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `checkpoint_id` int(11) DEFAULT NULL,
  `reason` text NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `decided_by` int(11) DEFAULT NULL,
  `decision_note` varchar(255) DEFAULT NULL,
  `decided_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_attendance_flags`
--

CREATE TABLE `event_attendance_flags` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `scan_attempt_id` bigint(20) DEFAULT NULL,
  `reason` varchar(60) NOT NULL,
  `severity` enum('info','warn','block') NOT NULL,
  `status` enum('open','approved','rejected','auto_closed') NOT NULL DEFAULT 'open',
  `reviewed_by` int(11) DEFAULT NULL,
  `review_note` varchar(255) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_checkin_challenges`
--

CREATE TABLE `event_checkin_challenges` (
  `id` bigint(20) NOT NULL,
  `nonce` char(32) NOT NULL,
  `student_id` int(11) NOT NULL,
  `checkpoint_id` int(11) NOT NULL,
  `type` varchar(12) NOT NULL,
  `used` tinyint(1) NOT NULL DEFAULT 0,
  `expires_at` datetime NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_checkin_rate_limits`
--

CREATE TABLE `event_checkin_rate_limits` (
  `k` varchar(120) NOT NULL,
  `hits` int(11) NOT NULL,
  `reset_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_checkpoints`
--

CREATE TABLE `event_checkpoints` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `seq` smallint(6) NOT NULL,
  `kind` enum('checkin','hourly','closing','checkout') NOT NULL,
  `opens_at` datetime NOT NULL,
  `closes_at` datetime NOT NULL,
  `state` enum('pending','open','closed') NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_checkpoint_results`
--

CREATE TABLE `event_checkpoint_results` (
  `id` bigint(20) NOT NULL,
  `checkpoint_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `result` enum('passed','missed','failed','outside','flagged','excused') NOT NULL,
  `best_attempt_id` bigint(20) DEFAULT NULL,
  `decided_by` int(11) DEFAULT NULL,
  `decision_note` varchar(255) DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_face_templates`
--

CREATE TABLE `event_face_templates` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `descriptor_enc` text DEFAULT NULL,
  `is_reference` tinyint(1) NOT NULL DEFAULT 0,
  `photo_enc` mediumtext DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_scan_attempts`
--

CREATE TABLE `event_scan_attempts` (
  `id` bigint(20) NOT NULL,
  `checkpoint_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `idempotency_key` char(36) NOT NULL,
  `outcome` enum('passed','borderline','failed','outside','rejected') NOT NULL,
  `reject_reason` varchar(60) DEFAULT NULL,
  `challenge_type` varchar(12) DEFAULT NULL,
  `face_distance` decimal(5,4) DEFAULT NULL,
  `lat` decimal(10,7) DEFAULT NULL,
  `lng` decimal(10,7) DEFAULT NULL,
  `accuracy_m` decimal(7,2) DEFAULT NULL,
  `fix_age_ms` int(11) DEFAULT NULL,
  `snapshot_enc` mediumtext DEFAULT NULL,
  `spot_reviewed` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_user_preferences`
--

CREATE TABLE `event_user_preferences` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `rep_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `organization` varchar(150) DEFAULT NULL,
  `suspended` tinyint(1) NOT NULL DEFAULT 0,
  `failed_logins` tinyint(4) NOT NULL DEFAULT 0,
  `locked_until` datetime DEFAULT NULL,
  `consent_at` datetime DEFAULT NULL,
  `consent_version` varchar(20) DEFAULT NULL,
  `guardian_consent` tinyint(1) NOT NULL DEFAULT 0,
  `face_enrolled` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faculty_completion_logs`
--

CREATE TABLE `faculty_completion_logs` (
  `completion_id` int(11) NOT NULL,
  `schedule_id` int(11) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `anonymous_hash` char(64) NOT NULL,
  `completed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faculty_evaluation_questions`
--

CREATE TABLE `faculty_evaluation_questions` (
  `question_id` int(11) NOT NULL,
  `schedule_id` int(11) NOT NULL,
  `category` varchar(60) NOT NULL,
  `question_text` text NOT NULL,
  `question_order` int(11) NOT NULL,
  `rating_min` tinyint(4) NOT NULL DEFAULT 1,
  `rating_max` tinyint(4) NOT NULL DEFAULT 5,
  `is_required` tinyint(1) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faculty_evaluation_reports`
--

CREATE TABLE `faculty_evaluation_reports` (
  `report_id` int(11) NOT NULL,
  `schedule_id` int(11) NOT NULL,
  `report_level` enum('FACULTY','PROGRAM','DEPARTMENT') NOT NULL,
  `department_id` int(10) UNSIGNED DEFAULT NULL,
  `program_id` int(10) UNSIGNED DEFAULT NULL,
  `faculty_id` int(10) UNSIGNED DEFAULT NULL,
  `total_responses` int(11) NOT NULL DEFAULT 0,
  `average_rating` decimal(4,2) DEFAULT NULL,
  `score_percentage` decimal(5,2) DEFAULT NULL,
  `generated_by` int(10) UNSIGNED NOT NULL,
  `approved_by` int(10) UNSIGNED DEFAULT NULL,
  `release_status` enum('DRAFT','APPROVED','RELEASED','WITHHELD') NOT NULL DEFAULT 'DRAFT',
  `generated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faculty_evaluation_responses`
--

CREATE TABLE `faculty_evaluation_responses` (
  `response_id` int(11) NOT NULL,
  `submission_id` int(11) NOT NULL,
  `question_id` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL,
  `comment` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faculty_evaluation_schedules`
--

CREATE TABLE `faculty_evaluation_schedules` (
  `schedule_id` int(11) NOT NULL,
  `term_id` int(10) UNSIGNED NOT NULL,
  `program_id` int(10) UNSIGNED DEFAULT NULL,
  `department_id` int(10) UNSIGNED DEFAULT NULL,
  `evaluation_level` enum('DEPARTMENT','PROGRAM') NOT NULL DEFAULT 'PROGRAM',
  `opens_at` datetime NOT NULL,
  `closes_at` datetime NOT NULL,
  `status` enum('DRAFT','SCHEDULED','READY','OPEN','CLOSED','RELEASED') NOT NULL DEFAULT 'SCHEDULED',
  `grade_gate_passed` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` int(10) UNSIGNED NOT NULL,
  `opened_by` int(10) UNSIGNED DEFAULT NULL,
  `opened_at` datetime DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faculty_evaluation_submissions`
--

CREATE TABLE `faculty_evaluation_submissions` (
  `submission_id` int(11) NOT NULL,
  `schedule_id` int(11) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `anonymous_token` char(64) NOT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faculty_evaluation_webhook_events`
--

CREATE TABLE `faculty_evaluation_webhook_events` (
  `event_id` varchar(128) NOT NULL,
  `event_type` varchar(100) NOT NULL,
  `payload_sha256` char(64) NOT NULL,
  `received_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `processing_status` enum('RECEIVED','PROCESSED','FAILED') NOT NULL DEFAULT 'RECEIVED',
  `processed_at` timestamp NULL DEFAULT NULL,
  `failure_reason` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fees`
--

CREATE TABLE `fees` (
  `id` int(11) NOT NULL,
  `name` varchar(80) NOT NULL,
  `kind` enum('fixed','per_unit','per_lab_unit') NOT NULL DEFAULT 'fixed',
  `category` enum('tuition','lab','misc','other') NOT NULL DEFAULT 'misc',
  `amount` decimal(10,2) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `course` varchar(60) DEFAULT NULL,
  `year_level` tinyint(4) DEFAULT NULL,
  `semester` varchar(12) DEFAULT NULL,
  `student_type` varchar(12) DEFAULT NULL,
  `module_code` varchar(40) NOT NULL DEFAULT 'all',
  `fee_code` varchar(40) DEFAULT NULL,
  `fee_basis` varchar(30) DEFAULT NULL,
  `program_id` int(10) UNSIGNED DEFAULT NULL,
  `subject_id` int(10) UNSIGNED DEFAULT NULL,
  `period_id` int(10) UNSIGNED DEFAULT NULL,
  `extras` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fees`
--

INSERT INTO `fees` (`id`, `name`, `kind`, `category`, `amount`, `active`, `course`, `year_level`, `semester`, `student_type`, `module_code`, `fee_code`, `fee_basis`, `program_id`, `subject_id`, `period_id`, `extras`) VALUES
(1, 'Tuition', 'per_unit', 'tuition', 500.00, 1, NULL, NULL, NULL, NULL, 'all', NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'Laboratory fee', 'per_lab_unit', 'lab', 350.00, 1, NULL, NULL, NULL, NULL, 'all', NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'Registration fee', 'fixed', 'misc', 300.00, 1, NULL, NULL, NULL, NULL, 'all', NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'Library fee', 'fixed', 'misc', 500.00, 1, NULL, NULL, NULL, NULL, 'all', NULL, NULL, NULL, NULL, NULL, NULL),
(5, 'Athletics fee', 'fixed', 'misc', 250.00, 1, NULL, NULL, NULL, NULL, 'all', NULL, NULL, NULL, NULL, NULL, NULL),
(6, 'Medical and dental fee', 'fixed', 'misc', 300.00, 1, NULL, NULL, NULL, NULL, 'all', NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'Guidance fee', 'fixed', 'misc', 200.00, 1, NULL, NULL, NULL, NULL, 'all', NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'Computer / ICT fee', 'fixed', 'misc', 800.00, 1, NULL, NULL, NULL, NULL, 'all', NULL, NULL, NULL, NULL, NULL, NULL),
(9, 'Cultural fee', 'fixed', 'misc', 200.00, 1, NULL, NULL, NULL, NULL, 'all', NULL, NULL, NULL, NULL, NULL, NULL),
(10, 'Development fee', 'fixed', 'misc', 600.00, 1, NULL, NULL, NULL, NULL, 'all', NULL, NULL, NULL, NULL, NULL, NULL),
(11, 'Student ID', 'fixed', 'other', 150.00, 1, NULL, NULL, NULL, 'new', 'all', NULL, NULL, NULL, NULL, NULL, NULL),
(12, 'Student handbook', 'fixed', 'other', 150.00, 1, NULL, NULL, NULL, 'new', 'all', NULL, NULL, NULL, NULL, NULL, NULL),
(13, 'Student insurance', 'fixed', 'other', 100.00, 1, NULL, NULL, NULL, NULL, 'all', NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `grades`
--

CREATE TABLE `grades` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED DEFAULT NULL,
  `assessor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `course_name` varchar(180) NOT NULL,
  `grade` decimal(5,2) DEFAULT NULL,
  `status` enum('draft','published') NOT NULL DEFAULT 'draft',
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `module_code` varchar(40) NOT NULL DEFAULT 'eteeap',
  `student_id` int(10) UNSIGNED DEFAULT NULL,
  `class_id` bigint(20) UNSIGNED DEFAULT NULL,
  `grading_scale` varchar(40) DEFAULT NULL,
  `grade_label` varchar(30) DEFAULT NULL,
  `graded_by` int(10) UNSIGNED DEFAULT NULL,
  `graded_at` datetime DEFAULT NULL,
  `lms_submission_id` char(36) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `grades`
--

INSERT INTO `grades` (`id`, `application_id`, `assessor_id`, `course_name`, `grade`, `status`, `remarks`, `created_at`, `updated_at`, `module_code`, `student_id`, `class_id`, `grading_scale`, `grade_label`, `graded_by`, `graded_at`, `lms_submission_id`) VALUES
(1, 1, 100004, 'ITP 001', 89.89, 'published', '', '2026-10-16 06:55:13', '2026-11-14 04:15:57', 'eteeap', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `grade_completion_tracking`
--

CREATE TABLE `grade_completion_tracking` (
  `grade_completion_id` int(11) NOT NULL,
  `enrollment_id` int(11) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `grade_component` enum('MIDTERM','FINAL','OVERALL_FINAL') NOT NULL,
  `completion_status` enum('PENDING','SUBMITTED','VALIDATED') NOT NULL DEFAULT 'PENDING',
  `validated_by` int(10) UNSIGNED DEFAULT NULL,
  `validated_at` timestamp NULL DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `grade_kiosk_extra_enrollments`
--

CREATE TABLE `grade_kiosk_extra_enrollments` (
  `id` int(11) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `offering_id` int(11) NOT NULL,
  `created_at` varchar(19) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `grade_publication_outbox`
--

CREATE TABLE `grade_publication_outbox` (
  `id` int(11) NOT NULL,
  `to_email` varchar(120) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `body` text NOT NULL,
  `status` varchar(12) NOT NULL,
  `created_at` varchar(19) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `grade_release_policies`
--

CREATE TABLE `grade_release_policies` (
  `policy_id` int(10) UNSIGNED NOT NULL,
  `period_id` int(10) UNSIGNED NOT NULL,
  `requires_financial_clearance` tinyint(1) NOT NULL DEFAULT 0,
  `publish_after` datetime DEFAULT NULL,
  `published_by` int(10) UNSIGNED DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `grade_submissions`
--

CREATE TABLE `grade_submissions` (
  `id` int(11) NOT NULL,
  `offering_id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` int(11) DEFAULT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'draft',
  `note` varchar(255) DEFAULT NULL,
  `updated_at` varchar(19) NOT NULL,
  `submitted_at` varchar(19) DEFAULT NULL,
  `uploaded_at` varchar(19) DEFAULT NULL,
  `uploaded_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Instructor grade sheets';

-- --------------------------------------------------------

--
-- Table structure for table `grade_submission_rows`
--

CREATE TABLE `grade_submission_rows` (
  `id` int(11) NOT NULL,
  `submission_id` int(11) NOT NULL,
  `line_no` int(11) NOT NULL,
  `student_no_raw` varchar(30) DEFAULT NULL,
  `name_raw` varchar(160) NOT NULL,
  `grade_raw` varchar(10) NOT NULL,
  `matched_student_id` int(10) UNSIGNED DEFAULT NULL,
  `match_status` varchar(12) NOT NULL DEFAULT 'unmatched',
  `match_note` varchar(160) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `graduate_tracer_records`
--

CREATE TABLE `graduate_tracer_records` (
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `consent` tinyint(1) NOT NULL DEFAULT 0,
  `employment_status` enum('employed','self_employed','seeking','other') DEFAULT NULL,
  `industry` varchar(120) DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `guide_routes`
--

CREATE TABLE `guide_routes` (
  `route_id` int(10) UNSIGNED NOT NULL,
  `from_checkpoint_id` int(10) UNSIGNED NOT NULL,
  `to_destination_id` int(10) UNSIGNED NOT NULL,
  `step_order` smallint(5) UNSIGNED NOT NULL DEFAULT 1,
  `instruction_text` text NOT NULL,
  `landmark_reference` varchar(150) DEFAULT NULL,
  `estimated_walking_seconds` smallint(5) UNSIGNED DEFAULT NULL,
  `is_accessible_route` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `guide_routes`
--

INSERT INTO `guide_routes` (`route_id`, `from_checkpoint_id`, `to_destination_id`, `step_order`, `instruction_text`, `landmark_reference`, `estimated_walking_seconds`, `is_accessible_route`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 'Enter through the Main Campus Gate beside the Guard House and walk straight up the vertical dashed walkway between Lab 2 and Lab 1.', 'Guard House on left; Lady Guard & Lab 1 on right.', 25, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(2, 1, 1, 2, 'Turn right onto the main 1st Floor horizontal dashed walkway past Lab 3 and Cashier.', 'Lab 3 & Cashier windows along the left wall.', 20, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(3, 1, 1, 3, 'Arrive at Admin / Office of the College Registrar right before the East Staircase.', 'Signboard: ADMIN / REGISTRAR.', 10, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(4, 1, 2, 1, 'Enter through the Main Campus Gate beside the Guard House and proceed north along the dashed walkway.', 'Lab 2 on left; Lab 1 on right.', 25, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(5, 1, 2, 2, 'Turn right onto the horizontal walkway past Lab 3 and the middle annex room.', 'Lab 3 door arc on left.', 15, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(6, 1, 2, 3, 'Arrive at the Cashier & Finance Office counters immediately left of Admin/Registrar.', 'Cashier payment window.', 10, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(7, 1, 3, 1, 'Enter through the Main Campus Gate beside the Guard House.', 'Guard House booth at gate.', 10, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(8, 1, 3, 2, 'Step right across the dashed walkway to the central double-bordered Lab 1 building.', 'Lady Guard station at bottom-left corner of Lab 1.', 15, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(9, 1, 7, 1, 'From Main Campus Gate, walk north up the dashed walkway and turn right past Cashier and Admin/Registrar.', 'Admin/Registrar & Right Staircase on left.', 35, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(10, 1, 7, 2, 'Turn left (north) up the vertical dashed pathway between Admin/Registrar and Canteen.', 'Canteen pavilion on right.', 20, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(11, 1, 7, 3, 'Enter Chua\'s Hall through the double swing doors on its east wall below the Garden.', 'Archway M on right; Garden & Chua\'s Mansion ahead.', 15, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(12, 1, 8, 1, 'From Main Campus Gate, walk east along the bottom dashed pathway below Lab 1.', 'Lab 1 building on left.', 30, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(13, 1, 8, 2, 'Turn north into the vertical dashed pathway between Lab 1 and Canteen to reach the Canteen side entrance.', 'New/Old Faculty & 1 SR on the opposite east wall.', 20, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(14, 1, 9, 1, 'From Main Campus Gate, walk along the 1st Floor dashed walkway to the Left or Right Staircase.', '1st Floor Stairwells beside Lab 3 or Admin/Registrar.', 30, 1, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(15, 1, 9, 2, 'Ascend the stairs to the 2nd Floor landing (Checkpoint CHK-2F-WEST) between CR (Girls) and Room 201.', 'CR (Girls) on left; Room 201 on right.', 40, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(16, 1, 9, 3, 'Walk east down the 2ND FLOOR HALLWAY past Rooms 202, 204, and 206.', 'Top corridor row.', 25, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(17, 1, 9, 4, 'Arrive at Physics Laboratory on the north side of the 2nd Floor Hallway.', 'Between Room 206 and Chemistry Lab.', 10, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(18, 1, 13, 1, 'From Main Campus Gate, proceed to the main stairwell and ascend to the 3rd Floor landing (CHK-3F-WEST).', 'Stairwell between 3 SR and Room 301.', 65, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(19, 1, 13, 2, 'Step into the 3RD FLOOR HALLWAY and look across to the north row right of Room 302.', 'Between Room 302 and Room 306.', 15, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(20, 1, 13, 3, 'Arrive at the College Law Library entrance.', 'Signboard: LAW LIBRARY.', 10, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(21, 1, 14, 1, 'From Main Campus Gate, ascend the stairwell to the 3rd Floor landing.', '3rd Floor Hallway concourse.', 65, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(22, 1, 14, 2, 'Walk east all the way down the 3RD FLOOR HALLWAY past Rooms 301, 303, 305, and the East Stairs.', 'South row classrooms.', 30, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(23, 1, 14, 3, 'Arrive at the College of Nursing Office at the far south-east corner of the 3rd Floor.', 'Right of 3rd Floor East Staircase.', 10, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(24, 1, 16, 1, 'From Main Campus Gate, ascend the West Staircase to the 4th Floor landing (CHK-4F-WEST).', '4th Floor West Stairwell.', 85, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(25, 1, 16, 2, 'Turn immediately left upon exiting the West Staircase to enter the Student Affair Office.', 'Far south-west corner of 4th Floor.', 10, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(26, 1, 17, 1, 'From Main Campus Gate, ascend the stairwell to the 4th Floor landing.', '4th Floor Hallway concourse.', 85, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(27, 1, 17, 2, 'Walk east along the 4TH FLOOR HALLWAY past Rooms 401, 403, 405, and the East Staircase.', 'South row classrooms.', 30, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(28, 1, 17, 3, 'Arrive at the Guidance Office at the far south-east corner of the 4th Floor.', 'Right of 4th Floor East Staircase.', 10, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(29, 1, 19, 1, 'From Main Campus Gate, ascend the West Staircase to the 5th Floor landing (CHK-5F-WEST).', 'Stairwell between 5 SR and Room 501.', 105, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(30, 1, 19, 2, 'Cross the 5TH FLOOR HALLWAY to the north-west corner directly opposite 5 SR.', 'Left of Civil Engineering Office.', 15, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(31, 1, 19, 3, 'Arrive at the ADFC College Central Library main entrance.', 'Signboard: LIBRARY.', 10, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(32, 1, 20, 1, 'From Main Campus Gate, ascend the West Staircase to the 5th Floor landing (CHK-5F-WEST).', '5th Floor Hallway concourse.', 105, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(33, 1, 20, 2, 'Cross the 5TH FLOOR HALLWAY to the north row between the Central Library and Room 504.', 'Beside ADFC Library.', 15, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(34, 1, 20, 3, 'Arrive at the Civil Engineering Office.', 'Signboard: CIVIL ENGINEERING OFFICE.', 10, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(35, 1, 21, 1, 'From Main Campus Gate, ascend the West Staircase to the 5th Floor landing (CHK-5F-WEST).', 'Stairwell beside 5 SR.', 105, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(36, 1, 21, 2, 'Walk west down the 5TH FLOOR HALLWAY toward the shared west engineering annex.', 'Between Civil Engineering Study Area and CR.', 20, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(37, 1, 21, 3, 'Arrive at the Civil Engineering Lab.', 'Signboard: CIVIL ENGINEERING LAB.', 10, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(38, 1, 23, 1, 'From Main Campus Gate, ascend the West Staircase all the way to the 6th Floor top landing (CHK-6F-WEST).', '6th Floor Left Stairs beside Stock Room.', 125, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(39, 1, 23, 2, 'Step out onto the 6TH FLOOR HALLWAY and turn left toward the west wall above the Stock Room.', 'Directly above 6F Stock Room.', 15, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41'),
(40, 1, 23, 3, 'Arrive at the Physical Education (PE) Office.', 'Signboard: PE OFFICE.', 10, 0, '2026-11-07 19:25:41', '2026-11-07 19:25:41');

-- --------------------------------------------------------

--
-- Table structure for table `host_notifications`
--

CREATE TABLE `host_notifications` (
  `notification_id` int(10) UNSIGNED NOT NULL,
  `visit_id` int(10) UNSIGNED DEFAULT NULL,
  `pre_reg_id` int(10) UNSIGNED DEFAULT NULL,
  `host_user_id` int(10) UNSIGNED NOT NULL,
  `notification_type` enum('Check_In_Alert','Pre_Reg_Request','Overstay_Warning','Check_Out_Notice') NOT NULL,
  `title` varchar(150) NOT NULL,
  `message_content` text NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `sent_timestamp` datetime NOT NULL DEFAULT current_timestamp(),
  `read_timestamp` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `host_schedule_overrides`
--

CREATE TABLE `host_schedule_overrides` (
  `override_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `override_date` date NOT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 0,
  `custom_start_time` time DEFAULT NULL,
  `custom_end_time` time DEFAULT NULL,
  `reason_note` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `availability_status` varchar(30) NOT NULL DEFAULT 'Unavailable',
  `hourly_slots_json` text DEFAULT NULL,
  `host_user_id` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `host_weekly_schedules`
--

CREATE TABLE `host_weekly_schedules` (
  `schedule_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `day_of_week` tinyint(3) UNSIGNED NOT NULL COMMENT '0=Sunday, 1=Monday, 2=Tuesday, 3=Wednesday, 4=Thursday, 5=Friday, 6=Saturday',
  `is_available` tinyint(1) NOT NULL DEFAULT 1,
  `morning_start` time DEFAULT '08:30:00',
  `morning_end` time DEFAULT '11:30:00',
  `afternoon_start` time DEFAULT '13:30:00',
  `afternoon_end` time DEFAULT '16:30:00',
  `max_visitors_per_day` int(10) UNSIGNED DEFAULT 10,
  `status_note` varchar(255) DEFAULT 'Regular Faculty Consultation Hours',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `availability_status` varchar(30) NOT NULL DEFAULT 'Available',
  `visit_start_time` time DEFAULT '07:00:00',
  `visit_end_time` time DEFAULT '21:00:00',
  `hourly_slots_json` text DEFAULT NULL,
  `host_user_id` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `id_card_audit_events`
--

CREATE TABLE `id_card_audit_events` (
  `EventId` bigint(20) NOT NULL,
  `UserId` int(10) UNSIGNED NOT NULL,
  `CardId` int(11) DEFAULT NULL,
  `Action` varchar(160) NOT NULL,
  `PerformedAt` datetime(6) NOT NULL DEFAULT utc_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `id_card_audit_events`
--

INSERT INTO `id_card_audit_events` (`EventId`, `UserId`, `CardId`, `Action`, `PerformedAt`) VALUES
(1, 1, NULL, 'Signed in', '2026-11-12 10:00:54.296973'),
(2, 1, NULL, 'Holder record saved: 123', '2026-11-12 10:05:17.453784'),
(3, 1, NULL, 'Holder record saved: 1234', '2026-11-12 10:09:12.068776'),
(4, 1, NULL, 'Holder record saved: 1234', '2026-11-12 10:09:37.755677'),
(5, 1, NULL, 'Holder record saved: 1234', '2026-11-12 10:11:44.459838'),
(6, 1, 1, 'Draft saved', '2026-11-12 10:12:00.165168');

-- --------------------------------------------------------

--
-- Table structure for table `id_card_print_jobs`
--

CREATE TABLE `id_card_print_jobs` (
  `PrintId` int(11) NOT NULL,
  `CardId` int(11) NOT NULL,
  `PrintedBy` int(10) UNSIGNED NOT NULL,
  `PrintedAt` datetime(6) NOT NULL DEFAULT utc_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `id_card_profiles`
--

CREATE TABLE `id_card_profiles` (
  `PersonId` int(11) NOT NULL,
  `SchoolNumber` varchar(60) NOT NULL,
  `FullName` varchar(160) NOT NULL,
  `Course` varchar(160) NOT NULL,
  `PersonType` varchar(20) NOT NULL,
  `YearLevel` varchar(40) NOT NULL DEFAULT '',
  `EmergencyName` varchar(160) NOT NULL DEFAULT '',
  `EmergencyPhone` varchar(40) NOT NULL DEFAULT '',
  `Relationship` varchar(60) NOT NULL DEFAULT '',
  `Photo` longtext NOT NULL DEFAULT '',
  `Signature` longtext NOT NULL DEFAULT '',
  `Archived` tinyint(1) NOT NULL DEFAULT 0,
  `ContactNumber` varchar(40) NOT NULL DEFAULT '',
  `Affiliation` varchar(160) NOT NULL DEFAULT '',
  `Purpose` varchar(300) NOT NULL DEFAULT '',
  `RecordVerified` tinyint(1) NOT NULL DEFAULT 0,
  `BirthDate` date DEFAULT NULL,
  `Address` varchar(300) NOT NULL DEFAULT '',
  `EmergencyAddress` varchar(300) NOT NULL DEFAULT '',
  `student_id` int(10) UNSIGNED DEFAULT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `id_card_profiles`
--

INSERT INTO `id_card_profiles` (`PersonId`, `SchoolNumber`, `FullName`, `Course`, `PersonType`, `YearLevel`, `EmergencyName`, `EmergencyPhone`, `Relationship`, `Photo`, `Signature`, `Archived`, `ContactNumber`, `Affiliation`, `Purpose`, `RecordVerified`, `BirthDate`, `Address`, `EmergencyAddress`, `student_id`, `user_id`) VALUES
(1, '123', 'John Bryson', 'BSIT', 'Student', '4rth r', '', '', '', '', '', 0, '', '', '', 1, '2004-10-20', '', '', 7, NULL);
INSERT INTO `id_card_profiles` (`PersonId`, `SchoolNumber`, `FullName`, `Course`, `PersonType`, `YearLevel`, `EmergencyName`, `EmergencyPhone`, `Relationship`, `Photo`, `Signature`, `Archived`, `ContactNumber`, `Affiliation`, `Purpose`, `RecordVerified`, `BirthDate`, `Address`, `EmergencyAddress`, `student_id`, `user_id`) VALUES
(2, '1234', 'SIR RIVAS', 'BSIT', 'Student', '4rth r', '', '', '', 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/4gHYSUNDX1BST0ZJTEUAAQEAAAHIAAAAAAQwAABtbnRyUkdCIFhZWiAH4AABAAEAAAAAAABhY3NwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAQAA9tYAAQAAAADTLQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAlkZXNjAAAA8AAAACRyWFlaAAABFAAAABRnWFlaAAABKAAAABRiWFlaAAABPAAAABR3dHB0AAABUAAAABRyVFJDAAABZAAAAChnVFJDAAABZAAAAChiVFJDAAABZAAAAChjcHJ0AAABjAAAADxtbHVjAAAAAAAAAAEAAAAMZW5VUwAAAAgAAAAcAHMAUgBHAEJYWVogAAAAAAAAb6IAADj1AAADkFhZWiAAAAAAAABimQAAt4UAABjaWFlaIAAAAAAAACSgAAAPhAAAts9YWVogAAAAAAAA9tYAAQAAAADTLXBhcmEAAAAAAAQAAAACZmYAAPKnAAANWQAAE9AAAApbAAAAAAAAAABtbHVjAAAAAAAAAAEAAAAMZW5VUwAAACAAAAAcAEcAbwBvAGcAbABlACAASQBuAGMALgAgADIAMAAxADb/2wBDAAMCAgICAgMCAgIDAwMDBAYEBAQEBAgGBgUGCQgKCgkICQkKDA8MCgsOCwkJDRENDg8QEBEQCgwSExIQEw8QEBD/2wBDAQMDAwQDBAgEBAgQCwkLEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBD/wAARCAL4AlgDASIAAhEBAxEB/8QAHgABAAIBBQEBAAAAAAAAAAAAAAECBwMEBggJBQr/xABmEAABAwMCAwIGDAgICgcECQUBAAIDBAURBhIHITEIExQVIkFR0wkWGBlUV1hhkpOW0iMyN1NxlbTRF0JSdXaBkaMkMzhHVWJylKGiJSdDVqSxszlkdII0NTZERmNmc8Flg4Sytf/EAB0BAQACAgMBAQAAAAAAAAAAAAABAgMFBAYHCAn/xABKEQACAQICBgUGCgkEAgEFAAAAAQIDEQQhBQYSMUFRExRhkfAiU3FyodEVFhc1gZKxwdLhByUyNEJSVGKCI0ST8UOyJDNzosLT/9oADAMBAAIRAxEAPwD1TREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBERAEREAREQBF4H/AMNnam+UXxB+19x9Yn8Nnam+UXxB+19x9YuZ1OXM4/WFyPfBF4H/AMNnam+UXxB+19x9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+6vjqHKPkr0P52r3w/AT8LVuS9vvPs50/wCil+oP3U3af9FL/u5+6viIeih/os0Ov/LV74fgJ+Fa3Je33n2u807/AO6/7ufup3mnf/df93P3V8IjKqof6LdD+dq98PwD4Vrcl7fefe73Tn/uv+7u+6nfac9NL/u7vur4ByqqPku0R52r3w/APhWtyXt95yHv9N+ml/3d33VHf6b9NL/u7vurjpUFQ/0XaIX/AJavfD8A+Fa3Je33nI/CNNfyqX/d3fdTwnTQ/jUv+7u+6uNIo+S/RHnavfD8BPwpV5L2+85J4Tpn+VS/7u77q+9o3R8nEC6S2bSNtpa+shp3VT49rYsRBzWl2ZNo6vaMZzzWOlnfscflOuf8wzftFOuNiv0a6KoUZVI1Kl12x/AcDSmnsRgcHUxFOMW4q6unb7UZC97x7UnxP0v64tnr097x7UnxP0v64tnr17GovAetT7Du/QQPHL3vHtSfE/S/ri2evT3vHtSfE/S/ri2evXsaidan2DoIHjl73j2pPifpf1xbPXp73j2pPifpf1xbPXr2NROtT7B0EDxy97x7UnxP0v64tnr097x7UnxP0v64tnr17GonWp9g6CB45e949qT4n6X9cWz16e949qT4n6X9cWz169jUTrU+wdBA8cve8e1J8T9L+uLZ69Pe8e1J8T9L+uLZ69exqJ1qfYOggeOXvePak+J+l/XFs9envePak+J+l/XFs9evY1E61PsHQQPHL3vHtSfE/S/ri2evT3vHtSfE/S/ri2evXsaidan2DoIHjl73j2pPifpf1xbPXp73j2pPifpf1xbPXr2NROtT7B0EDxy97x7UnxP0v64tnr097x7UnxP0v64tnr17GonWp9g6CB45e949qT4n6X9cWz16e949qT4n6X9cWz169jUTrU+wdBA8cve8e1J8T9L+uLZ69Pe8e1J8T9L+uLZ69exqJ1qfYOggeOXvePak+J+l/XFs9envePak+J+l/XFs9evY1E61PsHQQPHL3vHtSfE/S/ri2evT3vHtSfE/S/ri2evXsaidan2DoIHjl73j2pPifpf1xbPXp73j2pPifpf1xbPXr2NROtT7B0EDxy97x7UnxP0v64tnr097x7UnxP0v64tnr17GonWp9g6CB45e949qT4n6X9cWz16e949qT4n6X9cWz169jUTrU+wdBA8cve8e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', 'data:image/png;base64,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', 0, '09756764341', '', '', 1, '2004-03-05', '', '', 8, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `id_card_releases`
--

CREATE TABLE `id_card_releases` (
  `ReleaseId` int(11) NOT NULL,
  `CardId` int(11) NOT NULL,
  `ReleasedBy` int(10) UNSIGNED NOT NULL,
  `RecipientName` varchar(160) NOT NULL,
  `VerificationMethod` varchar(100) NOT NULL,
  `ReleasedAt` datetime(6) NOT NULL DEFAULT utc_timestamp(6),
  `Acknowledgment` longtext NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `inspection_findings`
--

CREATE TABLE `inspection_findings` (
  `finding_id` int(10) UNSIGNED NOT NULL,
  `inspection_id` int(10) UNSIGNED NOT NULL,
  `asset_id` int(10) UNSIGNED NOT NULL,
  `condition_result` varchar(20) NOT NULL DEFAULT 'Not Inspected',
  `findings` text DEFAULT NULL,
  `request_id` int(10) UNSIGNED DEFAULT NULL,
  `inspected_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `instructors`
--

CREATE TABLE `instructors` (
  `instructor_id` int(10) UNSIGNED NOT NULL,
  `instructor_uid` varchar(40) DEFAULT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `employee_number` varchar(50) DEFAULT NULL,
  `department_id` int(10) UNSIGNED DEFAULT NULL,
  `designation` varchar(120) DEFAULT NULL,
  `academic_rank` varchar(100) DEFAULT NULL,
  `specialization` varchar(255) DEFAULT NULL,
  `employment_type` varchar(80) DEFAULT NULL,
  `date_hired` date DEFAULT NULL,
  `office` varchar(120) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `instructors`
--

INSERT INTO `instructors` (`instructor_id`, `instructor_uid`, `user_id`, `employee_number`, `department_id`, `designation`, `academic_rank`, `specialization`, `employment_type`, `date_hired`, `office`, `is_active`, `created_at`, `updated_at`) VALUES
(1, NULL, 300017, NULL, 1, 'Instructor', NULL, NULL, 'Full-time', NULL, 'ADFC', 1, '2026-11-14 07:36:22', '2026-11-14 07:36:22'),
(2, NULL, 300021, 'FES-DEMO-INSTRUCTOR', 1, 'Instructor', 'Instructor', 'Information Technology', 'Demo', '2026-11-14', 'Computing Department', 1, '2026-11-14 09:16:50', '2026-11-15 06:49:06'),
(3, NULL, 300026, '123123123', 5, 'Evaluator', NULL, NULL, 'Full-time', NULL, 'Registrar', 0, '2026-11-14 19:04:33', '2026-11-14 20:23:00'),
(4, NULL, 300027, '123123', 2, 'Teacher', NULL, NULL, 'Full-time', NULL, 'Old Faculty', 1, '2026-11-14 20:25:56', '2026-11-14 20:25:56');

-- --------------------------------------------------------

--
-- Table structure for table `instructor_load_rules`
--

CREATE TABLE `instructor_load_rules` (
  `instructor_id` int(10) UNSIGNED NOT NULL,
  `max_units` tinyint(3) UNSIGNED NOT NULL DEFAULT 21,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `instructor_load_rules`
--

INSERT INTO `instructor_load_rules` (`instructor_id`, `max_units`, `updated_at`) VALUES
(1, 21, '2026-11-14 07:56:40');

-- --------------------------------------------------------

--
-- Stand-in structure for view `internship_app_students`
-- (See below for the actual view)
--
CREATE TABLE `internship_app_students` (
`student_id` int(10) unsigned
,`user_id` int(10) unsigned
,`student_number` varchar(30)
,`first_name` varchar(50)
,`middle_name` varchar(50)
,`last_name` varchar(50)
,`program` varchar(100)
,`year_level` varchar(20)
,`contact_number` varchar(20)
,`address` varchar(255)
,`created_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `internship_app_supervisors`
-- (See below for the actual view)
--
CREATE TABLE `internship_app_supervisors` (
`supervisor_id` int(10) unsigned
,`user_id` int(10) unsigned
,`company_id` int(10) unsigned
,`first_name` varchar(190)
,`middle_name` varchar(50)
,`last_name` text
,`position` varchar(100)
,`contact_number` varchar(15)
,`email` varchar(190)
,`is_verified` tinyint(1)
,`created_at` datetime
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `internship_app_users`
-- (See below for the actual view)
--
CREATE TABLE `internship_app_users` (
`user_id` int(10) unsigned
,`username` varchar(100)
,`email` varchar(190)
,`password` varchar(255)
,`role` enum('student','supervisor','coordinator')
,`is_active` int(1)
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Table structure for table `internship_assignments`
--

CREATE TABLE `internship_assignments` (
  `assignment_id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `company_id` int(10) UNSIGNED NOT NULL,
  `supervisor_id` int(10) UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `required_hours` int(11) NOT NULL,
  `schedule_details` varchar(255) DEFAULT NULL,
  `status` enum('Ongoing','Completed','Terminated','Pending') NOT NULL DEFAULT 'Pending',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internship_documents`
--

CREATE TABLE `internship_documents` (
  `document_id` int(10) UNSIGNED NOT NULL,
  `assignment_id` int(10) UNSIGNED NOT NULL,
  `document_type` varchar(100) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `uploaded_by` int(10) UNSIGNED NOT NULL,
  `status` enum('Pending','Approved','Rejected') NOT NULL DEFAULT 'Pending',
  `remarks` text DEFAULT NULL,
  `uploaded_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internship_document_requirements`
--

CREATE TABLE `internship_document_requirements` (
  `requirement_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internship_evaluations`
--

CREATE TABLE `internship_evaluations` (
  `evaluation_id` int(10) UNSIGNED NOT NULL,
  `assignment_id` int(10) UNSIGNED NOT NULL,
  `supervisor_id` int(10) UNSIGNED NOT NULL,
  `evaluation_date` date NOT NULL,
  `total_score` decimal(5,2) NOT NULL,
  `remarks` text DEFAULT NULL,
  `status` enum('Submitted','Reviewed','Approved') NOT NULL DEFAULT 'Submitted',
  `reviewed_by` int(10) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internship_evaluation_criteria`
--

CREATE TABLE `internship_evaluation_criteria` (
  `criterion_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `weight` decimal(6,2) NOT NULL DEFAULT 1.00,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internship_evaluation_drafts`
--

CREATE TABLE `internship_evaluation_drafts` (
  `assignment_id` int(10) UNSIGNED NOT NULL,
  `supervisor_id` int(10) UNSIGNED NOT NULL,
  `scores_json` text NOT NULL,
  `remarks` text DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internship_evaluation_scores`
--

CREATE TABLE `internship_evaluation_scores` (
  `score_id` int(10) UNSIGNED NOT NULL,
  `evaluation_id` int(10) UNSIGNED NOT NULL,
  `criterion_id` int(10) UNSIGNED NOT NULL,
  `score` decimal(4,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `internship_password_reset_requests`
-- (See below for the actual view)
--
CREATE TABLE `internship_password_reset_requests` (
`request_id` bigint(20) unsigned
,`user_id` int(10) unsigned
,`status` varchar(25)
,`requested_at` timestamp
,`resolved_at` datetime
,`resolved_by` int(10) unsigned
);

-- --------------------------------------------------------

--
-- Table structure for table `internship_portal_roles`
--

CREATE TABLE `internship_portal_roles` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `role` enum('student','supervisor','coordinator') NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `internship_portal_roles`
--

INSERT INTO `internship_portal_roles` (`user_id`, `role`, `is_active`, `created_at`) VALUES
(1, 'coordinator', 1, '2026-11-15 02:34:48');

-- --------------------------------------------------------

--
-- Table structure for table `internship_progress_attachments`
--

CREATE TABLE `internship_progress_attachments` (
  `progress_id` int(10) UNSIGNED NOT NULL,
  `document_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(150) NOT NULL,
  `note` text DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internship_progress_reports`
--

CREATE TABLE `internship_progress_reports` (
  `progress_id` int(10) UNSIGNED NOT NULL,
  `assignment_id` int(10) UNSIGNED NOT NULL,
  `week_start` date NOT NULL,
  `week_end` date NOT NULL,
  `accomplishments` text NOT NULL,
  `challenges` text DEFAULT NULL,
  `next_plan` text DEFAULT NULL,
  `status` enum('Pending','Reviewed','Revision Required') NOT NULL DEFAULT 'Pending',
  `feedback` text DEFAULT NULL,
  `reviewed_by` int(10) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internship_student_profiles`
--

CREATE TABLE `internship_student_profiles` (
  `student_id` int(10) UNSIGNED NOT NULL,
  `program` varchar(100) DEFAULT NULL,
  `year_level` varchar(20) DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internship_supervisors`
--

CREATE TABLE `internship_supervisors` (
  `supervisor_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `company_id` int(10) UNSIGNED NOT NULL,
  `position` varchar(100) NOT NULL,
  `contact_number` varchar(15) NOT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internship_supervisor_profiles`
--

CREATE TABLE `internship_supervisor_profiles` (
  `supervisor_id` int(10) UNSIGNED NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `middle_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) NOT NULL,
  `contact_email` varchar(100) DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internship_time_breaks`
--

CREATE TABLE `internship_time_breaks` (
  `dtr_id` int(10) UNSIGNED NOT NULL,
  `break_minutes` smallint(5) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internship_time_records`
--

CREATE TABLE `internship_time_records` (
  `dtr_id` int(10) UNSIGNED NOT NULL,
  `assignment_id` int(10) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `time_in` time NOT NULL,
  `time_out` time NOT NULL,
  `total_hours` decimal(5,2) NOT NULL,
  `remarks` text DEFAULT NULL,
  `status` enum('Pending','Verified','Rejected') NOT NULL DEFAULT 'Pending',
  `verified_by` int(10) UNSIGNED DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `verification_remarks` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `learning_assignments`
--

CREATE TABLE `learning_assignments` (
  `id` char(36) NOT NULL,
  `class_id` varchar(40) NOT NULL,
  `title` varchar(255) NOT NULL,
  `instructions` text NOT NULL,
  `due_at` datetime DEFAULT NULL,
  `points` decimal(10,2) NOT NULL DEFAULT 100.00,
  `status` enum('draft','published','closed') NOT NULL DEFAULT 'draft',
  `created_by` varchar(40) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `learning_discussion_posts`
--

CREATE TABLE `learning_discussion_posts` (
  `id` char(36) NOT NULL,
  `topic_id` char(36) NOT NULL,
  `author_id` varchar(40) NOT NULL,
  `body` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `learning_discussion_topics`
--

CREATE TABLE `learning_discussion_topics` (
  `id` char(36) NOT NULL,
  `class_id` varchar(40) NOT NULL,
  `title` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `created_by` varchar(40) NOT NULL,
  `is_locked` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `learning_materials`
--

CREATE TABLE `learning_materials` (
  `id` char(36) NOT NULL,
  `class_id` varchar(40) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `file_path` varchar(500) DEFAULT NULL,
  `external_url` varchar(1000) DEFAULT NULL,
  `created_by` varchar(40) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `learning_registration_classes`
--

CREATE TABLE `learning_registration_classes` (
  `application_id` char(36) NOT NULL,
  `class_id` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `learning_registration_requests`
--

CREATE TABLE `learning_registration_requests` (
  `id` char(36) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `email` varchar(190) NOT NULL,
  `first_name` varchar(80) NOT NULL,
  `middle_name` varchar(80) DEFAULT NULL,
  `last_name` varchar(80) NOT NULL,
  `suffix` varchar(20) DEFAULT NULL,
  `student_id_number` varchar(30) DEFAULT NULL,
  `class_code` varchar(4) DEFAULT NULL,
  `program` varchar(30) DEFAULT NULL,
  `year_level` tinyint(3) UNSIGNED DEFAULT NULL,
  `block` varchar(20) DEFAULT NULL,
  `academic_year` varchar(20) DEFAULT NULL,
  `semester` varchar(40) DEFAULT NULL,
  `terms_accepted_at` datetime DEFAULT NULL,
  `requested_role` enum('student','instructor','admin') NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `reviewed_by` int(10) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `student_id` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `learning_sync_logs`
--

CREATE TABLE `learning_sync_logs` (
  `id` char(36) NOT NULL,
  `initiated_by` varchar(40) DEFAULT NULL,
  `status` enum('running','success','failed') NOT NULL,
  `records` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`records`)),
  `message` text DEFAULT NULL,
  `started_at` datetime NOT NULL DEFAULT current_timestamp(),
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loans`
--

CREATE TABLE `loans` (
  `id` varchar(50) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `book_id` varchar(50) NOT NULL,
  `borrow_date` date NOT NULL,
  `due_date` date NOT NULL,
  `return_date` date DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'borrowed',
  `renew_count` int(11) NOT NULL DEFAULT 0,
  `fine_paid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `login_key` char(64) NOT NULL,
  `attempted_at` datetime NOT NULL,
  `module_code` varchar(40) NOT NULL DEFAULT 'eteeap',
  `identifier` varchar(190) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lost_found_claims`
--

CREATE TABLE `lost_found_claims` (
  `campusfind_claim_id` int(10) UNSIGNED NOT NULL,
  `campusfind_item_id` int(10) UNSIGNED NOT NULL,
  `campusfind_claimant_user_id` int(10) UNSIGNED NOT NULL,
  `campusfind_ownership_evidence` text NOT NULL,
  `campusfind_status` enum('pending','approved','rejected','completed') NOT NULL DEFAULT 'pending',
  `campusfind_reviewer_user_id` int(10) UNSIGNED DEFAULT NULL,
  `campusfind_review_note` text DEFAULT NULL,
  `campusfind_reviewed_at` datetime DEFAULT NULL,
  `campusfind_completed_at` datetime DEFAULT NULL,
  `campusfind_created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lost_found_items`
--

CREATE TABLE `lost_found_items` (
  `campusfind_item_id` int(10) UNSIGNED NOT NULL,
  `campusfind_reporter_user_id` int(10) UNSIGNED NOT NULL,
  `campusfind_item_type` enum('lost','found') NOT NULL,
  `campusfind_item_name` varchar(140) NOT NULL,
  `campusfind_category` varchar(60) NOT NULL,
  `campusfind_description` text NOT NULL,
  `campusfind_color` varchar(60) NOT NULL,
  `campusfind_location` varchar(150) NOT NULL,
  `campusfind_item_date` date NOT NULL,
  `campusfind_photo_path` varchar(255) DEFAULT NULL,
  `campusfind_status` enum('open','returned','closed') NOT NULL DEFAULT 'open',
  `campusfind_created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `campusfind_updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lost_found_revisions`
--

CREATE TABLE `lost_found_revisions` (
  `campusfind_resource` varchar(64) NOT NULL,
  `campusfind_revision` bigint(20) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lost_found_view_states`
--

CREATE TABLE `lost_found_view_states` (
  `campusfind_user_id` int(10) UNSIGNED NOT NULL,
  `campusfind_section_key` varchar(24) NOT NULL,
  `campusfind_last_seen_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lost_found_view_states`
--

INSERT INTO `lost_found_view_states` (`campusfind_user_id`, `campusfind_section_key`, `campusfind_last_seen_id`) VALUES
(1, 'browse', 0),
(1, 'claims', 0),
(1, 'reports', 382),
(1, 'users', 300025);

-- --------------------------------------------------------

--
-- Table structure for table `maintenance_administrators`
--

CREATE TABLE `maintenance_administrators` (
  `employee_id` varchar(64) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `granted_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `maintenance_administrators`
--

INSERT INTO `maintenance_administrators` (`employee_id`, `is_active`, `granted_at`) VALUES
('ADM-9912558F6CF9', 1, '2026-11-12 18:02:59');

-- --------------------------------------------------------

--
-- Table structure for table `maintenance_attachments`
--

CREATE TABLE `maintenance_attachments` (
  `attachment_id` int(10) UNSIGNED NOT NULL,
  `request_id` int(10) UNSIGNED DEFAULT NULL,
  `update_id` int(10) UNSIGNED DEFAULT NULL,
  `finding_id` int(10) UNSIGNED DEFAULT NULL,
  `uploaded_by_employee_id` varchar(64) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `uploaded_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `maintenance_personnel`
--

CREATE TABLE `maintenance_personnel` (
  `employee_id` varchar(64) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(150) DEFAULT NULL COMMENT 'Fallback for personnel without a central user account',
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `maintenance_personnel`
--

INSERT INTO `maintenance_personnel` (`employee_id`, `user_id`, `full_name`, `is_active`) VALUES
('ADM-9912558F6CF9', 4, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `maintenance_requests`
--

CREATE TABLE `maintenance_requests` (
  `request_id` int(10) UNSIGNED NOT NULL,
  `asset_id` int(10) UNSIGNED DEFAULT NULL,
  `reported_location_id` int(10) UNSIGNED NOT NULL,
  `unlisted_item_name` varchar(150) DEFAULT NULL,
  `reported_by_employee_id` varchar(64) NOT NULL,
  `problem_description` text NOT NULL,
  `priority` varchar(10) NOT NULL DEFAULT 'Normal',
  `status` varchar(30) NOT NULL DEFAULT 'Submitted',
  `reported_at` datetime NOT NULL,
  `verified_by_employee_id` varchar(64) DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `assigned_to_employee_id` varchar(64) DEFAULT NULL,
  `assigned_by_employee_id` varchar(64) DEFAULT NULL,
  `assigned_at` datetime DEFAULT NULL,
  `due_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `maintenance_request_comments`
--

CREATE TABLE `maintenance_request_comments` (
  `comment_id` int(10) UNSIGNED NOT NULL,
  `request_id` int(10) UNSIGNED NOT NULL,
  `employee_id` varchar(64) NOT NULL,
  `comment_text` text NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` bigint(20) UNSIGNED NOT NULL,
  `channel` enum('coordinator','assessor') NOT NULL DEFAULT 'coordinator',
  `subject` varchar(180) NOT NULL DEFAULT 'ETEEAP Message',
  `body` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `application_id`, `sender_id`, `channel`, `subject`, `body`, `created_at`) VALUES
(1, 1, 100001, 'coordinator', 'ETEEAP inquiry', 'heyy', '2026-10-16 06:53:16'),
(2, 1, 100001, 'assessor', 'ETEEAP inquiry', 'heeyy', '2026-10-16 06:53:23');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `module_code` varchar(40) NOT NULL,
  `title` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `link_url` varchar(255) DEFAULT NULL,
  `reference_type` varchar(60) DEFAULT NULL,
  `reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `offices`
--

CREATE TABLE `offices` (
  `id` smallint(5) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `code` varchar(2) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `offices`
--

INSERT INTO `offices` (`id`, `name`, `code`, `is_active`) VALUES
(1, 'Registrar', 'R', 1),
(2, 'Cashier', 'C', 1),
(3, 'Graduate Studies', 'GS', 1),
(4, 'Scholarship', 'S', 1),
(5, 'Grade Evaluation', 'GE', 1);

-- --------------------------------------------------------

--
-- Table structure for table `office_staff`
--

CREATE TABLE `office_staff` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `office_id` smallint(5) UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `office_staff`
--

INSERT INTO `office_staff` (`user_id`, `office_id`, `is_active`, `updated_at`) VALUES
(1, NULL, 1, '2026-11-14 21:42:01');

-- --------------------------------------------------------

--
-- Table structure for table `onecampus_heartbeats`
--

CREATE TABLE `onecampus_heartbeats` (
  `sub_dir` varchar(80) NOT NULL,
  `seen_ts` bigint(20) UNSIGNED NOT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `source` varchar(10) NOT NULL DEFAULT 'local',
  `hits` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `onecampus_heartbeats`
--

INSERT INTO `onecampus_heartbeats` (`sub_dir`, `seen_ts`, `ip`, `source`, `hits`) VALUES
('b1-campus-maintenance', 1794681784, '192.168.100.6', 'local', 3),
('b1-employee-management', 1794681792, '127.0.0.1', 'local', 61),
('b1-event-tabulation', 1794681784, '192.168.100.6', 'local', 3),
('b1-faculty-evaluation', 1794680039, '::1', 'local', 12),
('b1-guidance-counseling', 1794729275, '127.0.0.1', 'local', 243),
('b1-internship-ojt', 1794680818, '127.0.0.1', 'local', 39),
('b1-learning-management', 1794681784, '192.168.100.6', 'local', 3),
('b1-lost-and-found', 1794680818, '127.0.0.1', 'local', 55),
('b2-admitflow', 1794680741, '127.0.0.1', 'local', 143),
('b2-clearance-requirements', 1794681784, '192.168.100.6', 'local', 3),
('b2-document-archiving', 1794681784, '192.168.100.6', 'local', 3),
('b2-equipath-eteeap', 1794681784, '192.168.100.6', 'local', 3),
('b2-eventtrack', 1794681784, '192.168.100.6', 'local', 3),
('b2-iadfc-id-cards', 1794681785, '192.168.100.6', 'local', 3),
('b2-org-election', 1794681785, '192.168.100.6', 'local', 3),
('b2-readmission', 1794681785, '192.168.100.6', 'local', 3),
('b2-scholarship', 1794681792, '127.0.0.1', 'local', 49),
('b3-alumni-tracer', 1794730208, '192.168.109.254', 'local', 4),
('b3-attendance-monitoring', 1794644178, '::1', 'local', 1),
('b3-billing', 1794664386, '::1', 'local', 5),
('b3-class-scheduling-rooms', 1794681490, '::1', 'local', 1),
('b3-document-tracking', 1794729275, '127.0.0.1', 'local', 25),
('b3-enrollment-management', 1794644178, '::1', 'local', 1),
('b3-library-management', 1794681792, '127.0.0.1', 'local', 334),
('b3-pre-enrollment', 1794729970, '192.168.109.254', 'local', 4),
('b3-queuesmart', 1794681792, '127.0.0.1', 'local', 114),
('b3-visitor-management', 1794660258, '::1', 'local', 59);

-- --------------------------------------------------------

--
-- Table structure for table `online_payments`
--

CREATE TABLE `online_payments` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `session_id` varchar(80) NOT NULL,
  `reference` varchar(40) NOT NULL,
  `checkout_url` varchar(500) NOT NULL,
  `status` enum('pending','paid','expired','failed') NOT NULL DEFAULT 'pending',
  `channel` varchar(30) DEFAULT NULL,
  `provider_payment_id` varchar(60) DEFAULT NULL,
  `payment_id` int(11) DEFAULT NULL,
  `note` varchar(200) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `paid_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `online_payments`
--

INSERT INTO `online_payments` (`id`, `student_id`, `amount`, `session_id`, `reference`, `checkout_url`, `status`, `channel`, `provider_payment_id`, `payment_id`, `note`, `created_at`, `paid_at`) VALUES
(1, 3, 6250.00, 'cs_511c4f660396f01e1bccc31e', 'ADFC-A6F30CB0', 'https://checkout.paymongo.com/511c4f660396f01e1bccc31e', 'pending', NULL, NULL, NULL, NULL, '2026-11-14 04:36:13', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `partner_companies`
--

CREATE TABLE `partner_companies` (
  `company_id` int(10) UNSIGNED NOT NULL,
  `company_name` varchar(150) NOT NULL,
  `address` text NOT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `contact_number` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `industry` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `uid` char(36) DEFAULT NULL,
  `student_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `or_no` varchar(30) DEFAULT NULL,
  `source` enum('online','offline') DEFAULT 'online',
  `paid_at` datetime DEFAULT current_timestamp(),
  `method` varchar(12) DEFAULT NULL,
  `ref_no` varchar(40) DEFAULT NULL,
  `remarks` varchar(150) DEFAULT NULL,
  `received_by` int(11) DEFAULT NULL,
  `module_code` varchar(40) NOT NULL DEFAULT 'billing',
  `application_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invoice_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_status` varchar(20) NOT NULL DEFAULT 'posted',
  `void_reason` varchar(255) DEFAULT NULL,
  `voided_by` int(10) UNSIGNED DEFAULT NULL,
  `voided_at` datetime DEFAULT NULL,
  `origin` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `uid`, `student_id`, `amount`, `or_no`, `source`, `paid_at`, `method`, `ref_no`, `remarks`, `received_by`, `module_code`, `application_id`, `invoice_id`, `payment_status`, `void_reason`, `voided_by`, `voided_at`, `origin`) VALUES
(1, 'd7d86f37-626e-4659-6a4d-a05afee5aec3', 3, 6250.00, 'OR-D7D86F37', 'online', '2026-11-14 12:37:48', NULL, NULL, NULL, NULL, 'billing', NULL, NULL, 'posted', NULL, NULL, NULL, NULL),
(2, '46b5bc3d-b4e9-5b23-f181-9bf47dd12d7a', 3, 300.00, 'OR-46B5BC3D', 'online', '2026-11-14 13:04:38', NULL, NULL, NULL, NULL, 'billing', NULL, NULL, 'posted', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payment_requests`
--

CREATE TABLE `payment_requests` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `method` varchar(30) NOT NULL,
  `reference` varchar(60) NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `note` varchar(200) DEFAULT NULL,
  `payment_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reviewed_by` int(11) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_requests`
--

INSERT INTO `payment_requests` (`id`, `student_id`, `amount`, `method`, `reference`, `status`, `note`, `payment_id`, `created_at`, `reviewed_by`, `reviewed_at`) VALUES
(1, 3, 6250.00, 'GCash', '58516032687956', 'approved', NULL, 1, '2026-11-14 04:36:43', 300001, '2026-11-14 12:37:48'),
(2, 3, 300.00, 'GCash', '123123', 'approved', NULL, 2, '2026-11-14 05:04:10', 300016, '2026-11-14 13:04:38');

-- --------------------------------------------------------

--
-- Table structure for table `portfolio_assessments`
--

CREATE TABLE `portfolio_assessments` (
  `assessment_id` int(11) NOT NULL,
  `applicant_id` int(11) NOT NULL,
  `assessor_id` int(11) NOT NULL,
  `assessment_date` date NOT NULL,
  `score_profile` decimal(5,2) DEFAULT 0.00,
  `score_education` decimal(5,2) DEFAULT 0.00,
  `score_technical` decimal(5,2) DEFAULT 0.00,
  `score_experience` decimal(5,2) DEFAULT 0.00,
  `score_projects` decimal(5,2) DEFAULT 0.00,
  `score_reflection` decimal(5,2) DEFAULT 0.00,
  `total_score` decimal(5,2) DEFAULT 0.00,
  `interpretation` varchar(50) DEFAULT NULL,
  `recommendation_tier` varchar(100) DEFAULT NULL,
  `panel_recommendation` enum('Approved for Full Credit','Approved with Conditions','Partial Credit Only','Not Qualified under ETEEAP') NOT NULL,
  `remarks` text DEFAULT NULL,
  `status` enum('Draft','Submitted by Assessor','Approved by Coordinator','Finalized') DEFAULT 'Submitted by Assessor',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `portfolio_rubric_forms`
--

CREATE TABLE `portfolio_rubric_forms` (
  `id` int(10) UNSIGNED NOT NULL,
  `application_id` int(10) UNSIGNED NOT NULL,
  `assessor_id` int(10) UNSIGNED NOT NULL,
  `assessment_date` date DEFAULT NULL,
  `panel_name` varchar(250) NOT NULL DEFAULT '',
  `ratings_json` text NOT NULL,
  `recommendation` varchar(80) NOT NULL DEFAULT '',
  `remarks` text NOT NULL,
  `total_score` decimal(6,3) DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pre_enrollments`
--

CREATE TABLE `pre_enrollments` (
  `pre_enrollment_id` int(10) UNSIGNED NOT NULL,
  `reference_no` varchar(35) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `program_id` int(10) UNSIGNED NOT NULL,
  `period_id` int(10) UNSIGNED NOT NULL,
  `year_level` tinyint(3) UNSIGNED NOT NULL,
  `application_status` varchar(40) NOT NULL DEFAULT 'Submitted',
  `is_eligible` tinyint(1) NOT NULL DEFAULT 0,
  `review_status` enum('Pending','Cleared','On Hold','Rejected') NOT NULL DEFAULT 'Pending',
  `reviewed_by` int(10) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `review_remarks` varchar(255) DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pre_enrollments`
--

INSERT INTO `pre_enrollments` (`pre_enrollment_id`, `reference_no`, `student_id`, `program_id`, `period_id`, `year_level`, `application_status`, `is_eligible`, `review_status`, `reviewed_by`, `reviewed_at`, `review_remarks`, `submitted_at`, `updated_at`) VALUES
(1, 'PRE-2026-0001', 1, 1, 1, 1, 'Approved', 1, 'Cleared', 1, '2026-11-12 14:47:58', NULL, NULL, '2026-11-12 06:47:58'),
(2, 'PRE-2026-0002', 2, 2, 1, 2, 'Approved', 1, 'Cleared', 1, '2026-11-12 14:47:58', NULL, NULL, '2026-11-12 06:47:58'),
(3, 'PRE-2026-0003', 3, 3, 1, 3, 'Approved', 1, 'Cleared', 1, '2026-11-12 14:47:58', NULL, NULL, '2026-11-12 06:47:58'),
(4, 'PRE-2026-0004', 4, 4, 1, 1, 'Approved', 1, 'Cleared', 1, '2026-11-12 14:47:58', NULL, NULL, '2026-11-12 06:47:58'),
(5, 'PRE-2026-0005', 5, 5, 1, 4, 'Approved', 1, 'Cleared', 1, '2026-11-12 14:47:58', NULL, NULL, '2026-11-12 06:47:58'),
(6, 'PRE-2026-0006', 6, 1, 1, 2, 'Approved', 1, 'Cleared', 1, '2026-11-12 17:36:30', NULL, NULL, '2026-11-12 09:36:30');

-- --------------------------------------------------------

--
-- Table structure for table `pre_enrollment_subjects`
--

CREATE TABLE `pre_enrollment_subjects` (
  `pre_enrollment_subject_id` int(10) UNSIGNED NOT NULL,
  `pre_enrollment_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `subject_status` varchar(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pre_enrollment_subjects`
--

INSERT INTO `pre_enrollment_subjects` (`pre_enrollment_subject_id`, `pre_enrollment_id`, `subject_id`, `subject_status`) VALUES
(1, 1, 1, 'Approved'),
(2, 1, 2, 'Approved'),
(3, 1, 3, 'Approved'),
(4, 2, 4, 'Approved'),
(5, 2, 3, 'Approved'),
(6, 3, 5, 'Approved'),
(7, 3, 3, 'Approved'),
(8, 4, 6, 'Approved'),
(9, 4, 3, 'Approved'),
(10, 5, 7, 'Approved'),
(11, 6, 1, 'Approved'),
(12, 6, 3, 'Approved');

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_academic_decisions`
--

CREATE TABLE `prior_learning_academic_decisions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `round_no` int(10) UNSIGNED NOT NULL,
  `decision` enum('approved','returned','declined') NOT NULL,
  `rationale` text NOT NULL,
  `decided_by` bigint(20) UNSIGNED NOT NULL,
  `decided_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_application_details`
--

CREATE TABLE `prior_learning_application_details` (
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `applicant_last_name_snapshot` varchar(100) DEFAULT NULL,
  `applicant_first_name_snapshot` varchar(100) DEFAULT NULL,
  `applicant_middle_name_snapshot` varchar(100) DEFAULT NULL,
  `postal_code` varchar(20) DEFAULT NULL,
  `telephone_numbers` varchar(190) DEFAULT NULL,
  `place_of_birth` varchar(190) DEFAULT NULL,
  `languages_and_dialects` text DEFAULT NULL,
  `application_goals` text DEFAULT NULL,
  `personal_learning_time_plan` text DEFAULT NULL,
  `overseas_accreditation_plan` text DEFAULT NULL,
  `planned_completion` enum('Less than 1 year','1 year','2 years','3 years') DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_awards`
--

CREATE TABLE `prior_learning_awards` (
  `award_id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `award_category` enum('Academic','Community and Civic','Work Related') NOT NULL,
  `award_conferred` varchar(255) NOT NULL,
  `conferring_organization_name` varchar(255) DEFAULT NULL,
  `conferring_organization_address` varchar(300) DEFAULT NULL,
  `date_awarded` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_certification_exams`
--

CREATE TABLE `prior_learning_certification_exams` (
  `certification_exam_id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `examination_title` varchar(255) NOT NULL,
  `certifying_agency_name` varchar(255) DEFAULT NULL,
  `certifying_agency_address` varchar(300) DEFAULT NULL,
  `certified_on` date DEFAULT NULL,
  `rating_as_written` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_completion_plans`
--

CREATE TABLE `prior_learning_completion_plans` (
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `plan_type` enum('none','required') NOT NULL,
  `rationale` text NOT NULL,
  `approved_by` bigint(20) UNSIGNED NOT NULL,
  `decided_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_completion_tasks`
--

CREATE TABLE `prior_learning_completion_tasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(180) NOT NULL,
  `modality` enum('onsite','online','blended','workplace') NOT NULL,
  `requirements` text NOT NULL,
  `due_on` date DEFAULT NULL,
  `completion_note` text DEFAULT NULL,
  `evidence_upload_id` bigint(20) UNSIGNED DEFAULT NULL,
  `state` enum('assigned','submitted','verified','waived') NOT NULL DEFAULT 'assigned',
  `assigned_by` bigint(20) UNSIGNED NOT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_creative_works`
--

CREATE TABLE `prior_learning_creative_works` (
  `creative_work_id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `description` text NOT NULL,
  `date_accomplished` date DEFAULT NULL,
  `publishing_or_attesting_organization` varchar(255) DEFAULT NULL,
  `organization_address` varchar(300) DEFAULT NULL,
  `competition_or_prize_details` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_declarations`
--

CREATE TABLE `prior_learning_declarations` (
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `degree_contribution_essay` longtext DEFAULT NULL,
  `declaration_accepted` tinyint(1) NOT NULL DEFAULT 0,
  `declaration_place` varchar(190) DEFAULT NULL,
  `declaration_date` date DEFAULT NULL,
  `printed_name_snapshot` varchar(190) DEFAULT NULL,
  `signature_reference` varchar(255) DEFAULT NULL,
  `signed_at` datetime DEFAULT NULL,
  `community_tax_certificate_number` varchar(100) DEFAULT NULL,
  `community_tax_certificate_issued_on` date DEFAULT NULL,
  `community_tax_certificate_issued_at` varchar(190) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_document_events`
--

CREATE TABLE `prior_learning_document_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `upload_id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` int(10) UNSIGNED DEFAULT NULL,
  `event_type` enum('uploaded','reviewed','resubmitted','legacy_review') NOT NULL,
  `old_status` enum('pending','verified','revision') DEFAULT NULL,
  `new_status` enum('pending','verified','revision') NOT NULL,
  `note` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_document_receipts`
--

CREATE TABLE `prior_learning_document_receipts` (
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `requirement_code` varchar(40) NOT NULL,
  `received_physical_original` tinyint(1) NOT NULL DEFAULT 0,
  `copies_received` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `received_at` datetime DEFAULT NULL,
  `received_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `linked_upload_id` bigint(20) UNSIGNED DEFAULT NULL,
  `verification_notes` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_document_requirements`
--

CREATE TABLE `prior_learning_document_requirements` (
  `requirement_code` varchar(40) NOT NULL,
  `document_label` varchar(220) NOT NULL,
  `requirement_kind` enum('Required','Conditional','Alternative') NOT NULL DEFAULT 'Required',
  `notes` varchar(400) DEFAULT NULL,
  `sort_order` tinyint(3) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prior_learning_document_requirements`
--

INSERT INTO `prior_learning_document_requirements` (`requirement_code`, `document_label`, `requirement_kind`, `notes`, `sort_order`, `is_active`) VALUES
('academic_record', 'Most recent academic record or diploma', 'Required', NULL, 5, 1),
('birth_certificate', 'Authenticated birth certificate', 'Required', 'The supplied form uses NSO terminology.', 2, 1),
('employment_record', 'Service record or certificate of employment', 'Conditional', 'Depends on claimed experience and employment history.', 4, 1),
('eteeap_completed_form', 'Accomplished CHED ETEEAP application form', 'Required', 'Printed checklist requests 2 copies.', 10, 1),
('identity_clearance', 'Barangay clearance / NBI clearance / passport', 'Alternative', 'Submit an acceptable document from the listed alternatives.', 3, 1),
('other_evidence', 'Other evidence of capability and knowledge', 'Conditional', 'Depending on the applicant’s profile.', 9, 1),
('photo_1x1', '1 x 1 original ID picture', 'Required', 'Form specifies that a scanned picture is not accepted.', 1, 1),
('proficiency_certificates', 'Certificates of proficiency in field of interest', 'Conditional', 'Relevant to claimed competencies.', 8, 1),
('resume', 'Comprehensive résumé', 'Required', NULL, 6, 1),
('training_certificates', 'Training and workshop certificates', 'Conditional', 'Provide certificates relevant to declared training.', 7, 1);

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_experiences`
--

CREATE TABLE `prior_learning_experiences` (
  `experience_id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `experience_category` enum('Hobbies/Leisure','Special Skills','Work-Related Activities','Volunteer Activities','Travels') NOT NULL,
  `experience_description` text NOT NULL,
  `place_visited` varchar(255) DEFAULT NULL,
  `purpose_of_travel` varchar(255) DEFAULT NULL,
  `learning_outcomes` text DEFAULT NULL,
  `recorded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_finance_clearances`
--

CREATE TABLE `prior_learning_finance_clearances` (
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('cleared','on_hold') NOT NULL,
  `note` varchar(500) NOT NULL,
  `reviewed_by` bigint(20) UNSIGNED NOT NULL,
  `reviewed_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_form_approvals`
--

CREATE TABLE `prior_learning_form_approvals` (
  `form_key` varchar(40) NOT NULL,
  `approved_version` varchar(120) NOT NULL,
  `acceptance_reference` varchar(180) NOT NULL,
  `source_sha256` char(64) NOT NULL,
  `reviewed_fields` smallint(5) UNSIGNED NOT NULL,
  `unresolved_fields` smallint(5) UNSIGNED NOT NULL,
  `verified_by` bigint(20) UNSIGNED NOT NULL,
  `verified_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_form_field_reviews`
--

CREATE TABLE `prior_learning_form_field_reviews` (
  `form_key` varchar(40) NOT NULL,
  `field_id` varchar(40) NOT NULL,
  `word_location` varchar(180) NOT NULL,
  `evidence_note` varchar(500) NOT NULL,
  `source_sha256` char(64) NOT NULL,
  `reviewed_by` bigint(20) UNSIGNED NOT NULL,
  `reviewed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_form_responses`
--

CREATE TABLE `prior_learning_form_responses` (
  `id` int(10) UNSIGNED NOT NULL,
  `form_key` varchar(20) NOT NULL,
  `application_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `author_id` int(10) UNSIGNED NOT NULL,
  `author_role` varchar(20) NOT NULL,
  `responses` longtext NOT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prior_learning_form_responses`
--

INSERT INTO `prior_learning_form_responses` (`id`, `form_key`, `application_id`, `author_id`, `author_role`, `responses`, `submitted_at`, `updated_at`) VALUES
(1, 'pla', 1, 100001, 'applicant', '{\"f0\":\"October 28, 2026\",\"f1\":\"2025\",\"f2\":\"Jastine Paul\",\"f3\":\"09559169934\",\"f4\":\"adfc@gmail.com\",\"f5\":\"Wala\",\"f6\":\"Wala\",\"f7\":\"2\",\"f8\":\"3rd Year\",\"f9\":\"secret\",\"f10\":\"Manager\",\"f11\":\"It\",\"f12\":\"PHP\",\"f13\":\"Secret\",\"f14\":\"SAna\",\"f15\":\"ana\",\"f16\":\"netcad\",\"f17\":\"ahhaha\",\"f18\":\"tools\",\"f19\":\"ada\",\"f20\":\"rfswe\",\"f21\":\"gyuhvs\",\"f22\":\"hjsdykc\",\"f23\":\"husdjbc\",\"f24\":\"uisduuygf\",\"f25\":\"1\",\"f33\":\"1\",\"f34\":\"1\",\"f35\":\"\",\"f36\":\"1\",\"f37\":\"1\",\"f38\":\"1\",\"f39\":\"\",\"f40\":\"\",\"f41\":\"\",\"f42\":\"\",\"f43\":\"1\",\"f44\":\"\",\"f45\":\"\",\"f46\":\"\",\"f47\":\"\",\"f48\":\"\",\"f49\":\"1\",\"f50\":\"\",\"f51\":\"\",\"f52\":\"\",\"f53\":\"\",\"f54\":\"\",\"f55\":\"1\",\"f56\":\"\",\"f57\":\"\",\"f58\":\"\",\"f59\":\"\",\"f60\":\"\",\"f61\":\"\",\"f62\":\"1\",\"f63\":\"\",\"f64\":\"\",\"f65\":\"\",\"f66\":\"\",\"f67\":\"\",\"f68\":\"\",\"f69\":\"\",\"f70\":\"\",\"f71\":\"\",\"f72\":\"\",\"f73\":\"\",\"f74\":\"\",\"f75\":\"\",\"f76\":\"\",\"f77\":\"\",\"f78\":\"\",\"f79\":\"\",\"f80\":\"\",\"f81\":\"\",\"f82\":\"\",\"f83\":\"\",\"f84\":\"\",\"f85\":\"\",\"f86\":\"\",\"f87\":\"\",\"f88\":\"\",\"f89\":\"\",\"f90\":\"\",\"f91\":\"\",\"f92\":\"\",\"f93\":\"\",\"f94\":\"\",\"f95\":\"\",\"f96\":\"\",\"f97\":\"\",\"f98\":\"\",\"f99\":\"\",\"f100\":\"\",\"f101\":\"\",\"f102\":\"\",\"f103\":\"\",\"f104\":\"\",\"f105\":\"\",\"f106\":\"\"}', '2026-10-28 22:17:21', '2026-11-14 04:15:57'),
(2, 'pla', 1, 100001, 'applicant', '{\"f0\":\"October 28, 2026\",\"f1\":\"2025\",\"f2\":\"Jastine Paul\",\"f3\":\"09559169934\",\"f4\":\"adfc@gmail.com\",\"f5\":\"Wala\",\"f6\":\"Wala\",\"f7\":\"2\",\"f8\":\"2nd Year College\",\"f9\":\"Secret\",\"f10\":\"haha\",\"f11\":\"\",\"f12\":\"\",\"f13\":\"\",\"f14\":\"\",\"f15\":\"\",\"f16\":\"\",\"f17\":\"\",\"f18\":\"\",\"f19\":\"\",\"f20\":\"\",\"f21\":\"\",\"f22\":\"\",\"f23\":\"\",\"f24\":\"\",\"f25\":\"1\",\"f33\":\"1\",\"f34\":\"\",\"f35\":\"1\",\"f36\":\"\",\"f37\":\"\",\"f38\":\"1\",\"f39\":\"\",\"f40\":\"\",\"f41\":\"1\",\"f42\":\"\",\"f43\":\"\",\"f44\":\"1\",\"f45\":\"\",\"f46\":\"\",\"f47\":\"\",\"f48\":\"\",\"f49\":\"1\",\"f50\":\"\",\"f51\":\"\",\"f52\":\"1\",\"f53\":\"\",\"f54\":\"\",\"f55\":\"\",\"f56\":\"1\",\"f57\":\"\",\"f58\":\"\",\"f59\":\"1\",\"f60\":\"\",\"f61\":\"1\",\"f62\":\"\",\"f63\":\"\",\"f64\":\"\",\"f65\":\"1\",\"f66\":\"\",\"f67\":\"\",\"f68\":\"1\",\"f69\":\"\",\"f70\":\"\",\"f71\":\"1\",\"f72\":\"\",\"f73\":\"1\",\"f74\":\"\",\"f75\":\"1\",\"f76\":\"\",\"f77\":\"\",\"f78\":\"\",\"f79\":\"1\",\"f80\":\"\",\"f81\":\"\",\"f82\":\"\",\"f83\":\"\",\"f84\":\"\",\"f85\":\"1\",\"f86\":\"\",\"f87\":\"\",\"f88\":\"1\",\"f89\":\"1\",\"f90\":\"\",\"f91\":\"\",\"f92\":\"\",\"f93\":\"\",\"f94\":\"\",\"f95\":\"\",\"f96\":\"1\",\"f97\":\"\",\"f98\":\"1\",\"f99\":\"\",\"f100\":\"\",\"f101\":\"1\",\"f102\":\"\",\"f103\":\"\",\"f104\":\"1\",\"f105\":\"\",\"f106\":\"1\"}', '2026-10-28 23:13:58', '2026-11-14 04:15:57');

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_nonformal_training`
--

CREATE TABLE `prior_learning_nonformal_training` (
  `training_id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `training_program_title` varchar(255) NOT NULL,
  `certificate_obtained` varchar(255) DEFAULT NULL,
  `attendance_start_date` date DEFAULT NULL,
  `attendance_end_date` date DEFAULT NULL,
  `attendance_dates_as_written` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_panels`
--

CREATE TABLE `prior_learning_panels` (
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `round_no` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `minimum_votes` tinyint(3) UNSIGNED NOT NULL DEFAULT 2,
  `meeting_on` datetime DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_panel_members`
--

CREATE TABLE `prior_learning_panel_members` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `assessor_id` bigint(20) UNSIGNED NOT NULL,
  `member_type` enum('internal','external') NOT NULL,
  `appointed_by` bigint(20) UNSIGNED NOT NULL,
  `appointed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_panel_votes`
--

CREATE TABLE `prior_learning_panel_votes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `assessor_id` bigint(20) UNSIGNED NOT NULL,
  `round_no` int(10) UNSIGNED NOT NULL,
  `recommendation` enum('endorse','revise','not_endorse') NOT NULL,
  `findings` text NOT NULL,
  `conflict_checked` tinyint(1) NOT NULL DEFAULT 0,
  `signed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_program_preferences`
--

CREATE TABLE `prior_learning_program_preferences` (
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `priority_number` tinyint(3) UNSIGNED NOT NULL,
  `program_id` int(10) UNSIGNED DEFAULT NULL,
  `program_text_snapshot` varchar(180) DEFAULT NULL,
  `recorded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- Dumping data for table `prior_learning_program_preferences`
--

INSERT INTO `prior_learning_program_preferences` (`application_id`, `priority_number`, `program_id`, `program_text_snapshot`, `recorded_at`) VALUES
(1, 1, 1, 'BSIT', '2026-11-14 04:16:02');

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_registrar_clearances`
--

CREATE TABLE `prior_learning_registrar_clearances` (
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `credential_reference` varchar(90) NOT NULL,
  `graduation_on` date NOT NULL,
  `note` varchar(500) NOT NULL,
  `cleared_by` bigint(20) UNSIGNED NOT NULL,
  `cleared_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_screenings`
--

CREATE TABLE `prior_learning_screenings` (
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `decision` enum('eligible','needs_revision','ineligible') NOT NULL,
  `education_verified` tinyint(1) NOT NULL DEFAULT 0,
  `citizenship_verified` tinyint(1) NOT NULL DEFAULT 0,
  `second_degree_rule_checked` tinyint(1) NOT NULL DEFAULT 0,
  `work_relevance_verified` tinyint(1) NOT NULL DEFAULT 0,
  `notes` text NOT NULL,
  `reviewed_by` bigint(20) UNSIGNED NOT NULL,
  `reviewed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `age_requirement_checked` tinyint(1) NOT NULL DEFAULT 0,
  `secondary_education_or_pept_verified` tinyint(1) NOT NULL DEFAULT 0,
  `related_employment_years_verified` decimal(5,2) DEFAULT NULL,
  `work_experience_requirement_checked` tinyint(1) NOT NULL DEFAULT 0,
  `proficiency_evidence_verified` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prior_learning_work_references`
--

CREATE TABLE `prior_learning_work_references` (
  `reference_id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `employment_record_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reference_name` varchar(180) NOT NULL,
  `relationship_or_designation` varchar(180) DEFAULT NULL,
  `contact_information` varchar(190) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `privacy_acknowledgements`
--

CREATE TABLE `privacy_acknowledgements` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `notice_version` varchar(50) NOT NULL,
  `acknowledged_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `privacy_acknowledgements`
--

INSERT INTO `privacy_acknowledgements` (`user_id`, `notice_version`, `acknowledged_at`) VALUES
(100005, 'applicant-2026-10', '2026-11-10 20:25:28'),
(100006, 'applicant-2026-10', '2026-11-10 20:28:43'),
(100007, 'applicant-2026-10', '2026-11-10 20:30:54');

-- --------------------------------------------------------

--
-- Table structure for table `programs`
--

CREATE TABLE `programs` (
  `program_id` int(10) UNSIGNED NOT NULL,
  `program_code` varchar(20) NOT NULL,
  `program_name` varchar(150) NOT NULL,
  `department_id` int(10) UNSIGNED DEFAULT NULL,
  `authority_to_operate` varchar(150) DEFAULT NULL,
  `authority_reference` varchar(120) DEFAULT NULL,
  `date_approved` date DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `program_uid` varchar(40) DEFAULT NULL,
  `education_level` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `programs`
--

INSERT INTO `programs` (`program_id`, `program_code`, `program_name`, `department_id`, `authority_to_operate`, `authority_reference`, `date_approved`, `status`, `created_at`, `program_uid`, `education_level`) VALUES
(1, 'BSIT', 'BS Information Technology', 1, NULL, NULL, NULL, 'Active', '2026-11-12 06:47:58', NULL, NULL),
(2, 'BSBA', 'BS Business Administration', 2, NULL, NULL, NULL, 'Active', '2026-11-12 06:47:58', NULL, NULL),
(3, 'BSED', 'BS Secondary Education', 3, NULL, NULL, NULL, 'Active', '2026-11-12 06:47:58', NULL, NULL),
(4, 'BEED', 'BS Elementary Education', 3, NULL, NULL, NULL, 'Active', '2026-11-12 06:47:58', NULL, NULL),
(5, 'BSCRIM', 'BS Criminology', 4, NULL, NULL, NULL, 'Active', '2026-11-12 06:47:58', NULL, NULL),
(6, 'OTHER', 'Other Programs', 5, NULL, NULL, NULL, 'Active', '2026-11-12 06:47:58', NULL, NULL),
(7, 'GAS', 'General Academic Strand', 5, NULL, NULL, NULL, 'Active', '2026-11-14 04:17:10', NULL, 'Senior High');

-- --------------------------------------------------------

--
-- Table structure for table `program_offerings`
--

CREATE TABLE `program_offerings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(30) NOT NULL,
  `degree_name` varchar(180) NOT NULL,
  `authorization_reference` varchar(180) NOT NULL,
  `valid_from` date NOT NULL,
  `valid_until` date NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `configured_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `program_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `program_representatives`
--

CREATE TABLE `program_representatives` (
  `course_id` int(11) NOT NULL,
  `rep_id` int(11) NOT NULL,
  `assigned_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `program_subjects`
--

CREATE TABLE `program_subjects` (
  `program_subject_id` bigint(20) UNSIGNED NOT NULL,
  `program_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL,
  `curriculum_version` varchar(30) NOT NULL DEFAULT 'default',
  `program_subject_code` varchar(30) NOT NULL,
  `year_level` tinyint(3) UNSIGNED DEFAULT NULL,
  `semester` enum('1st','2nd','Summer') DEFAULT NULL,
  `units_override` decimal(4,1) DEFAULT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT 1,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `program_subjects`
--

INSERT INTO `program_subjects` (`program_subject_id`, `program_id`, `subject_id`, `curriculum_version`, `program_subject_code`, `year_level`, `semester`, `units_override`, `is_required`, `status`, `created_at`) VALUES
(1, 1, 1, 'default', 'IT101', NULL, NULL, NULL, 1, 'Active', '2026-11-14 04:16:00'),
(2, 1, 2, 'default', 'IT102', NULL, NULL, NULL, 1, 'Active', '2026-11-14 04:16:00'),
(3, 1, 3, 'default', 'GE101', NULL, NULL, NULL, 1, 'Active', '2026-11-14 04:16:00'),
(4, 3, 3, 'default', 'GE101', NULL, NULL, NULL, 1, 'Active', '2026-11-14 04:16:00'),
(5, 2, 3, 'default', 'GE101', NULL, NULL, NULL, 1, 'Active', '2026-11-14 04:16:00'),
(6, 2, 4, 'default', 'BA101', NULL, NULL, NULL, 1, 'Active', '2026-11-14 04:16:00'),
(7, 3, 5, 'default', 'ED101', NULL, NULL, NULL, 1, 'Active', '2026-11-14 04:16:00'),
(8, 4, 6, 'default', 'ED102', NULL, NULL, NULL, 1, 'Active', '2026-11-14 04:16:00'),
(9, 5, 7, 'default', 'CR101', NULL, NULL, NULL, 1, 'Active', '2026-11-14 04:16:00');

-- --------------------------------------------------------

--
-- Table structure for table `quizzes`
--

CREATE TABLE `quizzes` (
  `id` char(36) NOT NULL,
  `class_id` varchar(40) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `opens_at` datetime DEFAULT NULL,
  `closes_at` datetime DEFAULT NULL,
  `time_limit_minutes` int(11) DEFAULT NULL,
  `status` enum('draft','published','closed') NOT NULL DEFAULT 'draft',
  `created_by` varchar(40) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quiz_answer_keys`
--

CREATE TABLE `quiz_answer_keys` (
  `question_id` char(36) NOT NULL,
  `correct_answer` text NOT NULL,
  `case_sensitive` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quiz_attempts`
--

CREATE TABLE `quiz_attempts` (
  `id` char(36) NOT NULL,
  `quiz_id` char(36) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `answers` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`answers`)),
  `score` decimal(10,2) DEFAULT NULL,
  `max_score` decimal(10,2) DEFAULT NULL,
  `status` enum('in_progress','submitted') NOT NULL DEFAULT 'submitted',
  `started_at` datetime NOT NULL DEFAULT current_timestamp(),
  `submitted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quiz_questions`
--

CREATE TABLE `quiz_questions` (
  `id` char(36) NOT NULL,
  `quiz_id` char(36) NOT NULL,
  `prompt` text NOT NULL,
  `question_type` enum('multiple_choice','true_false','short_answer') NOT NULL,
  `options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`options`)),
  `points` decimal(10,2) NOT NULL DEFAULT 1.00,
  `position` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `readmission_applications`
--

CREATE TABLE `readmission_applications` (
  `id` varchar(40) NOT NULL,
  `seq` bigint(20) NOT NULL,
  `reference_no` varchar(30) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `program_id` int(10) UNSIGNED DEFAULT NULL,
  `student_number` varchar(40) NOT NULL DEFAULT '',
  `department` varchar(150) NOT NULL DEFAULT '',
  `previous_year_level` varchar(40) NOT NULL DEFAULT '',
  `last_term` varchar(20) NOT NULL DEFAULT '',
  `last_academic_year` varchar(20) NOT NULL DEFAULT '',
  `reason_leaving` varchar(2000) NOT NULL DEFAULT '',
  `reason_returning` varchar(2000) NOT NULL DEFAULT '',
  `intended_term` varchar(20) NOT NULL DEFAULT '',
  `intended_academic_year` varchar(20) NOT NULL DEFAULT '',
  `status` enum('Draft','Submitted','Incomplete','Under Review','Approved','Denied','Withdrawn') NOT NULL DEFAULT 'Draft',
  `assigned_evaluator_id` int(10) UNSIGNED DEFAULT NULL,
  `requirements_status` varchar(60) NOT NULL DEFAULT 'Not submitted',
  `eligibility_assessment` varchar(100) NOT NULL DEFAULT '',
  `evaluator_remarks` varchar(2000) NOT NULL DEFAULT '',
  `conditions` varchar(2000) NOT NULL DEFAULT '',
  `submitted_at` varchar(30) DEFAULT NULL,
  `created_at` varchar(30) NOT NULL,
  `updated_at` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `readmission_application_history`
--

CREATE TABLE `readmission_application_history` (
  `id` varchar(40) NOT NULL,
  `seq` bigint(20) NOT NULL,
  `application_id` varchar(40) NOT NULL,
  `action` varchar(100) NOT NULL,
  `actor` varchar(120) NOT NULL,
  `actor_role` varchar(40) NOT NULL,
  `note` varchar(2000) NOT NULL DEFAULT '',
  `created_at` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `readmission_documents`
--

CREATE TABLE `readmission_documents` (
  `id` varchar(40) NOT NULL,
  `seq` bigint(20) NOT NULL,
  `application_id` varchar(40) NOT NULL,
  `requirement_id` int(11) DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT 0,
  `file_name` varchar(200) NOT NULL DEFAULT '',
  `file_size` int(11) NOT NULL DEFAULT 0,
  `file_type` varchar(60) NOT NULL DEFAULT '',
  `stored_name` varchar(80) DEFAULT NULL,
  `status` enum('Missing','Uploaded','Verified','Correction Required') NOT NULL DEFAULT 'Missing',
  `note` varchar(255) NOT NULL DEFAULT '',
  `uploaded_at` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `readmission_requirements`
--

CREATE TABLE `readmission_requirements` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `readmission_requirements`
--

INSERT INTO `readmission_requirements` (`id`, `name`, `is_required`, `active`) VALUES
(1, 'Readmission Request Letter', 1, 1),
(2, 'Previous Student ID', 1, 1),
(3, 'Academic Record or Transcript', 0, 1),
(4, 'Clearance Document', 0, 1),
(5, 'Other Supporting Document', 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `repair_updates`
--

CREATE TABLE `repair_updates` (
  `update_id` int(10) UNSIGNED NOT NULL,
  `request_id` int(10) UNSIGNED NOT NULL,
  `updated_by_employee_id` varchar(64) NOT NULL,
  `update_type` varchar(30) NOT NULL,
  `remarks` text NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `report_exports`
--

CREATE TABLE `report_exports` (
  `report_id` bigint(20) UNSIGNED NOT NULL,
  `generated_by` int(10) UNSIGNED DEFAULT NULL,
  `report_name` varchar(150) NOT NULL,
  `report_format` enum('PDF','Excel','CSV') NOT NULL,
  `filters_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`filters_json`)),
  `record_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `file_path` varchar(255) DEFAULT NULL,
  `generated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `report_exports`
--

INSERT INTO `report_exports` (`report_id`, `generated_by`, `report_name`, `report_format`, `filters_json`, `record_count`, `file_path`, `generated_at`) VALUES
(1, 1, 'Enrollment List Report', 'PDF', '{\"academic_year\":\"2026-2027\",\"semester\":\"\",\"program_id\":\"\",\"block_id\":\"\",\"subject_id\":\"\",\"year_level\":\"\",\"enrollment_status\":\"\"}', 4, NULL, '2026-11-12 09:38:31');

-- --------------------------------------------------------

--
-- Table structure for table `reservations`
--

CREATE TABLE `reservations` (
  `id` varchar(50) NOT NULL,
  `book_id` varchar(50) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reservations`
--

INSERT INTO `reservations` (`id`, `book_id`, `student_id`, `status`, `created_at`) VALUES
('RES-713037', 'BK-00101', 1, 'pending', '2026-11-15 08:18:35'),
('RES-789278', 'BK-00110', 1, 'pending', '2026-11-15 08:19:51');

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `room_id` int(10) UNSIGNED NOT NULL,
  `room_code` varchar(30) NOT NULL,
  `maintenance_location_id` int(10) UNSIGNED DEFAULT NULL,
  `building_description` varchar(80) DEFAULT NULL COMMENT 'Used if no maintenance location record is linked',
  `building` varchar(80) NOT NULL DEFAULT 'Academic Building',
  `room_type` enum('Lecture','Laboratory','AVR','Open Area') NOT NULL DEFAULT 'Lecture',
  `capacity` smallint(5) UNSIGNED NOT NULL DEFAULT 40,
  `max_concurrent_sections` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `weekly_hours_used` decimal(4,1) NOT NULL DEFAULT 0.0,
  `occupancy_status` enum('Available','Occupied','Maintenance') NOT NULL DEFAULT 'Available',
  `operational_status` enum('Active','Maintenance','Inactive') NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`room_id`, `room_code`, `maintenance_location_id`, `building_description`, `building`, `room_type`, `capacity`, `max_concurrent_sections`, `weekly_hours_used`, `occupancy_status`, `operational_status`) VALUES
(1, 'ComLab 1', 101, 'Ground Floor • Academic Building', 'Academic Building', 'Laboratory', 40, 1, 0.0, 'Available', 'Active'),
(2, 'ComLab 2', 102, 'Ground Floor • Academic Building', 'Academic Building', 'Laboratory', 40, 1, 0.0, 'Available', 'Active'),
(3, 'ComLab 3', 103, 'Ground Floor • Academic Building', 'Academic Building', 'Laboratory', 40, 1, 0.0, 'Available', 'Active'),
(4, 'Room 201', 104, '2nd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(5, 'Room 202', 105, '2nd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(6, 'Room 203', 106, '2nd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(7, 'Room 204', 107, '2nd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(8, 'Room 205', 108, '2nd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(9, 'Room 206', 109, '2nd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(10, 'Room 207', 110, '2nd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(11, 'Room 208', 111, '2nd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(12, 'Room 3SR', 112, '3rd Floor • Academic Building', 'Academic Building', 'Lecture', 45, 1, 0.0, 'Available', 'Active'),
(13, 'Room 301', 113, '3rd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(14, 'Room 302', 114, '3rd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(15, 'Room 303', 115, '3rd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(16, 'Room 304', 116, '3rd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(17, 'Room 305', 117, '3rd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(18, 'Room 306', 118, '3rd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(19, 'Room 307', 119, '3rd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(20, 'Room 308', 120, '3rd Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(21, 'Room 401', 121, '4th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(22, 'Room 402', 122, '4th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(23, 'Room 403', 123, '4th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(24, 'Room 404', 124, '4th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(25, 'Room 405', 125, '4th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(26, 'Room 406', 126, '4th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(27, 'Room 407', 127, '4th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(28, 'Room 408', 128, '4th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(29, 'Room 501', 129, '5th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(30, 'Room 502', 130, '5th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(31, 'Room 503', 131, '5th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(32, 'Room 504', 132, '5th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(33, 'Room 505', 133, '5th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(34, 'Room 506', 134, '5th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(35, 'Room 507', 135, '5th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(36, 'Room 508', 136, '5th Floor • Academic Building', 'Academic Building', 'Lecture', 50, 1, 0.0, 'Available', 'Active'),
(37, 'Room 5SR', 137, '5th Floor • Academic Building', 'Academic Building', 'Lecture', 45, 1, 0.0, 'Available', 'Active'),
(38, 'PE Room (6th Floor)', 138, '6th Floor • Academic Building', 'Academic Building', 'Open Area', 240, 6, 0.0, 'Available', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `schedule_sync_queue`
--

CREATE TABLE `schedule_sync_queue` (
  `queue_id` bigint(20) UNSIGNED NOT NULL,
  `operation_type` enum('INSERT','UPDATE','DELETE') NOT NULL DEFAULT 'INSERT',
  `target_table` varchar(60) NOT NULL DEFAULT 'sch_class_meetings',
  `payload_json` mediumtext NOT NULL,
  `queued_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `is_synced` tinyint(1) NOT NULL DEFAULT 0,
  `queued_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `synced_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `schema_migrations`
--

CREATE TABLE `schema_migrations` (
  `migration_id` bigint(20) UNSIGNED NOT NULL,
  `module_code` varchar(40) NOT NULL,
  `migration_name` varchar(200) NOT NULL,
  `batch` int(11) NOT NULL DEFAULT 1,
  `applied_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `schema_migrations`
--

INSERT INTO `schema_migrations` (`migration_id`, `module_code`, `migration_name`, `batch`, `applied_at`) VALUES
(1, 'readmission', '2026_11_readmission_module_v1', 1, '2026-11-12 09:01:12'),
(6, 'scheduling', '2026_11_scheduling_reference_data_v1', 1, '2026-11-14 07:56:40'),
(7, 'attendance', '2026_11_attendance_onecampus_v1', 1, '2026-11-14 13:21:19');

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_appeals`
--

CREATE TABLE `scholarship_appeals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `appeal_no` varchar(40) NOT NULL,
  `scholarship_award_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `award_status_version` int(10) UNSIGNED NOT NULL,
  `award_status` varchar(30) NOT NULL,
  `status_reason` text DEFAULT NULL,
  `statement` text NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'submitted',
  `pending_slot` tinyint(3) UNSIGNED DEFAULT 1,
  `decision_reason` text DEFAULT NULL,
  `decided_by` int(10) UNSIGNED DEFAULT NULL,
  `decided_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_applications`
--

CREATE TABLE `scholarship_applications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_no` varchar(30) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `scholarship_program_id` bigint(20) UNSIGNED NOT NULL,
  `assigned_to` int(10) UNSIGNED DEFAULT NULL,
  `academic_year` varchar(20) NOT NULL DEFAULT '2026-2027',
  `status` varchar(40) NOT NULL DEFAULT 'draft',
  `enrollment_status` varchar(30) DEFAULT NULL,
  `statement` text DEFAULT NULL,
  `form_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`form_data`)),
  `guardian_name` varchar(200) DEFAULT NULL,
  `guardian_occupation` varchar(150) DEFAULT NULL,
  `household_size` smallint(5) UNSIGNED DEFAULT NULL,
  `monthly_household_income` decimal(12,2) DEFAULT NULL,
  `submitted_at` timestamp NULL DEFAULT NULL,
  `decided_at` timestamp NULL DEFAULT NULL,
  `decided_by` int(10) UNSIGNED DEFAULT NULL,
  `decision_remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `last_saved_step` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `declaration_accepted_at` timestamp NULL DEFAULT NULL,
  `form_version` varchar(40) DEFAULT NULL,
  `adfc_form` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`adfc_form`)),
  `form_review` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`form_review`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_application_evaluations`
--

CREATE TABLE `scholarship_application_evaluations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `scholarship_application_id` bigint(20) UNSIGNED NOT NULL,
  `evaluator_id` int(10) UNSIGNED NOT NULL,
  `score` tinyint(3) UNSIGNED DEFAULT NULL,
  `recommendation` varchar(40) NOT NULL DEFAULT 'pending',
  `evaluation_notes` text DEFAULT NULL,
  `evaluated_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_awards`
--

CREATE TABLE `scholarship_awards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `award_no` varchar(30) NOT NULL,
  `scholarship_application_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `scholarship_program_id` bigint(20) UNSIGNED NOT NULL,
  `benefits` text DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `recipient_status` varchar(30) NOT NULL DEFAULT 'active',
  `remarks` text DEFAULT NULL,
  `awarded_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status_reason` text DEFAULT NULL,
  `status_changed_at` timestamp NULL DEFAULT NULL,
  `status_version` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_cache`
--

CREATE TABLE `scholarship_cache` (
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  `key` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_cache_locks`
--

CREATE TABLE `scholarship_cache_locks` (
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  `key` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_documents`
--

CREATE TABLE `scholarship_documents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `scholarship_application_id` bigint(20) UNSIGNED NOT NULL,
  `scholarship_requirement_id` bigint(20) UNSIGNED DEFAULT NULL,
  `document_name` varchar(200) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_type` varchar(20) DEFAULT NULL,
  `file_size` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `verification_status` varchar(30) NOT NULL DEFAULT 'pending',
  `verification_notes` text DEFAULT NULL,
  `verified_by` int(10) UNSIGNED DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `storage_disk` varchar(20) NOT NULL DEFAULT 'local',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `original_filename` varchar(255) DEFAULT NULL,
  `document_category` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_document_reviews`
--

CREATE TABLE `scholarship_document_reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_document_id` bigint(20) UNSIGNED NOT NULL,
  `reviewed_by` int(10) UNSIGNED NOT NULL,
  `status` varchar(30) NOT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_eligibility_results`
--

CREATE TABLE `scholarship_eligibility_results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `scholarship_application_id` bigint(20) UNSIGNED NOT NULL,
  `checked_by` int(10) UNSIGNED DEFAULT NULL,
  `result` varchar(30) NOT NULL DEFAULT 'manual_review',
  `reasons` text DEFAULT NULL,
  `checked_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_eligibility_rules`
--

CREATE TABLE `scholarship_eligibility_rules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `scholarship_program_id` bigint(20) UNSIGNED NOT NULL,
  `rule_key` varchar(60) NOT NULL,
  `rule_label` varchar(200) NOT NULL,
  `rule_type` varchar(30) NOT NULL DEFAULT 'text',
  `operator` varchar(20) NOT NULL DEFAULT '=',
  `rule_value` text NOT NULL,
  `failure_mode` varchar(20) NOT NULL DEFAULT 'manual_review',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_failed_jobs`
--

CREATE TABLE `scholarship_failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_household_profiles`
--

CREATE TABLE `scholarship_household_profiles` (
  `student_id` int(10) UNSIGNED NOT NULL,
  `household_size` smallint(5) UNSIGNED DEFAULT NULL,
  `monthly_household_income` decimal(12,2) DEFAULT NULL,
  `last_verified_at` datetime DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_jobs`
--

CREATE TABLE `scholarship_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_job_batches`
--

CREATE TABLE `scholarship_job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_programs`
--

CREATE TABLE `scholarship_programs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(30) NOT NULL COMMENT 'Scholarship ID',
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(100) NOT NULL DEFAULT 'General',
  `benefits` text DEFAULT NULL,
  `eligibility_criteria` text DEFAULT NULL,
  `application_template` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`application_template`)),
  `renewal_template` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`renewal_template`)),
  `opening_date` date DEFAULT NULL,
  `deadline` date DEFAULT NULL,
  `slots` int(10) UNSIGNED DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'draft',
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_renewal_applications`
--

CREATE TABLE `scholarship_renewal_applications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `renewal_no` varchar(30) NOT NULL,
  `scholarship_award_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `statement` text DEFAULT NULL,
  `form_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`form_data`)),
  `status` varchar(30) NOT NULL DEFAULT 'draft',
  `remarks` text DEFAULT NULL,
  `decided_by` int(10) UNSIGNED DEFAULT NULL,
  `decided_at` timestamp NULL DEFAULT NULL,
  `submitted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_requirements`
--

CREATE TABLE `scholarship_requirements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `scholarship_program_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT 1,
  `allowed_types` varchar(100) NOT NULL DEFAULT 'pdf,jpg,jpeg,png',
  `max_size_kb` int(10) UNSIGNED NOT NULL DEFAULT 5120,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholarship_status_history`
--

CREATE TABLE `scholarship_status_history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `scholarship_application_id` bigint(20) UNSIGNED NOT NULL,
  `from_status` varchar(40) DEFAULT NULL,
  `to_status` varchar(40) NOT NULL,
  `changed_by` int(10) UNSIGNED DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_announcements`
-- (See below for the actual view)
--
CREATE TABLE `scholar_announcements` (
`id` bigint(20) unsigned
,`module_code` varchar(40)
,`title` varchar(255)
,`content` longtext
,`audience` varchar(120)
,`is_published` tinyint(1)
,`published_at` datetime
,`expires_at` datetime
,`created_by` int(10) unsigned
,`created_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_application_documents`
-- (See below for the actual view)
--
CREATE TABLE `scholar_application_documents` (
`id` bigint(20) unsigned
,`scholarship_application_id` bigint(20) unsigned
,`scholarship_requirement_id` bigint(20) unsigned
,`document_name` varchar(200)
,`file_path` varchar(500)
,`file_type` varchar(20)
,`file_size` bigint(20) unsigned
,`verification_status` varchar(30)
,`verification_notes` text
,`verified_by` int(10) unsigned
,`verified_at` timestamp
,`created_at` timestamp
,`updated_at` timestamp
,`storage_disk` varchar(20)
,`deleted_at` timestamp
,`original_filename` varchar(255)
,`document_category` varchar(40)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_application_evaluations`
-- (See below for the actual view)
--
CREATE TABLE `scholar_application_evaluations` (
`id` bigint(20) unsigned
,`scholarship_application_id` bigint(20) unsigned
,`evaluator_id` int(10) unsigned
,`score` tinyint(3) unsigned
,`recommendation` varchar(40)
,`evaluation_notes` text
,`evaluated_at` timestamp
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_application_status_histories`
-- (See below for the actual view)
--
CREATE TABLE `scholar_application_status_histories` (
`id` bigint(20) unsigned
,`scholarship_application_id` bigint(20) unsigned
,`from_status` varchar(40)
,`to_status` varchar(40)
,`changed_by` int(10) unsigned
,`remarks` text
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_audit_logs`
-- (See below for the actual view)
--
CREATE TABLE `scholar_audit_logs` (
`id` bigint(20) unsigned
,`module_code` varchar(40)
,`user_id` int(10) unsigned
,`action` varchar(60)
,`auditable_type` varchar(60)
,`auditable_id` int(10) unsigned
,`description` varchar(255)
,`old_values` longtext
,`new_values` longtext
,`ip_address` varchar(45)
,`details_json` longtext
,`user_agent` longtext
,`created_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_cache`
-- (See below for the actual view)
--
CREATE TABLE `scholar_cache` (
`value` mediumtext
,`expiration` int(11)
,`key` varchar(255)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_cache_locks`
-- (See below for the actual view)
--
CREATE TABLE `scholar_cache_locks` (
`owner` varchar(255)
,`expiration` int(11)
,`key` varchar(255)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_document_reviews`
-- (See below for the actual view)
--
CREATE TABLE `scholar_document_reviews` (
`id` bigint(20) unsigned
,`application_document_id` bigint(20) unsigned
,`reviewed_by` int(10) unsigned
,`status` varchar(30)
,`remarks` text
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_eligibility_results`
-- (See below for the actual view)
--
CREATE TABLE `scholar_eligibility_results` (
`id` bigint(20) unsigned
,`scholarship_application_id` bigint(20) unsigned
,`checked_by` int(10) unsigned
,`result` varchar(30)
,`reasons` text
,`checked_at` timestamp
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_eligibility_rules`
-- (See below for the actual view)
--
CREATE TABLE `scholar_eligibility_rules` (
`id` bigint(20) unsigned
,`scholarship_program_id` bigint(20) unsigned
,`rule_key` varchar(60)
,`rule_label` varchar(200)
,`rule_type` varchar(30)
,`operator` varchar(20)
,`rule_value` text
,`failure_mode` varchar(20)
,`is_active` tinyint(1)
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_failed_jobs`
-- (See below for the actual view)
--
CREATE TABLE `scholar_failed_jobs` (
`id` bigint(20) unsigned
,`uuid` varchar(255)
,`connection` text
,`queue` text
,`payload` longtext
,`exception` longtext
,`failed_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_household_profiles`
-- (See below for the actual view)
--
CREATE TABLE `scholar_household_profiles` (
`student_id` int(10) unsigned
,`household_size` smallint(5) unsigned
,`monthly_household_income` decimal(12,2)
,`last_verified_at` datetime
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_jobs`
-- (See below for the actual view)
--
CREATE TABLE `scholar_jobs` (
`id` bigint(20) unsigned
,`queue` varchar(255)
,`payload` longtext
,`attempts` tinyint(3) unsigned
,`reserved_at` int(10) unsigned
,`available_at` int(10) unsigned
,`created_at` int(10) unsigned
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_job_batches`
-- (See below for the actual view)
--
CREATE TABLE `scholar_job_batches` (
`id` varchar(255)
,`name` varchar(255)
,`total_jobs` int(11)
,`pending_jobs` int(11)
,`failed_jobs` int(11)
,`failed_job_ids` longtext
,`options` mediumtext
,`cancelled_at` int(11)
,`created_at` int(11)
,`finished_at` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_notifications`
-- (See below for the actual view)
--
CREATE TABLE `scholar_notifications` (
`id` bigint(20) unsigned
,`module_code` varchar(40)
,`user_id` int(10) unsigned
,`title` varchar(200)
,`message` text
,`link` varchar(255)
,`is_read` tinyint(1)
,`read_at` timestamp
,`created_at` timestamp
);

-- --------------------------------------------------------

--
-- Table structure for table `scholar_notification_reads`
--

CREATE TABLE `scholar_notification_reads` (
  `notification_id` bigint(20) UNSIGNED NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholar_password_reset_tokens`
--

CREATE TABLE `scholar_password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholar_personal_access_tokens`
--

CREATE TABLE `scholar_personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scholar_profile_details`
--

CREATE TABLE `scholar_profile_details` (
  `student_id` int(10) UNSIGNED NOT NULL,
  `course` varchar(150) DEFAULT NULL,
  `department` varchar(150) DEFAULT NULL,
  `year_level` varchar(30) DEFAULT NULL,
  `enrollment_status` varchar(30) DEFAULT NULL,
  `academic_year` varchar(20) DEFAULT NULL,
  `semester` varchar(30) DEFAULT NULL,
  `profile_completed` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_renewal_applications`
-- (See below for the actual view)
--
CREATE TABLE `scholar_renewal_applications` (
`id` bigint(20) unsigned
,`renewal_no` varchar(30)
,`scholarship_award_id` bigint(20) unsigned
,`user_id` int(10) unsigned
,`academic_year` varchar(20)
,`statement` text
,`form_data` longtext
,`status` varchar(30)
,`remarks` text
,`decided_by` int(10) unsigned
,`decided_at` timestamp
,`submitted_at` timestamp
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_scholarship_appeals`
-- (See below for the actual view)
--
CREATE TABLE `scholar_scholarship_appeals` (
`id` bigint(20) unsigned
,`appeal_no` varchar(40)
,`scholarship_award_id` bigint(20) unsigned
,`user_id` int(10) unsigned
,`award_status_version` int(10) unsigned
,`award_status` varchar(30)
,`status_reason` text
,`statement` text
,`status` varchar(30)
,`pending_slot` tinyint(3) unsigned
,`decision_reason` text
,`decided_by` int(10) unsigned
,`decided_at` timestamp
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_scholarship_applications`
-- (See below for the actual view)
--
CREATE TABLE `scholar_scholarship_applications` (
`id` bigint(20) unsigned
,`application_no` varchar(30)
,`user_id` int(10) unsigned
,`scholarship_program_id` bigint(20) unsigned
,`assigned_to` int(10) unsigned
,`academic_year` varchar(20)
,`status` varchar(40)
,`enrollment_status` varchar(30)
,`statement` text
,`form_data` longtext
,`guardian_name` varchar(200)
,`guardian_occupation` varchar(150)
,`household_size` smallint(5) unsigned
,`monthly_household_income` decimal(12,2)
,`submitted_at` timestamp
,`decided_at` timestamp
,`decided_by` int(10) unsigned
,`decision_remarks` text
,`created_at` timestamp
,`updated_at` timestamp
,`last_saved_step` tinyint(3) unsigned
,`declaration_accepted_at` timestamp
,`form_version` varchar(40)
,`adfc_form` longtext
,`form_review` longtext
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_scholarship_awards`
-- (See below for the actual view)
--
CREATE TABLE `scholar_scholarship_awards` (
`id` bigint(20) unsigned
,`award_no` varchar(30)
,`scholarship_application_id` bigint(20) unsigned
,`user_id` int(10) unsigned
,`scholarship_program_id` bigint(20) unsigned
,`benefits` text
,`start_date` date
,`end_date` date
,`recipient_status` varchar(30)
,`remarks` text
,`awarded_by` int(10) unsigned
,`created_at` timestamp
,`updated_at` timestamp
,`status_reason` text
,`status_changed_at` timestamp
,`status_version` int(10) unsigned
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_scholarship_programs`
-- (See below for the actual view)
--
CREATE TABLE `scholar_scholarship_programs` (
`id` bigint(20) unsigned
,`code` varchar(30)
,`name` varchar(200)
,`description` text
,`category` varchar(100)
,`benefits` text
,`eligibility_criteria` text
,`application_template` longtext
,`renewal_template` longtext
,`opening_date` date
,`deadline` date
,`slots` int(10) unsigned
,`status` varchar(20)
,`created_by` int(10) unsigned
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_scholarship_requirements`
-- (See below for the actual view)
--
CREATE TABLE `scholar_scholarship_requirements` (
`id` bigint(20) unsigned
,`scholarship_program_id` bigint(20) unsigned
,`name` varchar(200)
,`description` text
,`is_required` tinyint(1)
,`allowed_types` varchar(100)
,`max_size_kb` int(10) unsigned
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Table structure for table `scholar_sessions`
--

CREATE TABLE `scholar_sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_settings`
-- (See below for the actual view)
--
CREATE TABLE `scholar_settings` (
`id` bigint(20) unsigned
,`module_code` varchar(40)
,`key` varchar(150)
,`value` longtext
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_student_profiles`
-- (See below for the actual view)
--
CREATE TABLE `scholar_student_profiles` (
`id` int(10) unsigned
,`user_id` int(10) unsigned
,`student_id_no` varchar(30)
,`first_name` varchar(50)
,`middle_name` varchar(50)
,`last_name` varchar(50)
,`suffix` varchar(20)
,`date_of_birth` date
,`contact_number` varchar(20)
,`address` varchar(255)
,`emergency_contact_name` varchar(150)
,`emergency_contact_number` varchar(30)
,`course` varchar(150)
,`department` varchar(150)
,`year_level` varchar(30)
,`enrollment_status` varchar(30)
,`academic_year` varchar(20)
,`semester` varchar(30)
,`parent_guardian_name` varchar(150)
,`parent_guardian_occupation` varchar(100)
,`household_size` smallint(5) unsigned
,`monthly_household_income` decimal(12,2)
,`profile_completed` int(4)
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `scholar_users`
-- (See below for the actual view)
--
CREATE TABLE `scholar_users` (
`id` int(10) unsigned
,`name` varchar(190)
,`email` varchar(190)
,`password` varchar(255)
,`role` varchar(7)
,`status` varchar(8)
,`student_id` int(10) unsigned
,`email_verified_at` datetime
,`avatar_path` varchar(255)
,`remember_token` varchar(100)
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Table structure for table `scholar_user_preferences`
--

CREATE TABLE `scholar_user_preferences` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `remember_token` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `schools`
--

CREATE TABLE `schools` (
  `school_id` int(11) NOT NULL,
  `school_code` varchar(30) NOT NULL,
  `school_name` varchar(180) NOT NULL,
  `barangay_or_area` varchar(120) DEFAULT NULL,
  `city_municipality` varchar(100) DEFAULT NULL,
  `province` varchar(100) DEFAULT NULL,
  `region` varchar(100) DEFAULT NULL,
  `school_type` enum('PUBLIC','PRIVATE') NOT NULL DEFAULT 'PRIVATE',
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `security_alerts`
--

CREATE TABLE `security_alerts` (
  `alert_id` int(10) UNSIGNED NOT NULL,
  `visit_id` int(10) UNSIGNED DEFAULT NULL,
  `visitor_id` int(10) UNSIGNED NOT NULL,
  `flagged_by_user_id` int(10) UNSIGNED NOT NULL,
  `alert_type` enum('Restricted_Person','Overstay_Violation','Unauthorized_Checkpoint','Suspicious_Behavior') NOT NULL,
  `alert_severity` enum('Low','Medium','High','Critical') NOT NULL DEFAULT 'Medium',
  `description` text NOT NULL,
  `alert_status` enum('Open','Under_Investigation','Resolved','Dismissed') NOT NULL DEFAULT 'Open',
  `resolved_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `resolution_notes` text DEFAULT NULL,
  `resolved_timestamp` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shs_specializations`
--

CREATE TABLE `shs_specializations` (
  `specialization_id` int(11) NOT NULL,
  `strand_id` int(11) NOT NULL,
  `specialization_code` varchar(30) NOT NULL,
  `specialization_name` varchar(160) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shs_strands`
--

CREATE TABLE `shs_strands` (
  `strand_id` int(11) NOT NULL,
  `track_id` tinyint(4) NOT NULL,
  `program_id` int(10) UNSIGNED DEFAULT NULL,
  `strand_code` varchar(20) NOT NULL,
  `strand_name` varchar(150) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shs_tracks`
--

CREATE TABLE `shs_tracks` (
  `track_id` tinyint(4) NOT NULL,
  `track_code` varchar(20) NOT NULL,
  `track_name` varchar(100) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sports_matches`
--

CREATE TABLE `sports_matches` (
  `match_id` bigint(20) UNSIGNED NOT NULL,
  `event_id` int(10) UNSIGNED NOT NULL,
  `entry_a_id` int(10) UNSIGNED NOT NULL,
  `entry_b_id` int(10) UNSIGNED NOT NULL,
  `sport` enum('basketball','volleyball','other') NOT NULL,
  `sport_label` varchar(100) DEFAULT NULL,
  `score_a` int(10) UNSIGNED DEFAULT NULL,
  `score_b` int(10) UNSIGNED DEFAULT NULL,
  `period` varchar(100) DEFAULT NULL,
  `status` enum('scheduled','ongoing','completed') NOT NULL DEFAULT 'scheduled',
  `version` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_profiles`
--

CREATE TABLE `staff_profiles` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `admin_number` varchar(40) DEFAULT NULL,
  `admin_level` varchar(50) DEFAULT NULL,
  `job_title` varchar(120) DEFAULT NULL,
  `office` varchar(120) DEFAULT NULL,
  `department_id` int(10) UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff_profiles`
--

INSERT INTO `staff_profiles` (`user_id`, `admin_number`, `admin_level`, `job_title`, `office`, `department_id`, `is_active`, `updated_at`) VALUES
(300019, 'FES-DEMO-ADMIN', 'System Administrator', 'Faculty Evaluation Administrator', 'Computing Department', 1, 1, '2026-11-14 09:16:50'),
(300025, NULL, NULL, 'System Administrator', 'Campus Security Office', NULL, 1, '2026-11-14 12:22:08');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `student_id` int(10) UNSIGNED NOT NULL,
  `student_number` varchar(30) DEFAULT NULL,
  `student_type` varchar(25) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `middle_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) NOT NULL,
  `extension_name` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `birthdate` date DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `home_address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `student_uid` varchar(40) DEFAULT NULL,
  `lrn` varchar(40) DEFAULT NULL,
  `birth_place` varchar(150) DEFAULT NULL,
  `civil_status` varchar(40) DEFAULT NULL,
  `nationality` varchar(50) DEFAULT NULL,
  `education_level` enum('College','Senior High') DEFAULT NULL,
  `grade_level` varchar(15) DEFAULT NULL,
  `school_id` int(11) DEFAULT NULL,
  `strand_id` int(11) DEFAULT NULL,
  `specialization_id` int(11) DEFAULT NULL,
  `previous_school` varchar(180) DEFAULT NULL,
  `admission_date` date DEFAULT NULL,
  `record_status` enum('Active','Inactive','Graduated','Transferred') NOT NULL DEFAULT 'Active',
  `religion` varchar(100) DEFAULT NULL COMMENT 'Optional; from the school registration form',
  `birth_city_municipality` varchar(120) DEFAULT NULL,
  `birth_province` varchar(120) DEFAULT NULL,
  `home_house_number` varchar(80) DEFAULT NULL,
  `home_street_barangay` varchar(180) DEFAULT NULL,
  `home_city_municipality` varchar(120) DEFAULT NULL,
  `home_province` varchar(120) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`student_id`, `student_number`, `student_type`, `first_name`, `middle_name`, `last_name`, `extension_name`, `email`, `gender`, `birthdate`, `contact_number`, `home_address`, `created_at`, `updated_at`, `student_uid`, `lrn`, `birth_place`, `civil_status`, `nationality`, `education_level`, `grade_level`, `school_id`, `strand_id`, `specialization_id`, `previous_school`, `admission_date`, `record_status`, `religion`, `birth_city_municipality`, `birth_province`, `home_house_number`, `home_street_barangay`, `home_city_municipality`, `home_province`) VALUES
(1, '2026-0014', 'Incoming', 'Alex', NULL, 'Rivera', NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-12 06:47:58', '2026-11-12 06:47:58', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, '2026-0015', 'Continuing', 'Jamie', NULL, 'Santos', NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-12 06:47:58', '2026-11-12 06:47:58', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, '2026-0016', 'Continuing', 'Casey', NULL, 'Cruz', NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-12 06:47:58', '2026-11-12 06:47:58', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, '2026-0017', 'Incoming', 'Taylor', NULL, 'Reyes', NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-12 06:47:58', '2026-11-12 06:47:58', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(5, '2026-0018', 'Continuing', 'Morgan', NULL, 'Flores', NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-12 06:47:58', '2026-11-12 06:47:58', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(6, '2026-0019', 'Continuing', 'Jordan', NULL, 'Garcia', NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-12 06:47:58', '2026-11-12 06:47:58', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(7, '123', 'Unknown', 'John', NULL, 'Bryson', NULL, NULL, NULL, '2004-10-20', NULL, NULL, '2026-11-14 04:15:57', '2026-11-14 04:15:57', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, '1234', 'Unknown', 'SIR', NULL, 'RIVAS', NULL, NULL, NULL, '2004-03-05', '09756764341', NULL, '2026-11-14 04:15:57', '2026-11-14 04:15:57', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `student_billing_details`
--

CREATE TABLE `student_billing_details` (
  `student_id` int(10) UNSIGNED NOT NULL,
  `course_snapshot` varchar(60) DEFAULT NULL,
  `year_level_snapshot` tinyint(4) DEFAULT NULL,
  `school_year_snapshot` varchar(9) DEFAULT NULL,
  `semester_snapshot` varchar(12) DEFAULT NULL,
  `units_snapshot` smallint(6) DEFAULT NULL,
  `billing_status` varchar(12) NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_billing_details`
--

INSERT INTO `student_billing_details` (`student_id`, `course_snapshot`, `year_level_snapshot`, `school_year_snapshot`, `semester_snapshot`, `units_snapshot`, `billing_status`) VALUES
(1, 'BSIT', 1, '2026-2027', '1st Semester', 9, 'active'),
(2, 'BSBA', 2, '2026-2027', '1st Semester', 6, 'active'),
(3, 'BSED', 3, '2026-2027', '1st Semester', 6, 'active'),
(6, 'BSIT', 2, '2026-2027', '1st Semester', 6, 'active');

-- --------------------------------------------------------

--
-- Table structure for table `student_contacts`
--

CREATE TABLE `student_contacts` (
  `contact_id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `contact_role` enum('Guardian','Father','Mother','Emergency') NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `relationship` varchar(60) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `occupation` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `postal_address` varchar(300) DEFAULT NULL COMMENT 'Guardian address; other contact roles optional',
  `maiden_name` varchar(150) DEFAULT NULL COMMENT 'Used for Mother contact role on school registration form'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_devices`
--

CREATE TABLE `student_devices` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `device_hash` char(64) NOT NULL,
  `label` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `bound_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_device_change_requests`
--

CREATE TABLE `student_device_change_requests` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `new_device_hash` char(64) NOT NULL,
  `label` varchar(100) DEFAULT NULL,
  `reason` varchar(255) NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `decided_by` int(11) DEFAULT NULL,
  `decided_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_documents`
--

CREATE TABLE `student_documents` (
  `document_id` bigint(20) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `document_type` varchar(60) NOT NULL,
  `original_filename` varchar(180) NOT NULL,
  `mime_type` enum('application/pdf','image/jpeg','image/png') NOT NULL,
  `file_size` int(10) UNSIGNED NOT NULL,
  `file_blob` mediumblob NOT NULL,
  `uploaded_by` int(10) UNSIGNED DEFAULT NULL,
  `verification_status` enum('Pending','Verified','Needs Resubmission') NOT NULL DEFAULT 'Pending',
  `verified_by` int(10) UNSIGNED DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `verification_remarks` varchar(255) DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_first_enrollments`
--

CREATE TABLE `student_first_enrollments` (
  `student_id` int(10) UNSIGNED NOT NULL,
  `first_enrolled_on` date NOT NULL,
  `first_program_id` int(10) UNSIGNED NOT NULL,
  `first_period_id` int(10) UNSIGNED NOT NULL,
  `first_year_level` tinyint(3) UNSIGNED NOT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `recorded_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_id_cards`
--

CREATE TABLE `student_id_cards` (
  `CardId` int(11) NOT NULL,
  `PersonId` int(11) NOT NULL,
  `CardReference` varchar(100) NOT NULL,
  `Status` varchar(30) NOT NULL DEFAULT 'Draft',
  `GeneratedBy` int(10) UNSIGNED NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL DEFAULT utc_timestamp(6),
  `IsSample` tinyint(1) NOT NULL DEFAULT 0,
  `ValidUntil` date NOT NULL DEFAULT '2028-10-31',
  `VerifyToken` varchar(64) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `Snapshot` longtext DEFAULT NULL,
  `ValidFrom` date DEFAULT NULL,
  `DateIssued` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_id_cards`
--

INSERT INTO `student_id_cards` (`CardId`, `PersonId`, `CardReference`, `Status`, `GeneratedBy`, `UpdatedAt`, `IsSample`, `ValidUntil`, `VerifyToken`, `Snapshot`, `ValidFrom`, `DateIssued`) VALUES
(1, 2, 'ADFC-444A89E056F7', 'Draft', 1, '2026-11-12 10:12:00.163783', 0, '2026-11-12', '0885AC211AA39BDD61DD0237D30EAFB603BB446705A5828E', NULL, '2026-11-12', '2026-11-12');

-- --------------------------------------------------------

--
-- Table structure for table `student_school_history`
--

CREATE TABLE `student_school_history` (
  `school_history_id` bigint(20) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `school_name` varchar(180) NOT NULL,
  `school_address` varchar(300) DEFAULT NULL,
  `school_year` varchar(20) DEFAULT NULL,
  `semester` enum('1st','2nd','Summer') DEFAULT NULL,
  `is_last_attended` tinyint(1) NOT NULL DEFAULT 0,
  `recorded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_source_ids`
--

CREATE TABLE `student_source_ids` (
  `system_code` varchar(40) NOT NULL,
  `source_student_id` varchar(60) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_source_ids`
--

INSERT INTO `student_source_ids` (`system_code`, `source_student_id`, `student_id`) VALUES
('billing', '14', 1),
('billing', '13', 2),
('billing', '12', 3),
('billing', '11', 6),
('idcard', '1', 7),
('idcard', '2', 8);

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `subject_id` int(10) UNSIGNED NOT NULL,
  `program_id` int(10) UNSIGNED DEFAULT NULL,
  `subject_code` varchar(20) NOT NULL,
  `subject_title` varchar(150) NOT NULL,
  `units` decimal(4,1) NOT NULL DEFAULT 0.0,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `subject_uid` varchar(40) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`subject_id`, `program_id`, `subject_code`, `subject_title`, `units`, `status`, `created_at`, `subject_uid`, `description`) VALUES
(1, 1, 'IT101', 'Introduction to Computing', 3.0, 'Active', '2026-11-12 06:47:58', NULL, NULL),
(2, 1, 'IT102', 'Computer Programming 1', 3.0, 'Active', '2026-11-12 06:47:58', NULL, NULL),
(3, NULL, 'GE101', 'Purposive Communication', 3.0, 'Active', '2026-11-12 06:47:58', NULL, NULL),
(4, 2, 'BA101', 'Fundamentals of Accounting', 3.0, 'Active', '2026-11-12 06:47:58', NULL, NULL),
(5, 3, 'ED101', 'Foundations of Education', 3.0, 'Active', '2026-11-12 06:47:58', NULL, NULL),
(6, 4, 'ED102', 'Child and Adolescent Development', 3.0, 'Active', '2026-11-12 06:47:58', NULL, NULL),
(7, 5, 'CR101', 'Introduction to Criminology', 3.0, 'Active', '2026-11-12 06:47:58', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sync_outbox`
--

CREATE TABLE `sync_outbox` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `idempotency_key` char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `table_name` varchar(50) NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`payload`)),
  `sent` tinyint(1) NOT NULL DEFAULT 0,
  `attempts` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `sent_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sync_outbox`
--

INSERT INTO `sync_outbox` (`id`, `idempotency_key`, `table_name`, `payload`, `sent`, `attempts`, `created_at`, `sent_at`) VALUES
(1, '0bfc9c08-b65e-42d3-a924-0a045485ae62', 'tickets', '{\"id\":1,\"token\":\"qehVEgNS\",\"ticket_no\":\"C-001\",\"office_id\":2,\"transaction_id\":4,\"lane\":\"priority\",\"priority_type\":\"pwd\",\"lane_rank\":0,\"status\":\"waiting\",\"window_id\":null,\"service_date\":\"2026-11-14\",\"seq\":1,\"created_at\":\"2026-11-14 21:47:50\",\"called_at\":null,\"finished_at\":null,\"updated_at\":\"2026-11-14 21:47:50\"}', 0, 0, '2026-11-14 21:47:50', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `setting_id` bigint(20) UNSIGNED NOT NULL,
  `module_code` varchar(40) NOT NULL,
  `setting_key` varchar(150) NOT NULL,
  `setting_value` longtext DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`setting_id`, `module_code`, `setting_key`, `setting_value`, `updated_at`) VALUES
(1, 'readmission', 'max_file_mb', '3', '2026-11-12 09:01:12'),
(2, 'readmission', 'installed', '1', '2026-11-12 09:01:12'),
(11, 'billing', 'api_key', '9ee0f897768f357f584a3f2baec7061faf3f5834', '2026-11-14 04:15:58'),
(12, 'billing', 'auto_bill', '1', '2026-11-14 04:15:58'),
(14, 'billing', 'default_plan', 'installment', '2026-11-14 04:15:58'),
(15, 'billing', 'down_payment_percent', '30', '2026-11-14 04:15:58'),
(16, 'billing', 'late_fee_percent', '0', '2026-11-14 04:15:58'),
(17, 'billing', 'late_grace_days', '7', '2026-11-14 04:15:58'),
(18, 'eventtrack', 'checkin_opens_min_before', '15', '2026-11-14 04:15:58'),
(19, 'eventtrack', 'checkpoint_interval_min', '60', '2026-11-14 04:15:58'),
(20, 'eventtrack', 'checkpoint_window_min', '10', '2026-11-14 04:15:58'),
(21, 'eventtrack', 'consent_version', 'v1', '2026-11-14 04:15:58'),
(22, 'eventtrack', 'default_max_accuracy_m', '50', '2026-11-14 04:15:58'),
(23, 'eventtrack', 'default_tolerance_m', '20', '2026-11-14 04:15:58'),
(24, 'eventtrack', 'face_borderline', '0.55', '2026-11-14 04:15:58'),
(25, 'eventtrack', 'face_pass', '0.45', '2026-11-14 04:15:58'),
(26, 'eventtrack', 'last_tick_ts', '0', '2026-11-14 04:15:58'),
(27, 'eventtrack', 'last_trash_purge_ts', '0', '2026-11-14 04:15:58'),
(28, 'eventtrack', 'late_after_min', '15', '2026-11-14 04:15:58'),
(29, 'eventtrack', 'offline_grace_min', '5', '2026-11-14 04:15:58'),
(30, 'eventtrack', 'outside_grace_min', '5', '2026-11-14 04:15:58'),
(31, 'eventtrack', 'partial_presence_percent', '40', '2026-11-14 04:15:58'),
(32, 'eventtrack', 'required_presence_percent', '80', '2026-11-14 04:15:58'),
(33, 'eventtrack', 'retention_presence_days', '90', '2026-11-14 04:15:58'),
(34, 'eventtrack', 'retention_snapshot_days', '30', '2026-11-14 04:15:58'),
(35, 'eventtrack', 'snapshot_sample_percent', '10', '2026-11-14 04:15:58'),
(36, 'eventtrack', 'spotcheck_percent', '5', '2026-11-14 04:15:58'),
(37, 'eventtrack', 'trash_retention_days', '30', '2026-11-14 04:15:58'),
(49, 'gradekiosk', 'honors_cum', '1.75', '2026-11-14 04:15:58'),
(50, 'gradekiosk', 'honors_lowest', '2.50', '2026-11-14 04:15:58'),
(51, 'gradekiosk', 'honors_magna', '1.45', '2026-11-14 04:15:58'),
(52, 'gradekiosk', 'honors_summa', '1.20', '2026-11-14 04:15:58'),
(53, 'gradekiosk', 'idle_seconds', '60', '2026-11-14 04:15:58'),
(56, 'idcard', 'school_name', 'Asian Development Foundation College', '2026-11-14 04:15:58'),
(57, 'idcard', 'address', 'P. Burgos St., Tacloban City', '2026-11-14 04:15:58'),
(58, 'idcard', 'motto', 'Today, I am proud of ADFC. Tomorrow, ADFC will be proud of me.', '2026-11-14 04:15:58'),
(59, 'idcard', 'public_base_url', '', '2026-11-14 04:15:58'),
(60, 'idcard', 'president_name', '', '2026-11-14 04:15:58'),
(61, 'idcard', 'president_signature', '', '2026-11-14 04:15:58'),
(76, 'billing', 'grade_eval_fee', '300', '2026-11-14 05:02:47'),
(134, 'billing', 'auto_receive_at', '1794688062', '2026-11-14 20:27:44'),
(147, 'attendance', 'school.deviceSettings', '{\"mirror\":false,\"resolution\":\"480\"}', '2026-11-14 13:25:00'),
(148, 'queuesmart', 'alert_threshold', '3', '2026-11-14 13:42:01'),
(149, 'queuesmart', 'default_service_minutes', '5', '2026-11-14 13:42:01');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_audit_logs`
--

CREATE TABLE `tbl_audit_logs` (
  `audit_id` bigint(20) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `table_name` varchar(50) DEFAULT NULL,
  `record_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_audit_logs`
--

INSERT INTO `tbl_audit_logs` (`audit_id`, `user_id`, `action`, `table_name`, `record_id`, `ip_address`, `details`, `created_at`) VALUES
(1, 1, 'LOGIN', 'tbl_users', 1, '192.168.109.197', 'User \'2026-0016\' (Requester) signed in via OneCampus (student).', '2026-11-15 16:15:23'),
(2, 1, 'LOGOUT', 'tbl_users', 1, '192.168.109.197', 'User \'2026-0016\' logged out.', '2026-11-15 16:19:19');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_doctype_requirements`
--

CREATE TABLE `tbl_doctype_requirements` (
  `requirement_id` int(11) NOT NULL,
  `doctype_id` int(11) NOT NULL,
  `requirement_name` varchar(100) NOT NULL,
  `is_mandatory` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_doctype_requirements`
--

INSERT INTO `tbl_doctype_requirements` (`requirement_id`, `doctype_id`, `requirement_name`, `is_mandatory`) VALUES
(1, 1, 'Valid Student ID / Government-issued ID', 1),
(2, 1, 'Recent 2x2 ID Picture in formal attire (White Background)', 1),
(3, 1, 'Signed Student Clearance Form', 1),
(4, 1, 'Authorization Letter (if claimed by representative)', 0),
(5, 2, 'Valid Student ID', 1),
(6, 2, 'Current Semester Certificate of Registration (COR)', 1),
(7, 3, 'Valid Student ID', 1),
(8, 3, 'Guidance Clearance Form', 1),
(9, 4, 'Valid Student ID / Government ID', 1),
(10, 4, 'Complete College Department Clearances', 1),
(11, 4, 'Original Receipt of Account Settlement', 1),
(12, 5, 'Clear Photocopy of Original Diploma', 1),
(13, 5, 'Valid Government ID', 1),
(14, 6, 'Valid Student ID', 1),
(15, 6, 'Clearance Form from Registrar', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_document_types`
--

CREATE TABLE `tbl_document_types` (
  `doctype_id` int(11) NOT NULL,
  `doc_code` varchar(20) NOT NULL,
  `doc_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `fee` decimal(8,2) NOT NULL DEFAULT 0.00,
  `processing_days` tinyint(4) NOT NULL DEFAULT 3,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_document_types`
--

INSERT INTO `tbl_document_types` (`doctype_id`, `doc_code`, `doc_name`, `description`, `fee`, `processing_days`, `status`) VALUES
(1, 'TOR', 'Transcript of Records (TOR)', 'Official transcript of academic records showing all subjects taken and grades earned', 150.00, 5, 'active'),
(2, 'COE', 'Certificate of Enrollment', 'Official certification confirming student current enrollment and enrolled units', 50.00, 2, 'active'),
(3, 'GMC', 'Good Moral Certificate', 'Certification of moral character and good standing issued by Guidance', 75.00, 3, 'active'),
(4, 'HD', 'Honorable Dismissal', 'Certificate of eligibility for transfer to another college or university', 200.00, 7, 'active'),
(5, 'DIP-CTC', 'Diploma (Certified True Copy)', 'Official authenticated copy of graduation diploma for employment or board exam', 100.00, 3, 'active'),
(6, 'F137', 'Form 137 / SF10 Copy', 'Official copy of secondary school permanent student record', 120.00, 4, 'active');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_issuances`
--

CREATE TABLE `tbl_issuances` (
  `issuance_id` int(11) NOT NULL,
  `request_id` int(11) NOT NULL,
  `document_no` varchar(30) NOT NULL,
  `verification_code` varchar(20) NOT NULL,
  `copies_issued` tinyint(4) NOT NULL DEFAULT 1,
  `received_by` varchar(100) NOT NULL,
  `id_presented` varchar(50) DEFAULT NULL,
  `issued_by` int(11) NOT NULL,
  `issue_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_notifications`
--

CREATE TABLE `tbl_notifications` (
  `notification_id` int(11) NOT NULL,
  `request_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `channel` enum('sms','email') NOT NULL,
  `message_body` varchar(320) NOT NULL,
  `status` enum('pending','sent','failed') NOT NULL DEFAULT 'sent',
  `error_message` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `sent_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_offices`
--

CREATE TABLE `tbl_offices` (
  `office_id` int(11) NOT NULL,
  `office_code` varchar(20) NOT NULL,
  `office_name` varchar(100) NOT NULL,
  `location` varchar(100) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_offices`
--

INSERT INTO `tbl_offices` (`office_id`, `office_code`, `office_name`, `location`, `status`) VALUES
(1, 'REG', 'Office of the College Registrar', 'Admin Building, Ground Floor - Room 102', 'active'),
(2, 'CASH', 'Cashier and Accounting Office', 'Admin Building, Ground Floor - Counter 3', 'inactive'),
(3, 'DEAN-CS', 'College of Computer Studies (Dean)', 'IT Building, 2nd Floor - CCS Office', 'active'),
(4, 'GUID', 'Guidance and Testing Center', 'Student Center Building, 2nd Floor', 'active'),
(5, 'VPAA', 'Vice President for Academic Affairs', 'Main Building, 3rd Floor - Executive Suite', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_payments`
--

CREATE TABLE `tbl_payments` (
  `payment_id` int(11) NOT NULL,
  `request_id` int(11) NOT NULL,
  `amount` decimal(8,2) NOT NULL,
  `or_number` varchar(30) NOT NULL,
  `payment_date` date NOT NULL,
  `status` enum('pending','verified','rejected') NOT NULL DEFAULT 'pending',
  `verified_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_requests`
--

CREATE TABLE `tbl_requests` (
  `request_id` int(11) NOT NULL,
  `tracking_no` varchar(20) NOT NULL,
  `student_id` int(11) NOT NULL,
  `doctype_id` int(11) NOT NULL,
  `purpose` varchar(150) NOT NULL,
  `copies` tinyint(4) NOT NULL DEFAULT 1,
  `claim_method` enum('pickup','email') NOT NULL DEFAULT 'pickup',
  `status` enum('submitted','under_review','for_payment','processing','for_release','released','returned','rejected','cancelled') NOT NULL DEFAULT 'submitted',
  `current_office_id` int(11) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_request_attachments`
--

CREATE TABLE `tbl_request_attachments` (
  `attachment_id` int(11) NOT NULL,
  `request_id` int(11) NOT NULL,
  `requirement_id` int(11) DEFAULT NULL,
  `file_path` varchar(255) NOT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT 0,
  `verified_by` int(11) DEFAULT NULL,
  `uploaded_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_roles`
--

CREATE TABLE `tbl_roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(30) NOT NULL,
  `description` varchar(150) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_roles`
--

INSERT INTO `tbl_roles` (`role_id`, `role_name`, `description`, `created_at`) VALUES
(1, 'Administrator', 'Full system management access and configuration', '2026-11-11 22:04:21'),
(2, 'Registrar Staff', 'Review, validate, route requests, prepare and release documents', '2026-11-11 22:04:21'),
(5, 'Requester', 'Students and alumni requesting documents and tracking status', '2026-11-11 22:04:21');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_students`
--

CREATE TABLE `tbl_students` (
  `student_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `onecampus_student_id` int(10) UNSIGNED DEFAULT NULL,
  `student_no` varchar(20) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `middle_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) NOT NULL,
  `program` varchar(100) NOT NULL,
  `enrollment_status` enum('enrolled','graduated','former') NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `contact_number` varchar(15) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_students`
--

INSERT INTO `tbl_students` (`student_id`, `user_id`, `onecampus_student_id`, `student_no`, `first_name`, `middle_name`, `last_name`, `program`, `enrollment_status`, `email`, `contact_number`, `created_at`) VALUES
(1, 1, 3, '2026-0016', 'Casey', NULL, 'Cruz', 'BS Secondary Education (BSED)', 'enrolled', NULL, NULL, '2026-11-15 16:15:23');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_tracking_logs`
--

CREATE TABLE `tbl_tracking_logs` (
  `log_id` bigint(20) NOT NULL,
  `request_id` int(11) NOT NULL,
  `office_id` int(11) NOT NULL,
  `handled_by` int(11) NOT NULL,
  `action` enum('received','forwarded','approved','returned','prepared','released') NOT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `action_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_users`
--

CREATE TABLE `tbl_users` (
  `user_id` int(11) NOT NULL,
  `onecampus_user_id` int(10) UNSIGNED DEFAULT NULL,
  `role_id` int(11) NOT NULL,
  `office_id` int(11) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `last_login` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_users`
--

INSERT INTO `tbl_users` (`user_id`, `onecampus_user_id`, `role_id`, `office_id`, `username`, `password_hash`, `full_name`, `email`, `status`, `last_login`, `created_at`) VALUES
(1, 300013, 5, NULL, '2026-0016', '$2y$10$cEkMtHF8QW6auv8dv51Wd.A03Uu9SzVaYa/cGny28H0.vyNGHe4iG', 'Casey Cruz', NULL, 'active', '2026-11-15 16:15:23', '2026-11-15 16:15:23');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_workflow_steps`
--

CREATE TABLE `tbl_workflow_steps` (
  `step_id` int(11) NOT NULL,
  `doctype_id` int(11) NOT NULL,
  `office_id` int(11) NOT NULL,
  `step_order` tinyint(4) NOT NULL,
  `action` enum('review','approve','prepare','release') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_workflow_steps`
--

INSERT INTO `tbl_workflow_steps` (`step_id`, `doctype_id`, `office_id`, `step_order`, `action`) VALUES
(1, 1, 1, 1, 'review'),
(2, 1, 3, 2, 'approve'),
(3, 1, 5, 3, 'approve'),
(4, 1, 1, 4, 'prepare'),
(5, 1, 1, 5, 'release'),
(6, 2, 1, 1, 'review'),
(7, 2, 1, 2, 'prepare'),
(8, 2, 1, 3, 'release'),
(9, 3, 4, 1, 'review'),
(10, 3, 4, 2, 'approve'),
(11, 3, 1, 3, 'release'),
(12, 5, 1, 1, 'review'),
(13, 5, 5, 2, 'approve'),
(14, 5, 1, 3, 'prepare'),
(15, 5, 1, 4, 'release');

-- --------------------------------------------------------

--
-- Table structure for table `teaching_assignments`
--

CREATE TABLE `teaching_assignments` (
  `assignment_id` int(11) NOT NULL,
  `class_id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` int(10) UNSIGNED NOT NULL,
  `assigned_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `teaching_assignments`
--

INSERT INTO `teaching_assignments` (`assignment_id`, `class_id`, `instructor_id`, `assigned_at`, `is_active`) VALUES
(1, 5, 300021, '2026-11-14 09:16:50', 1),
(2, 6, 300021, '2026-11-14 09:16:50', 1),
(3, 7, 300021, '2026-11-14 09:16:50', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

CREATE TABLE `tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `token` char(8) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `ticket_no` varchar(12) NOT NULL,
  `office_id` smallint(5) UNSIGNED NOT NULL,
  `transaction_id` smallint(5) UNSIGNED NOT NULL,
  `lane` enum('regular','priority') NOT NULL,
  `priority_type` enum('senior_citizen','pwd','pregnant') DEFAULT NULL,
  `lane_rank` tinyint(3) UNSIGNED NOT NULL,
  `status` enum('waiting','serving','done','skipped') NOT NULL DEFAULT 'waiting',
  `window_id` smallint(5) UNSIGNED DEFAULT NULL,
  `service_date` date NOT NULL,
  `seq` smallint(5) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `called_at` datetime DEFAULT NULL,
  `finished_at` datetime DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`id`, `token`, `ticket_no`, `office_id`, `transaction_id`, `lane`, `priority_type`, `lane_rank`, `status`, `window_id`, `service_date`, `seq`, `created_at`, `called_at`, `finished_at`, `updated_at`) VALUES
(1, 'qehVEgNS', 'C-001', 2, 4, 'priority', 'pwd', 0, 'waiting', NULL, '2026-11-14', 1, '2026-11-14 21:47:50', NULL, NULL, '2026-11-14 21:47:50');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` smallint(5) UNSIGNED NOT NULL,
  `office_id` smallint(5) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `office_id`, `name`, `is_active`) VALUES
(1, 1, 'Enrollment', 1),
(2, 1, 'Records request', 1),
(3, 1, 'Others', 1),
(4, 2, 'Payment', 1),
(5, 2, 'Others', 1),
(6, 3, 'Enrollment', 1),
(8, 3, 'Others', 1),
(10, 4, 'Others', 1),
(12, 5, 'Others', 0),
(14, 3, 'Records request', 1),
(15, 4, 'Enrollment', 1),
(16, 5, 'Records request', 1);

-- --------------------------------------------------------

--
-- Table structure for table `uploads`
--

CREATE TABLE `uploads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `uploaded_by` bigint(20) UNSIGNED NOT NULL,
  `kind` enum('document','portfolio') NOT NULL,
  `requirement_key` varchar(40) DEFAULT NULL,
  `category` enum('employment','training','certification','project','supporting') DEFAULT NULL,
  `title` varchar(180) NOT NULL,
  `description` text DEFAULT NULL,
  `storage_name` varchar(90) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `mime_type` varchar(80) NOT NULL,
  `size_bytes` bigint(20) UNSIGNED NOT NULL,
  `replaces_upload_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('pending','verified','revision') NOT NULL DEFAULT 'pending',
  `reviewer_note` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `user_uid` varchar(40) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `email` varchar(190) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(190) NOT NULL,
  `status` enum('Active','Inactive','Pending','Disabled','Suspended') NOT NULL DEFAULT 'Active',
  `student_id` int(10) UNSIGNED DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `email_verified_at` datetime DEFAULT NULL,
  `must_change_password` tinyint(1) NOT NULL DEFAULT 0,
  `session_version` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `contact_phone` varchar(40) DEFAULT NULL,
  `failed_login_attempts` int(11) NOT NULL DEFAULT 0,
  `locked_until` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `user_uid`, `username`, `email`, `password_hash`, `full_name`, `status`, `student_id`, `last_login`, `email_verified_at`, `must_change_password`, `session_version`, `created_at`, `updated_at`, `contact_phone`, `failed_login_attempts`, `locked_until`) VALUES
(1, NULL, 'admin', 'admin@gmail.com', '$2y$10$58l8IZCQLStkbGC5p/oHEOp6ilo/vIqNURNyIhiLhjmuVC5w1QnfO', 'Enrollment Management Admin', 'Active', NULL, '2026-11-15 16:20:59', NULL, 0, 1, '2026-11-12 06:47:58', '2026-11-15 08:20:59', NULL, 0, NULL),
(3, NULL, 'Ahron', 'Ahron@gmail.com', '$2y$10$jsI5OzXpNiehr2Hr0s7Mbejno2IPNbUrarPmFSGRgUaXgQ9gq.bYO', 'Ahron', 'Active', NULL, NULL, NULL, 0, 1, '2026-11-12 09:59:12', '2026-11-12 10:12:21', NULL, 0, NULL),
(4, NULL, 'maintenance_admin', NULL, '$2y$12$HULXBQGHhEiiiqBqSMCYeu.N2LHQcSJ8pvje3TiDB0x1BC0zDSgVC', 'Maintenance Administrator', 'Active', NULL, '2026-11-12 18:03:08', NULL, 0, 1, '2026-11-12 10:02:59', '2026-11-12 10:03:08', NULL, 0, NULL),
(100001, NULL, 'eteeap_1', 'adfc@gmail.com', '$2y$10$/2Wfb.TTZ0akAsmmrbbJEu/q1jFSfmvI5rtoEOXKfe3j8jcSRLvqe', 'Jastine Paul', 'Active', NULL, NULL, NULL, 0, 1, '2026-10-16 04:57:33', '2026-11-14 04:15:57', NULL, 0, NULL),
(100002, NULL, 'eteeap_2', 'adfcadmin@gmail.com', '$2y$10$lyd0ik6Tthw9NuovQZg4AeIyfZFNQ0EizQs/XIsXpSuOC9FYsAuz6', 'System Administrator', 'Active', NULL, NULL, NULL, 0, 1, '2026-10-16 05:45:09', '2026-11-14 04:15:57', NULL, 0, NULL),
(100003, NULL, 'eteeap_3', 'adfcacoor@gmail.com', '$2y$10$C2iZ9tDIyCEmE7RWv7IJOO9PCZI9KG1QLGHm93Qyj0jvBChzZKybO', 'System Coordinator', 'Active', NULL, NULL, NULL, 0, 1, '2026-10-16 05:46:01', '2026-11-14 04:15:57', NULL, 0, NULL),
(100004, NULL, 'eteeap_4', 'adfcasses@gmail.com', '$2y$10$NfbeA3C2p5v9zH8Y5plTVe.RZqASJynWejUlsjFjtvhyMkzVNQjMu', 'System Assessor', 'Active', NULL, NULL, NULL, 0, 1, '2026-10-16 05:46:41', '2026-11-14 04:15:57', NULL, 0, NULL),
(100005, NULL, 'eteeap_5', 'lalheen@gmail.com', '$2y$10$joUhcPb6irPZzbHKtHpscegEiT1HoV.95lPFcpW3/Ef2SaGcV/cea', 'lalheen', 'Active', NULL, NULL, NULL, 0, 2, '2026-11-10 20:25:28', '2026-11-14 04:15:57', NULL, 0, NULL),
(100006, NULL, 'eteeap_6', 'jhe@gmail.com', '$2y$10$eXxpX61aBTnuLIbPRO.VNeFbZZEjYwn5UHmdT39Vh1IiIadSQH.k6', 'jheramae', 'Active', NULL, NULL, NULL, 0, 2, '2026-11-10 20:28:43', '2026-11-14 04:15:57', NULL, 0, NULL),
(100007, NULL, 'eteeap_7', 'fabi@gmail.com', '$2y$10$s4jLU4FGqskopPu0CtqlquuNyepvFowiTHPYM0leRNn9r9KUFHIwi', 'fabi', 'Active', NULL, NULL, NULL, 0, 2, '2026-11-10 20:30:54', '2026-11-14 04:15:57', NULL, 0, NULL),
(200001, NULL, 'kiosk_1', NULL, '$2y$10$GBAQVJhuPszYYhrxyEw6j.vrGFINDQ8xGag/hux.3Iki3Q56lgmim', 'System Administrator', 'Active', NULL, NULL, NULL, 0, 1, '2026-10-24 23:30:03', '2026-11-14 04:15:57', NULL, 0, NULL),
(200002, NULL, 'kiosk_2', NULL, '$2y$10$ILoL8qd/IDwXSMc4.2wDHuPTd5fK3c0tFggKzRjGtSQTd1MxR7zJG', 'Cashier', 'Active', NULL, NULL, NULL, 0, 1, '2026-10-24 23:30:03', '2026-11-14 04:15:57', NULL, 0, NULL),
(200003, NULL, 'kiosk_3', NULL, '$2y$10$uZ5IotDcWBHwwdNepvtUuuzM0Fg8/lWvv.ZUnDz3KohgnXrOkx6fC', 'Fransisco Rivas', 'Active', NULL, NULL, NULL, 0, 1, '2026-10-24 23:37:35', '2026-11-14 04:15:57', NULL, 0, NULL),
(200004, NULL, 'kiosk_4', NULL, '$2y$10$LrZT0grNz5oF39RMb8mcvu.hurPcFRuTjbz.QX3DCjnzetW/IrKjS', 'Allen', 'Active', NULL, NULL, NULL, 0, 1, '2026-10-24 23:38:09', '2026-11-14 04:15:57', NULL, 0, NULL),
(300001, NULL, 'billing_1', NULL, '$2y$10$CR0kfJX80JkAiLhXeNlDSuhI8dEmzGBYrpXnHqPDMjCH.MynkXIte', 'admin', 'Active', NULL, NULL, NULL, 0, 1, '2026-11-14 04:15:57', '2026-11-14 04:15:57', NULL, 0, NULL),
(300012, NULL, 'billing_12', NULL, '$2y$10$t0q33K/JFHqIzTBbf3Hh0.jIH1SRJwTlEiLE3IkAsEnsAVzIBvmNO', 'Garcia, Jordan', 'Active', 6, NULL, NULL, 0, 1, '2026-11-14 04:15:57', '2026-11-14 04:15:57', NULL, 0, NULL),
(300013, NULL, 'billing_13', NULL, '$2y$10$xDymQNywJws5uVXLvRljnePscLtMPZAeuvIQrf.ts/quaE9V3nca6', 'Cruz, Casey', 'Active', 3, NULL, NULL, 0, 1, '2026-11-14 04:15:57', '2026-11-14 04:15:57', NULL, 0, NULL),
(300014, NULL, 'billing_14', NULL, '$2y$10$Oe4TJpe4PqLCWWGZNaOaA.6LJeTGXrhzyfLIsSCF0yQl1gHfBZwxC', 'Santos, Jamie', 'Active', 2, NULL, NULL, 0, 1, '2026-11-14 04:15:57', '2026-11-14 04:15:57', NULL, 0, NULL),
(300015, NULL, 'billing_15', NULL, '$2y$10$10yJbVAQURxXbSWitThL9.sjrO5RLSgWV8ByfyZw1KGQ0eMQiwJZ6', 'Rivera, Alex', 'Active', 1, '2026-11-15 16:21:34', NULL, 0, 1, '2026-11-14 04:15:57', '2026-11-15 08:21:34', NULL, 0, NULL),
(300016, NULL, NULL, NULL, '$2y$10$2qqUNV3mwQZTzPn7qat2d.vhXAsn8.sD72MvkBRgDXdo9V1qSio7O', 'cashier', 'Active', NULL, NULL, NULL, 0, 1, '2026-11-14 04:38:22', '2026-11-14 04:38:22', NULL, 0, NULL),
(300017, NULL, 'Rivas', 'rivas@gmail.com', '$2y$12$sVUeSXXVr4WwtyHTR8aBIeBc8OPNkdTHzG91j4uO3am6biy4DTgoC', 'Fransisco Rivas', 'Active', NULL, '2026-11-14 16:04:42', NULL, 0, 2, '2026-11-14 07:36:22', '2026-11-14 20:17:44', NULL, 0, NULL),
(300018, NULL, 'sched_admin', 'sched_admin@adfc.edu.ph', '$2a$12$ZgwFZZWAEgRu/DW3iM8yCekzvAciMDjRMimuzRfbMI/ExBhEVKFqm', 'Scheduling Administrator', 'Active', NULL, '2026-11-14 16:46:25', NULL, 0, 1, '2026-11-14 06:23:21', '2026-11-14 08:46:25', NULL, 0, NULL),
(300019, NULL, 'fes_admin_demo', 'fes.admin.demo@adfc.local', '$2y$12$iVxskDfmFCzpwZwUOcNMTe8wxgAfXiX/wCJ1RmgXt1J4NO6G6B7GW', 'FES Demo System Administrator', 'Active', NULL, NULL, NULL, 0, 1, '2026-11-14 09:16:49', '2026-11-14 09:16:49', NULL, 0, NULL),
(300020, NULL, 'fes_head_demo', 'fes.head.demo@adfc.local', '$2y$12$BN3Lj3bHLtE/CAMpfOohUuyNAhm4MbxHYnB8vJGruYN2Skz5XyjZi', 'FES Demo Department Head', 'Active', NULL, NULL, NULL, 0, 1, '2026-11-14 09:16:49', '2026-11-14 09:16:49', NULL, 0, NULL),
(300021, NULL, 'fes_instructor_demo', 'fes.instructor.demo@adfc.local', '$2y$12$FXiLFYjZX70eE7CTf46xwebks0GqoV4Q6e2xN7Wz/jbS2WEVdNW5u', 'FES Demo Instructor', 'Active', NULL, NULL, NULL, 0, 2, '2026-11-14 09:16:49', '2026-11-15 06:49:06', NULL, 0, NULL),
(300022, NULL, 'librarian', 'librarian@adfc.edu.ph', '$2y$10$Gj37KWkZO4a4yxWGFG7O4O7wKaxRqNSaGNA/BQPMfkukUFSbzpURe', 'Head Librarian', 'Active', NULL, NULL, NULL, 0, 1, '2026-11-14 12:04:28', '2026-11-14 12:04:28', NULL, 0, NULL),
(300025, NULL, 'visitoradmin', 'visitoradmin@adfc.edu.ph', '$2y$10$mNYsJLmqN6H8wD0hT0StmuSu2AwPreijh7E3pBGlgGIaeIVldVOiO', 'Visitor Management Administrator', 'Active', NULL, NULL, NULL, 0, 1, '2026-11-14 12:22:08', '2026-11-14 12:22:08', NULL, 0, NULL),
(300026, NULL, 'Allen', 'Allen@gmail.com', '$2y$12$bC/7fmPExk29MZI6wICS1OUEIQiIow/lgvWBmDBKiBzrOxWCT7l6u', 'Allen Reside', 'Active', NULL, '2026-11-15 03:06:58', NULL, 0, 7, '2026-11-14 19:04:33', '2026-11-14 20:23:48', NULL, 0, NULL),
(300027, NULL, 'Grez', 'Grez@gmail.com', '$2y$12$gkn6yf0qBW3fJShKPiv/our239whi8SAqyu2b2/Mos5XjjZkHKsF.', 'Grez Yu', 'Active', NULL, NULL, NULL, 0, 2, '2026-11-14 20:25:56', '2026-11-14 20:26:54', NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_access_roles`
--

CREATE TABLE `user_access_roles` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `role_id` int(10) UNSIGNED NOT NULL,
  `module_code` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_access_roles`
--

INSERT INTO `user_access_roles` (`user_id`, `role_id`, `module_code`) VALUES
(1, 1, 'admitflow'),
(1, 1, 'attendance'),
(1, 1, 'campusfind'),
(1, 1, 'doctracking'),
(1, 1, 'enrollment'),
(1, 1, 'guidance'),
(1, 1, 'idcard'),
(1, 1, 'queuesmart'),
(1, 1, 'scheduling'),
(1, 1, 'scholar'),
(1, 1, 'vms'),
(1, 2, 'eventtrack'),
(1, 110, 'idcard'),
(1, 120, 'faculty_evaluation'),
(100001, 101, 'eteeap'),
(100002, 1, 'eteeap'),
(100003, 102, 'eteeap'),
(100004, 103, 'eteeap'),
(100005, 104, 'eteeap'),
(100006, 105, 'eteeap'),
(100007, 106, 'eteeap'),
(200001, 1, 'gradekiosk'),
(200002, 107, 'gradekiosk'),
(200004, 109, 'gradekiosk'),
(300001, 1, 'billing'),
(300012, 108, 'billing'),
(300012, 123, 'faculty_evaluation'),
(300013, 108, 'billing'),
(300013, 123, 'faculty_evaluation'),
(300014, 108, 'billing'),
(300014, 123, 'faculty_evaluation'),
(300015, 108, 'billing'),
(300015, 123, 'faculty_evaluation'),
(300016, 107, 'billing'),
(300017, 14, 'attendance'),
(300017, 14, 'gradekiosk'),
(300017, 14, 'scheduling'),
(300017, 122, 'faculty_evaluation'),
(300018, 1, 'scheduling'),
(300019, 120, 'faculty_evaluation'),
(300020, 121, 'faculty_evaluation'),
(300021, 122, 'faculty_evaluation'),
(300022, 111, 'library'),
(300025, 1, 'vms'),
(300026, 109, 'gradekiosk'),
(300027, 14, 'attendance'),
(300027, 14, 'gradekiosk'),
(300027, 14, 'scheduling'),
(300027, 122, 'faculty_evaluation');

-- --------------------------------------------------------

--
-- Table structure for table `user_auth_credentials`
--

CREATE TABLE `user_auth_credentials` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `credential_source` varchar(40) NOT NULL,
  `source_user_id` bigint(20) UNSIGNED NOT NULL,
  `legacy_login` varchar(190) DEFAULT NULL,
  `password_hash` varchar(500) NOT NULL,
  `password_format` varchar(50) NOT NULL,
  `mfa_last_step` bigint(20) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_auth_credentials`
--

INSERT INTO `user_auth_credentials` (`user_id`, `credential_source`, `source_user_id`, `legacy_login`, `password_hash`, `password_format`, `mfa_last_step`, `created_at`) VALUES
(300001, 'billing', 1, 'admin', '$2y$10$CR0kfJX80JkAiLhXeNlDSuhI8dEmzGBYrpXnHqPDMjCH.MynkXIte', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(300012, 'billing', 12, '2026-0019', '$2y$10$t0q33K/JFHqIzTBbf3Hh0.jIH1SRJwTlEiLE3IkAsEnsAVzIBvmNO', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(300013, 'billing', 13, '2026-0016', '$2y$10$xDymQNywJws5uVXLvRljnePscLtMPZAeuvIQrf.ts/quaE9V3nca6', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(300014, 'billing', 14, '2026-0015', '$2y$10$Oe4TJpe4PqLCWWGZNaOaA.6LJeTGXrhzyfLIsSCF0yQl1gHfBZwxC', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(300015, 'billing', 15, '2026-0014', '$2y$10$10yJbVAQURxXbSWitThL9.sjrO5RLSgWV8ByfyZw1KGQ0eMQiwJZ6', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(100001, 'eteeap', 1, 'adfc@gmail.com', '$2y$10$/2Wfb.TTZ0akAsmmrbbJEu/q1jFSfmvI5rtoEOXKfe3j8jcSRLvqe', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(100002, 'eteeap', 2, 'adfcadmin@gmail.com', '$2y$10$lyd0ik6Tthw9NuovQZg4AeIyfZFNQ0EizQs/XIsXpSuOC9FYsAuz6', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(100003, 'eteeap', 3, 'adfcacoor@gmail.com', '$2y$10$C2iZ9tDIyCEmE7RWv7IJOO9PCZI9KG1QLGHm93Qyj0jvBChzZKybO', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(100004, 'eteeap', 4, 'adfcasses@gmail.com', '$2y$10$NfbeA3C2p5v9zH8Y5plTVe.RZqASJynWejUlsjFjtvhyMkzVNQjMu', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(100005, 'eteeap', 5, 'lalheen@gmail.com', '$2y$10$joUhcPb6irPZzbHKtHpscegEiT1HoV.95lPFcpW3/Ef2SaGcV/cea', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(100006, 'eteeap', 6, 'jhe@gmail.com', '$2y$10$eXxpX61aBTnuLIbPRO.VNeFbZZEjYwn5UHmdT39Vh1IiIadSQH.k6', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(100007, 'eteeap', 7, 'fabi@gmail.com', '$2y$10$s4jLU4FGqskopPu0CtqlquuNyepvFowiTHPYM0leRNn9r9KUFHIwi', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(200001, 'gradekiosk', 1, 'admin', '$2y$10$GBAQVJhuPszYYhrxyEw6j.vrGFINDQ8xGag/hux.3Iki3Q56lgmim', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(200002, 'gradekiosk', 2, 'cashier', '$2y$10$ILoL8qd/IDwXSMc4.2wDHuPTd5fK3c0tFggKzRjGtSQTd1MxR7zJG', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(200003, 'gradekiosk', 3, 'Rivas', '$2y$10$uZ5IotDcWBHwwdNepvtUuuzM0Fg8/lWvv.ZUnDz3KohgnXrOkx6fC', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(200004, 'gradekiosk', 4, 'evaluator', '$2y$10$LrZT0grNz5oF39RMb8mcvu.hurPcFRuTjbz.QX3DCjnzetW/IrKjS', 'php_password_hash', 0, '2026-11-14 04:15:58'),
(1, 'idcard', 1, 'JBry', 'AQAAAAIAAYagAAAAEKKzVPBbUy+pDIlveTEUWZSRh/0m8lZABtaB8PlaHHNPDWeeLryX7GJFfOJvmcFaBA==', 'aspnet_identity', 0, '2026-11-14 04:15:58');

-- --------------------------------------------------------

--
-- Table structure for table `user_mfa_methods`
--

CREATE TABLE `user_mfa_methods` (
  `mfa_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `method` varchar(40) NOT NULL,
  `secret_encrypted` text NOT NULL,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_mfa_methods`
--

INSERT INTO `user_mfa_methods` (`mfa_id`, `user_id`, `method`, `secret_encrypted`, `is_enabled`, `created_at`) VALUES
(1, 1, 'TOTP', '92d9Kf+9FgeyaeFFWUD80m59DFGl0A7fXMvZxek3hbjDd7Nr9mIdD4TOG45rSC2wpISwF//lkwpMpSev', 1, '2026-11-15 04:32:52');

-- --------------------------------------------------------

--
-- Table structure for table `user_profiles`
--

CREATE TABLE `user_profiles` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `avatar_path` varchar(255) DEFAULT NULL,
  `profile_photo` mediumblob DEFAULT NULL,
  `profile_photo_mime` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_source_accounts`
--

CREATE TABLE `user_source_accounts` (
  `source_system` varchar(40) NOT NULL,
  `source_user_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `legacy_login` varchar(190) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_source_accounts`
--

INSERT INTO `user_source_accounts` (`source_system`, `source_user_id`, `user_id`, `legacy_login`) VALUES
('billing', 1, 300001, 'admin'),
('billing', 12, 300012, '2026-0019'),
('billing', 13, 300013, '2026-0016'),
('billing', 14, 300014, '2026-0015'),
('billing', 15, 300015, '2026-0014'),
('billing', 900300016, 300016, 'cashier'),
('eteeap', 1, 100001, 'adfc@gmail.com'),
('eteeap', 2, 100002, 'adfcadmin@gmail.com'),
('eteeap', 3, 100003, 'adfcacoor@gmail.com'),
('eteeap', 4, 100004, 'adfcasses@gmail.com'),
('eteeap', 5, 100005, 'lalheen@gmail.com'),
('eteeap', 6, 100006, 'jhe@gmail.com'),
('eteeap', 7, 100007, 'fabi@gmail.com'),
('gradekiosk', 1, 200001, 'admin'),
('gradekiosk', 2, 200002, 'cashier'),
('gradekiosk', 3, 200003, 'Rivas'),
('gradekiosk', 4, 200004, 'evaluator'),
('idcard', 1, 1, 'JBry');

-- --------------------------------------------------------

--
-- Table structure for table `venues`
--

CREATE TABLE `venues` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `shape` enum('circle','polygon') NOT NULL DEFAULT 'circle',
  `center_lat` decimal(10,7) DEFAULT NULL,
  `center_lng` decimal(10,7) DEFAULT NULL,
  `radius_m` int(11) DEFAULT NULL,
  `polygon_json` text DEFAULT NULL,
  `tolerance_m` int(11) NOT NULL DEFAULT 20,
  `max_accuracy_m` int(11) NOT NULL DEFAULT 50,
  `created_by` int(11) NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL,
  `retired` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `visitors`
--

CREATE TABLE `visitors` (
  `visitor_id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `contact_number` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text NOT NULL,
  `id_type` varchar(50) NOT NULL,
  `id_number` varchar(50) NOT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `is_restricted` tinyint(1) NOT NULL DEFAULT 0,
  `restriction_reason` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `visitor_checkpoint_logs`
--

CREATE TABLE `visitor_checkpoint_logs` (
  `log_id` int(10) UNSIGNED NOT NULL,
  `visit_id` int(10) UNSIGNED NOT NULL,
  `checkpoint_id` int(10) UNSIGNED NOT NULL,
  `scanned_by_user_id` int(10) UNSIGNED NOT NULL,
  `scan_timestamp` datetime NOT NULL DEFAULT current_timestamp(),
  `scan_method` enum('QR_Scanner','Manual_Staff_Entry') NOT NULL DEFAULT 'QR_Scanner',
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `visits`
--

CREATE TABLE `visits` (
  `visit_id` int(10) UNSIGNED NOT NULL,
  `visit_pass_number` varchar(32) NOT NULL,
  `qr_code_hash` varchar(64) NOT NULL,
  `visitor_id` int(10) UNSIGNED NOT NULL,
  `pre_reg_id` int(10) UNSIGNED DEFAULT NULL,
  `host_user_id` int(10) UNSIGNED NOT NULL,
  `destination_id` int(10) UNSIGNED NOT NULL,
  `purpose_of_visit` text NOT NULL,
  `check_in_time` datetime NOT NULL,
  `check_out_time` datetime DEFAULT NULL,
  `current_status` enum('Checked_In','In_Transit','Arrived_At_Destination','Overstaying','Checked_Out','Revoked') NOT NULL DEFAULT 'Checked_In',
  `check_in_guard_id` int(10) UNSIGNED NOT NULL,
  `check_out_guard_id` int(10) UNSIGNED DEFAULT NULL,
  `pass_status` enum('Active','Expired','Revoked','Completed') NOT NULL DEFAULT 'Active',
  `pass_expiration_time` datetime NOT NULL,
  `gps_lat` decimal(10,7) DEFAULT NULL,
  `gps_lng` decimal(10,7) DEFAULT NULL,
  `gps_accuracy` decimal(8,2) DEFAULT NULL,
  `live_floor` tinyint(4) DEFAULT 1,
  `live_map_x` int(11) DEFAULT 38,
  `live_map_y` int(11) DEFAULT 215,
  `gps_updated_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `voter_face_templates`
--

CREATE TABLE `voter_face_templates` (
  `face_id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `face_template` varbinary(2048) NOT NULL,
  `consent_status` enum('given','withdrawn') NOT NULL,
  `consent_date` datetime NOT NULL,
  `enrolled_at` datetime NOT NULL DEFAULT current_timestamp(),
  `data_status` enum('active','deleted') NOT NULL DEFAULT 'active',
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `voter_face_verifications`
--

CREATE TABLE `voter_face_verifications` (
  `verification_id` bigint(20) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `election_id` int(11) NOT NULL,
  `match_score` decimal(5,4) DEFAULT NULL,
  `liveness_result` enum('passed','failed') DEFAULT NULL,
  `verification_status` enum('verified','failed','pending_manual','manually_verified') NOT NULL,
  `reviewed_by` int(10) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `attempted_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `votes`
--

CREATE TABLE `votes` (
  `record_id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `position_id` int(11) NOT NULL,
  `voted_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_account_billing_access`
-- (See below for the actual view)
--
CREATE TABLE `vw_account_billing_access` (
`id` int(10) unsigned
,`username` varchar(100)
,`role` varchar(9)
,`student_id` int(10) unsigned
,`must_change` tinyint(1)
,`full_name` varchar(190)
,`status` enum('Active','Inactive','Pending','Disabled','Suspended')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_available_programs`
-- (See below for the actual view)
--
CREATE TABLE `vw_available_programs` (
`id` int(10) unsigned
,`code` varchar(20)
,`name` varchar(150)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_billing_accounts`
-- (See below for the actual view)
--
CREATE TABLE `vw_billing_accounts` (
`id` int(10) unsigned
,`username` varchar(190)
,`password` varchar(255)
,`role` varchar(9)
,`student_id` int(10) unsigned
,`must_change` tinyint(1)
,`full_name` varchar(190)
,`status` enum('Active','Inactive','Pending','Disabled','Suspended')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_billing_audit`
-- (See below for the actual view)
--
CREATE TABLE `vw_billing_audit` (
`id` bigint(20) unsigned
,`user_id` int(10) unsigned
,`action` longtext
,`at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_billing_bills`
-- (See below for the actual view)
--
CREATE TABLE `vw_billing_bills` (
`id` bigint(20) unsigned
,`uid` char(36)
,`student_id` int(10) unsigned
,`description` varchar(150)
,`amount` decimal(12,2)
,`created_at` timestamp
,`enrollment_id` int(10) unsigned
,`ref_key` varchar(40)
,`category` varchar(30)
,`origin` varchar(40)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_billing_enrollments`
-- (See below for the actual view)
--
CREATE TABLE `vw_billing_enrollments` (
`id` int(10) unsigned
,`uid` char(36)
,`ext_ref` varchar(60)
,`student_id` int(10) unsigned
,`school_year` varchar(20)
,`semester` varchar(12)
,`year_level` decimal(3,0)
,`course` varchar(60)
,`student_type` varchar(12)
,`units` decimal(5,1)
,`lab_units` decimal(5,1)
,`plan` enum('full','installment')
,`status` enum('pre_enrolled','enrolled','dropped','withdrawn','cancelled')
,`source` varchar(30)
,`sig` char(32)
,`assessed_at` datetime
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_billing_enrollment_subjects`
-- (See below for the actual view)
--
CREATE TABLE `vw_billing_enrollment_subjects` (
`id` int(10) unsigned
,`enrollment_id` int(10) unsigned
,`code` varchar(20)
,`title` varchar(150)
,`units` decimal(4,1)
,`lab_units` decimal(4,1)
,`schedule` longtext
,`room` longtext
,`instructor` varchar(190)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_billing_fees`
-- (See below for the actual view)
--
CREATE TABLE `vw_billing_fees` (
`id` int(11)
,`name` varchar(80)
,`kind` enum('fixed','per_unit','per_lab_unit')
,`category` enum('tuition','lab','misc','other')
,`amount` decimal(10,2)
,`active` tinyint(1)
,`course` varchar(60)
,`year_level` tinyint(4)
,`semester` varchar(12)
,`student_type` varchar(12)
,`extras` text
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_billing_payments`
-- (See below for the actual view)
--
CREATE TABLE `vw_billing_payments` (
`id` int(11)
,`uid` char(36)
,`student_id` int(11)
,`amount` decimal(10,2)
,`or_no` varchar(30)
,`source` enum('online','offline')
,`paid_at` datetime
,`method` varchar(12)
,`ref_no` varchar(40)
,`remarks` varchar(150)
,`received_by` int(11)
,`origin` varchar(40)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_billing_programs`
-- (See below for the actual view)
--
CREATE TABLE `vw_billing_programs` (
`id` int(10) unsigned
,`code` varchar(20)
,`name` varchar(150)
,`active` int(1)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_billing_students`
-- (See below for the actual view)
--
CREATE TABLE `vw_billing_students` (
`id` int(10) unsigned
,`student_no` varchar(30)
,`name` varchar(153)
,`course` varchar(60)
,`year_level` tinyint(4)
,`school_year` varchar(9)
,`semester` varchar(12)
,`units` smallint(6)
,`email` varchar(100)
,`contact` varchar(20)
,`status` varchar(12)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_billing_terms`
-- (See below for the actual view)
--
CREATE TABLE `vw_billing_terms` (
`id` int(10) unsigned
,`school_year` varchar(20)
,`semester` varchar(12)
,`start_date` date
,`end_date` date
,`due_prelim` date
,`due_midterm` date
,`due_prefinal` date
,`due_final` date
,`is_current` tinyint(1)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_class_load_slip_details`
-- (See below for the actual view)
--
CREATE TABLE `vw_class_load_slip_details` (
`class_id` bigint(20) unsigned
,`period_id` int(10) unsigned
,`academic_year` varchar(20)
,`semester` enum('1st','2nd','Summer')
,`program_id` int(10) unsigned
,`subject_id` int(10) unsigned
,`code` varchar(60)
,`subject` varchar(30)
,`subject_description` varchar(150)
,`full_catalog_description` text
,`unit` decimal(4,1)
,`section` varchar(60)
,`schedule` mediumtext
,`room` mediumtext
,`instructor` varchar(190)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_enrollment_admin_accounts`
-- (See below for the actual view)
--
CREATE TABLE `vw_enrollment_admin_accounts` (
`admin_user_id` int(10) unsigned
,`username` varchar(100)
,`email` varchar(190)
,`password_hash` varchar(255)
,`full_name` varchar(190)
,`role` varchar(20)
,`status` enum('Active','Inactive','Pending','Disabled','Suspended')
,`last_login` datetime
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_event_student_profiles`
-- (See below for the actual view)
--
CREATE TABLE `vw_event_student_profiles` (
`user_id` int(10) unsigned
,`course_id` int(10) unsigned
,`year_level` tinyint(3) unsigned
,`section` varchar(30)
,`consent_at` datetime
,`consent_version` varchar(20)
,`guardian_consent` int(4)
,`face_enrolled` int(4)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_event_user_access`
-- (See below for the actual view)
--
CREATE TABLE `vw_event_user_access` (
`id` int(10) unsigned
,`role` varchar(14)
,`login_id` varchar(190)
,`full_name` varchar(190)
,`email` varchar(190)
,`password_hash` varchar(255)
,`status` varchar(9)
,`must_change_pw` int(1)
,`rep_enabled` int(4)
,`failed_logins` int(4)
,`locked_until` datetime
,`last_login_at` datetime
,`created_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_grade_academic_periods`
-- (See below for the actual view)
--
CREATE TABLE `vw_grade_academic_periods` (
`id` int(10) unsigned
,`school_year` varchar(20)
,`semester` varchar(12)
,`is_current` tinyint(1)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_grade_class_enrollments`
-- (See below for the actual view)
--
CREATE TABLE `vw_grade_class_enrollments` (
`id` decimal(11,0)
,`student_id` int(10) unsigned
,`offering_id` decimal(20,0)
,`created_at` varchar(24)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_grade_student_roster`
-- (See below for the actual view)
--
CREATE TABLE `vw_grade_student_roster` (
`id` int(10) unsigned
,`student_no` varchar(30)
,`last_name` varchar(50)
,`first_name` varchar(50)
,`middle_name` varchar(50)
,`course` varchar(20)
,`year_level` decimal(3,0)
,`block` varchar(30)
,`email` varchar(100)
,`is_graduating` int(1)
,`active` int(1)
,`created_at` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_grade_subject_catalog`
-- (See below for the actual view)
--
CREATE TABLE `vw_grade_subject_catalog` (
`id` int(10) unsigned
,`code` varchar(20)
,`title` varchar(150)
,`units` decimal(4,1)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_prior_learning_application_summary`
-- (See below for the actual view)
--
CREATE TABLE `vw_prior_learning_application_summary` (
`application_id` bigint(20) unsigned
,`user_id` bigint(20) unsigned
,`reference_no` varchar(30)
,`status` enum('draft','submitted','screening','portfolio_review','assessment','for_decision','approved','revision_required','completed')
,`submitted_at` datetime
,`account_full_name` varchar(190)
,`email` varchar(190)
,`applicant_last_name_snapshot` varchar(100)
,`applicant_first_name_snapshot` varchar(100)
,`applicant_middle_name_snapshot` varchar(100)
,`address_line` varchar(255)
,`city` varchar(100)
,`province` varchar(100)
,`postal_code` varchar(20)
,`telephone_numbers` varchar(190)
,`date_of_birth` date
,`place_of_birth` varchar(190)
,`civil_status` varchar(30)
,`sex` varchar(30)
,`nationality` varchar(70)
,`languages_and_dialects` text
,`application_goals` text
,`personal_learning_time_plan` text
,`overseas_accreditation_plan` text
,`planned_completion` enum('Less than 1 year','1 year','2 years','3 years')
,`first_priority` varchar(180)
,`second_priority` varchar(180)
,`third_priority` varchar(180)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_prior_learning_document_checklist`
-- (See below for the actual view)
--
CREATE TABLE `vw_prior_learning_document_checklist` (
`application_id` bigint(20) unsigned
,`requirement_code` varchar(40)
,`document_label` varchar(220)
,`requirement_kind` enum('Required','Conditional','Alternative')
,`notes` varchar(400)
,`sort_order` tinyint(3) unsigned
,`latest_upload_id` bigint(20) unsigned
,`latest_upload_status` varchar(8)
,`received_physical_original` tinyint(1)
,`copies_received` smallint(5) unsigned
,`received_at` datetime
,`received_by_user_id` int(10) unsigned
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_program_blocks`
-- (See below for the actual view)
--
CREATE TABLE `vw_program_blocks` (
`id` int(10) unsigned
,`course_id` int(10) unsigned
,`name` varchar(30)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_registration_form_part_a`
-- (See below for the actual view)
--
CREATE TABLE `vw_registration_form_part_a` (
`enrollment_id` int(10) unsigned
,`enrollment_number` varchar(35)
,`student_id` int(10) unsigned
,`new_or_old_student` enum('New','Old')
,`student_number` varchar(30)
,`last_name` varchar(50)
,`first_name` varchar(50)
,`extension_name` varchar(20)
,`middle_name` varchar(50)
,`age_at_registration` bigint(21)
,`birthdate` date
,`birth_city_municipality` varchar(120)
,`birth_province` varchar(120)
,`legacy_birth_place` varchar(150)
,`gender` varchar(10)
,`civil_status` varchar(40)
,`religion` varchar(100)
,`nationality` varchar(50)
,`cellphone_number` varchar(20)
,`email` varchar(100)
,`home_house_number` varchar(80)
,`home_street_barangay` varchar(180)
,`home_city_municipality` varchar(120)
,`home_province` varchar(120)
,`home_address` varchar(255)
,`father_name` varchar(150)
,`father_occupation` varchar(100)
,`mother_maiden_name` varchar(150)
,`mother_occupation` varchar(100)
,`guardian_name` varchar(150)
,`guardian_address` varchar(300)
,`guardian_contact_number` varchar(30)
,`school_last_attended` varchar(180)
,`school_address` varchar(300)
,`last_school_year` varchar(20)
,`last_school_semester` varchar(6)
,`course` varchar(20)
,`year_level` tinyint(3) unsigned
,`academic_year` varchar(20)
,`semester` enum('1st','2nd','Summer')
,`major_field` varchar(120)
,`minor_field` varchar(120)
,`enrollment_status` enum('Pending','Confirmed','Cancelled')
,`registration_received_at` datetime
,`registration_received_by` int(10) unsigned
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_registration_form_part_b`
-- (See below for the actual view)
--
CREATE TABLE `vw_registration_form_part_b` (
`enrollment_id` int(10) unsigned
,`student_id` int(10) unsigned
,`enrollment_subject_id` int(10) unsigned
,`code_no` varchar(60)
,`subject_code` varchar(30)
,`subject_description` varchar(150)
,`catalog_description` text
,`units` decimal(4,1)
,`approving_official` varchar(150)
,`approved_by_user_id` int(10) unsigned
,`approved_at` datetime
,`signature_reference` varchar(255)
,`subject_status` enum('Enrolled','Dropped')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_registration_form_part_c_offices`
-- (See below for the actual view)
--
CREATE TABLE `vw_registration_form_part_c_offices` (
`enrollment_id` int(10) unsigned
,`office` enum('Finance Office','ID Section','CMT Office')
,`action_taken` varchar(255)
,`processor_user_id` int(10) unsigned
,`processor_name` varchar(190)
,`action_date` datetime
,`remarks` varchar(255)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_registration_form_part_c_payments`
-- (See below for the actual view)
--
CREATE TABLE `vw_registration_form_part_c_payments` (
`enrollment_id` int(10) unsigned
,`payment_id` int(11)
,`initial_payment_amount` decimal(12,2)
,`official_receipt_number` varchar(30)
,`payment_date` datetime
,`cashier_user_id` int(11)
,`cashier_name` varchar(190)
,`payment_method` varchar(12)
,`payment_source` enum('online','offline')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_registration_form_part_d_schedule`
-- (See below for the actual view)
--
CREATE TABLE `vw_registration_form_part_d_schedule` (
`enrollment_id` int(10) unsigned
,`student_id` int(10) unsigned
,`class_id` bigint(20) unsigned
,`day_of_week` enum('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday')
,`form_day_group` varchar(6)
,`start_time` time
,`end_time` time
,`code_no` varchar(60)
,`subject_code` varchar(30)
,`subject_description` varchar(150)
,`room` varchar(30)
,`class_type` enum('LEC','LAB')
,`meeting_status` enum('Draft','Published','Conflict','Cancelled')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_student_load_slip_lines`
-- (See below for the actual view)
--
CREATE TABLE `vw_student_load_slip_lines` (
`student_id` int(10) unsigned
,`membership_status` enum('Active','Withdrawn','Completed')
,`class_id` bigint(20) unsigned
,`period_id` int(10) unsigned
,`academic_year` varchar(20)
,`semester` enum('1st','2nd','Summer')
,`student_program_id` int(10) unsigned
,`code` varchar(60)
,`subject` varchar(30)
,`subject_description` varchar(150)
,`full_catalog_description` text
,`unit` decimal(4,1)
,`section` varchar(60)
,`schedule` mediumtext
,`room` mediumtext
,`instructor` varchar(190)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_student_published_grades`
-- (See below for the actual view)
--
CREATE TABLE `vw_student_published_grades` (
`grade_id` bigint(20) unsigned
,`student_id` int(10) unsigned
,`class_id` bigint(20) unsigned
,`class_code` varchar(60)
,`subject_code` varchar(20)
,`subject_title` varchar(150)
,`grade` decimal(5,2)
,`grade_label` varchar(30)
,`grading_scale` varchar(40)
,`academic_year` varchar(20)
,`semester` enum('1st','2nd','Summer')
,`graded_at` datetime
,`status` enum('draft','published')
);

-- --------------------------------------------------------

--
-- Table structure for table `windows`
--

CREATE TABLE `windows` (
  `id` smallint(5) UNSIGNED NOT NULL,
  `name` varchar(80) NOT NULL,
  `office_id` smallint(5) UNSIGNED NOT NULL,
  `transaction_id` smallint(5) UNSIGNED DEFAULT NULL,
  `assigned_user_id` int(10) UNSIGNED DEFAULT NULL,
  `is_open` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `windows`
--

INSERT INTO `windows` (`id`, `name`, `office_id`, `transaction_id`, `assigned_user_id`, `is_open`, `updated_at`) VALUES
(1, 'Registrar - Window 1', 1, NULL, NULL, 0, '2026-11-14 21:42:01'),
(2, 'Cashier - Window 1', 2, NULL, NULL, 0, '2026-11-14 21:45:22'),
(3, 'Graduate Studies - Window 1', 3, NULL, NULL, 0, '2026-11-14 21:42:01'),
(4, 'Scholarship - Window 1', 4, NULL, NULL, 0, '2026-11-14 21:42:01'),
(5, 'Grade Evaluation - Window 1', 5, NULL, NULL, 0, '2026-11-14 21:42:01');

-- --------------------------------------------------------

--
-- Structure for view `internship_app_students`
--
DROP TABLE IF EXISTS `internship_app_students`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `internship_app_students`  AS SELECT `s`.`student_id` AS `student_id`, `u`.`user_id` AS `user_id`, `s`.`student_number` AS `student_number`, `s`.`first_name` AS `first_name`, `s`.`middle_name` AS `middle_name`, `s`.`last_name` AS `last_name`, coalesce(nullif(`osp`.`program`,''),`p`.`program_code`,'') AS `program`, coalesce(nullif(`osp`.`year_level`,''),cast(`e`.`year_level` as char charset cp850),`s`.`grade_level`,'') AS `year_level`, `s`.`contact_number` AS `contact_number`, `s`.`home_address` AS `address`, `s`.`created_at` AS `created_at` FROM (((((`students` `s` join `users` `u` on(`u`.`student_id` = `s`.`student_id`)) join `internship_portal_roles` `r` on(`r`.`user_id` = `u`.`user_id` and `r`.`role` = 'student')) left join `internship_student_profiles` `osp` on(`osp`.`student_id` = `s`.`student_id`)) left join `enrollments` `e` on(`e`.`enrollment_id` = (select `e2`.`enrollment_id` from `enrollments` `e2` where `e2`.`student_id` = `s`.`student_id` order by `e2`.`enrollment_status` = 'Confirmed' desc,`e2`.`enrollment_id` desc limit 1))) left join `programs` `p` on(`p`.`program_id` = `e`.`program_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `internship_app_supervisors`
--
DROP TABLE IF EXISTS `internship_app_supervisors`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `internship_app_supervisors`  AS SELECT `sp`.`supervisor_id` AS `supervisor_id`, `sp`.`user_id` AS `user_id`, `sp`.`company_id` AS `company_id`, coalesce(`pro`.`first_name`,substring_index(trim(`u`.`full_name`),' ',1)) AS `first_name`, `pro`.`middle_name` AS `middle_name`, coalesce(`pro`.`last_name`,if(locate(' ',trim(`u`.`full_name`)) > 0,substr(trim(`u`.`full_name`),locate(' ',trim(`u`.`full_name`)) + 1),trim(`u`.`full_name`))) AS `last_name`, `sp`.`position` AS `position`, `sp`.`contact_number` AS `contact_number`, coalesce(`pro`.`contact_email`,`u`.`email`) AS `email`, `sp`.`is_verified` AS `is_verified`, `sp`.`created_at` AS `created_at` FROM ((`internship_supervisors` `sp` join `users` `u` on(`u`.`user_id` = `sp`.`user_id`)) left join `internship_supervisor_profiles` `pro` on(`pro`.`supervisor_id` = `sp`.`supervisor_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `internship_app_users`
--
DROP TABLE IF EXISTS `internship_app_users`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `internship_app_users`  AS SELECT `u`.`user_id` AS `user_id`, `u`.`username` AS `username`, `u`.`email` AS `email`, `u`.`password_hash` AS `password`, `r`.`role` AS `role`, CASE WHEN `u`.`status` = 'Active' AND `r`.`is_active` = 1 THEN 1 ELSE 0 END AS `is_active`, `u`.`created_at` AS `created_at`, `u`.`updated_at` AS `updated_at` FROM (`users` `u` join `internship_portal_roles` `r` on(`r`.`user_id` = `u`.`user_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `internship_password_reset_requests`
--
DROP TABLE IF EXISTS `internship_password_reset_requests`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `internship_password_reset_requests`  AS SELECT `auth_password_resets`.`reset_id` AS `request_id`, `auth_password_resets`.`user_id` AS `user_id`, `auth_password_resets`.`status` AS `status`, `auth_password_resets`.`requested_at` AS `requested_at`, `auth_password_resets`.`resolved_at` AS `resolved_at`, `auth_password_resets`.`resolved_by` AS `resolved_by` FROM `auth_password_resets` WHERE `auth_password_resets`.`module_code` = 'ojt' ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_announcements`
--
DROP TABLE IF EXISTS `scholar_announcements`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_announcements`  AS SELECT `announcements`.`announcement_id` AS `id`, `announcements`.`module_code` AS `module_code`, `announcements`.`title` AS `title`, `announcements`.`body` AS `content`, `announcements`.`audience` AS `audience`, `announcements`.`is_published` AS `is_published`, `announcements`.`published_at` AS `published_at`, `announcements`.`expires_at` AS `expires_at`, `announcements`.`created_by` AS `created_by`, `announcements`.`created_at` AS `created_at` FROM `announcements` WHERE `announcements`.`module_code` = 'scholar'WITH CASCADED CHECK OPTION  ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_application_documents`
--
DROP TABLE IF EXISTS `scholar_application_documents`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_application_documents`  AS SELECT `scholarship_documents`.`id` AS `id`, `scholarship_documents`.`scholarship_application_id` AS `scholarship_application_id`, `scholarship_documents`.`scholarship_requirement_id` AS `scholarship_requirement_id`, `scholarship_documents`.`document_name` AS `document_name`, `scholarship_documents`.`file_path` AS `file_path`, `scholarship_documents`.`file_type` AS `file_type`, `scholarship_documents`.`file_size` AS `file_size`, `scholarship_documents`.`verification_status` AS `verification_status`, `scholarship_documents`.`verification_notes` AS `verification_notes`, `scholarship_documents`.`verified_by` AS `verified_by`, `scholarship_documents`.`verified_at` AS `verified_at`, `scholarship_documents`.`created_at` AS `created_at`, `scholarship_documents`.`updated_at` AS `updated_at`, `scholarship_documents`.`storage_disk` AS `storage_disk`, `scholarship_documents`.`deleted_at` AS `deleted_at`, `scholarship_documents`.`original_filename` AS `original_filename`, `scholarship_documents`.`document_category` AS `document_category` FROM `scholarship_documents` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_application_evaluations`
--
DROP TABLE IF EXISTS `scholar_application_evaluations`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_application_evaluations`  AS SELECT `scholarship_application_evaluations`.`id` AS `id`, `scholarship_application_evaluations`.`scholarship_application_id` AS `scholarship_application_id`, `scholarship_application_evaluations`.`evaluator_id` AS `evaluator_id`, `scholarship_application_evaluations`.`score` AS `score`, `scholarship_application_evaluations`.`recommendation` AS `recommendation`, `scholarship_application_evaluations`.`evaluation_notes` AS `evaluation_notes`, `scholarship_application_evaluations`.`evaluated_at` AS `evaluated_at`, `scholarship_application_evaluations`.`created_at` AS `created_at`, `scholarship_application_evaluations`.`updated_at` AS `updated_at` FROM `scholarship_application_evaluations` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_application_status_histories`
--
DROP TABLE IF EXISTS `scholar_application_status_histories`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_application_status_histories`  AS SELECT `scholarship_status_history`.`id` AS `id`, `scholarship_status_history`.`scholarship_application_id` AS `scholarship_application_id`, `scholarship_status_history`.`from_status` AS `from_status`, `scholarship_status_history`.`to_status` AS `to_status`, `scholarship_status_history`.`changed_by` AS `changed_by`, `scholarship_status_history`.`remarks` AS `remarks`, `scholarship_status_history`.`created_at` AS `created_at`, `scholarship_status_history`.`updated_at` AS `updated_at` FROM `scholarship_status_history` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_audit_logs`
--
DROP TABLE IF EXISTS `scholar_audit_logs`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_audit_logs`  AS SELECT `activity_logs`.`log_id` AS `id`, `activity_logs`.`module_code` AS `module_code`, `activity_logs`.`admin_user_id` AS `user_id`, `activity_logs`.`action` AS `action`, `activity_logs`.`record_type` AS `auditable_type`, `activity_logs`.`record_id` AS `auditable_id`, `activity_logs`.`description` AS `description`, `activity_logs`.`old_values_json` AS `old_values`, `activity_logs`.`new_values_json` AS `new_values`, `activity_logs`.`ip_address` AS `ip_address`, `activity_logs`.`details_json` AS `details_json`, json_unquote(json_extract(`activity_logs`.`details_json`,'$.user_agent')) AS `user_agent`, `activity_logs`.`created_at` AS `created_at` FROM `activity_logs` WHERE `activity_logs`.`module_code` = 'scholar'WITH CASCADED CHECK OPTION  ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_cache`
--
DROP TABLE IF EXISTS `scholar_cache`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_cache`  AS SELECT `scholarship_cache`.`value` AS `value`, `scholarship_cache`.`expiration` AS `expiration`, `scholarship_cache`.`key` AS `key` FROM `scholarship_cache` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_cache_locks`
--
DROP TABLE IF EXISTS `scholar_cache_locks`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_cache_locks`  AS SELECT `scholarship_cache_locks`.`owner` AS `owner`, `scholarship_cache_locks`.`expiration` AS `expiration`, `scholarship_cache_locks`.`key` AS `key` FROM `scholarship_cache_locks` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_document_reviews`
--
DROP TABLE IF EXISTS `scholar_document_reviews`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_document_reviews`  AS SELECT `scholarship_document_reviews`.`id` AS `id`, `scholarship_document_reviews`.`application_document_id` AS `application_document_id`, `scholarship_document_reviews`.`reviewed_by` AS `reviewed_by`, `scholarship_document_reviews`.`status` AS `status`, `scholarship_document_reviews`.`remarks` AS `remarks`, `scholarship_document_reviews`.`created_at` AS `created_at`, `scholarship_document_reviews`.`updated_at` AS `updated_at` FROM `scholarship_document_reviews` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_eligibility_results`
--
DROP TABLE IF EXISTS `scholar_eligibility_results`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_eligibility_results`  AS SELECT `scholarship_eligibility_results`.`id` AS `id`, `scholarship_eligibility_results`.`scholarship_application_id` AS `scholarship_application_id`, `scholarship_eligibility_results`.`checked_by` AS `checked_by`, `scholarship_eligibility_results`.`result` AS `result`, `scholarship_eligibility_results`.`reasons` AS `reasons`, `scholarship_eligibility_results`.`checked_at` AS `checked_at`, `scholarship_eligibility_results`.`created_at` AS `created_at`, `scholarship_eligibility_results`.`updated_at` AS `updated_at` FROM `scholarship_eligibility_results` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_eligibility_rules`
--
DROP TABLE IF EXISTS `scholar_eligibility_rules`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_eligibility_rules`  AS SELECT `scholarship_eligibility_rules`.`id` AS `id`, `scholarship_eligibility_rules`.`scholarship_program_id` AS `scholarship_program_id`, `scholarship_eligibility_rules`.`rule_key` AS `rule_key`, `scholarship_eligibility_rules`.`rule_label` AS `rule_label`, `scholarship_eligibility_rules`.`rule_type` AS `rule_type`, `scholarship_eligibility_rules`.`operator` AS `operator`, `scholarship_eligibility_rules`.`rule_value` AS `rule_value`, `scholarship_eligibility_rules`.`failure_mode` AS `failure_mode`, `scholarship_eligibility_rules`.`is_active` AS `is_active`, `scholarship_eligibility_rules`.`created_at` AS `created_at`, `scholarship_eligibility_rules`.`updated_at` AS `updated_at` FROM `scholarship_eligibility_rules` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_failed_jobs`
--
DROP TABLE IF EXISTS `scholar_failed_jobs`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_failed_jobs`  AS SELECT `scholarship_failed_jobs`.`id` AS `id`, `scholarship_failed_jobs`.`uuid` AS `uuid`, `scholarship_failed_jobs`.`connection` AS `connection`, `scholarship_failed_jobs`.`queue` AS `queue`, `scholarship_failed_jobs`.`payload` AS `payload`, `scholarship_failed_jobs`.`exception` AS `exception`, `scholarship_failed_jobs`.`failed_at` AS `failed_at` FROM `scholarship_failed_jobs` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_household_profiles`
--
DROP TABLE IF EXISTS `scholar_household_profiles`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_household_profiles`  AS SELECT `scholarship_household_profiles`.`student_id` AS `student_id`, `scholarship_household_profiles`.`household_size` AS `household_size`, `scholarship_household_profiles`.`monthly_household_income` AS `monthly_household_income`, `scholarship_household_profiles`.`last_verified_at` AS `last_verified_at`, `scholarship_household_profiles`.`updated_at` AS `updated_at` FROM `scholarship_household_profiles` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_jobs`
--
DROP TABLE IF EXISTS `scholar_jobs`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_jobs`  AS SELECT `scholarship_jobs`.`id` AS `id`, `scholarship_jobs`.`queue` AS `queue`, `scholarship_jobs`.`payload` AS `payload`, `scholarship_jobs`.`attempts` AS `attempts`, `scholarship_jobs`.`reserved_at` AS `reserved_at`, `scholarship_jobs`.`available_at` AS `available_at`, `scholarship_jobs`.`created_at` AS `created_at` FROM `scholarship_jobs` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_job_batches`
--
DROP TABLE IF EXISTS `scholar_job_batches`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_job_batches`  AS SELECT `scholarship_job_batches`.`id` AS `id`, `scholarship_job_batches`.`name` AS `name`, `scholarship_job_batches`.`total_jobs` AS `total_jobs`, `scholarship_job_batches`.`pending_jobs` AS `pending_jobs`, `scholarship_job_batches`.`failed_jobs` AS `failed_jobs`, `scholarship_job_batches`.`failed_job_ids` AS `failed_job_ids`, `scholarship_job_batches`.`options` AS `options`, `scholarship_job_batches`.`cancelled_at` AS `cancelled_at`, `scholarship_job_batches`.`created_at` AS `created_at`, `scholarship_job_batches`.`finished_at` AS `finished_at` FROM `scholarship_job_batches` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_notifications`
--
DROP TABLE IF EXISTS `scholar_notifications`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_notifications`  AS SELECT `n`.`notification_id` AS `id`, `n`.`module_code` AS `module_code`, `n`.`user_id` AS `user_id`, `n`.`title` AS `title`, `n`.`message` AS `message`, `n`.`link_url` AS `link`, `n`.`is_read` AS `is_read`, `r`.`read_at` AS `read_at`, `n`.`created_at` AS `created_at` FROM (`notifications` `n` left join `scholar_notification_reads` `r` on(`r`.`notification_id` = `n`.`notification_id`)) WHERE `n`.`module_code` = 'scholar' ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_renewal_applications`
--
DROP TABLE IF EXISTS `scholar_renewal_applications`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_renewal_applications`  AS SELECT `scholarship_renewal_applications`.`id` AS `id`, `scholarship_renewal_applications`.`renewal_no` AS `renewal_no`, `scholarship_renewal_applications`.`scholarship_award_id` AS `scholarship_award_id`, `scholarship_renewal_applications`.`user_id` AS `user_id`, `scholarship_renewal_applications`.`academic_year` AS `academic_year`, `scholarship_renewal_applications`.`statement` AS `statement`, `scholarship_renewal_applications`.`form_data` AS `form_data`, `scholarship_renewal_applications`.`status` AS `status`, `scholarship_renewal_applications`.`remarks` AS `remarks`, `scholarship_renewal_applications`.`decided_by` AS `decided_by`, `scholarship_renewal_applications`.`decided_at` AS `decided_at`, `scholarship_renewal_applications`.`submitted_at` AS `submitted_at`, `scholarship_renewal_applications`.`created_at` AS `created_at`, `scholarship_renewal_applications`.`updated_at` AS `updated_at` FROM `scholarship_renewal_applications` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_scholarship_appeals`
--
DROP TABLE IF EXISTS `scholar_scholarship_appeals`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_scholarship_appeals`  AS SELECT `scholarship_appeals`.`id` AS `id`, `scholarship_appeals`.`appeal_no` AS `appeal_no`, `scholarship_appeals`.`scholarship_award_id` AS `scholarship_award_id`, `scholarship_appeals`.`user_id` AS `user_id`, `scholarship_appeals`.`award_status_version` AS `award_status_version`, `scholarship_appeals`.`award_status` AS `award_status`, `scholarship_appeals`.`status_reason` AS `status_reason`, `scholarship_appeals`.`statement` AS `statement`, `scholarship_appeals`.`status` AS `status`, `scholarship_appeals`.`pending_slot` AS `pending_slot`, `scholarship_appeals`.`decision_reason` AS `decision_reason`, `scholarship_appeals`.`decided_by` AS `decided_by`, `scholarship_appeals`.`decided_at` AS `decided_at`, `scholarship_appeals`.`created_at` AS `created_at`, `scholarship_appeals`.`updated_at` AS `updated_at` FROM `scholarship_appeals` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_scholarship_applications`
--
DROP TABLE IF EXISTS `scholar_scholarship_applications`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_scholarship_applications`  AS SELECT `scholarship_applications`.`id` AS `id`, `scholarship_applications`.`application_no` AS `application_no`, `scholarship_applications`.`user_id` AS `user_id`, `scholarship_applications`.`scholarship_program_id` AS `scholarship_program_id`, `scholarship_applications`.`assigned_to` AS `assigned_to`, `scholarship_applications`.`academic_year` AS `academic_year`, `scholarship_applications`.`status` AS `status`, `scholarship_applications`.`enrollment_status` AS `enrollment_status`, `scholarship_applications`.`statement` AS `statement`, `scholarship_applications`.`form_data` AS `form_data`, `scholarship_applications`.`guardian_name` AS `guardian_name`, `scholarship_applications`.`guardian_occupation` AS `guardian_occupation`, `scholarship_applications`.`household_size` AS `household_size`, `scholarship_applications`.`monthly_household_income` AS `monthly_household_income`, `scholarship_applications`.`submitted_at` AS `submitted_at`, `scholarship_applications`.`decided_at` AS `decided_at`, `scholarship_applications`.`decided_by` AS `decided_by`, `scholarship_applications`.`decision_remarks` AS `decision_remarks`, `scholarship_applications`.`created_at` AS `created_at`, `scholarship_applications`.`updated_at` AS `updated_at`, `scholarship_applications`.`last_saved_step` AS `last_saved_step`, `scholarship_applications`.`declaration_accepted_at` AS `declaration_accepted_at`, `scholarship_applications`.`form_version` AS `form_version`, `scholarship_applications`.`adfc_form` AS `adfc_form`, `scholarship_applications`.`form_review` AS `form_review` FROM `scholarship_applications` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_scholarship_awards`
--
DROP TABLE IF EXISTS `scholar_scholarship_awards`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_scholarship_awards`  AS SELECT `scholarship_awards`.`id` AS `id`, `scholarship_awards`.`award_no` AS `award_no`, `scholarship_awards`.`scholarship_application_id` AS `scholarship_application_id`, `scholarship_awards`.`user_id` AS `user_id`, `scholarship_awards`.`scholarship_program_id` AS `scholarship_program_id`, `scholarship_awards`.`benefits` AS `benefits`, `scholarship_awards`.`start_date` AS `start_date`, `scholarship_awards`.`end_date` AS `end_date`, `scholarship_awards`.`recipient_status` AS `recipient_status`, `scholarship_awards`.`remarks` AS `remarks`, `scholarship_awards`.`awarded_by` AS `awarded_by`, `scholarship_awards`.`created_at` AS `created_at`, `scholarship_awards`.`updated_at` AS `updated_at`, `scholarship_awards`.`status_reason` AS `status_reason`, `scholarship_awards`.`status_changed_at` AS `status_changed_at`, `scholarship_awards`.`status_version` AS `status_version` FROM `scholarship_awards` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_scholarship_programs`
--
DROP TABLE IF EXISTS `scholar_scholarship_programs`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_scholarship_programs`  AS SELECT `scholarship_programs`.`id` AS `id`, `scholarship_programs`.`code` AS `code`, `scholarship_programs`.`name` AS `name`, `scholarship_programs`.`description` AS `description`, `scholarship_programs`.`category` AS `category`, `scholarship_programs`.`benefits` AS `benefits`, `scholarship_programs`.`eligibility_criteria` AS `eligibility_criteria`, `scholarship_programs`.`application_template` AS `application_template`, `scholarship_programs`.`renewal_template` AS `renewal_template`, `scholarship_programs`.`opening_date` AS `opening_date`, `scholarship_programs`.`deadline` AS `deadline`, `scholarship_programs`.`slots` AS `slots`, `scholarship_programs`.`status` AS `status`, `scholarship_programs`.`created_by` AS `created_by`, `scholarship_programs`.`created_at` AS `created_at`, `scholarship_programs`.`updated_at` AS `updated_at` FROM `scholarship_programs` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_scholarship_requirements`
--
DROP TABLE IF EXISTS `scholar_scholarship_requirements`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_scholarship_requirements`  AS SELECT `scholarship_requirements`.`id` AS `id`, `scholarship_requirements`.`scholarship_program_id` AS `scholarship_program_id`, `scholarship_requirements`.`name` AS `name`, `scholarship_requirements`.`description` AS `description`, `scholarship_requirements`.`is_required` AS `is_required`, `scholarship_requirements`.`allowed_types` AS `allowed_types`, `scholarship_requirements`.`max_size_kb` AS `max_size_kb`, `scholarship_requirements`.`created_at` AS `created_at`, `scholarship_requirements`.`updated_at` AS `updated_at` FROM `scholarship_requirements` ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_settings`
--
DROP TABLE IF EXISTS `scholar_settings`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_settings`  AS SELECT `system_settings`.`setting_id` AS `id`, `system_settings`.`module_code` AS `module_code`, `system_settings`.`setting_key` AS `key`, `system_settings`.`setting_value` AS `value`, `system_settings`.`updated_at` AS `updated_at` FROM `system_settings` WHERE `system_settings`.`module_code` = 'scholar'WITH CASCADED CHECK OPTION  ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_student_profiles`
--
DROP TABLE IF EXISTS `scholar_student_profiles`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_student_profiles`  AS SELECT `s`.`student_id` AS `id`, `u`.`id` AS `user_id`, `s`.`student_number` AS `student_id_no`, `s`.`first_name` AS `first_name`, `s`.`middle_name` AS `middle_name`, `s`.`last_name` AS `last_name`, `s`.`extension_name` AS `suffix`, `s`.`birthdate` AS `date_of_birth`, `s`.`contact_number` AS `contact_number`, `s`.`home_address` AS `address`, `ec`.`full_name` AS `emergency_contact_name`, `ec`.`phone` AS `emergency_contact_number`, coalesce(`pr`.`program_name`,`pd`.`course`) AS `course`, coalesce(`d`.`department_name`,`pd`.`department`) AS `department`, coalesce(cast(`e`.`year_level` as char charset utf8mb4),`pd`.`year_level`) AS `year_level`, CASE WHEN `e`.`enrollment_id` is not null THEN 'enrolled' ELSE `pd`.`enrollment_status` END AS `enrollment_status`, coalesce(`ap`.`academic_year`,`pd`.`academic_year`) AS `academic_year`, coalesce(`ap`.`semester`,`pd`.`semester`) AS `semester`, `gc`.`full_name` AS `parent_guardian_name`, `gc`.`occupation` AS `parent_guardian_occupation`, `hp`.`household_size` AS `household_size`, `hp`.`monthly_household_income` AS `monthly_household_income`, coalesce(`pd`.`profile_completed`,0) AS `profile_completed`, `s`.`created_at` AS `created_at`, `s`.`updated_at` AS `updated_at` FROM (((((((((`students` `s` join `scholar_users` `u` on(`u`.`student_id` = `s`.`student_id`)) left join `scholar_profile_details` `pd` on(`pd`.`student_id` = `s`.`student_id`)) left join `scholar_household_profiles` `hp` on(`hp`.`student_id` = `s`.`student_id`)) left join `enrollments` `e` on(`e`.`enrollment_id` = (select `en`.`enrollment_id` from (`enrollments` `en` join `academic_periods` `ep` on(`ep`.`period_id` = `en`.`period_id`)) where `en`.`student_id` = `s`.`student_id` and `en`.`enrollment_status` = 'Confirmed' order by `ep`.`is_current` desc,`ep`.`starts_on` desc,`en`.`enrollment_id` desc limit 1))) left join `programs` `pr` on(`pr`.`program_id` = `e`.`program_id`)) left join `departments` `d` on(`d`.`department_id` = `pr`.`department_id`)) left join `academic_periods` `ap` on(`ap`.`period_id` = `e`.`period_id`)) left join `student_contacts` `ec` on(`ec`.`contact_id` = (select `c`.`contact_id` from `student_contacts` `c` where `c`.`student_id` = `s`.`student_id` and `c`.`contact_role` = 'Emergency' order by `c`.`contact_id` limit 1))) left join `student_contacts` `gc` on(`gc`.`contact_id` = (select `c`.`contact_id` from `student_contacts` `c` where `c`.`student_id` = `s`.`student_id` and `c`.`contact_role` in ('Guardian','Father','Mother') order by field(`c`.`contact_role`,'Guardian','Father','Mother'),`c`.`contact_id` limit 1))) ;

-- --------------------------------------------------------

--
-- Structure for view `scholar_users`
--
DROP TABLE IF EXISTS `scholar_users`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `scholar_users`  AS SELECT `u`.`user_id` AS `id`, `u`.`full_name` AS `name`, `u`.`email` AS `email`, `u`.`password_hash` AS `password`, CASE WHEN exists(select 1 from (`user_access_roles` `ur` join `access_roles` `ar` on(`ar`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` AND `ur`.`module_code` = 'scholar' AND `ar`.`is_active` = 1 AND lcase(`ar`.`role_name`) in ('scholarship administrator','administrator','admin') limit 1) THEN 'admin' WHEN exists(select 1 from (`user_access_roles` `ur` join `access_roles` `ar` on(`ar`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` AND `ur`.`module_code` = 'scholar' AND `ar`.`is_active` = 1 AND lcase(`ar`.`role_name`) in ('scholarship staff','staff','evaluator') limit 1) THEN 'staff' WHEN exists(select 1 from (`user_access_roles` `ur` join `access_roles` `ar` on(`ar`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` AND `ur`.`module_code` = 'scholar' AND `ar`.`is_active` = 1 AND lcase(`ar`.`role_name`) in ('scholarship student','student') limit 1) THEN 'student' ELSE NULL END AS `role`, CASE WHEN `u`.`status` = 'Active' AND coalesce(`p`.`is_active`,1) = 1 THEN 'active' ELSE 'inactive' END AS `status`, `u`.`student_id` AS `student_id`, `u`.`email_verified_at` AS `email_verified_at`, `up`.`avatar_path` AS `avatar_path`, `p`.`remember_token` AS `remember_token`, `u`.`created_at` AS `created_at`, `u`.`updated_at` AS `updated_at` FROM ((`users` `u` left join `user_profiles` `up` on(`up`.`user_id` = `u`.`user_id`)) left join `scholar_user_preferences` `p` on(`p`.`user_id` = `u`.`user_id`)) where case when exists(select 1 from (`user_access_roles` `ur` join `access_roles` `ar` on(`ar`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` and `ur`.`module_code` = 'scholar' and `ar`.`is_active` = 1 and lcase(`ar`.`role_name`) in ('scholarship administrator','administrator','admin') limit 1) then 'admin' when exists(select 1 from (`user_access_roles` `ur` join `access_roles` `ar` on(`ar`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` and `ur`.`module_code` = 'scholar' and `ar`.`is_active` = 1 and lcase(`ar`.`role_name`) in ('scholarship staff','staff','evaluator') limit 1) then 'staff' when exists(select 1 from (`user_access_roles` `ur` join `access_roles` `ar` on(`ar`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` and `ur`.`module_code` = 'scholar' and `ar`.`is_active` = 1 and lcase(`ar`.`role_name`) in ('scholarship student','student') limit 1) then 'student' else NULL end is not null  ;

-- --------------------------------------------------------

--
-- Structure for view `vw_account_billing_access`
--
DROP TABLE IF EXISTS `vw_account_billing_access`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_account_billing_access`  AS SELECT `u`.`user_id` AS `id`, `u`.`username` AS `username`, CASE WHEN exists(select 1 from (`user_access_roles` `ur` join `access_roles` `r` on(`r`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` AND lcase(`ur`.`module_code`) = 'billing' AND lcase(`r`.`role_name`) = 'administrator' limit 1) THEN 'admin' WHEN exists(select 1 from (`user_access_roles` `ur` join `access_roles` `r` on(`r`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` AND lcase(`ur`.`module_code`) = 'billing' AND lcase(`r`.`role_name`) = 'cashier' limit 1) THEN 'cashier' WHEN exists(select 1 from (`user_access_roles` `ur` join `access_roles` `r` on(`r`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` AND lcase(`ur`.`module_code`) = 'billing' AND lcase(`r`.`role_name`) = 'registrar' limit 1) THEN 'registrar' WHEN exists(select 1 from (`user_access_roles` `ur` join `access_roles` `r` on(`r`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` AND lcase(`ur`.`module_code`) = 'billing' AND lcase(`r`.`role_name`) = 'student' limit 1) THEN 'student' ELSE 'other' END AS `role`, `u`.`student_id` AS `student_id`, `u`.`must_change_password` AS `must_change`, `u`.`full_name` AS `full_name`, `u`.`status` AS `status` FROM `users` AS `u` WHERE exists(select 1 from `user_access_roles` `ur` where `ur`.`user_id` = `u`.`user_id` AND lcase(`ur`.`module_code`) = 'billing' limit 1) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_available_programs`
--
DROP TABLE IF EXISTS `vw_available_programs`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_available_programs`  AS SELECT `p`.`program_id` AS `id`, `p`.`program_code` AS `code`, `p`.`program_name` AS `name` FROM `programs` AS `p` WHERE `p`.`status` = 'Active' ;

-- --------------------------------------------------------

--
-- Structure for view `vw_billing_accounts`
--
DROP TABLE IF EXISTS `vw_billing_accounts`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_billing_accounts`  AS SELECT `u`.`user_id` AS `id`, coalesce(`sa`.`legacy_login`,`u`.`username`) AS `username`, `u`.`password_hash` AS `password`, CASE WHEN exists(select 1 from (`user_access_roles` `ur` join `access_roles` `r` on(`r`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` AND `ur`.`module_code` = 'billing' AND lcase(`r`.`role_name`) = 'administrator' limit 1) THEN 'admin' WHEN exists(select 1 from (`user_access_roles` `ur` join `access_roles` `r` on(`r`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` AND `ur`.`module_code` = 'billing' AND lcase(`r`.`role_name`) = 'cashier' limit 1) THEN 'cashier' WHEN exists(select 1 from (`user_access_roles` `ur` join `access_roles` `r` on(`r`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` AND `ur`.`module_code` = 'billing' AND lcase(`r`.`role_name`) = 'registrar' limit 1) THEN 'registrar' WHEN exists(select 1 from (`user_access_roles` `ur` join `access_roles` `r` on(`r`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` AND `ur`.`module_code` = 'billing' AND lcase(`r`.`role_name`) = 'student' limit 1) THEN 'student' ELSE NULL END AS `role`, `u`.`student_id` AS `student_id`, `u`.`must_change_password` AS `must_change`, `u`.`full_name` AS `full_name`, `u`.`status` AS `status` FROM (`users` `u` left join `user_source_accounts` `sa` on(`sa`.`user_id` = `u`.`user_id` and `sa`.`source_system` = 'billing')) WHERE exists(select 1 from `user_access_roles` `ur` where `ur`.`user_id` = `u`.`user_id` AND `ur`.`module_code` = 'billing' limit 1) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_billing_audit`
--
DROP TABLE IF EXISTS `vw_billing_audit`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_billing_audit`  AS SELECT `a`.`log_id` AS `id`, `a`.`admin_user_id` AS `user_id`, coalesce(`a`.`details_text`,`a`.`description`,`a`.`action`) AS `action`, `a`.`created_at` AS `at` FROM `activity_logs` AS `a` WHERE `a`.`module_code` = 'billing' ;

-- --------------------------------------------------------

--
-- Structure for view `vw_billing_bills`
--
DROP TABLE IF EXISTS `vw_billing_bills`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_billing_bills`  AS SELECT `c`.`charge_id` AS `id`, `c`.`bill_uid` AS `uid`, `c`.`student_id` AS `student_id`, `c`.`fee_name_snapshot` AS `description`, `c`.`amount_snapshot` AS `amount`, `c`.`assessed_at` AS `created_at`, `c`.`enrollment_id` AS `enrollment_id`, `c`.`ref_key` AS `ref_key`, `c`.`category` AS `category`, `c`.`origin` AS `origin` FROM `enrollment_charges` AS `c` WHERE `c`.`bill_uid` is not null OR `c`.`billing_bill_id` is not null ;

-- --------------------------------------------------------

--
-- Structure for view `vw_billing_enrollments`
--
DROP TABLE IF EXISTS `vw_billing_enrollments`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_billing_enrollments`  AS SELECT `d`.`enrollment_id` AS `id`, `d`.`billing_uid` AS `uid`, `d`.`external_reference` AS `ext_ref`, `e`.`student_id` AS `student_id`, `ap`.`academic_year` AS `school_year`, CASE `ap`.`semester` WHEN '1st' THEN '1st Semester' WHEN '2nd' THEN '2nd Semester' ELSE `ap`.`semester` END AS `semester`, coalesce(`d`.`year_level_snapshot`,`e`.`year_level`) AS `year_level`, coalesce(`d`.`course_snapshot`,`p`.`program_code`) AS `course`, `d`.`student_type_snapshot` AS `student_type`, `d`.`units_snapshot` AS `units`, `d`.`lab_units_snapshot` AS `lab_units`, `d`.`plan` AS `plan`, `d`.`billing_status` AS `status`, coalesce(`d`.`source_label`,'enrollment-system') AS `source`, `d`.`feed_signature` AS `sig`, `d`.`assessed_at` AS `assessed_at`, `d`.`created_at` AS `created_at`, `d`.`updated_at` AS `updated_at` FROM (((`billing_enrollment_details` `d` join `enrollments` `e` on(`e`.`enrollment_id` = `d`.`enrollment_id`)) join `academic_periods` `ap` on(`ap`.`period_id` = `e`.`period_id`)) left join `programs` `p` on(`p`.`program_id` = `e`.`program_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_billing_enrollment_subjects`
--
DROP TABLE IF EXISTS `vw_billing_enrollment_subjects`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_billing_enrollment_subjects`  AS SELECT `es`.`enrollment_subject_id` AS `id`, `es`.`enrollment_id` AS `enrollment_id`, `sub`.`subject_code` AS `code`, `sub`.`subject_title` AS `title`, `sub`.`units` AS `units`, cast(0 as decimal(4,1)) AS `lab_units`, coalesce((select `l`.`schedule` from `vw_student_load_slip_lines` `l` where `l`.`student_id` = `e`.`student_id` and `l`.`period_id` = `e`.`period_id` and `l`.`subject` = `sub`.`subject_code` collate utf8mb4_unicode_ci limit 1),(select `v`.`schedule` from `vw_class_load_slip_details` `v` where `v`.`period_id` = `e`.`period_id` and `v`.`subject_id` = `sub`.`subject_id` and `v`.`section` = `b`.`block_code` collate utf8mb4_unicode_ci limit 1)) AS `schedule`, coalesce((select `l`.`room` from `vw_student_load_slip_lines` `l` where `l`.`student_id` = `e`.`student_id` and `l`.`period_id` = `e`.`period_id` and `l`.`subject` = `sub`.`subject_code` collate utf8mb4_unicode_ci limit 1),(select `v`.`room` from `vw_class_load_slip_details` `v` where `v`.`period_id` = `e`.`period_id` and `v`.`subject_id` = `sub`.`subject_id` and `v`.`section` = `b`.`block_code` collate utf8mb4_unicode_ci limit 1)) AS `room`, coalesce((select `l`.`instructor` from `vw_student_load_slip_lines` `l` where `l`.`student_id` = `e`.`student_id` and `l`.`period_id` = `e`.`period_id` and `l`.`subject` = `sub`.`subject_code` collate utf8mb4_unicode_ci limit 1),(select `v`.`instructor` from `vw_class_load_slip_details` `v` where `v`.`period_id` = `e`.`period_id` and `v`.`subject_id` = `sub`.`subject_id` and `v`.`section` = `b`.`block_code` collate utf8mb4_unicode_ci limit 1)) AS `instructor` FROM (((`enrollment_subjects` `es` join `enrollments` `e` on(`e`.`enrollment_id` = `es`.`enrollment_id`)) join `subjects` `sub` on(`sub`.`subject_id` = `es`.`subject_id`)) left join `blocks` `b` on(`b`.`block_id` = `e`.`block_id`)) WHERE ifnull(`es`.`subject_status`,'Enrolled') = 'Enrolled' ;

-- --------------------------------------------------------

--
-- Structure for view `vw_billing_fees`
--
DROP TABLE IF EXISTS `vw_billing_fees`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_billing_fees`  AS SELECT `f`.`id` AS `id`, `f`.`name` AS `name`, `f`.`kind` AS `kind`, `f`.`category` AS `category`, `f`.`amount` AS `amount`, `f`.`active` AS `active`, `f`.`course` AS `course`, `f`.`year_level` AS `year_level`, `f`.`semester` AS `semester`, `f`.`student_type` AS `student_type`, `f`.`extras` AS `extras` FROM `fees` AS `f` WHERE `f`.`module_code` in ('all','billing') ;

-- --------------------------------------------------------

--
-- Structure for view `vw_billing_payments`
--
DROP TABLE IF EXISTS `vw_billing_payments`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_billing_payments`  AS SELECT `p`.`id` AS `id`, `p`.`uid` AS `uid`, `p`.`student_id` AS `student_id`, `p`.`amount` AS `amount`, `p`.`or_no` AS `or_no`, `p`.`source` AS `source`, `p`.`paid_at` AS `paid_at`, `p`.`method` AS `method`, `p`.`ref_no` AS `ref_no`, `p`.`remarks` AS `remarks`, `p`.`received_by` AS `received_by`, `p`.`origin` AS `origin` FROM `payments` AS `p` WHERE `p`.`module_code` = 'billing' AND `p`.`payment_status` <> 'voided' ;

-- --------------------------------------------------------

--
-- Structure for view `vw_billing_programs`
--
DROP TABLE IF EXISTS `vw_billing_programs`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_billing_programs`  AS SELECT `p`.`program_id` AS `id`, `p`.`program_code` AS `code`, `p`.`program_name` AS `name`, if(`p`.`status` = 'Active',1,0) AS `active` FROM `programs` AS `p` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_billing_students`
--
DROP TABLE IF EXISTS `vw_billing_students`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_billing_students`  AS SELECT `s`.`student_id` AS `id`, `s`.`student_number` AS `student_no`, trim(concat(`s`.`last_name`,', ',`s`.`first_name`,if(nullif(`s`.`middle_name`,'') is null,'',concat(' ',`s`.`middle_name`)))) AS `name`, `d`.`course_snapshot` AS `course`, `d`.`year_level_snapshot` AS `year_level`, `d`.`school_year_snapshot` AS `school_year`, `d`.`semester_snapshot` AS `semester`, `d`.`units_snapshot` AS `units`, `s`.`email` AS `email`, `s`.`contact_number` AS `contact`, `d`.`billing_status` AS `status` FROM (`students` `s` join `student_billing_details` `d` on(`d`.`student_id` = `s`.`student_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_billing_terms`
--
DROP TABLE IF EXISTS `vw_billing_terms`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_billing_terms`  AS SELECT `ap`.`period_id` AS `id`, `ap`.`academic_year` AS `school_year`, CASE `ap`.`semester` WHEN '1st' THEN '1st Semester' WHEN '2nd' THEN '2nd Semester' ELSE `ap`.`semester` END AS `semester`, `ap`.`starts_on` AS `start_date`, `ap`.`ends_on` AS `end_date`, `b`.`due_prelim` AS `due_prelim`, `b`.`due_midterm` AS `due_midterm`, `b`.`due_prefinal` AS `due_prefinal`, `b`.`due_final` AS `due_final`, `b`.`is_current_billing` AS `is_current` FROM (`academic_periods` `ap` join `billing_period_settings` `b` on(`b`.`period_id` = `ap`.`period_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_class_load_slip_details`
--
DROP TABLE IF EXISTS `vw_class_load_slip_details`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_class_load_slip_details`  AS SELECT `ac`.`class_id` AS `class_id`, `ac`.`period_id` AS `period_id`, `ap`.`academic_year` AS `academic_year`, `ap`.`semester` AS `semester`, `ac`.`program_id` AS `program_id`, `ac`.`subject_id` AS `subject_id`, `ac`.`class_code` AS `code`, coalesce(`ps`.`program_subject_code`,`s`.`subject_code`) AS `subject`, `s`.`subject_title` AS `subject_description`, `s`.`description` AS `full_catalog_description`, coalesce(`ps`.`units_override`,`s`.`units`) AS `unit`, `ac`.`section` AS `section`, `meetings`.`schedule_text` AS `schedule`, `meetings`.`room_text` AS `room`, `u`.`full_name` AS `instructor` FROM ((((((`academic_classes` `ac` join `subjects` `s` on(`s`.`subject_id` = `ac`.`subject_id`)) left join `academic_periods` `ap` on(`ap`.`period_id` = `ac`.`period_id`)) left join `program_subjects` `ps` on(`ps`.`program_id` = `ac`.`program_id` and `ps`.`subject_id` = `ac`.`subject_id` and `ps`.`curriculum_version` = 'default')) left join `instructors` `i` on(`i`.`instructor_id` = `ac`.`instructor_id`)) left join `users` `u` on(`u`.`user_id` = `i`.`user_id`)) left join (select `m`.`class_id` AS `class_id`,group_concat(concat(left(`m`.`day_of_week`,3),' ',time_format(`m`.`start_time`,'%h:%i %p'),'-',time_format(`m`.`end_time`,'%h:%i %p'),' (',`m`.`class_type`,')') order by field(`m`.`day_of_week`,'Monday','Tuesday','Wednesday','Thursday','Friday','Saturday') ASC,`m`.`start_time` ASC separator ' / ') AS `schedule_text`,group_concat(distinct `r`.`room_code` order by `r`.`room_code` ASC separator ', ') AS `room_text` from (`class_meetings` `m` join `rooms` `r` on(`r`.`room_id` = `m`.`room_id`)) where `m`.`status` in ('Draft','Published') group by `m`.`class_id`) `meetings` on(`meetings`.`class_id` = `ac`.`class_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_enrollment_admin_accounts`
--
DROP TABLE IF EXISTS `vw_enrollment_admin_accounts`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_enrollment_admin_accounts`  AS SELECT `u`.`user_id` AS `admin_user_id`, `u`.`username` AS `username`, `u`.`email` AS `email`, `u`.`password_hash` AS `password_hash`, `u`.`full_name` AS `full_name`, CASE WHEN exists(select 1 from (`user_access_roles` `ur_admin` join `access_roles` `ar_admin` on(`ar_admin`.`role_id` = `ur_admin`.`role_id`)) where `ur_admin`.`user_id` = `u`.`user_id` AND lcase(`ur_admin`.`module_code`) in ('enrollment','enrollment_management','enrollment-management') AND `ar_admin`.`role_name` = 'Administrator' limit 1) THEN 'Administrator' ELSE 'Enrollment Personnel' END AS `role`, `u`.`status` AS `status`, `u`.`last_login` AS `last_login`, `u`.`created_at` AS `created_at`, `u`.`updated_at` AS `updated_at` FROM `users` AS `u` WHERE exists(select 1 from (`user_access_roles` `ur` join `access_roles` `ar` on(`ar`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` AND lcase(`ur`.`module_code`) in ('enrollment','enrollment_management','enrollment-management') AND `ar`.`role_name` in ('Administrator','Enrollment Personnel') limit 1) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_event_student_profiles`
--
DROP TABLE IF EXISTS `vw_event_student_profiles`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_event_student_profiles`  AS SELECT `u`.`user_id` AS `user_id`, `e`.`program_id` AS `course_id`, `e`.`year_level` AS `year_level`, `b`.`block_code` AS `section`, `st`.`consent_at` AS `consent_at`, `st`.`consent_version` AS `consent_version`, coalesce(`st`.`guardian_consent`,0) AS `guardian_consent`, coalesce(`st`.`face_enrolled`,0) AS `face_enrolled` FROM (((`users` `u` join `enrollments` `e` on(`e`.`student_id` = `u`.`student_id` and `e`.`enrollment_status` = 'Confirmed' and `e`.`enrollment_id` = (select `e2`.`enrollment_id` from `enrollments` `e2` where `e2`.`student_id` = `u`.`student_id` and `e2`.`enrollment_status` = 'Confirmed' order by `e2`.`period_id` desc,`e2`.`enrollment_id` desc limit 1))) left join `blocks` `b` on(`b`.`block_id` = `e`.`block_id`)) left join `event_user_preferences` `st` on(`st`.`user_id` = `u`.`user_id`)) WHERE `u`.`student_id` is not null ;

-- --------------------------------------------------------

--
-- Structure for view `vw_event_user_access`
--
DROP TABLE IF EXISTS `vw_event_user_access`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_event_user_access`  AS SELECT `x`.`id` AS `id`, `x`.`role` AS `role`, `x`.`login_id` AS `login_id`, `x`.`full_name` AS `full_name`, `x`.`email` AS `email`, `x`.`password_hash` AS `password_hash`, `x`.`status` AS `status`, `x`.`must_change_pw` AS `must_change_pw`, `x`.`rep_enabled` AS `rep_enabled`, `x`.`failed_logins` AS `failed_logins`, `x`.`locked_until` AS `locked_until`, `x`.`last_login_at` AS `last_login_at`, `x`.`created_at` AS `created_at` FROM (select `u`.`user_id` AS `id`,case when exists(select 1 from (`user_access_roles` `ur` join `access_roles` `ar` on(`ar`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` and `ar`.`role_name` = 'EventTrack Administrator' and `ar`.`is_active` = 1 limit 1) then 'admin' when exists(select 1 from (`user_access_roles` `ur` join `access_roles` `ar` on(`ar`.`role_id` = `ur`.`role_id`)) where `ur`.`user_id` = `u`.`user_id` and `ar`.`role_name` = 'EventTrack Representative' and `ar`.`is_active` = 1 limit 1) then 'representative' when `u`.`student_id` is not null then 'student' else NULL end AS `role`,coalesce(nullif(`s`.`student_number`,''),`u`.`username`,`u`.`email`) AS `login_id`,`u`.`full_name` AS `full_name`,`u`.`email` AS `email`,`u`.`password_hash` AS `password_hash`,case when `u`.`status` = 'Pending' then 'invited' when `u`.`status` <> 'Active' or coalesce(`st`.`suspended`,0) = 1 or `s`.`student_id` is not null and `s`.`record_status` <> 'Active' then 'suspended' else 'active' end AS `status`,0 AS `must_change_pw`,coalesce(`st`.`rep_enabled`,0) AS `rep_enabled`,coalesce(`st`.`failed_logins`,0) AS `failed_logins`,`st`.`locked_until` AS `locked_until`,`u`.`last_login` AS `last_login_at`,`u`.`created_at` AS `created_at` from ((`users` `u` left join `students` `s` on(`s`.`student_id` = `u`.`student_id`)) left join `event_user_preferences` `st` on(`st`.`user_id` = `u`.`user_id`))) AS `x` WHERE `x`.`role` is not null ;

-- --------------------------------------------------------

--
-- Structure for view `vw_grade_academic_periods`
--
DROP TABLE IF EXISTS `vw_grade_academic_periods`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_grade_academic_periods`  AS SELECT `academic_periods`.`period_id` AS `id`, `academic_periods`.`academic_year` AS `school_year`, CASE `academic_periods`.`semester` WHEN '1st' THEN '1st Semester' WHEN '2nd' THEN '2nd Semester' ELSE `academic_periods`.`semester` END AS `semester`, `academic_periods`.`is_current` AS `is_current` FROM `academic_periods` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_grade_class_enrollments`
--
DROP TABLE IF EXISTS `vw_grade_class_enrollments`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_grade_class_enrollments`  AS SELECT `es`.`enrollment_subject_id` AS `id`, `e`.`student_id` AS `student_id`, `ac`.`class_id` AS `offering_id`, date_format(`es`.`created_at`,'%Y-%m-%d %H:%i:%s') AS `created_at` FROM (((`enrollments` `e` join `enrollment_subjects` `es` on(`es`.`enrollment_id` = `e`.`enrollment_id`)) join `blocks` `b` on(`b`.`block_id` = `e`.`block_id`)) join `academic_classes` `ac` on(`ac`.`period_id` = `e`.`period_id` and `ac`.`subject_id` = `es`.`subject_id` and `ac`.`section` = `b`.`block_code`)) WHERE `e`.`enrollment_status` <> 'Cancelled' AND `es`.`subject_status` <> 'Dropped'union all select 1000000000 + `x`.`id` AS `id`,`x`.`student_id` AS `student_id`,coalesce(`cm`.`class_id`,`x`.`offering_id`) AS `offering_id`,`x`.`created_at` AS `created_at` from (`grade_kiosk_extra_enrollments` `x` left join `class_id_mappings` `cm` on(`cm`.`source_system` = 'gradekiosk' and `cm`.`legacy_class_id` = `x`.`offering_id`))  ;

-- --------------------------------------------------------

--
-- Structure for view `vw_grade_student_roster`
--
DROP TABLE IF EXISTS `vw_grade_student_roster`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_grade_student_roster`  AS SELECT `s`.`student_id` AS `id`, `s`.`student_number` AS `student_no`, `s`.`last_name` AS `last_name`, `s`.`first_name` AS `first_name`, ifnull(`s`.`middle_name`,'') AS `middle_name`, ifnull(`p`.`program_code`,'') AS `course`, ifnull(`le`.`year_level`,1) AS `year_level`, `b`.`block_code` AS `block`, `s`.`email` AS `email`, if(ifnull(`le`.`year_level`,0) >= 4,1,0) AS `is_graduating`, if(ifnull(`s`.`record_status`,'Active') = 'Active',1,0) AS `active`, `s`.`created_at` AS `created_at` FROM (((`students` `s` left join `enrollments` `le` on(`le`.`enrollment_id` = (select `e2`.`enrollment_id` from (`enrollments` `e2` join `academic_periods` `ap` on(`ap`.`period_id` = `e2`.`period_id`)) where `e2`.`student_id` = `s`.`student_id` order by `ap`.`academic_year` desc,`ap`.`semester` desc,`e2`.`enrollment_id` desc limit 1))) left join `programs` `p` on(`p`.`program_id` = `le`.`program_id`)) left join `blocks` `b` on(`b`.`block_id` = `le`.`block_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_grade_subject_catalog`
--
DROP TABLE IF EXISTS `vw_grade_subject_catalog`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_grade_subject_catalog`  AS SELECT `subjects`.`subject_id` AS `id`, `subjects`.`subject_code` AS `code`, `subjects`.`subject_title` AS `title`, `subjects`.`units` AS `units` FROM `subjects` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_prior_learning_application_summary`
--
DROP TABLE IF EXISTS `vw_prior_learning_application_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_prior_learning_application_summary`  AS SELECT `a`.`id` AS `application_id`, `a`.`user_id` AS `user_id`, `a`.`reference_no` AS `reference_no`, `a`.`status` AS `status`, `a`.`submitted_at` AS `submitted_at`, `u`.`full_name` AS `account_full_name`, `u`.`email` AS `email`, `d`.`applicant_last_name_snapshot` AS `applicant_last_name_snapshot`, `d`.`applicant_first_name_snapshot` AS `applicant_first_name_snapshot`, `d`.`applicant_middle_name_snapshot` AS `applicant_middle_name_snapshot`, `a`.`address_line` AS `address_line`, `a`.`city` AS `city`, `a`.`province` AS `province`, `d`.`postal_code` AS `postal_code`, coalesce(`d`.`telephone_numbers`,`u`.`contact_phone`) AS `telephone_numbers`, `a`.`date_of_birth` AS `date_of_birth`, `d`.`place_of_birth` AS `place_of_birth`, `a`.`civil_status` AS `civil_status`, `a`.`gender` AS `sex`, `a`.`nationality` AS `nationality`, `d`.`languages_and_dialects` AS `languages_and_dialects`, `d`.`application_goals` AS `application_goals`, `d`.`personal_learning_time_plan` AS `personal_learning_time_plan`, `d`.`overseas_accreditation_plan` AS `overseas_accreditation_plan`, `d`.`planned_completion` AS `planned_completion`, (select coalesce(`pp`.`program_text_snapshot`,`p`.`program_name`) from (`prior_learning_program_preferences` `pp` left join `programs` `p` on(`p`.`program_id` = `pp`.`program_id`)) where `pp`.`application_id` = `a`.`id` and `pp`.`priority_number` = 1) AS `first_priority`, (select coalesce(`pp`.`program_text_snapshot`,`p`.`program_name`) from (`prior_learning_program_preferences` `pp` left join `programs` `p` on(`p`.`program_id` = `pp`.`program_id`)) where `pp`.`application_id` = `a`.`id` and `pp`.`priority_number` = 2) AS `second_priority`, (select coalesce(`pp`.`program_text_snapshot`,`p`.`program_name`) from (`prior_learning_program_preferences` `pp` left join `programs` `p` on(`p`.`program_id` = `pp`.`program_id`)) where `pp`.`application_id` = `a`.`id` and `pp`.`priority_number` = 3) AS `third_priority` FROM ((`applications` `a` join `users` `u` on(`u`.`user_id` = `a`.`user_id`)) left join `prior_learning_application_details` `d` on(`d`.`application_id` = `a`.`id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_prior_learning_document_checklist`
--
DROP TABLE IF EXISTS `vw_prior_learning_document_checklist`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_prior_learning_document_checklist`  AS SELECT `a`.`id` AS `application_id`, `r`.`requirement_code` AS `requirement_code`, `r`.`document_label` AS `document_label`, `r`.`requirement_kind` AS `requirement_kind`, `r`.`notes` AS `notes`, `r`.`sort_order` AS `sort_order`, (select `up`.`id` from `uploads` `up` where `up`.`application_id` = `a`.`id` and `up`.`requirement_key` = `r`.`requirement_code` order by `up`.`created_at` desc,`up`.`id` desc limit 1) AS `latest_upload_id`, (select `up`.`status` from `uploads` `up` where `up`.`application_id` = `a`.`id` and `up`.`requirement_key` = `r`.`requirement_code` order by `up`.`created_at` desc,`up`.`id` desc limit 1) AS `latest_upload_status`, `pr`.`received_physical_original` AS `received_physical_original`, `pr`.`copies_received` AS `copies_received`, `pr`.`received_at` AS `received_at`, `pr`.`received_by_user_id` AS `received_by_user_id` FROM ((`applications` `a` join `prior_learning_document_requirements` `r`) left join `prior_learning_document_receipts` `pr` on(`pr`.`application_id` = `a`.`id` and `pr`.`requirement_code` = `r`.`requirement_code`)) WHERE `r`.`is_active` = 1 ;

-- --------------------------------------------------------

--
-- Structure for view `vw_program_blocks`
--
DROP TABLE IF EXISTS `vw_program_blocks`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_program_blocks`  AS SELECT min(`b`.`block_id`) AS `id`, `b`.`program_id` AS `course_id`, `b`.`block_code` AS `name` FROM `blocks` AS `b` WHERE `b`.`status` = 'Active' GROUP BY `b`.`program_id`, `b`.`block_code` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_registration_form_part_a`
--
DROP TABLE IF EXISTS `vw_registration_form_part_a`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_registration_form_part_a`  AS SELECT `e`.`enrollment_id` AS `enrollment_id`, `e`.`enrollment_number` AS `enrollment_number`, `e`.`student_id` AS `student_id`, `e`.`registration_student_type` AS `new_or_old_student`, `s`.`student_number` AS `student_number`, `s`.`last_name` AS `last_name`, `s`.`first_name` AS `first_name`, `s`.`extension_name` AS `extension_name`, `s`.`middle_name` AS `middle_name`, timestampdiff(YEAR,`s`.`birthdate`,cast(coalesce(`e`.`registration_received_at`,`e`.`created_at`) as date)) AS `age_at_registration`, `s`.`birthdate` AS `birthdate`, `s`.`birth_city_municipality` AS `birth_city_municipality`, `s`.`birth_province` AS `birth_province`, `s`.`birth_place` AS `legacy_birth_place`, `s`.`gender` AS `gender`, `s`.`civil_status` AS `civil_status`, `s`.`religion` AS `religion`, `s`.`nationality` AS `nationality`, `s`.`contact_number` AS `cellphone_number`, `s`.`email` AS `email`, `s`.`home_house_number` AS `home_house_number`, `s`.`home_street_barangay` AS `home_street_barangay`, `s`.`home_city_municipality` AS `home_city_municipality`, `s`.`home_province` AS `home_province`, `s`.`home_address` AS `home_address`, (select `c`.`full_name` from `student_contacts` `c` where `c`.`student_id` = `e`.`student_id` and `c`.`contact_role` = 'Father' order by `c`.`updated_at` desc,`c`.`contact_id` desc limit 1) AS `father_name`, (select `c`.`occupation` from `student_contacts` `c` where `c`.`student_id` = `e`.`student_id` and `c`.`contact_role` = 'Father' order by `c`.`updated_at` desc,`c`.`contact_id` desc limit 1) AS `father_occupation`, (select coalesce(nullif(`c`.`maiden_name`,''),`c`.`full_name`) from `student_contacts` `c` where `c`.`student_id` = `e`.`student_id` and `c`.`contact_role` = 'Mother' order by `c`.`updated_at` desc,`c`.`contact_id` desc limit 1) AS `mother_maiden_name`, (select `c`.`occupation` from `student_contacts` `c` where `c`.`student_id` = `e`.`student_id` and `c`.`contact_role` = 'Mother' order by `c`.`updated_at` desc,`c`.`contact_id` desc limit 1) AS `mother_occupation`, (select `c`.`full_name` from `student_contacts` `c` where `c`.`student_id` = `e`.`student_id` and `c`.`contact_role` = 'Guardian' order by `c`.`updated_at` desc,`c`.`contact_id` desc limit 1) AS `guardian_name`, (select `c`.`postal_address` from `student_contacts` `c` where `c`.`student_id` = `e`.`student_id` and `c`.`contact_role` = 'Guardian' order by `c`.`updated_at` desc,`c`.`contact_id` desc limit 1) AS `guardian_address`, (select `c`.`phone` from `student_contacts` `c` where `c`.`student_id` = `e`.`student_id` and `c`.`contact_role` = 'Guardian' order by `c`.`updated_at` desc,`c`.`contact_id` desc limit 1) AS `guardian_contact_number`, (select `sh`.`school_name` from `student_school_history` `sh` where `sh`.`student_id` = `e`.`student_id` and `sh`.`is_last_attended` = 1 order by `sh`.`recorded_at` desc,`sh`.`school_history_id` desc limit 1) AS `school_last_attended`, (select `sh`.`school_address` from `student_school_history` `sh` where `sh`.`student_id` = `e`.`student_id` and `sh`.`is_last_attended` = 1 order by `sh`.`recorded_at` desc,`sh`.`school_history_id` desc limit 1) AS `school_address`, (select `sh`.`school_year` from `student_school_history` `sh` where `sh`.`student_id` = `e`.`student_id` and `sh`.`is_last_attended` = 1 order by `sh`.`recorded_at` desc,`sh`.`school_history_id` desc limit 1) AS `last_school_year`, (select `sh`.`semester` from `student_school_history` `sh` where `sh`.`student_id` = `e`.`student_id` and `sh`.`is_last_attended` = 1 order by `sh`.`recorded_at` desc,`sh`.`school_history_id` desc limit 1) AS `last_school_semester`, `p`.`program_code` AS `course`, `e`.`year_level` AS `year_level`, `ap`.`academic_year` AS `academic_year`, `ap`.`semester` AS `semester`, `e`.`major_field` AS `major_field`, `e`.`minor_field` AS `minor_field`, `e`.`enrollment_status` AS `enrollment_status`, `e`.`registration_received_at` AS `registration_received_at`, `e`.`registration_received_by` AS `registration_received_by` FROM (((`enrollments` `e` join `students` `s` on(`s`.`student_id` = `e`.`student_id`)) join `programs` `p` on(`p`.`program_id` = `e`.`program_id`)) join `academic_periods` `ap` on(`ap`.`period_id` = `e`.`period_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_registration_form_part_b`
--
DROP TABLE IF EXISTS `vw_registration_form_part_b`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_registration_form_part_b`  AS SELECT `e`.`enrollment_id` AS `enrollment_id`, `e`.`student_id` AS `student_id`, `es`.`enrollment_subject_id` AS `enrollment_subject_id`, (select `ac`.`class_code` from (`class_enrollments` `ce` join `academic_classes` `ac` on(`ac`.`class_id` = `ce`.`class_id`)) where `ce`.`student_id` = `e`.`student_id` and `ac`.`subject_id` = `es`.`subject_id` and `ac`.`period_id` = `e`.`period_id` and `ce`.`membership_status` <> 'Withdrawn' order by `ce`.`enrolled_at` desc,`ce`.`enrollment_id` desc limit 1) AS `code_no`, coalesce(`ps`.`program_subject_code`,`s`.`subject_code`) AS `subject_code`, `s`.`subject_title` AS `subject_description`, `s`.`description` AS `catalog_description`, coalesce(`ps`.`units_override`,`s`.`units`) AS `units`, `a`.`official_name_snapshot` AS `approving_official`, `a`.`approved_by_user_id` AS `approved_by_user_id`, `a`.`approved_at` AS `approved_at`, `a`.`signature_reference` AS `signature_reference`, `es`.`subject_status` AS `subject_status` FROM ((((`enrollments` `e` join `enrollment_subjects` `es` on(`es`.`enrollment_id` = `e`.`enrollment_id`)) join `subjects` `s` on(`s`.`subject_id` = `es`.`subject_id`)) left join `program_subjects` `ps` on(`ps`.`program_id` = `e`.`program_id` and `ps`.`subject_id` = `es`.`subject_id` and `ps`.`curriculum_version` = 'default')) left join `enrollment_subject_approvals` `a` on(`a`.`enrollment_subject_id` = `es`.`enrollment_subject_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_registration_form_part_c_offices`
--
DROP TABLE IF EXISTS `vw_registration_form_part_c_offices`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_registration_form_part_c_offices`  AS SELECT `a`.`enrollment_id` AS `enrollment_id`, `a`.`office` AS `office`, `a`.`action_taken` AS `action_taken`, `a`.`processor_user_id` AS `processor_user_id`, coalesce(`a`.`processor_name_snapshot`,`u`.`full_name`) AS `processor_name`, `a`.`processed_at` AS `action_date`, `a`.`remarks` AS `remarks` FROM (`enrollment_office_actions` `a` left join `users` `u` on(`u`.`user_id` = `a`.`processor_user_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_registration_form_part_c_payments`
--
DROP TABLE IF EXISTS `vw_registration_form_part_c_payments`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_registration_form_part_c_payments`  AS SELECT `al`.`enrollment_id` AS `enrollment_id`, `al`.`payment_id` AS `payment_id`, `al`.`allocated_amount` AS `initial_payment_amount`, `p`.`or_no` AS `official_receipt_number`, `p`.`paid_at` AS `payment_date`, `p`.`received_by` AS `cashier_user_id`, `u`.`full_name` AS `cashier_name`, `p`.`method` AS `payment_method`, `p`.`source` AS `payment_source` FROM ((`enrollment_payment_allocations` `al` join `payments` `p` on(`p`.`id` = `al`.`payment_id`)) left join `users` `u` on(`u`.`user_id` = `p`.`received_by`)) WHERE `al`.`is_initial_payment` = 1 ;

-- --------------------------------------------------------

--
-- Structure for view `vw_registration_form_part_d_schedule`
--
DROP TABLE IF EXISTS `vw_registration_form_part_d_schedule`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_registration_form_part_d_schedule`  AS SELECT `e`.`enrollment_id` AS `enrollment_id`, `e`.`student_id` AS `student_id`, `ac`.`class_id` AS `class_id`, `m`.`day_of_week` AS `day_of_week`, CASE WHEN `m`.`day_of_week` in ('Monday','Wednesday','Friday') THEN 'M-W-F' ELSE 'T-TH-S' END AS `form_day_group`, `m`.`start_time` AS `start_time`, `m`.`end_time` AS `end_time`, `ac`.`class_code` AS `code_no`, coalesce(`ps`.`program_subject_code`,`s`.`subject_code`) AS `subject_code`, `s`.`subject_title` AS `subject_description`, `r`.`room_code` AS `room`, `m`.`class_type` AS `class_type`, `m`.`status` AS `meeting_status` FROM ((((((`enrollments` `e` join `class_enrollments` `ce` on(`ce`.`student_id` = `e`.`student_id` and `ce`.`membership_status` <> 'Withdrawn')) join `academic_classes` `ac` on(`ac`.`class_id` = `ce`.`class_id` and `ac`.`period_id` = `e`.`period_id`)) join `class_meetings` `m` on(`m`.`class_id` = `ac`.`class_id` and `m`.`status` in ('Draft','Published'))) join `rooms` `r` on(`r`.`room_id` = `m`.`room_id`)) join `subjects` `s` on(`s`.`subject_id` = `ac`.`subject_id`)) left join `program_subjects` `ps` on(`ps`.`program_id` = `e`.`program_id` and `ps`.`subject_id` = `ac`.`subject_id` and `ps`.`curriculum_version` = 'default')) WHERE `e`.`enrollment_status` <> 'Cancelled' ;

-- --------------------------------------------------------

--
-- Structure for view `vw_student_load_slip_lines`
--
DROP TABLE IF EXISTS `vw_student_load_slip_lines`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_student_load_slip_lines`  AS SELECT `ce`.`student_id` AS `student_id`, `ce`.`membership_status` AS `membership_status`, `v`.`class_id` AS `class_id`, `v`.`period_id` AS `period_id`, `v`.`academic_year` AS `academic_year`, `v`.`semester` AS `semester`, `e`.`program_id` AS `student_program_id`, `v`.`code` AS `code`, coalesce(`ps`.`program_subject_code`,`s`.`subject_code`) AS `subject`, `s`.`subject_title` AS `subject_description`, `s`.`description` AS `full_catalog_description`, coalesce(`ps`.`units_override`,`s`.`units`) AS `unit`, `v`.`section` AS `section`, `v`.`schedule` AS `schedule`, `v`.`room` AS `room`, `v`.`instructor` AS `instructor` FROM ((((`class_enrollments` `ce` join `vw_class_load_slip_details` `v` on(`v`.`class_id` = `ce`.`class_id`)) join `subjects` `s` on(`s`.`subject_id` = `v`.`subject_id`)) left join `enrollments` `e` on(`e`.`enrollment_id` = (select `e2`.`enrollment_id` from `enrollments` `e2` where `e2`.`student_id` = `ce`.`student_id` and `e2`.`period_id` = `v`.`period_id` and `e2`.`enrollment_status` = 'Confirmed' order by `e2`.`enrollment_id` desc limit 1))) left join `program_subjects` `ps` on(`ps`.`program_id` = `e`.`program_id` and `ps`.`subject_id` = `v`.`subject_id` and `ps`.`curriculum_version` = 'default')) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_student_published_grades`
--
DROP TABLE IF EXISTS `vw_student_published_grades`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `vw_student_published_grades`  AS SELECT `g`.`id` AS `grade_id`, `g`.`student_id` AS `student_id`, `g`.`class_id` AS `class_id`, `ac`.`class_code` AS `class_code`, `s`.`subject_code` AS `subject_code`, `s`.`subject_title` AS `subject_title`, `g`.`grade` AS `grade`, `g`.`grade_label` AS `grade_label`, `g`.`grading_scale` AS `grading_scale`, `ap`.`academic_year` AS `academic_year`, `ap`.`semester` AS `semester`, `g`.`graded_at` AS `graded_at`, `g`.`status` AS `status` FROM ((((`grades` `g` join `academic_classes` `ac` on(`ac`.`class_id` = `g`.`class_id`)) join `subjects` `s` on(`s`.`subject_id` = `ac`.`subject_id`)) left join `academic_periods` `ap` on(`ap`.`period_id` = `ac`.`period_id`)) left join `grade_release_policies` `pol` on(`pol`.`period_id` = `ac`.`period_id`)) WHERE `g`.`module_code` = 'class_grading' AND `g`.`status` = 'published' AND (`pol`.`publish_after` is null OR `pol`.`publish_after` <= current_timestamp()) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `academic_classes`
--
ALTER TABLE `academic_classes`
  ADD PRIMARY KEY (`class_id`),
  ADD UNIQUE KEY `class_uid` (`class_uid`),
  ADD UNIQUE KEY `uq_academic_class_code_period` (`class_code`,`period_id`),
  ADD KEY `fk_shared_class_program` (`program_id`),
  ADD KEY `fk_shared_class_subject` (`subject_id`),
  ADD KEY `fk_shared_class_period` (`period_id`),
  ADD KEY `fk_shared_class_instructor` (`instructor_id`);

--
-- Indexes for table `academic_periods`
--
ALTER TABLE `academic_periods`
  ADD PRIMARY KEY (`period_id`),
  ADD UNIQUE KEY `uq_period` (`academic_year`,`semester`);

--
-- Indexes for table `access_permissions`
--
ALTER TABLE `access_permissions`
  ADD PRIMARY KEY (`permission_id`),
  ADD UNIQUE KEY `permission_code` (`permission_code`);

--
-- Indexes for table `access_roles`
--
ALTER TABLE `access_roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- Indexes for table `access_role_permissions`
--
ALTER TABLE `access_role_permissions`
  ADD PRIMARY KEY (`role_id`,`permission_id`),
  ADD KEY `fk_access_permission` (`permission_id`);

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD UNIQUE KEY `uq_activity_source` (`legacy_source`,`legacy_event_id`),
  ADD KEY `fk_log_admin` (`admin_user_id`);

--
-- Indexes for table `adjustments`
--
ALTER TABLE `adjustments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uid` (`uid`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `ix_adj_enr` (`enrollment_id`);

--
-- Indexes for table `admission_applicants`
--
ALTER TABLE `admission_applicants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reference_code` (`reference_code`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `fk_admit_program_shared` (`program_id`);

--
-- Indexes for table `admission_exam_results`
--
ALTER TABLE `admission_exam_results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_admit_evaluations_0_admit_applicants` (`applicant_id`),
  ADD KEY `fk_admit_evaluations_1_users` (`evaluator_id`);

--
-- Indexes for table `admission_interviews`
--
ALTER TABLE `admission_interviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_admit_interviews_0_admit_applicants` (`applicant_id`),
  ADD KEY `fk_admit_interviews_1_users` (`interviewer_id`),
  ADD KEY `fk_admit_interviews_2_admit_interview_slots` (`slot_id`);

--
-- Indexes for table `admission_interview_slots`
--
ALTER TABLE `admission_interview_slots`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_admit_interview_slots_0_users` (`interviewer_id`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`announcement_id`),
  ADD KEY `fk_shared_announcement_by` (`created_by`),
  ADD KEY `fk_shared_announcement_class` (`class_id`);

--
-- Indexes for table `applications`
--
ALTER TABLE `applications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `application_enrollment_links`
--
ALTER TABLE `application_enrollment_links`
  ADD PRIMARY KEY (`application_id`),
  ADD UNIQUE KEY `enrollment_reference` (`enrollment_reference`),
  ADD UNIQUE KEY `uq_application_enrollment_shared` (`enrollment_id`),
  ADD KEY `verified_by` (`verified_by`);

--
-- Indexes for table `appointments_preregistrations`
--
ALTER TABLE `appointments_preregistrations`
  ADD PRIMARY KEY (`pre_reg_id`),
  ADD UNIQUE KEY `pre_reg_code` (`pre_reg_code`),
  ADD KEY `fk_prereg_visitor` (`visitor_id`),
  ADD KEY `fk_prereg_host` (`host_user_id`),
  ADD KEY `fk_prereg_destination` (`destination_id`),
  ADD KEY `fk_prereg_approver` (`approved_by_user_id`),
  ADD KEY `idx_prereg_date` (`expected_arrival_date`,`approval_status`);

--
-- Indexes for table `assessments`
--
ALTER TABLE `assessments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assets`
--
ALTER TABLE `assets`
  ADD PRIMARY KEY (`asset_id`),
  ADD UNIQUE KEY `assets_asset_tag_unique` (`asset_tag`),
  ADD KEY `assets_location_id_foreign` (`location_id`);

--
-- Indexes for table `asset_inspections`
--
ALTER TABLE `asset_inspections`
  ADD PRIMARY KEY (`inspection_id`),
  ADD KEY `inspections_personnel_employee_id_foreign` (`personnel_employee_id`),
  ADD KEY `inspections_created_by_employee_id_foreign` (`created_by_employee_id`),
  ADD KEY `inspections_reviewed_by_employee_id_foreign` (`reviewed_by_employee_id`),
  ADD KEY `inspections_inspection_date_index` (`inspection_date`);

--
-- Indexes for table `asset_locations`
--
ALTER TABLE `asset_locations`
  ADD PRIMARY KEY (`location_id`);

--
-- Indexes for table `assignment_submissions`
--
ALTER TABLE `assignment_submissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `submissions_student_unique` (`assignment_id`,`student_id`),
  ADD KEY `submissions_student_fk` (`student_id`),
  ADD KEY `submissions_grader_fk` (`graded_by`);

--
-- Indexes for table `attendance_change_requests`
--
ALTER TABLE `attendance_change_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_appr_user` (`requested_by_user_id`,`status`),
  ADD KEY `ix_appr_status` (`status`),
  ADD KEY `fk_attend_approval_student` (`student_id`),
  ADD KEY `fk_attend_approval_decider` (`decided_by_user_id`);

--
-- Indexes for table `attendance_email_receipts`
--
ALTER TABLE `attendance_email_receipts`
  ADD PRIMARY KEY (`record_id`,`to_addr`),
  ADD KEY `fk_attendance_receipt_record` (`attendance_id`);

--
-- Indexes for table `attendance_face_templates`
--
ALTER TABLE `attendance_face_templates`
  ADD PRIMARY KEY (`student_id`);

--
-- Indexes for table `attendance_member_files`
--
ALTER TABLE `attendance_member_files`
  ADD PRIMARY KEY (`subject_type`,`subject_id`,`kind`),
  ADD KEY `fk_attend_file_updater` (`updated_by`);

--
-- Indexes for table `attendance_notification_history`
--
ALTER TABLE `attendance_notification_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_created` (`created_at`),
  ADD KEY `fk_attend_notifylog_student` (`student_id`);

--
-- Indexes for table `attendance_notification_queue`
--
ALTER TABLE `attendance_notification_queue`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_notify` (`channel`,`record_id`,`recipient`,`att_status`),
  ADD KEY `ix_notify_due` (`state`,`due_at`),
  ADD KEY `ix_notify_created` (`created_at`),
  ADD KEY `fk_attend_queue_student` (`student_id`),
  ADD KEY `fk_attendance_queue_record` (`attendance_id`);

--
-- Indexes for table `attendance_records`
--
ALTER TABLE `attendance_records`
  ADD PRIMARY KEY (`attendance_id`),
  ADD UNIQUE KEY `uq_attendance_client_record` (`module_code`,`client_record_id`),
  ADD UNIQUE KEY `uq_attendance_class_day` (`module_code`,`student_id`,`class_id`,`attendance_date`),
  ADD KEY `ix_attendance_student_day` (`student_id`,`attendance_date`),
  ADD KEY `ix_attendance_event` (`event_id`),
  ADD KEY `class_id` (`class_id`),
  ADD KEY `recorded_by` (`recorded_by`);

--
-- Indexes for table `attendance_sessions`
--
ALTER TABLE `attendance_sessions`
  ADD PRIMARY KEY (`session_id`),
  ADD UNIQUE KEY `uq_attendance_session_class_day` (`class_id`,`att_date`),
  ADD KEY `fk_attendance_session_meeting` (`meeting_id`),
  ADD KEY `fk_attendance_session_opened_by` (`opened_by`),
  ADD KEY `fk_attendance_session_closed_by` (`closed_by`);

--
-- Indexes for table `auth_password_resets`
--
ALTER TABLE `auth_password_resets`
  ADD PRIMARY KEY (`reset_id`),
  ADD KEY `ix_reset_user_module` (`user_id`,`module_code`),
  ADD KEY `resolved_by` (`resolved_by`);

--
-- Indexes for table `auth_sessions`
--
ALTER TABLE `auth_sessions`
  ADD PRIMARY KEY (`session_id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `fk_shared_auth_user` (`user_id`);

--
-- Indexes for table `ballots`
--
ALTER TABLE `ballots`
  ADD PRIMARY KEY (`ballot_id`),
  ADD KEY `idx_ballots_candidate` (`candidate_id`);

--
-- Indexes for table `billing_enrollment_details`
--
ALTER TABLE `billing_enrollment_details`
  ADD PRIMARY KEY (`enrollment_id`),
  ADD UNIQUE KEY `uq_billing_enrollment_legacy` (`legacy_billing_enrollment_id`),
  ADD UNIQUE KEY `uq_billing_enrollment_uid` (`billing_uid`);

--
-- Indexes for table `billing_invoices`
--
ALTER TABLE `billing_invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoice_no` (`invoice_no`),
  ADD KEY `ix_bill_app` (`application_id`,`status`),
  ADD KEY `fk_bill_fee` (`fee_id`),
  ADD KEY `fk_bill_creator` (`created_by`),
  ADD KEY `fk_bill_void` (`voided_by`),
  ADD KEY `fk_invoice_enrollment_shared` (`enrollment_id`);

--
-- Indexes for table `billing_period_settings`
--
ALTER TABLE `billing_period_settings`
  ADD PRIMARY KEY (`period_id`),
  ADD UNIQUE KEY `uq_billing_period_legacy` (`legacy_billing_term_id`);

--
-- Indexes for table `blocks`
--
ALTER TABLE `blocks`
  ADD PRIMARY KEY (`block_id`),
  ADD UNIQUE KEY `uq_block` (`program_id`,`period_id`,`year_level`,`block_code`),
  ADD KEY `fk_block_period` (`period_id`);

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_books_category` (`category`),
  ADD KEY `idx_books_shelf` (`shelf`);

--
-- Indexes for table `book_orders`
--
ALTER TABLE `book_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_book_orders_student` (`student_id`),
  ADD KEY `idx_book_orders_status` (`order_status`);

--
-- Indexes for table `book_requests`
--
ALTER TABLE `book_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_book_requests_student` (`student_id`);

--
-- Indexes for table `campus_buildings`
--
ALTER TABLE `campus_buildings`
  ADD PRIMARY KEY (`building_id`),
  ADD UNIQUE KEY `building_code` (`building_code`);

--
-- Indexes for table `campus_charge_inbox`
--
ALTER TABLE `campus_charge_inbox`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_campus_ref` (`source`,`ref`),
  ADD KEY `ix_campus_status` (`status`),
  ADD KEY `ix_campus_student` (`student_no`);

--
-- Indexes for table `campus_destinations`
--
ALTER TABLE `campus_destinations`
  ADD PRIMARY KEY (`destination_id`),
  ADD KEY `fk_destinations_building` (`building_id`),
  ADD KEY `fk_destinations_office` (`office_id`);

--
-- Indexes for table `campus_events`
--
ALTER TABLE `campus_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `deleted_at` (`deleted_at`),
  ADD KEY `status` (`status`,`starts_at`),
  ADD KEY `owner_rep_id` (`owner_rep_id`);

--
-- Indexes for table `campus_event_audience`
--
ALTER TABLE `campus_event_audience`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`);

--
-- Indexes for table `campus_event_breaks`
--
ALTER TABLE `campus_event_breaks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`);

--
-- Indexes for table `campus_event_presence_events`
--
ALTER TABLE `campus_event_presence_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`,`student_id`,`created_at`);

--
-- Indexes for table `candidate_applications`
--
ALTER TABLE `candidate_applications`
  ADD PRIMARY KEY (`candidate_id`),
  ADD UNIQUE KEY `uq_candidacies_user_position` (`user_id`,`position_id`),
  ADD KEY `idx_candidacies_position_status` (`position_id`,`filing_status`),
  ADD KEY `fk_election_candidacies_2_users` (`reviewed_by`);

--
-- Indexes for table `candidate_documents`
--
ALTER TABLE `candidate_documents`
  ADD PRIMARY KEY (`document_id`),
  ADD KEY `idx_cd_candidate` (`candidate_id`);

--
-- Indexes for table `checkpoints`
--
ALTER TABLE `checkpoints`
  ADD PRIMARY KEY (`checkpoint_id`),
  ADD UNIQUE KEY `checkpoint_code` (`checkpoint_code`),
  ADD KEY `fk_checkpoints_building` (`building_id`);

--
-- Indexes for table `class_enrollments`
--
ALTER TABLE `class_enrollments`
  ADD PRIMARY KEY (`enrollment_id`),
  ADD UNIQUE KEY `uq_class_enrollment_student_class` (`student_id`,`class_id`),
  ADD UNIQUE KEY `uq_class_enrollment_uid` (`enrollment_uid`),
  ADD KEY `ix_class_enrollment_class` (`class_id`);

--
-- Indexes for table `class_id_mappings`
--
ALTER TABLE `class_id_mappings`
  ADD PRIMARY KEY (`source_system`,`legacy_class_id`),
  ADD KEY `ix_legacy_class_shared` (`class_id`);

--
-- Indexes for table `class_meetings`
--
ALTER TABLE `class_meetings`
  ADD PRIMARY KEY (`meeting_id`),
  ADD UNIQUE KEY `uq_sch_class_exact_slot` (`class_id`,`day_of_week`,`start_time`,`end_time`),
  ADD KEY `ix_sch_room_day_start_end` (`room_id`,`day_of_week`,`start_time`,`end_time`),
  ADD KEY `ix_sch_meeting_creator` (`created_by`);

--
-- Indexes for table `competitions`
--
ALTER TABLE `competitions`
  ADD PRIMARY KEY (`event_id`),
  ADD UNIQUE KEY `uq_events_uuid` (`record_uuid`),
  ADD KEY `fk_events_creator` (`created_by`);

--
-- Indexes for table `competition_attendance_metrics`
--
ALTER TABLE `competition_attendance_metrics`
  ADD PRIMARY KEY (`attendance_id`),
  ADD KEY `override_by` (`override_by`);

--
-- Indexes for table `competition_criteria`
--
ALTER TABLE `competition_criteria`
  ADD PRIMARY KEY (`criterion_id`),
  ADD UNIQUE KEY `uq_criteria_uuid` (`record_uuid`),
  ADD UNIQUE KEY `uq_event_criterion_name` (`event_id`,`criterion_name`);

--
-- Indexes for table `competition_entries`
--
ALTER TABLE `competition_entries`
  ADD PRIMARY KEY (`entry_id`),
  ADD UNIQUE KEY `uq_event_entries_uuid` (`record_uuid`),
  ADD UNIQUE KEY `uq_event_entry_code` (`event_id`,`entry_code`),
  ADD UNIQUE KEY `uq_event_participant` (`event_id`,`participant_id`),
  ADD UNIQUE KEY `uq_event_team` (`event_id`,`team_id`),
  ADD KEY `fk_event_entries_participant` (`participant_id`),
  ADD KEY `fk_event_entries_team` (`team_id`);

--
-- Indexes for table `competition_judges`
--
ALTER TABLE `competition_judges`
  ADD PRIMARY KEY (`assignment_id`),
  ADD UNIQUE KEY `uq_event_judges_uuid` (`record_uuid`),
  ADD UNIQUE KEY `uq_event_judge_assignment` (`event_id`,`judge_user_id`),
  ADD KEY `fk_event_judges_user` (`judge_user_id`);

--
-- Indexes for table `competition_participants`
--
ALTER TABLE `competition_participants`
  ADD PRIMARY KEY (`participant_id`),
  ADD UNIQUE KEY `uq_participants_uuid` (`record_uuid`),
  ADD UNIQUE KEY `uq_participants_student_reference` (`student_reference`),
  ADD UNIQUE KEY `uq_event_participant_student` (`student_id`);

--
-- Indexes for table `competition_participant_photos`
--
ALTER TABLE `competition_participant_photos`
  ADD PRIMARY KEY (`participant_id`);

--
-- Indexes for table `competition_point_awards`
--
ALTER TABLE `competition_point_awards`
  ADD PRIMARY KEY (`point_award_id`),
  ADD UNIQUE KEY `uq_point_awards_result` (`result_id`),
  ADD UNIQUE KEY `uq_point_awards_uuid` (`record_uuid`),
  ADD KEY `fk_point_awards_participant` (`participant_id`),
  ADD KEY `fk_point_awards_team` (`team_id`),
  ADD KEY `fk_point_awards_approver` (`approved_by`);

--
-- Indexes for table `competition_point_rules`
--
ALTER TABLE `competition_point_rules`
  ADD PRIMARY KEY (`point_rule_id`),
  ADD UNIQUE KEY `uq_point_rules_uuid` (`record_uuid`),
  ADD UNIQUE KEY `uq_point_rule_rank` (`event_id`,`rank_position`);

--
-- Indexes for table `competition_reports`
--
ALTER TABLE `competition_reports`
  ADD PRIMARY KEY (`report_id`),
  ADD KEY `fk_reports_event` (`event_id`),
  ADD KEY `fk_reports_user` (`generated_by`);

--
-- Indexes for table `competition_results`
--
ALTER TABLE `competition_results`
  ADD PRIMARY KEY (`result_id`),
  ADD UNIQUE KEY `uq_result_entry` (`entry_id`),
  ADD UNIQUE KEY `uq_results_uuid` (`record_uuid`);

--
-- Indexes for table `competition_scores`
--
ALTER TABLE `competition_scores`
  ADD PRIMARY KEY (`score_id`),
  ADD UNIQUE KEY `uq_scores_uuid` (`record_uuid`),
  ADD UNIQUE KEY `uq_score_per_criterion` (`entry_id`,`assignment_id`,`criterion_id`),
  ADD KEY `fk_scores_assignment` (`assignment_id`),
  ADD KEY `fk_scores_criterion` (`criterion_id`);

--
-- Indexes for table `competition_staff_requests`
--
ALTER TABLE `competition_staff_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `staff_registration_requests_username_unique` (`username`),
  ADD UNIQUE KEY `uq_event_staff_request_user` (`user_id`),
  ADD KEY `staff_registration_requests_reviewed_by_foreign` (`reviewed_by`);

--
-- Indexes for table `competition_sync_logs`
--
ALTER TABLE `competition_sync_logs`
  ADD PRIMARY KEY (`integration_log_id`);

--
-- Indexes for table `competition_sync_queue`
--
ALTER TABLE `competition_sync_queue`
  ADD PRIMARY KEY (`sync_id`),
  ADD KEY `idx_sync_status` (`sync_status`,`created_at`),
  ADD KEY `idx_sync_record` (`table_name`,`record_uuid`);

--
-- Indexes for table `competition_tabulator_assignments`
--
ALTER TABLE `competition_tabulator_assignments`
  ADD PRIMARY KEY (`event_id`,`user_id`),
  ADD UNIQUE KEY `event_tabulator_assignments_record_uuid_unique` (`record_uuid`),
  ADD KEY `event_tabulator_assignments_user_id_foreign` (`user_id`);

--
-- Indexes for table `competition_teams`
--
ALTER TABLE `competition_teams`
  ADD PRIMARY KEY (`team_id`),
  ADD UNIQUE KEY `uq_teams_uuid` (`record_uuid`);

--
-- Indexes for table `competition_team_members`
--
ALTER TABLE `competition_team_members`
  ADD PRIMARY KEY (`team_member_id`),
  ADD UNIQUE KEY `uq_team_members_uuid` (`record_uuid`),
  ADD UNIQUE KEY `uq_team_member_pair` (`team_id`,`participant_id`),
  ADD KEY `fk_team_members_participant` (`participant_id`);

--
-- Indexes for table `counseling_appointments`
--
ALTER TABLE `counseling_appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_appointment_staff_date` (`staff_id`,`appointment_date`,`appointment_time`),
  ADD KEY `fk_guidance_appointments_0_students` (`student_id`),
  ADD KEY `fk_guidance_appointments_2_guidance_counselor_availability` (`availability_id`);

--
-- Indexes for table `counseling_follow_ups`
--
ALTER TABLE `counseling_follow_ups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_guidance_follow_ups_0_guidance_records` (`record_id`),
  ADD KEY `fk_guidance_follow_ups_1_guidance_staff_profiles` (`staff_id`);

--
-- Indexes for table `counseling_integration_settings`
--
ALTER TABLE `counseling_integration_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `integration_name` (`integration_name`);

--
-- Indexes for table `counseling_records`
--
ALTER TABLE `counseling_records`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `appointment_id` (`appointment_id`),
  ADD KEY `fk_guidance_records_0_students` (`student_id`),
  ADD KEY `fk_guidance_records_2_guidance_staff_profiles` (`staff_id`);

--
-- Indexes for table `counseling_referrals`
--
ALTER TABLE `counseling_referrals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_guidance_referrals_0_students` (`student_id`),
  ADD KEY `fk_guidance_referrals_1_guidance_staff_profiles` (`staff_id`);

--
-- Indexes for table `counselor_availability`
--
ALTER TABLE `counselor_availability`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_staff_slot` (`staff_id`,`available_date`,`start_time`);

--
-- Indexes for table `counselor_profiles`
--
ALTER TABLE `counselor_profiles`
  ADD PRIMARY KEY (`staff_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `credits`
--
ALTER TABLE `credits`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `data_migration_checks`
--
ALTER TABLE `data_migration_checks`
  ADD PRIMARY KEY (`check_key`);

--
-- Indexes for table `data_migration_summary`
--
ALTER TABLE `data_migration_summary`
  ADD PRIMARY KEY (`check_name`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`department_id`),
  ADD UNIQUE KEY `department_code` (`department_code`);

--
-- Indexes for table `departments_offices`
--
ALTER TABLE `departments_offices`
  ADD PRIMARY KEY (`office_id`),
  ADD UNIQUE KEY `office_code` (`office_code`),
  ADD KEY `fk_offices_building` (`building_id`);

--
-- Indexes for table `department_heads`
--
ALTER TABLE `department_heads`
  ADD PRIMARY KEY (`department_head_id`),
  ADD UNIQUE KEY `uq_department_heads_user_department` (`user_id`,`department_id`),
  ADD KEY `ix_department_heads_department_current` (`department_id`,`is_current`);

--
-- Indexes for table `discount_rules`
--
ALTER TABLE `discount_rules`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `education_records`
--
ALTER TABLE `education_records`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `elections`
--
ALTER TABLE `elections`
  ADD PRIMARY KEY (`election_id`),
  ADD KEY `fk_election_elections_0_users` (`created_by`);

--
-- Indexes for table `election_positions`
--
ALTER TABLE `election_positions`
  ADD PRIMARY KEY (`position_id`),
  ADD UNIQUE KEY `uq_positions_election_name` (`election_id`,`position_name`);

--
-- Indexes for table `election_results`
--
ALTER TABLE `election_results`
  ADD PRIMARY KEY (`result_id`),
  ADD UNIQUE KEY `uq_results_candidate` (`candidate_id`);

--
-- Indexes for table `employee_details`
--
ALTER TABLE `employee_details`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `uq_ems_employee_code` (`employee_code`);

--
-- Indexes for table `employee_documents`
--
ALTER TABLE `employee_documents`
  ADD PRIMARY KEY (`document_id`),
  ADD KEY `ix_ems_doc_employee` (`employee_user_id`),
  ADD KEY `ix_ems_doc_uploader` (`uploaded_by_user_id`),
  ADD KEY `ix_ems_doc_uploaded` (`uploaded_at`);

--
-- Indexes for table `employment_records`
--
ALTER TABLE `employment_records`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`enrollment_id`),
  ADD UNIQUE KEY `uq_enrollment_student_period` (`student_id`,`period_id`),
  ADD UNIQUE KEY `enrollment_number` (`enrollment_number`),
  ADD UNIQUE KEY `pre_enrollment_id` (`pre_enrollment_id`),
  ADD KEY `fk_enroll_program` (`program_id`),
  ADD KEY `fk_enroll_period` (`period_id`),
  ADD KEY `fk_enroll_block` (`block_id`),
  ADD KEY `fk_enroll_verify` (`verified_by`),
  ADD KEY `fk_enroll_confirm` (`confirmed_by`),
  ADD KEY `fk_enrollment_registration_received_by` (`registration_received_by`);

--
-- Indexes for table `enrollment_billing_inbox`
--
ALTER TABLE `enrollment_billing_inbox`
  ADD PRIMARY KEY (`id`),
  ADD KEY `status` (`status`),
  ADD KEY `received_at` (`received_at`);

--
-- Indexes for table `enrollment_billing_sync_state`
--
ALTER TABLE `enrollment_billing_sync_state`
  ADD PRIMARY KEY (`enrollment_id`);

--
-- Indexes for table `enrollment_charges`
--
ALTER TABLE `enrollment_charges`
  ADD PRIMARY KEY (`charge_id`),
  ADD UNIQUE KEY `uq_enrollment_charge_fee` (`enrollment_id`,`fee_id`),
  ADD UNIQUE KEY `uq_legacy_billing_bill` (`billing_bill_id`),
  ADD UNIQUE KEY `uq_charge_bill_uid` (`bill_uid`),
  ADD KEY `fk_charge_fee` (`fee_id`),
  ADD KEY `ix_charge_student` (`student_id`);

--
-- Indexes for table `enrollment_discounts`
--
ALTER TABLE `enrollment_discounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_enr_disc` (`enrollment_id`,`name`);

--
-- Indexes for table `enrollment_form_signatures`
--
ALTER TABLE `enrollment_form_signatures`
  ADD PRIMARY KEY (`form_signature_id`),
  ADD KEY `idx_registration_signature_enrollment` (`enrollment_id`,`signer_role`),
  ADD KEY `fk_registration_signature_user` (`signed_by_user_id`);

--
-- Indexes for table `enrollment_office_actions`
--
ALTER TABLE `enrollment_office_actions`
  ADD PRIMARY KEY (`office_action_id`),
  ADD KEY `idx_office_actions_enrollment` (`enrollment_id`,`office`),
  ADD KEY `idx_office_actions_processor` (`processor_user_id`);

--
-- Indexes for table `enrollment_payment_allocations`
--
ALTER TABLE `enrollment_payment_allocations`
  ADD PRIMARY KEY (`allocation_id`),
  ADD UNIQUE KEY `uq_enrollment_payment` (`enrollment_id`,`payment_id`),
  ADD KEY `idx_enrollment_payment_payment` (`payment_id`);

--
-- Indexes for table `enrollment_subjects`
--
ALTER TABLE `enrollment_subjects`
  ADD PRIMARY KEY (`enrollment_subject_id`),
  ADD UNIQUE KEY `uq_enrolled_subject` (`enrollment_id`,`subject_id`),
  ADD KEY `fk_ensub_subject` (`subject_id`);

--
-- Indexes for table `enrollment_subject_approvals`
--
ALTER TABLE `enrollment_subject_approvals`
  ADD PRIMARY KEY (`enrollment_subject_id`),
  ADD KEY `idx_subj_approval_user` (`approved_by_user_id`);

--
-- Indexes for table `equipment`
--
ALTER TABLE `equipment`
  ADD PRIMARY KEY (`equipment_id`),
  ADD UNIQUE KEY `uq_cebrms_equipment_code` (`equipment_code`),
  ADD UNIQUE KEY `uq_cebrms_equipment_qr` (`qr_code_value`),
  ADD KEY `ix_cebrms_equipment_category` (`category_id`),
  ADD KEY `ix_cebrms_equipment_asset` (`maintenance_asset_id`);

--
-- Indexes for table `equipment_borrowers`
--
ALTER TABLE `equipment_borrowers`
  ADD PRIMARY KEY (`borrower_id`),
  ADD UNIQUE KEY `uq_cebrms_borrower_no` (`borrower_no`),
  ADD UNIQUE KEY `uq_cebrms_borrower_qr` (`qr_code_value`),
  ADD UNIQUE KEY `uq_cebrms_borrower_user` (`user_id`),
  ADD UNIQUE KEY `uq_cebrms_borrower_student` (`student_id`),
  ADD KEY `ix_cebrms_borrower_department` (`department_id`);

--
-- Indexes for table `equipment_categories`
--
ALTER TABLE `equipment_categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `uq_cebrms_equipment_category_name` (`category_name`);

--
-- Indexes for table `equipment_loans`
--
ALTER TABLE `equipment_loans`
  ADD PRIMARY KEY (`transaction_id`),
  ADD UNIQUE KEY `uq_cebrms_transaction_no` (`transaction_no`),
  ADD UNIQUE KEY `uq_cebrms_transaction_qr` (`qr_code_value`),
  ADD KEY `ix_cebrms_transaction_borrower` (`borrower_id`),
  ADD KEY `ix_cebrms_transaction_processor` (`processed_by`),
  ADD KEY `ix_cebrms_transaction_approver` (`approved_by`),
  ADD KEY `ix_cebrms_transaction_status_due` (`status`,`expected_return_date`);

--
-- Indexes for table `equipment_loan_items`
--
ALTER TABLE `equipment_loan_items`
  ADD PRIMARY KEY (`borrow_item_id`),
  ADD UNIQUE KEY `uq_cebrms_borrow_tx_equipment` (`transaction_id`,`equipment_id`),
  ADD KEY `ix_cebrms_borrow_equipment` (`equipment_id`);

--
-- Indexes for table `equipment_returns`
--
ALTER TABLE `equipment_returns`
  ADD PRIMARY KEY (`return_id`),
  ADD KEY `ix_cebrms_return_item` (`borrow_item_id`),
  ADD KEY `ix_cebrms_return_received_by` (`received_by`);

--
-- Indexes for table `equipment_scan_logs`
--
ALTER TABLE `equipment_scan_logs`
  ADD PRIMARY KEY (`scan_id`),
  ADD KEY `ix_cebrms_scan_user` (`user_id`),
  ADD KEY `ix_cebrms_scan_time` (`scanned_at`);

--
-- Indexes for table `evaluations`
--
ALTER TABLE `evaluations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `event_attendance_appeals`
--
ALTER TABLE `event_attendance_appeals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`,`status`);

--
-- Indexes for table `event_attendance_flags`
--
ALTER TABLE `event_attendance_flags`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`,`status`,`severity`);

--
-- Indexes for table `event_checkin_challenges`
--
ALTER TABLE `event_checkin_challenges`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nonce` (`nonce`);

--
-- Indexes for table `event_checkin_rate_limits`
--
ALTER TABLE `event_checkin_rate_limits`
  ADD PRIMARY KEY (`k`);

--
-- Indexes for table `event_checkpoints`
--
ALTER TABLE `event_checkpoints`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `event_id` (`event_id`,`seq`),
  ADD KEY `state` (`state`,`opens_at`,`closes_at`);

--
-- Indexes for table `event_checkpoint_results`
--
ALTER TABLE `event_checkpoint_results`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `checkpoint_id` (`checkpoint_id`,`student_id`);

--
-- Indexes for table `event_face_templates`
--
ALTER TABLE `event_face_templates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `event_scan_attempts`
--
ALTER TABLE `event_scan_attempts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `idempotency_key` (`idempotency_key`),
  ADD KEY `checkpoint_id` (`checkpoint_id`,`student_id`);

--
-- Indexes for table `event_user_preferences`
--
ALTER TABLE `event_user_preferences`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `faculty_completion_logs`
--
ALTER TABLE `faculty_completion_logs`
  ADD PRIMARY KEY (`completion_id`),
  ADD UNIQUE KEY `uq_completion_log` (`schedule_id`,`assignment_id`,`anonymous_hash`),
  ADD KEY `ix_completion_logs_assignment` (`assignment_id`);

--
-- Indexes for table `faculty_evaluation_questions`
--
ALTER TABLE `faculty_evaluation_questions`
  ADD PRIMARY KEY (`question_id`),
  ADD UNIQUE KEY `uq_evaluation_question_order` (`schedule_id`,`question_order`),
  ADD KEY `ix_evaluation_questions_schedule` (`schedule_id`);

--
-- Indexes for table `faculty_evaluation_reports`
--
ALTER TABLE `faculty_evaluation_reports`
  ADD PRIMARY KEY (`report_id`),
  ADD KEY `ix_evaluation_reports_schedule` (`schedule_id`),
  ADD KEY `ix_evaluation_reports_department` (`department_id`),
  ADD KEY `ix_evaluation_reports_program` (`program_id`),
  ADD KEY `ix_evaluation_reports_faculty` (`faculty_id`),
  ADD KEY `ix_evaluation_reports_generated_by` (`generated_by`),
  ADD KEY `ix_evaluation_reports_approved_by` (`approved_by`);

--
-- Indexes for table `faculty_evaluation_responses`
--
ALTER TABLE `faculty_evaluation_responses`
  ADD PRIMARY KEY (`response_id`),
  ADD UNIQUE KEY `uq_evaluation_response_submission_question` (`submission_id`,`question_id`),
  ADD KEY `ix_evaluation_responses_question` (`question_id`);

--
-- Indexes for table `faculty_evaluation_schedules`
--
ALTER TABLE `faculty_evaluation_schedules`
  ADD PRIMARY KEY (`schedule_id`),
  ADD UNIQUE KEY `uq_evaluation_schedule_term_program` (`term_id`,`program_id`),
  ADD KEY `ix_evaluation_schedules_program` (`program_id`),
  ADD KEY `ix_evaluation_schedules_creator` (`created_by`),
  ADD KEY `ix_evaluation_schedules_opener` (`opened_by`);

--
-- Indexes for table `faculty_evaluation_submissions`
--
ALTER TABLE `faculty_evaluation_submissions`
  ADD PRIMARY KEY (`submission_id`),
  ADD UNIQUE KEY `uq_evaluation_submission_token` (`anonymous_token`),
  ADD KEY `ix_evaluation_submissions_schedule_assignment` (`schedule_id`,`assignment_id`),
  ADD KEY `fk_evaluation_submissions_assignment` (`assignment_id`);

--
-- Indexes for table `faculty_evaluation_webhook_events`
--
ALTER TABLE `faculty_evaluation_webhook_events`
  ADD PRIMARY KEY (`event_id`),
  ADD KEY `ix_onecampus_webhook_received_at` (`received_at`),
  ADD KEY `ix_onecampus_webhook_status` (`processing_status`);

--
-- Indexes for table `fees`
--
ALTER TABLE `fees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `fk_fees_program` (`program_id`),
  ADD KEY `fk_fees_subject` (`subject_id`),
  ADD KEY `fk_fees_period` (`period_id`);

--
-- Indexes for table `grades`
--
ALTER TABLE `grades`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_grade_lms_submission` (`lms_submission_id`),
  ADD KEY `ix_grades_student_class` (`student_id`,`class_id`),
  ADD KEY `fk_grades_shared_class` (`class_id`);

--
-- Indexes for table `grade_completion_tracking`
--
ALTER TABLE `grade_completion_tracking`
  ADD PRIMARY KEY (`grade_completion_id`),
  ADD UNIQUE KEY `uq_grade_completion_enrollment_component` (`enrollment_id`,`grade_component`),
  ADD KEY `ix_grade_completion_assignment` (`assignment_id`),
  ADD KEY `ix_grade_completion_validator` (`validated_by`);

--
-- Indexes for table `grade_kiosk_extra_enrollments`
--
ALTER TABLE `grade_kiosk_extra_enrollments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_kiosk_extra` (`student_id`,`offering_id`);

--
-- Indexes for table `grade_publication_outbox`
--
ALTER TABLE `grade_publication_outbox`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `grade_release_policies`
--
ALTER TABLE `grade_release_policies`
  ADD PRIMARY KEY (`policy_id`),
  ADD UNIQUE KEY `uq_grade_policy_period` (`period_id`),
  ADD KEY `published_by` (`published_by`);

--
-- Indexes for table `grade_submissions`
--
ALTER TABLE `grade_submissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `offering_id` (`offering_id`);

--
-- Indexes for table `grade_submission_rows`
--
ALTER TABLE `grade_submission_rows`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_kiosk_rows_sub` (`submission_id`);

--
-- Indexes for table `graduate_tracer_records`
--
ALTER TABLE `graduate_tracer_records`
  ADD PRIMARY KEY (`application_id`);

--
-- Indexes for table `guide_routes`
--
ALTER TABLE `guide_routes`
  ADD PRIMARY KEY (`route_id`),
  ADD UNIQUE KEY `uq_route_step` (`from_checkpoint_id`,`to_destination_id`,`step_order`),
  ADD KEY `fk_routes_destination` (`to_destination_id`);

--
-- Indexes for table `host_notifications`
--
ALTER TABLE `host_notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `fk_notifications_visit` (`visit_id`),
  ADD KEY `fk_notifications_prereg` (`pre_reg_id`),
  ADD KEY `idx_host_unread` (`host_user_id`,`is_read`);

--
-- Indexes for table `host_schedule_overrides`
--
ALTER TABLE `host_schedule_overrides`
  ADD PRIMARY KEY (`override_id`),
  ADD UNIQUE KEY `uq_user_date` (`user_id`,`override_date`);

--
-- Indexes for table `host_weekly_schedules`
--
ALTER TABLE `host_weekly_schedules`
  ADD PRIMARY KEY (`schedule_id`),
  ADD UNIQUE KEY `uq_user_day` (`user_id`,`day_of_week`);

--
-- Indexes for table `id_card_audit_events`
--
ALTER TABLE `id_card_audit_events`
  ADD PRIMARY KEY (`EventId`),
  ADD KEY `fk_idcard_iadfc_audit_staff` (`UserId`),
  ADD KEY `fk_idcard_iadfc_audit_card` (`CardId`);

--
-- Indexes for table `id_card_print_jobs`
--
ALTER TABLE `id_card_print_jobs`
  ADD PRIMARY KEY (`PrintId`),
  ADD KEY `ix_iadfc_prints_card_date` (`CardId`,`PrintedAt`),
  ADD KEY `fk_iadfc_print_staff` (`PrintedBy`);

--
-- Indexes for table `id_card_profiles`
--
ALTER TABLE `id_card_profiles`
  ADD PRIMARY KEY (`PersonId`),
  ADD UNIQUE KEY `SchoolNumber` (`SchoolNumber`),
  ADD UNIQUE KEY `student_id` (`student_id`),
  ADD KEY `fk_idcard_person_user` (`user_id`);

--
-- Indexes for table `id_card_releases`
--
ALTER TABLE `id_card_releases`
  ADD PRIMARY KEY (`ReleaseId`),
  ADD UNIQUE KEY `CardId` (`CardId`),
  ADD KEY `fk_iadfc_release_staff` (`ReleasedBy`);

--
-- Indexes for table `inspection_findings`
--
ALTER TABLE `inspection_findings`
  ADD PRIMARY KEY (`finding_id`),
  ADD UNIQUE KEY `inspection_findings_inspection_id_asset_id_unique` (`inspection_id`,`asset_id`),
  ADD KEY `inspection_findings_asset_id_foreign` (`asset_id`),
  ADD KEY `inspection_findings_request_id_foreign` (`request_id`);

--
-- Indexes for table `instructors`
--
ALTER TABLE `instructors`
  ADD PRIMARY KEY (`instructor_id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD UNIQUE KEY `instructor_uid` (`instructor_uid`),
  ADD UNIQUE KEY `employee_number` (`employee_number`),
  ADD KEY `fk_shared_inst_department` (`department_id`);

--
-- Indexes for table `instructor_load_rules`
--
ALTER TABLE `instructor_load_rules`
  ADD PRIMARY KEY (`instructor_id`);

--
-- Indexes for table `internship_assignments`
--
ALTER TABLE `internship_assignments`
  ADD PRIMARY KEY (`assignment_id`),
  ADD KEY `ix_ojt_assignment_student` (`student_id`),
  ADD KEY `ix_ojt_assignment_company` (`company_id`),
  ADD KEY `ix_ojt_assignment_supervisor` (`supervisor_id`);

--
-- Indexes for table `internship_documents`
--
ALTER TABLE `internship_documents`
  ADD PRIMARY KEY (`document_id`),
  ADD KEY `ix_ojt_doc_assignment` (`assignment_id`),
  ADD KEY `ix_ojt_doc_uploader` (`uploaded_by`);

--
-- Indexes for table `internship_document_requirements`
--
ALTER TABLE `internship_document_requirements`
  ADD PRIMARY KEY (`requirement_id`),
  ADD UNIQUE KEY `uq_ojt_requirement_name` (`name`);

--
-- Indexes for table `internship_evaluations`
--
ALTER TABLE `internship_evaluations`
  ADD PRIMARY KEY (`evaluation_id`),
  ADD UNIQUE KEY `uq_ojt_evaluation_assignment` (`assignment_id`),
  ADD KEY `ix_ojt_eval_supervisor` (`supervisor_id`),
  ADD KEY `ix_ojt_eval_reviewer` (`reviewed_by`);

--
-- Indexes for table `internship_evaluation_criteria`
--
ALTER TABLE `internship_evaluation_criteria`
  ADD PRIMARY KEY (`criterion_id`),
  ADD UNIQUE KEY `uq_ojt_criterion_name` (`name`);

--
-- Indexes for table `internship_evaluation_drafts`
--
ALTER TABLE `internship_evaluation_drafts`
  ADD PRIMARY KEY (`assignment_id`),
  ADD KEY `ix_ojt_draft_supervisor` (`supervisor_id`);

--
-- Indexes for table `internship_evaluation_scores`
--
ALTER TABLE `internship_evaluation_scores`
  ADD PRIMARY KEY (`score_id`),
  ADD UNIQUE KEY `uq_ojt_score_eval_criterion` (`evaluation_id`,`criterion_id`),
  ADD KEY `ix_ojt_score_criterion` (`criterion_id`);

--
-- Indexes for table `internship_portal_roles`
--
ALTER TABLE `internship_portal_roles`
  ADD PRIMARY KEY (`user_id`),
  ADD KEY `idx_internship_portal_role` (`role`,`is_active`);

--
-- Indexes for table `internship_progress_attachments`
--
ALTER TABLE `internship_progress_attachments`
  ADD PRIMARY KEY (`progress_id`),
  ADD UNIQUE KEY `uq_ojt_attachment_doc` (`document_id`);

--
-- Indexes for table `internship_progress_reports`
--
ALTER TABLE `internship_progress_reports`
  ADD PRIMARY KEY (`progress_id`),
  ADD UNIQUE KEY `uq_ojt_weekly_report` (`assignment_id`,`week_start`),
  ADD KEY `ix_ojt_progress_reviewer` (`reviewed_by`);

--
-- Indexes for table `internship_student_profiles`
--
ALTER TABLE `internship_student_profiles`
  ADD PRIMARY KEY (`student_id`);

--
-- Indexes for table `internship_supervisors`
--
ALTER TABLE `internship_supervisors`
  ADD PRIMARY KEY (`supervisor_id`),
  ADD UNIQUE KEY `uq_ojt_supervisor_user` (`user_id`),
  ADD KEY `ix_ojt_supervisor_company` (`company_id`);

--
-- Indexes for table `internship_supervisor_profiles`
--
ALTER TABLE `internship_supervisor_profiles`
  ADD PRIMARY KEY (`supervisor_id`);

--
-- Indexes for table `internship_time_breaks`
--
ALTER TABLE `internship_time_breaks`
  ADD PRIMARY KEY (`dtr_id`);

--
-- Indexes for table `internship_time_records`
--
ALTER TABLE `internship_time_records`
  ADD PRIMARY KEY (`dtr_id`),
  ADD UNIQUE KEY `uq_ojt_assignment_dtr_date` (`assignment_id`,`date`),
  ADD KEY `ix_ojt_dtr_status` (`status`),
  ADD KEY `ix_ojt_dtr_verifier` (`verified_by`);

--
-- Indexes for table `learning_assignments`
--
ALTER TABLE `learning_assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assignments_class_fk` (`class_id`),
  ADD KEY `assignments_creator_fk` (`created_by`);

--
-- Indexes for table `learning_discussion_posts`
--
ALTER TABLE `learning_discussion_posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `posts_topic_fk` (`topic_id`),
  ADD KEY `posts_author_fk` (`author_id`);

--
-- Indexes for table `learning_discussion_topics`
--
ALTER TABLE `learning_discussion_topics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `topics_class_fk` (`class_id`),
  ADD KEY `topics_creator_fk` (`created_by`);

--
-- Indexes for table `learning_materials`
--
ALTER TABLE `learning_materials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `materials_class_fk` (`class_id`),
  ADD KEY `materials_creator_fk` (`created_by`);

--
-- Indexes for table `learning_registration_classes`
--
ALTER TABLE `learning_registration_classes`
  ADD PRIMARY KEY (`application_id`,`class_id`),
  ADD KEY `registration_classes_class_fk` (`class_id`);

--
-- Indexes for table `learning_registration_requests`
--
ALTER TABLE `learning_registration_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_id` (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `student_id_number` (`student_id_number`),
  ADD KEY `registrations_reviewer_fk` (`reviewed_by`),
  ADD KEY `fk_lms_registration_student` (`student_id`);

--
-- Indexes for table `learning_sync_logs`
--
ALTER TABLE `learning_sync_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sync_initiator_fk` (`initiated_by`);

--
-- Indexes for table `loans`
--
ALTER TABLE `loans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_loans_student` (`student_id`),
  ADD KEY `idx_loans_book` (`book_id`),
  ADD KEY `idx_loans_status` (`status`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lost_found_claims`
--
ALTER TABLE `lost_found_claims`
  ADD PRIMARY KEY (`campusfind_claim_id`),
  ADD KEY `idx_campusfind_claims_status` (`campusfind_status`),
  ADD KEY `idx_campusfind_claims_item` (`campusfind_item_id`),
  ADD KEY `idx_campusfind_claims_claimant` (`campusfind_claimant_user_id`),
  ADD KEY `idx_campusfind_claims_reviewer` (`campusfind_reviewer_user_id`),
  ADD KEY `idx_campusfind_claims_created` (`campusfind_created_at`);

--
-- Indexes for table `lost_found_items`
--
ALTER TABLE `lost_found_items`
  ADD PRIMARY KEY (`campusfind_item_id`),
  ADD KEY `idx_campusfind_items_browse` (`campusfind_item_type`,`campusfind_status`,`campusfind_category`),
  ADD KEY `idx_campusfind_items_reporter` (`campusfind_reporter_user_id`),
  ADD KEY `idx_campusfind_items_location` (`campusfind_location`),
  ADD KEY `idx_campusfind_items_date` (`campusfind_item_date`),
  ADD KEY `idx_campusfind_items_created` (`campusfind_created_at`);

--
-- Indexes for table `lost_found_revisions`
--
ALTER TABLE `lost_found_revisions`
  ADD PRIMARY KEY (`campusfind_resource`);

--
-- Indexes for table `lost_found_view_states`
--
ALTER TABLE `lost_found_view_states`
  ADD PRIMARY KEY (`campusfind_user_id`,`campusfind_section_key`);

--
-- Indexes for table `maintenance_administrators`
--
ALTER TABLE `maintenance_administrators`
  ADD PRIMARY KEY (`employee_id`);

--
-- Indexes for table `maintenance_attachments`
--
ALTER TABLE `maintenance_attachments`
  ADD PRIMARY KEY (`attachment_id`),
  ADD KEY `attachments_request_id_foreign` (`request_id`),
  ADD KEY `attachments_update_id_foreign` (`update_id`),
  ADD KEY `attachments_finding_id_foreign` (`finding_id`),
  ADD KEY `attachments_uploaded_by_employee_id_foreign` (`uploaded_by_employee_id`);

--
-- Indexes for table `maintenance_personnel`
--
ALTER TABLE `maintenance_personnel`
  ADD PRIMARY KEY (`employee_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `maintenance_requests`
--
ALTER TABLE `maintenance_requests`
  ADD PRIMARY KEY (`request_id`),
  ADD KEY `maintenance_requests_asset_id_foreign` (`asset_id`),
  ADD KEY `maintenance_requests_reported_location_id_foreign` (`reported_location_id`),
  ADD KEY `maintenance_requests_reported_by_employee_id_foreign` (`reported_by_employee_id`),
  ADD KEY `maintenance_requests_verified_by_employee_id_foreign` (`verified_by_employee_id`),
  ADD KEY `maintenance_requests_assigned_to_employee_id_foreign` (`assigned_to_employee_id`),
  ADD KEY `maintenance_requests_assigned_by_employee_id_foreign` (`assigned_by_employee_id`),
  ADD KEY `maintenance_requests_status_index` (`status`),
  ADD KEY `maintenance_requests_due_date_index` (`due_date`);

--
-- Indexes for table `maintenance_request_comments`
--
ALTER TABLE `maintenance_request_comments`
  ADD PRIMARY KEY (`comment_id`),
  ADD KEY `request_comments_request_id_foreign` (`request_id`),
  ADD KEY `request_comments_employee_id_foreign` (`employee_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `fk_shared_notif_user` (`user_id`);

--
-- Indexes for table `offices`
--
ALTER TABLE `offices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_offices_name` (`name`),
  ADD UNIQUE KEY `uq_offices_code` (`code`);

--
-- Indexes for table `office_staff`
--
ALTER TABLE `office_staff`
  ADD PRIMARY KEY (`user_id`),
  ADD KEY `fk_office_staff_office` (`office_id`);

--
-- Indexes for table `onecampus_heartbeats`
--
ALTER TABLE `onecampus_heartbeats`
  ADD PRIMARY KEY (`sub_dir`);

--
-- Indexes for table `online_payments`
--
ALTER TABLE `online_payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `session_id` (`session_id`),
  ADD UNIQUE KEY `reference` (`reference`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `partner_companies`
--
ALTER TABLE `partner_companies`
  ADD PRIMARY KEY (`company_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uid` (`uid`),
  ADD KEY `fk_payments_application` (`application_id`),
  ADD KEY `fk_payment_invoice_shared` (`invoice_id`);

--
-- Indexes for table `payment_requests`
--
ALTER TABLE `payment_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `portfolio_assessments`
--
ALTER TABLE `portfolio_assessments`
  ADD PRIMARY KEY (`assessment_id`);

--
-- Indexes for table `portfolio_rubric_forms`
--
ALTER TABLE `portfolio_rubric_forms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pre_enrollments`
--
ALTER TABLE `pre_enrollments`
  ADD PRIMARY KEY (`pre_enrollment_id`),
  ADD UNIQUE KEY `reference_no` (`reference_no`),
  ADD KEY `fk_pre_student` (`student_id`),
  ADD KEY `fk_pre_program` (`program_id`),
  ADD KEY `fk_pre_period` (`period_id`),
  ADD KEY `fk_pre_reviewer` (`reviewed_by`);

--
-- Indexes for table `pre_enrollment_subjects`
--
ALTER TABLE `pre_enrollment_subjects`
  ADD PRIMARY KEY (`pre_enrollment_subject_id`),
  ADD UNIQUE KEY `uq_pre_subject` (`pre_enrollment_id`,`subject_id`),
  ADD KEY `fk_presub_subject` (`subject_id`);

--
-- Indexes for table `prior_learning_academic_decisions`
--
ALTER TABLE `prior_learning_academic_decisions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_academic_round` (`application_id`,`round_no`),
  ADD KEY `decided_by` (`decided_by`);

--
-- Indexes for table `prior_learning_application_details`
--
ALTER TABLE `prior_learning_application_details`
  ADD PRIMARY KEY (`application_id`);

--
-- Indexes for table `prior_learning_awards`
--
ALTER TABLE `prior_learning_awards`
  ADD PRIMARY KEY (`award_id`),
  ADD KEY `idx_pl_awards_app` (`application_id`,`award_category`);

--
-- Indexes for table `prior_learning_certification_exams`
--
ALTER TABLE `prior_learning_certification_exams`
  ADD PRIMARY KEY (`certification_exam_id`),
  ADD KEY `idx_pl_exam_app` (`application_id`);

--
-- Indexes for table `prior_learning_completion_plans`
--
ALTER TABLE `prior_learning_completion_plans`
  ADD PRIMARY KEY (`application_id`),
  ADD KEY `approved_by` (`approved_by`);

--
-- Indexes for table `prior_learning_completion_tasks`
--
ALTER TABLE `prior_learning_completion_tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assigned_by` (`assigned_by`),
  ADD KEY `reviewed_by` (`reviewed_by`),
  ADD KEY `evidence_upload_id` (`evidence_upload_id`),
  ADD KEY `ix_supplement_case` (`application_id`,`state`);

--
-- Indexes for table `prior_learning_creative_works`
--
ALTER TABLE `prior_learning_creative_works`
  ADD PRIMARY KEY (`creative_work_id`),
  ADD KEY `idx_pl_creative_app` (`application_id`);

--
-- Indexes for table `prior_learning_declarations`
--
ALTER TABLE `prior_learning_declarations`
  ADD PRIMARY KEY (`application_id`);

--
-- Indexes for table `prior_learning_document_events`
--
ALTER TABLE `prior_learning_document_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_file_event` (`upload_id`,`created_at`),
  ADD KEY `fk_upload_event_actor` (`actor_id`);

--
-- Indexes for table `prior_learning_document_receipts`
--
ALTER TABLE `prior_learning_document_receipts`
  ADD PRIMARY KEY (`application_id`,`requirement_code`),
  ADD KEY `idx_pl_receipt_user` (`received_by_user_id`),
  ADD KEY `idx_pl_receipt_upload` (`linked_upload_id`),
  ADD KEY `fk_pl_receipt_requirement` (`requirement_code`);

--
-- Indexes for table `prior_learning_document_requirements`
--
ALTER TABLE `prior_learning_document_requirements`
  ADD PRIMARY KEY (`requirement_code`),
  ADD UNIQUE KEY `uq_pl_requirement_sort` (`sort_order`);

--
-- Indexes for table `prior_learning_experiences`
--
ALTER TABLE `prior_learning_experiences`
  ADD PRIMARY KEY (`experience_id`),
  ADD KEY `idx_pl_experiences_app` (`application_id`,`experience_category`);

--
-- Indexes for table `prior_learning_finance_clearances`
--
ALTER TABLE `prior_learning_finance_clearances`
  ADD PRIMARY KEY (`application_id`),
  ADD KEY `reviewed_by` (`reviewed_by`);

--
-- Indexes for table `prior_learning_form_approvals`
--
ALTER TABLE `prior_learning_form_approvals`
  ADD PRIMARY KEY (`form_key`),
  ADD KEY `verified_by` (`verified_by`);

--
-- Indexes for table `prior_learning_form_field_reviews`
--
ALTER TABLE `prior_learning_form_field_reviews`
  ADD PRIMARY KEY (`form_key`,`field_id`),
  ADD KEY `reviewed_by` (`reviewed_by`);

--
-- Indexes for table `prior_learning_form_responses`
--
ALTER TABLE `prior_learning_form_responses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `case_forms` (`application_id`,`form_key`);

--
-- Indexes for table `prior_learning_nonformal_training`
--
ALTER TABLE `prior_learning_nonformal_training`
  ADD PRIMARY KEY (`training_id`),
  ADD KEY `idx_pl_training_app` (`application_id`);

--
-- Indexes for table `prior_learning_panels`
--
ALTER TABLE `prior_learning_panels`
  ADD PRIMARY KEY (`application_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `prior_learning_panel_members`
--
ALTER TABLE `prior_learning_panel_members`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_panel_member` (`application_id`,`assessor_id`),
  ADD KEY `assessor_id` (`assessor_id`),
  ADD KEY `appointed_by` (`appointed_by`);

--
-- Indexes for table `prior_learning_panel_votes`
--
ALTER TABLE `prior_learning_panel_votes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_panel_vote` (`application_id`,`assessor_id`,`round_no`),
  ADD KEY `assessor_id` (`assessor_id`);

--
-- Indexes for table `prior_learning_program_preferences`
--
ALTER TABLE `prior_learning_program_preferences`
  ADD PRIMARY KEY (`application_id`,`priority_number`),
  ADD KEY `idx_pl_program_pref_program` (`program_id`);

--
-- Indexes for table `prior_learning_registrar_clearances`
--
ALTER TABLE `prior_learning_registrar_clearances`
  ADD PRIMARY KEY (`application_id`),
  ADD UNIQUE KEY `uq_credential_ref` (`credential_reference`),
  ADD KEY `cleared_by` (`cleared_by`);

--
-- Indexes for table `prior_learning_screenings`
--
ALTER TABLE `prior_learning_screenings`
  ADD PRIMARY KEY (`application_id`),
  ADD KEY `reviewed_by` (`reviewed_by`);

--
-- Indexes for table `prior_learning_work_references`
--
ALTER TABLE `prior_learning_work_references`
  ADD PRIMARY KEY (`reference_id`),
  ADD KEY `idx_pl_work_ref_app` (`application_id`),
  ADD KEY `idx_pl_work_ref_employment` (`employment_record_id`);

--
-- Indexes for table `privacy_acknowledgements`
--
ALTER TABLE `privacy_acknowledgements`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `programs`
--
ALTER TABLE `programs`
  ADD PRIMARY KEY (`program_id`),
  ADD UNIQUE KEY `program_code` (`program_code`),
  ADD UNIQUE KEY `program_uid` (`program_uid`),
  ADD KEY `ix_programs_department` (`department_id`);

--
-- Indexes for table `program_offerings`
--
ALTER TABLE `program_offerings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_program_offering_shared` (`program_id`);

--
-- Indexes for table `program_representatives`
--
ALTER TABLE `program_representatives`
  ADD PRIMARY KEY (`course_id`),
  ADD KEY `rep_id` (`rep_id`);

--
-- Indexes for table `program_subjects`
--
ALTER TABLE `program_subjects`
  ADD PRIMARY KEY (`program_subject_id`),
  ADD UNIQUE KEY `uq_program_subject_curriculum` (`program_id`,`subject_id`,`curriculum_version`),
  ADD UNIQUE KEY `uq_program_curriculum_code` (`program_id`,`curriculum_version`,`program_subject_code`),
  ADD KEY `idx_program_subject_subject` (`subject_id`);

--
-- Indexes for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quizzes_class_fk` (`class_id`),
  ADD KEY `quizzes_creator_fk` (`created_by`);

--
-- Indexes for table `quiz_answer_keys`
--
ALTER TABLE `quiz_answer_keys`
  ADD PRIMARY KEY (`question_id`);

--
-- Indexes for table `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attempts_student_unique` (`quiz_id`,`student_id`),
  ADD KEY `attempts_student_fk` (`student_id`);

--
-- Indexes for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `questions_quiz_fk` (`quiz_id`);

--
-- Indexes for table `readmission_applications`
--
ALTER TABLE `readmission_applications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_app_ref` (`reference_no`),
  ADD UNIQUE KEY `uq_app_seq` (`seq`),
  ADD KEY `idx_app_applicant` (`student_id`),
  ADD KEY `idx_app_status` (`status`),
  ADD KEY `fk_readmit_applications_1_programs` (`program_id`),
  ADD KEY `fk_readmit_applications_2_users` (`assigned_evaluator_id`);

--
-- Indexes for table `readmission_application_history`
--
ALTER TABLE `readmission_application_history`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_hist_seq` (`seq`),
  ADD KEY `idx_hist_app` (`application_id`);

--
-- Indexes for table `readmission_documents`
--
ALTER TABLE `readmission_documents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_doc_seq` (`seq`),
  ADD KEY `idx_doc_app` (`application_id`),
  ADD KEY `fk_readmit_documents_1_readmit_requirements` (`requirement_id`);

--
-- Indexes for table `readmission_requirements`
--
ALTER TABLE `readmission_requirements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_requirements_name` (`name`);

--
-- Indexes for table `repair_updates`
--
ALTER TABLE `repair_updates`
  ADD PRIMARY KEY (`update_id`),
  ADD KEY `repair_updates_request_id_foreign` (`request_id`),
  ADD KEY `repair_updates_updated_by_employee_id_foreign` (`updated_by_employee_id`);

--
-- Indexes for table `report_exports`
--
ALTER TABLE `report_exports`
  ADD PRIMARY KEY (`report_id`),
  ADD KEY `fk_report_admin` (`generated_by`);

--
-- Indexes for table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_reservations_student` (`student_id`),
  ADD KEY `idx_reservations_book` (`book_id`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`room_id`),
  ADD UNIQUE KEY `uq_sch_room_code` (`room_code`),
  ADD UNIQUE KEY `uq_sch_room_location` (`maintenance_location_id`);

--
-- Indexes for table `schedule_sync_queue`
--
ALTER TABLE `schedule_sync_queue`
  ADD PRIMARY KEY (`queue_id`),
  ADD KEY `ix_sch_sync_pending` (`is_synced`,`queued_at`),
  ADD KEY `fk_sch_sync_actor` (`queued_by_user_id`);

--
-- Indexes for table `schema_migrations`
--
ALTER TABLE `schema_migrations`
  ADD PRIMARY KEY (`migration_id`),
  ADD UNIQUE KEY `uq_schema_migration_module` (`module_code`,`migration_name`);

--
-- Indexes for table `scholarship_appeals`
--
ALTER TABLE `scholarship_appeals`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `scholarship_appeals_appeal_no_unique` (`appeal_no`),
  ADD UNIQUE KEY `appeals_one_pending_per_award` (`scholarship_award_id`,`pending_slot`),
  ADD KEY `scholarship_appeals_decided_by_foreign` (`decided_by`),
  ADD KEY `scholarship_appeals_user_id_status_index` (`user_id`,`status`);

--
-- Indexes for table `scholarship_applications`
--
ALTER TABLE `scholarship_applications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_app_user_schol_year` (`user_id`,`scholarship_program_id`,`academic_year`),
  ADD UNIQUE KEY `scholarship_applications_application_no_unique` (`application_no`),
  ADD KEY `scholarship_applications_scholarship_program_id_foreign` (`scholarship_program_id`),
  ADD KEY `scholarship_applications_decided_by_foreign` (`decided_by`),
  ADD KEY `scholarship_applications_status_scholarship_program_id_index` (`status`,`scholarship_program_id`),
  ADD KEY `scholarship_applications_user_id_index` (`user_id`),
  ADD KEY `sch_apps_assigned_to_idx` (`assigned_to`);

--
-- Indexes for table `scholarship_application_evaluations`
--
ALTER TABLE `scholarship_application_evaluations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `application_evaluations_evaluator_id_foreign` (`evaluator_id`),
  ADD KEY `application_evaluations_scholarship_application_id_index` (`scholarship_application_id`);

--
-- Indexes for table `scholarship_awards`
--
ALTER TABLE `scholarship_awards`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `scholarship_awards_award_no_unique` (`award_no`),
  ADD UNIQUE KEY `scholarship_awards_scholarship_application_id_unique` (`scholarship_application_id`),
  ADD KEY `scholarship_awards_scholarship_program_id_foreign` (`scholarship_program_id`),
  ADD KEY `scholarship_awards_awarded_by_foreign` (`awarded_by`),
  ADD KEY `scholarship_awards_user_id_recipient_status_index` (`user_id`,`recipient_status`);

--
-- Indexes for table `scholarship_cache`
--
ALTER TABLE `scholarship_cache`
  ADD UNIQUE KEY `key` (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `scholarship_cache_locks`
--
ALTER TABLE `scholarship_cache_locks`
  ADD UNIQUE KEY `key` (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `scholarship_documents`
--
ALTER TABLE `scholarship_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `application_documents_scholarship_requirement_id_foreign` (`scholarship_requirement_id`),
  ADD KEY `application_documents_verified_by_foreign` (`verified_by`),
  ADD KEY `app_docs_appid_verifstatus_idx` (`scholarship_application_id`,`verification_status`),
  ADD KEY `application_documents_document_category_index` (`document_category`);

--
-- Indexes for table `scholarship_document_reviews`
--
ALTER TABLE `scholarship_document_reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `document_reviews_application_document_id_foreign` (`application_document_id`),
  ADD KEY `document_reviews_reviewed_by_foreign` (`reviewed_by`);

--
-- Indexes for table `scholarship_eligibility_results`
--
ALTER TABLE `scholarship_eligibility_results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `eligibility_results_checked_by_foreign` (`checked_by`),
  ADD KEY `eligibility_results_scholarship_application_id_index` (`scholarship_application_id`);

--
-- Indexes for table `scholarship_eligibility_rules`
--
ALTER TABLE `scholarship_eligibility_rules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `eligibility_rules_scholarship_program_id_is_active_index` (`scholarship_program_id`,`is_active`);

--
-- Indexes for table `scholarship_failed_jobs`
--
ALTER TABLE `scholarship_failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `scholarship_household_profiles`
--
ALTER TABLE `scholarship_household_profiles`
  ADD PRIMARY KEY (`student_id`);

--
-- Indexes for table `scholarship_jobs`
--
ALTER TABLE `scholarship_jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `scholarship_job_batches`
--
ALTER TABLE `scholarship_job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `scholarship_programs`
--
ALTER TABLE `scholarship_programs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `scholarship_programs_code_unique` (`code`),
  ADD KEY `scholarship_programs_created_by_foreign` (`created_by`),
  ADD KEY `scholarship_programs_status_deadline_index` (`status`,`deadline`),
  ADD KEY `scholarship_programs_category_index` (`category`);

--
-- Indexes for table `scholarship_renewal_applications`
--
ALTER TABLE `scholarship_renewal_applications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `renewal_applications_renewal_no_unique` (`renewal_no`),
  ADD UNIQUE KEY `renewals_award_cycle_unique` (`scholarship_award_id`,`academic_year`),
  ADD KEY `renewal_applications_user_id_foreign` (`user_id`),
  ADD KEY `renewal_applications_decided_by_foreign` (`decided_by`),
  ADD KEY `renewal_applications_scholarship_award_id_status_index` (`scholarship_award_id`,`status`);

--
-- Indexes for table `scholarship_requirements`
--
ALTER TABLE `scholarship_requirements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `scholarship_requirements_scholarship_program_id_index` (`scholarship_program_id`);

--
-- Indexes for table `scholarship_status_history`
--
ALTER TABLE `scholarship_status_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `application_status_histories_changed_by_foreign` (`changed_by`),
  ADD KEY `application_status_histories_scholarship_application_id_index` (`scholarship_application_id`);

--
-- Indexes for table `scholar_notification_reads`
--
ALTER TABLE `scholar_notification_reads`
  ADD PRIMARY KEY (`notification_id`);

--
-- Indexes for table `scholar_password_reset_tokens`
--
ALTER TABLE `scholar_password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `scholar_personal_access_tokens`
--
ALTER TABLE `scholar_personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `tokenable_lookup` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `scholar_profile_details`
--
ALTER TABLE `scholar_profile_details`
  ADD PRIMARY KEY (`student_id`);

--
-- Indexes for table `scholar_sessions`
--
ALTER TABLE `scholar_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `last_activity` (`last_activity`);

--
-- Indexes for table `scholar_user_preferences`
--
ALTER TABLE `scholar_user_preferences`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `schools`
--
ALTER TABLE `schools`
  ADD PRIMARY KEY (`school_id`),
  ADD UNIQUE KEY `uq_schools_code` (`school_code`);

--
-- Indexes for table `security_alerts`
--
ALTER TABLE `security_alerts`
  ADD PRIMARY KEY (`alert_id`),
  ADD KEY `fk_alerts_visit` (`visit_id`),
  ADD KEY `fk_alerts_visitor` (`visitor_id`),
  ADD KEY `fk_alerts_flagged_by` (`flagged_by_user_id`),
  ADD KEY `fk_alerts_resolved_by` (`resolved_by_user_id`),
  ADD KEY `idx_alert_status` (`alert_status`,`alert_severity`);

--
-- Indexes for table `shs_specializations`
--
ALTER TABLE `shs_specializations`
  ADD PRIMARY KEY (`specialization_id`),
  ADD UNIQUE KEY `uq_shs_specializations_code` (`specialization_code`),
  ADD KEY `ix_shs_specializations_strand` (`strand_id`);

--
-- Indexes for table `shs_strands`
--
ALTER TABLE `shs_strands`
  ADD PRIMARY KEY (`strand_id`),
  ADD UNIQUE KEY `uq_shs_strands_code` (`strand_code`),
  ADD KEY `ix_shs_strands_track` (`track_id`),
  ADD KEY `ix_shs_strands_program` (`program_id`);

--
-- Indexes for table `shs_tracks`
--
ALTER TABLE `shs_tracks`
  ADD PRIMARY KEY (`track_id`),
  ADD UNIQUE KEY `uq_shs_tracks_code` (`track_code`);

--
-- Indexes for table `sports_matches`
--
ALTER TABLE `sports_matches`
  ADD PRIMARY KEY (`match_id`),
  ADD KEY `sports_matches_entry_a_id_foreign` (`entry_a_id`),
  ADD KEY `sports_matches_entry_b_id_foreign` (`entry_b_id`),
  ADD KEY `sports_matches_event_id_index` (`event_id`);

--
-- Indexes for table `staff_profiles`
--
ALTER TABLE `staff_profiles`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `admin_number` (`admin_number`),
  ADD KEY `fk_staff_profiles_department` (`department_id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`student_id`),
  ADD UNIQUE KEY `student_number` (`student_number`),
  ADD UNIQUE KEY `student_uid` (`student_uid`),
  ADD KEY `fk_shared_student_school` (`school_id`),
  ADD KEY `fk_shared_student_strand` (`strand_id`),
  ADD KEY `fk_shared_student_specialization` (`specialization_id`);

--
-- Indexes for table `student_billing_details`
--
ALTER TABLE `student_billing_details`
  ADD PRIMARY KEY (`student_id`);

--
-- Indexes for table `student_contacts`
--
ALTER TABLE `student_contacts`
  ADD PRIMARY KEY (`contact_id`),
  ADD UNIQUE KEY `uq_student_contact_role` (`student_id`,`contact_role`);

--
-- Indexes for table `student_devices`
--
ALTER TABLE `student_devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_id` (`student_id`,`device_hash`);

--
-- Indexes for table `student_device_change_requests`
--
ALTER TABLE `student_device_change_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `student_documents`
--
ALTER TABLE `student_documents`
  ADD PRIMARY KEY (`document_id`),
  ADD KEY `idx_student_documents` (`student_id`,`uploaded_at`),
  ADD KEY `fk_document_uploader` (`uploaded_by`),
  ADD KEY `fk_document_verifier` (`verified_by`);

--
-- Indexes for table `student_first_enrollments`
--
ALTER TABLE `student_first_enrollments`
  ADD PRIMARY KEY (`student_id`),
  ADD KEY `fk_first_program` (`first_program_id`),
  ADD KEY `fk_first_period` (`first_period_id`),
  ADD KEY `fk_first_user` (`recorded_by`);

--
-- Indexes for table `student_id_cards`
--
ALTER TABLE `student_id_cards`
  ADD PRIMARY KEY (`CardId`),
  ADD UNIQUE KEY `CardReference` (`CardReference`),
  ADD UNIQUE KEY `VerifyToken` (`VerifyToken`),
  ADD KEY `ix_iadfc_cards_person` (`PersonId`,`CardId`),
  ADD KEY `ix_iadfc_cards_updated` (`UpdatedAt`,`CardId`),
  ADD KEY `fk_iadfc_cards_staff` (`GeneratedBy`);

--
-- Indexes for table `student_school_history`
--
ALTER TABLE `student_school_history`
  ADD PRIMARY KEY (`school_history_id`),
  ADD KEY `idx_school_history_student` (`student_id`,`is_last_attended`);

--
-- Indexes for table `student_source_ids`
--
ALTER TABLE `student_source_ids`
  ADD PRIMARY KEY (`system_code`,`source_student_id`),
  ADD KEY `idx_student_source_canonical` (`student_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`subject_id`),
  ADD UNIQUE KEY `subject_uid` (`subject_uid`),
  ADD KEY `fk_subject_program` (`program_id`);

--
-- Indexes for table `sync_outbox`
--
ALTER TABLE `sync_outbox`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_sync_outbox_key` (`idempotency_key`),
  ADD KEY `ix_sync_outbox_pending` (`sent`,`id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`setting_id`),
  ADD UNIQUE KEY `uq_shared_setting` (`module_code`,`setting_key`);

--
-- Indexes for table `tbl_audit_logs`
--
ALTER TABLE `tbl_audit_logs`
  ADD PRIMARY KEY (`audit_id`),
  ADD KEY `fk_audit_logs_user_id` (`user_id`);

--
-- Indexes for table `tbl_doctype_requirements`
--
ALTER TABLE `tbl_doctype_requirements`
  ADD PRIMARY KEY (`requirement_id`),
  ADD KEY `fk_doctype_requirements_doctype_id` (`doctype_id`);

--
-- Indexes for table `tbl_document_types`
--
ALTER TABLE `tbl_document_types`
  ADD PRIMARY KEY (`doctype_id`),
  ADD UNIQUE KEY `doc_code` (`doc_code`);

--
-- Indexes for table `tbl_issuances`
--
ALTER TABLE `tbl_issuances`
  ADD PRIMARY KEY (`issuance_id`),
  ADD UNIQUE KEY `document_no` (`document_no`),
  ADD UNIQUE KEY `verification_code` (`verification_code`),
  ADD KEY `fk_issuances_request_id` (`request_id`),
  ADD KEY `fk_issuances_issued_by` (`issued_by`);

--
-- Indexes for table `tbl_notifications`
--
ALTER TABLE `tbl_notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `fk_notifications_request_id` (`request_id`),
  ADD KEY `fk_notifications_student_id` (`student_id`);

--
-- Indexes for table `tbl_offices`
--
ALTER TABLE `tbl_offices`
  ADD PRIMARY KEY (`office_id`),
  ADD UNIQUE KEY `office_code` (`office_code`);

--
-- Indexes for table `tbl_payments`
--
ALTER TABLE `tbl_payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD UNIQUE KEY `or_number` (`or_number`),
  ADD KEY `fk_payments_request_id` (`request_id`),
  ADD KEY `fk_payments_verified_by` (`verified_by`);

--
-- Indexes for table `tbl_requests`
--
ALTER TABLE `tbl_requests`
  ADD PRIMARY KEY (`request_id`),
  ADD UNIQUE KEY `tracking_no` (`tracking_no`),
  ADD KEY `fk_requests_student_id` (`student_id`),
  ADD KEY `fk_requests_doctype_id` (`doctype_id`),
  ADD KEY `fk_requests_current_office_id` (`current_office_id`);

--
-- Indexes for table `tbl_request_attachments`
--
ALTER TABLE `tbl_request_attachments`
  ADD PRIMARY KEY (`attachment_id`),
  ADD KEY `fk_request_attachments_request_id` (`request_id`),
  ADD KEY `fk_request_attachments_requirement_id` (`requirement_id`),
  ADD KEY `fk_request_attachments_verified_by` (`verified_by`);

--
-- Indexes for table `tbl_roles`
--
ALTER TABLE `tbl_roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- Indexes for table `tbl_students`
--
ALTER TABLE `tbl_students`
  ADD PRIMARY KEY (`student_id`),
  ADD UNIQUE KEY `student_no` (`student_no`),
  ADD UNIQUE KEY `uq_tbl_students_onecampus` (`onecampus_student_id`),
  ADD KEY `fk_students_user_id` (`user_id`);

--
-- Indexes for table `tbl_tracking_logs`
--
ALTER TABLE `tbl_tracking_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `fk_tracking_logs_request_id` (`request_id`),
  ADD KEY `fk_tracking_logs_office_id` (`office_id`),
  ADD KEY `fk_tracking_logs_handled_by` (`handled_by`);

--
-- Indexes for table `tbl_users`
--
ALTER TABLE `tbl_users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `uq_tbl_users_onecampus` (`onecampus_user_id`),
  ADD KEY `fk_users_role_id` (`role_id`),
  ADD KEY `fk_users_office_id` (`office_id`);

--
-- Indexes for table `tbl_workflow_steps`
--
ALTER TABLE `tbl_workflow_steps`
  ADD PRIMARY KEY (`step_id`),
  ADD KEY `fk_workflow_steps_doctype_id` (`doctype_id`),
  ADD KEY `fk_workflow_steps_office_id` (`office_id`);

--
-- Indexes for table `teaching_assignments`
--
ALTER TABLE `teaching_assignments`
  ADD PRIMARY KEY (`assignment_id`),
  ADD UNIQUE KEY `uq_teaching_assignment_class_instructor` (`class_id`,`instructor_id`),
  ADD KEY `ix_teaching_assignments_instructor` (`instructor_id`);

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_tickets_token` (`token`),
  ADD UNIQUE KEY `uq_tickets_office_date_seq` (`office_id`,`service_date`,`seq`),
  ADD KEY `ix_tickets_queue` (`office_id`,`service_date`,`status`,`lane_rank`,`created_at`,`id`),
  ADD KEY `ix_tickets_window_status` (`window_id`,`status`),
  ADD KEY `fk_tickets_transaction` (`transaction_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_transactions_office_name` (`office_id`,`name`);

--
-- Indexes for table `uploads`
--
ALTER TABLE `uploads`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `user_uid` (`user_uid`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `uq_users_student` (`student_id`),
  ADD KEY `idx_users_status` (`status`);

--
-- Indexes for table `user_access_roles`
--
ALTER TABLE `user_access_roles`
  ADD PRIMARY KEY (`user_id`,`role_id`,`module_code`),
  ADD KEY `fk_user_role_role` (`role_id`);

--
-- Indexes for table `user_auth_credentials`
--
ALTER TABLE `user_auth_credentials`
  ADD PRIMARY KEY (`credential_source`,`source_user_id`),
  ADD KEY `ix_user_auth_user` (`user_id`),
  ADD KEY `ix_user_auth_legacy_login` (`credential_source`,`legacy_login`);

--
-- Indexes for table `user_mfa_methods`
--
ALTER TABLE `user_mfa_methods`
  ADD PRIMARY KEY (`mfa_id`),
  ADD UNIQUE KEY `uq_user_mfa_method` (`user_id`,`method`);

--
-- Indexes for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `user_source_accounts`
--
ALTER TABLE `user_source_accounts`
  ADD PRIMARY KEY (`source_system`,`source_user_id`),
  ADD KEY `idx_user_source_canonical` (`user_id`);

--
-- Indexes for table `venues`
--
ALTER TABLE `venues`
  ADD PRIMARY KEY (`id`),
  ADD KEY `deleted_at` (`deleted_at`);

--
-- Indexes for table `visitors`
--
ALTER TABLE `visitors`
  ADD PRIMARY KEY (`visitor_id`),
  ADD KEY `idx_visitor_name` (`full_name`),
  ADD KEY `idx_visitor_id_card` (`id_type`,`id_number`);

--
-- Indexes for table `visitor_checkpoint_logs`
--
ALTER TABLE `visitor_checkpoint_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `fk_checklogs_checkpoint` (`checkpoint_id`),
  ADD KEY `fk_checklogs_user` (`scanned_by_user_id`),
  ADD KEY `idx_log_visit_time` (`visit_id`,`scan_timestamp`);

--
-- Indexes for table `visits`
--
ALTER TABLE `visits`
  ADD PRIMARY KEY (`visit_id`),
  ADD UNIQUE KEY `visit_pass_number` (`visit_pass_number`),
  ADD UNIQUE KEY `qr_code_hash` (`qr_code_hash`),
  ADD KEY `fk_visits_visitor` (`visitor_id`),
  ADD KEY `fk_visits_prereg` (`pre_reg_id`),
  ADD KEY `fk_visits_host` (`host_user_id`),
  ADD KEY `fk_visits_destination` (`destination_id`),
  ADD KEY `fk_visits_checkin_guard` (`check_in_guard_id`),
  ADD KEY `fk_visits_checkout_guard` (`check_out_guard_id`),
  ADD KEY `idx_visit_status` (`current_status`),
  ADD KEY `idx_visit_checkin` (`check_in_time`),
  ADD KEY `idx_visit_pass` (`visit_pass_number`);

--
-- Indexes for table `voter_face_templates`
--
ALTER TABLE `voter_face_templates`
  ADD PRIMARY KEY (`face_id`),
  ADD KEY `fk_election_face_data_0_users` (`user_id`);

--
-- Indexes for table `voter_face_verifications`
--
ALTER TABLE `voter_face_verifications`
  ADD PRIMARY KEY (`verification_id`),
  ADD KEY `idx_fv_user_election` (`user_id`,`election_id`),
  ADD KEY `idx_fv_status` (`verification_status`),
  ADD KEY `fk_election_face_verifications_1_election_elections` (`election_id`),
  ADD KEY `fk_election_face_verifications_2_users` (`reviewed_by`);

--
-- Indexes for table `votes`
--
ALTER TABLE `votes`
  ADD PRIMARY KEY (`record_id`),
  ADD UNIQUE KEY `uq_vote_records_user_position` (`user_id`,`position_id`),
  ADD KEY `fk_election_vote_records_0_election_positions` (`position_id`);

--
-- Indexes for table `windows`
--
ALTER TABLE `windows`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_windows_name` (`name`),
  ADD KEY `ix_windows_office_open` (`office_id`,`is_open`),
  ADD KEY `fk_windows_transaction` (`transaction_id`),
  ADD KEY `fk_windows_user` (`assigned_user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `academic_classes`
--
ALTER TABLE `academic_classes`
  MODIFY `class_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `academic_periods`
--
ALTER TABLE `academic_periods`
  MODIFY `period_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `access_permissions`
--
ALTER TABLE `access_permissions`
  MODIFY `permission_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `access_roles`
--
ALTER TABLE `access_roles`
  MODIFY `role_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=132;

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `log_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=503;

--
-- AUTO_INCREMENT for table `adjustments`
--
ALTER TABLE `adjustments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admission_applicants`
--
ALTER TABLE `admission_applicants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admission_exam_results`
--
ALTER TABLE `admission_exam_results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admission_interviews`
--
ALTER TABLE `admission_interviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admission_interview_slots`
--
ALTER TABLE `admission_interview_slots`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `announcement_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `applications`
--
ALTER TABLE `applications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `appointments_preregistrations`
--
ALTER TABLE `appointments_preregistrations`
  MODIFY `pre_reg_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `assessments`
--
ALTER TABLE `assessments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `assets`
--
ALTER TABLE `assets`
  MODIFY `asset_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `asset_inspections`
--
ALTER TABLE `asset_inspections`
  MODIFY `inspection_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `asset_locations`
--
ALTER TABLE `asset_locations`
  MODIFY `location_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=139;

--
-- AUTO_INCREMENT for table `attendance_notification_history`
--
ALTER TABLE `attendance_notification_history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attendance_notification_queue`
--
ALTER TABLE `attendance_notification_queue`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attendance_records`
--
ALTER TABLE `attendance_records`
  MODIFY `attendance_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attendance_sessions`
--
ALTER TABLE `attendance_sessions`
  MODIFY `session_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_password_resets`
--
ALTER TABLE `auth_password_resets`
  MODIFY `reset_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_sessions`
--
ALTER TABLE `auth_sessions`
  MODIFY `session_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ballots`
--
ALTER TABLE `ballots`
  MODIFY `ballot_id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `billing_invoices`
--
ALTER TABLE `billing_invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blocks`
--
ALTER TABLE `blocks`
  MODIFY `block_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `campus_buildings`
--
ALTER TABLE `campus_buildings`
  MODIFY `building_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `campus_charge_inbox`
--
ALTER TABLE `campus_charge_inbox`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `campus_destinations`
--
ALTER TABLE `campus_destinations`
  MODIFY `destination_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `campus_events`
--
ALTER TABLE `campus_events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `campus_event_audience`
--
ALTER TABLE `campus_event_audience`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `campus_event_breaks`
--
ALTER TABLE `campus_event_breaks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `campus_event_presence_events`
--
ALTER TABLE `campus_event_presence_events`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `candidate_applications`
--
ALTER TABLE `candidate_applications`
  MODIFY `candidate_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `candidate_documents`
--
ALTER TABLE `candidate_documents`
  MODIFY `document_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `checkpoints`
--
ALTER TABLE `checkpoints`
  MODIFY `checkpoint_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `class_enrollments`
--
ALTER TABLE `class_enrollments`
  MODIFY `enrollment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `class_meetings`
--
ALTER TABLE `class_meetings`
  MODIFY `meeting_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `competitions`
--
ALTER TABLE `competitions`
  MODIFY `event_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_criteria`
--
ALTER TABLE `competition_criteria`
  MODIFY `criterion_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_entries`
--
ALTER TABLE `competition_entries`
  MODIFY `entry_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_judges`
--
ALTER TABLE `competition_judges`
  MODIFY `assignment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_participants`
--
ALTER TABLE `competition_participants`
  MODIFY `participant_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_point_awards`
--
ALTER TABLE `competition_point_awards`
  MODIFY `point_award_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_point_rules`
--
ALTER TABLE `competition_point_rules`
  MODIFY `point_rule_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_reports`
--
ALTER TABLE `competition_reports`
  MODIFY `report_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_results`
--
ALTER TABLE `competition_results`
  MODIFY `result_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_scores`
--
ALTER TABLE `competition_scores`
  MODIFY `score_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_staff_requests`
--
ALTER TABLE `competition_staff_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_sync_logs`
--
ALTER TABLE `competition_sync_logs`
  MODIFY `integration_log_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_sync_queue`
--
ALTER TABLE `competition_sync_queue`
  MODIFY `sync_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_teams`
--
ALTER TABLE `competition_teams`
  MODIFY `team_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `competition_team_members`
--
ALTER TABLE `competition_team_members`
  MODIFY `team_member_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `counseling_appointments`
--
ALTER TABLE `counseling_appointments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `counseling_follow_ups`
--
ALTER TABLE `counseling_follow_ups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `counseling_integration_settings`
--
ALTER TABLE `counseling_integration_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `counseling_records`
--
ALTER TABLE `counseling_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `counseling_referrals`
--
ALTER TABLE `counseling_referrals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `counselor_availability`
--
ALTER TABLE `counselor_availability`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `credits`
--
ALTER TABLE `credits`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `department_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `departments_offices`
--
ALTER TABLE `departments_offices`
  MODIFY `office_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `department_heads`
--
ALTER TABLE `department_heads`
  MODIFY `department_head_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `discount_rules`
--
ALTER TABLE `discount_rules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `education_records`
--
ALTER TABLE `education_records`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `elections`
--
ALTER TABLE `elections`
  MODIFY `election_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `election_positions`
--
ALTER TABLE `election_positions`
  MODIFY `position_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `election_results`
--
ALTER TABLE `election_results`
  MODIFY `result_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employee_documents`
--
ALTER TABLE `employee_documents`
  MODIFY `document_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employment_records`
--
ALTER TABLE `employment_records`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `enrollment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `enrollment_billing_inbox`
--
ALTER TABLE `enrollment_billing_inbox`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `enrollment_charges`
--
ALTER TABLE `enrollment_charges`
  MODIFY `charge_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `enrollment_discounts`
--
ALTER TABLE `enrollment_discounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enrollment_form_signatures`
--
ALTER TABLE `enrollment_form_signatures`
  MODIFY `form_signature_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enrollment_office_actions`
--
ALTER TABLE `enrollment_office_actions`
  MODIFY `office_action_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enrollment_payment_allocations`
--
ALTER TABLE `enrollment_payment_allocations`
  MODIFY `allocation_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enrollment_subjects`
--
ALTER TABLE `enrollment_subjects`
  MODIFY `enrollment_subject_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `equipment`
--
ALTER TABLE `equipment`
  MODIFY `equipment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_borrowers`
--
ALTER TABLE `equipment_borrowers`
  MODIFY `borrower_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_categories`
--
ALTER TABLE `equipment_categories`
  MODIFY `category_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_loans`
--
ALTER TABLE `equipment_loans`
  MODIFY `transaction_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_loan_items`
--
ALTER TABLE `equipment_loan_items`
  MODIFY `borrow_item_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_returns`
--
ALTER TABLE `equipment_returns`
  MODIFY `return_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_scan_logs`
--
ALTER TABLE `equipment_scan_logs`
  MODIFY `scan_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `evaluations`
--
ALTER TABLE `evaluations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `event_attendance_appeals`
--
ALTER TABLE `event_attendance_appeals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `event_attendance_flags`
--
ALTER TABLE `event_attendance_flags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `event_checkin_challenges`
--
ALTER TABLE `event_checkin_challenges`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `event_checkpoints`
--
ALTER TABLE `event_checkpoints`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `event_checkpoint_results`
--
ALTER TABLE `event_checkpoint_results`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `event_face_templates`
--
ALTER TABLE `event_face_templates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `event_scan_attempts`
--
ALTER TABLE `event_scan_attempts`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faculty_completion_logs`
--
ALTER TABLE `faculty_completion_logs`
  MODIFY `completion_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faculty_evaluation_questions`
--
ALTER TABLE `faculty_evaluation_questions`
  MODIFY `question_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faculty_evaluation_reports`
--
ALTER TABLE `faculty_evaluation_reports`
  MODIFY `report_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faculty_evaluation_responses`
--
ALTER TABLE `faculty_evaluation_responses`
  MODIFY `response_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faculty_evaluation_schedules`
--
ALTER TABLE `faculty_evaluation_schedules`
  MODIFY `schedule_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faculty_evaluation_submissions`
--
ALTER TABLE `faculty_evaluation_submissions`
  MODIFY `submission_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fees`
--
ALTER TABLE `fees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `grades`
--
ALTER TABLE `grades`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `grade_completion_tracking`
--
ALTER TABLE `grade_completion_tracking`
  MODIFY `grade_completion_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `grade_kiosk_extra_enrollments`
--
ALTER TABLE `grade_kiosk_extra_enrollments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `grade_publication_outbox`
--
ALTER TABLE `grade_publication_outbox`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `grade_release_policies`
--
ALTER TABLE `grade_release_policies`
  MODIFY `policy_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `grade_submissions`
--
ALTER TABLE `grade_submissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `grade_submission_rows`
--
ALTER TABLE `grade_submission_rows`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `guide_routes`
--
ALTER TABLE `guide_routes`
  MODIFY `route_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `host_notifications`
--
ALTER TABLE `host_notifications`
  MODIFY `notification_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `host_schedule_overrides`
--
ALTER TABLE `host_schedule_overrides`
  MODIFY `override_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `host_weekly_schedules`
--
ALTER TABLE `host_weekly_schedules`
  MODIFY `schedule_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `id_card_audit_events`
--
ALTER TABLE `id_card_audit_events`
  MODIFY `EventId` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `id_card_print_jobs`
--
ALTER TABLE `id_card_print_jobs`
  MODIFY `PrintId` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `id_card_profiles`
--
ALTER TABLE `id_card_profiles`
  MODIFY `PersonId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `id_card_releases`
--
ALTER TABLE `id_card_releases`
  MODIFY `ReleaseId` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `inspection_findings`
--
ALTER TABLE `inspection_findings`
  MODIFY `finding_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `instructors`
--
ALTER TABLE `instructors`
  MODIFY `instructor_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `internship_assignments`
--
ALTER TABLE `internship_assignments`
  MODIFY `assignment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `internship_documents`
--
ALTER TABLE `internship_documents`
  MODIFY `document_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `internship_document_requirements`
--
ALTER TABLE `internship_document_requirements`
  MODIFY `requirement_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `internship_evaluations`
--
ALTER TABLE `internship_evaluations`
  MODIFY `evaluation_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `internship_evaluation_criteria`
--
ALTER TABLE `internship_evaluation_criteria`
  MODIFY `criterion_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `internship_evaluation_scores`
--
ALTER TABLE `internship_evaluation_scores`
  MODIFY `score_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `internship_progress_reports`
--
ALTER TABLE `internship_progress_reports`
  MODIFY `progress_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `internship_supervisors`
--
ALTER TABLE `internship_supervisors`
  MODIFY `supervisor_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `internship_time_records`
--
ALTER TABLE `internship_time_records`
  MODIFY `dtr_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lost_found_claims`
--
ALTER TABLE `lost_found_claims`
  MODIFY `campusfind_claim_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lost_found_items`
--
ALTER TABLE `lost_found_items`
  MODIFY `campusfind_item_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `maintenance_attachments`
--
ALTER TABLE `maintenance_attachments`
  MODIFY `attachment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `maintenance_requests`
--
ALTER TABLE `maintenance_requests`
  MODIFY `request_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `maintenance_request_comments`
--
ALTER TABLE `maintenance_request_comments`
  MODIFY `comment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `offices`
--
ALTER TABLE `offices`
  MODIFY `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `online_payments`
--
ALTER TABLE `online_payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `partner_companies`
--
ALTER TABLE `partner_companies`
  MODIFY `company_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `payment_requests`
--
ALTER TABLE `payment_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `portfolio_assessments`
--
ALTER TABLE `portfolio_assessments`
  MODIFY `assessment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `portfolio_rubric_forms`
--
ALTER TABLE `portfolio_rubric_forms`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pre_enrollments`
--
ALTER TABLE `pre_enrollments`
  MODIFY `pre_enrollment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pre_enrollment_subjects`
--
ALTER TABLE `pre_enrollment_subjects`
  MODIFY `pre_enrollment_subject_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `prior_learning_academic_decisions`
--
ALTER TABLE `prior_learning_academic_decisions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prior_learning_awards`
--
ALTER TABLE `prior_learning_awards`
  MODIFY `award_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prior_learning_certification_exams`
--
ALTER TABLE `prior_learning_certification_exams`
  MODIFY `certification_exam_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prior_learning_completion_tasks`
--
ALTER TABLE `prior_learning_completion_tasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prior_learning_creative_works`
--
ALTER TABLE `prior_learning_creative_works`
  MODIFY `creative_work_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prior_learning_document_events`
--
ALTER TABLE `prior_learning_document_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prior_learning_experiences`
--
ALTER TABLE `prior_learning_experiences`
  MODIFY `experience_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prior_learning_form_responses`
--
ALTER TABLE `prior_learning_form_responses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `prior_learning_nonformal_training`
--
ALTER TABLE `prior_learning_nonformal_training`
  MODIFY `training_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prior_learning_panel_members`
--
ALTER TABLE `prior_learning_panel_members`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prior_learning_panel_votes`
--
ALTER TABLE `prior_learning_panel_votes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prior_learning_work_references`
--
ALTER TABLE `prior_learning_work_references`
  MODIFY `reference_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `programs`
--
ALTER TABLE `programs`
  MODIFY `program_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `program_offerings`
--
ALTER TABLE `program_offerings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `program_subjects`
--
ALTER TABLE `program_subjects`
  MODIFY `program_subject_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `readmission_applications`
--
ALTER TABLE `readmission_applications`
  MODIFY `seq` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `readmission_application_history`
--
ALTER TABLE `readmission_application_history`
  MODIFY `seq` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `readmission_documents`
--
ALTER TABLE `readmission_documents`
  MODIFY `seq` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `readmission_requirements`
--
ALTER TABLE `readmission_requirements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `repair_updates`
--
ALTER TABLE `repair_updates`
  MODIFY `update_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `report_exports`
--
ALTER TABLE `report_exports`
  MODIFY `report_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `room_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `schedule_sync_queue`
--
ALTER TABLE `schedule_sync_queue`
  MODIFY `queue_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `schema_migrations`
--
ALTER TABLE `schema_migrations`
  MODIFY `migration_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `scholarship_appeals`
--
ALTER TABLE `scholarship_appeals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholarship_applications`
--
ALTER TABLE `scholarship_applications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholarship_application_evaluations`
--
ALTER TABLE `scholarship_application_evaluations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholarship_awards`
--
ALTER TABLE `scholarship_awards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholarship_documents`
--
ALTER TABLE `scholarship_documents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholarship_document_reviews`
--
ALTER TABLE `scholarship_document_reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholarship_eligibility_results`
--
ALTER TABLE `scholarship_eligibility_results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholarship_eligibility_rules`
--
ALTER TABLE `scholarship_eligibility_rules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholarship_failed_jobs`
--
ALTER TABLE `scholarship_failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholarship_jobs`
--
ALTER TABLE `scholarship_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholarship_programs`
--
ALTER TABLE `scholarship_programs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholarship_renewal_applications`
--
ALTER TABLE `scholarship_renewal_applications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholarship_requirements`
--
ALTER TABLE `scholarship_requirements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholarship_status_history`
--
ALTER TABLE `scholarship_status_history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scholar_personal_access_tokens`
--
ALTER TABLE `scholar_personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `security_alerts`
--
ALTER TABLE `security_alerts`
  MODIFY `alert_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shs_specializations`
--
ALTER TABLE `shs_specializations`
  MODIFY `specialization_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shs_strands`
--
ALTER TABLE `shs_strands`
  MODIFY `strand_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shs_tracks`
--
ALTER TABLE `shs_tracks`
  MODIFY `track_id` tinyint(4) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sports_matches`
--
ALTER TABLE `sports_matches`
  MODIFY `match_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `student_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `student_contacts`
--
ALTER TABLE `student_contacts`
  MODIFY `contact_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_devices`
--
ALTER TABLE `student_devices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_device_change_requests`
--
ALTER TABLE `student_device_change_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_documents`
--
ALTER TABLE `student_documents`
  MODIFY `document_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_id_cards`
--
ALTER TABLE `student_id_cards`
  MODIFY `CardId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `student_school_history`
--
ALTER TABLE `student_school_history`
  MODIFY `school_history_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `subject_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `sync_outbox`
--
ALTER TABLE `sync_outbox`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `setting_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=157;

--
-- AUTO_INCREMENT for table `tbl_audit_logs`
--
ALTER TABLE `tbl_audit_logs`
  MODIFY `audit_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_doctype_requirements`
--
ALTER TABLE `tbl_doctype_requirements`
  MODIFY `requirement_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tbl_document_types`
--
ALTER TABLE `tbl_document_types`
  MODIFY `doctype_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tbl_issuances`
--
ALTER TABLE `tbl_issuances`
  MODIFY `issuance_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_notifications`
--
ALTER TABLE `tbl_notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_offices`
--
ALTER TABLE `tbl_offices`
  MODIFY `office_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_payments`
--
ALTER TABLE `tbl_payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_requests`
--
ALTER TABLE `tbl_requests`
  MODIFY `request_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_request_attachments`
--
ALTER TABLE `tbl_request_attachments`
  MODIFY `attachment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_roles`
--
ALTER TABLE `tbl_roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_students`
--
ALTER TABLE `tbl_students`
  MODIFY `student_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_tracking_logs`
--
ALTER TABLE `tbl_tracking_logs`
  MODIFY `log_id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_users`
--
ALTER TABLE `tbl_users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_workflow_steps`
--
ALTER TABLE `tbl_workflow_steps`
  MODIFY `step_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `teaching_assignments`
--
ALTER TABLE `teaching_assignments`
  MODIFY `assignment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `uploads`
--
ALTER TABLE `uploads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=300030;

--
-- AUTO_INCREMENT for table `user_mfa_methods`
--
ALTER TABLE `user_mfa_methods`
  MODIFY `mfa_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `venues`
--
ALTER TABLE `venues`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `visitors`
--
ALTER TABLE `visitors`
  MODIFY `visitor_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `visitor_checkpoint_logs`
--
ALTER TABLE `visitor_checkpoint_logs`
  MODIFY `log_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `visits`
--
ALTER TABLE `visits`
  MODIFY `visit_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `voter_face_templates`
--
ALTER TABLE `voter_face_templates`
  MODIFY `face_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `voter_face_verifications`
--
ALTER TABLE `voter_face_verifications`
  MODIFY `verification_id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `votes`
--
ALTER TABLE `votes`
  MODIFY `record_id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `windows`
--
ALTER TABLE `windows`
  MODIFY `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `academic_classes`
--
ALTER TABLE `academic_classes`
  ADD CONSTRAINT `fk_shared_class_instructor` FOREIGN KEY (`instructor_id`) REFERENCES `instructors` (`instructor_id`),
  ADD CONSTRAINT `fk_shared_class_period` FOREIGN KEY (`period_id`) REFERENCES `academic_periods` (`period_id`),
  ADD CONSTRAINT `fk_shared_class_program` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`),
  ADD CONSTRAINT `fk_shared_class_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`);

--
-- Constraints for table `access_role_permissions`
--
ALTER TABLE `access_role_permissions`
  ADD CONSTRAINT `fk_access_permission` FOREIGN KEY (`permission_id`) REFERENCES `access_permissions` (`permission_id`),
  ADD CONSTRAINT `fk_access_role` FOREIGN KEY (`role_id`) REFERENCES `access_roles` (`role_id`);

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `fk_log_admin` FOREIGN KEY (`admin_user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `admission_applicants`
--
ALTER TABLE `admission_applicants`
  ADD CONSTRAINT `fk_admit_applicant_user_shared` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_admit_program_shared` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`);

--
-- Constraints for table `admission_exam_results`
--
ALTER TABLE `admission_exam_results`
  ADD CONSTRAINT `fk_admit_evaluations_0_admit_applicants` FOREIGN KEY (`applicant_id`) REFERENCES `admission_applicants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_admit_evaluations_1_users` FOREIGN KEY (`evaluator_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `admission_interviews`
--
ALTER TABLE `admission_interviews`
  ADD CONSTRAINT `fk_admit_interviews_0_admit_applicants` FOREIGN KEY (`applicant_id`) REFERENCES `admission_applicants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_admit_interviews_1_users` FOREIGN KEY (`interviewer_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_admit_interviews_2_admit_interview_slots` FOREIGN KEY (`slot_id`) REFERENCES `admission_interview_slots` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `admission_interview_slots`
--
ALTER TABLE `admission_interview_slots`
  ADD CONSTRAINT `fk_admit_interview_slots_0_users` FOREIGN KEY (`interviewer_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `announcements`
--
ALTER TABLE `announcements`
  ADD CONSTRAINT `fk_shared_announcement_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_shared_announcement_class` FOREIGN KEY (`class_id`) REFERENCES `academic_classes` (`class_id`);

--
-- Constraints for table `application_enrollment_links`
--
ALTER TABLE `application_enrollment_links`
  ADD CONSTRAINT `fk_application_enrollment_shared` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`enrollment_id`);

--
-- Constraints for table `appointments_preregistrations`
--
ALTER TABLE `appointments_preregistrations`
  ADD CONSTRAINT `fk_prereg_approver` FOREIGN KEY (`approved_by_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_prereg_destination` FOREIGN KEY (`destination_id`) REFERENCES `campus_destinations` (`destination_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_prereg_host` FOREIGN KEY (`host_user_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_prereg_visitor` FOREIGN KEY (`visitor_id`) REFERENCES `visitors` (`visitor_id`) ON UPDATE CASCADE;

--
-- Constraints for table `assets`
--
ALTER TABLE `assets`
  ADD CONSTRAINT `fk_maint_assets_0_maint_locations` FOREIGN KEY (`location_id`) REFERENCES `asset_locations` (`location_id`);

--
-- Constraints for table `asset_inspections`
--
ALTER TABLE `asset_inspections`
  ADD CONSTRAINT `fk_maint_inspections_0_maint_employees` FOREIGN KEY (`created_by_employee_id`) REFERENCES `maintenance_personnel` (`employee_id`),
  ADD CONSTRAINT `fk_maint_inspections_1_maint_employees` FOREIGN KEY (`personnel_employee_id`) REFERENCES `maintenance_personnel` (`employee_id`),
  ADD CONSTRAINT `fk_maint_inspections_2_maint_employees` FOREIGN KEY (`reviewed_by_employee_id`) REFERENCES `maintenance_personnel` (`employee_id`);

--
-- Constraints for table `assignment_submissions`
--
ALTER TABLE `assignment_submissions`
  ADD CONSTRAINT `fk_lms_submission_grader` FOREIGN KEY (`graded_by`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_lms_submission_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `fk_lms_submissions_0_lms_assignments` FOREIGN KEY (`assignment_id`) REFERENCES `learning_assignments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attendance_change_requests`
--
ALTER TABLE `attendance_change_requests`
  ADD CONSTRAINT `fk_attend_approval_decider` FOREIGN KEY (`decided_by_user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_attend_approval_requester` FOREIGN KEY (`requested_by_user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_attend_approval_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `attendance_email_receipts`
--
ALTER TABLE `attendance_email_receipts`
  ADD CONSTRAINT `fk_attendance_receipt_record` FOREIGN KEY (`attendance_id`) REFERENCES `attendance_records` (`attendance_id`) ON DELETE CASCADE;

--
-- Constraints for table `attendance_face_templates`
--
ALTER TABLE `attendance_face_templates`
  ADD CONSTRAINT `fk_attend_face_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `attendance_member_files`
--
ALTER TABLE `attendance_member_files`
  ADD CONSTRAINT `fk_attend_file_updater` FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `attendance_notification_history`
--
ALTER TABLE `attendance_notification_history`
  ADD CONSTRAINT `fk_attend_notifylog_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `attendance_notification_queue`
--
ALTER TABLE `attendance_notification_queue`
  ADD CONSTRAINT `fk_attend_queue_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `fk_attendance_queue_record` FOREIGN KEY (`attendance_id`) REFERENCES `attendance_records` (`attendance_id`) ON DELETE CASCADE;

--
-- Constraints for table `attendance_records`
--
ALTER TABLE `attendance_records`
  ADD CONSTRAINT `attendance_records_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `attendance_records_ibfk_2` FOREIGN KEY (`class_id`) REFERENCES `academic_classes` (`class_id`),
  ADD CONSTRAINT `attendance_records_ibfk_3` FOREIGN KEY (`event_id`) REFERENCES `campus_events` (`id`),
  ADD CONSTRAINT `attendance_records_ibfk_4` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `attendance_sessions`
--
ALTER TABLE `attendance_sessions`
  ADD CONSTRAINT `fk_attendance_session_class` FOREIGN KEY (`class_id`) REFERENCES `academic_classes` (`class_id`),
  ADD CONSTRAINT `fk_attendance_session_closed_by` FOREIGN KEY (`closed_by`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_attendance_session_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `class_meetings` (`meeting_id`),
  ADD CONSTRAINT `fk_attendance_session_opened_by` FOREIGN KEY (`opened_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `auth_password_resets`
--
ALTER TABLE `auth_password_resets`
  ADD CONSTRAINT `auth_password_resets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `auth_password_resets_ibfk_2` FOREIGN KEY (`resolved_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `auth_sessions`
--
ALTER TABLE `auth_sessions`
  ADD CONSTRAINT `fk_shared_auth_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `ballots`
--
ALTER TABLE `ballots`
  ADD CONSTRAINT `fk_election_ballots_0_election_candidacies` FOREIGN KEY (`candidate_id`) REFERENCES `candidate_applications` (`candidate_id`) ON DELETE NO ACTION ON UPDATE CASCADE;

--
-- Constraints for table `billing_enrollment_details`
--
ALTER TABLE `billing_enrollment_details`
  ADD CONSTRAINT `fk_billing_detail_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`enrollment_id`) ON DELETE CASCADE;

--
-- Constraints for table `billing_invoices`
--
ALTER TABLE `billing_invoices`
  ADD CONSTRAINT `fk_billing_invoice_shared_application` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`),
  ADD CONSTRAINT `fk_eteeap_billing_invoices_1_users` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_eteeap_billing_invoices_3_users` FOREIGN KEY (`voided_by`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_invoice_enrollment_shared` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`enrollment_id`),
  ADD CONSTRAINT `fk_invoice_fee_shared` FOREIGN KEY (`fee_id`) REFERENCES `fees` (`id`);

--
-- Constraints for table `billing_period_settings`
--
ALTER TABLE `billing_period_settings`
  ADD CONSTRAINT `fk_billing_period_term` FOREIGN KEY (`period_id`) REFERENCES `academic_periods` (`period_id`) ON DELETE CASCADE;

--
-- Constraints for table `blocks`
--
ALTER TABLE `blocks`
  ADD CONSTRAINT `fk_block_period` FOREIGN KEY (`period_id`) REFERENCES `academic_periods` (`period_id`),
  ADD CONSTRAINT `fk_block_program` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`);

--
-- Constraints for table `book_orders`
--
ALTER TABLE `book_orders`
  ADD CONSTRAINT `fk_book_orders_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `book_requests`
--
ALTER TABLE `book_requests`
  ADD CONSTRAINT `fk_book_requests_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `campus_destinations`
--
ALTER TABLE `campus_destinations`
  ADD CONSTRAINT `fk_destinations_building` FOREIGN KEY (`building_id`) REFERENCES `campus_buildings` (`building_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_destinations_office` FOREIGN KEY (`office_id`) REFERENCES `departments_offices` (`office_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `candidate_applications`
--
ALTER TABLE `candidate_applications`
  ADD CONSTRAINT `fk_election_candidacies_0_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE NO ACTION ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_election_candidacies_1_election_positions` FOREIGN KEY (`position_id`) REFERENCES `election_positions` (`position_id`) ON DELETE NO ACTION ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_election_candidacies_2_users` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`user_id`) ON DELETE NO ACTION ON UPDATE CASCADE;

--
-- Constraints for table `candidate_documents`
--
ALTER TABLE `candidate_documents`
  ADD CONSTRAINT `fk_election_candidate_documents_0_election_candidacies` FOREIGN KEY (`candidate_id`) REFERENCES `candidate_applications` (`candidate_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `checkpoints`
--
ALTER TABLE `checkpoints`
  ADD CONSTRAINT `fk_checkpoints_building` FOREIGN KEY (`building_id`) REFERENCES `campus_buildings` (`building_id`) ON UPDATE CASCADE;

--
-- Constraints for table `class_enrollments`
--
ALTER TABLE `class_enrollments`
  ADD CONSTRAINT `fk_class_enrollments_class` FOREIGN KEY (`class_id`) REFERENCES `academic_classes` (`class_id`),
  ADD CONSTRAINT `fk_class_enrollments_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `class_id_mappings`
--
ALTER TABLE `class_id_mappings`
  ADD CONSTRAINT `class_id_mappings_ibfk_1` FOREIGN KEY (`class_id`) REFERENCES `academic_classes` (`class_id`) ON DELETE CASCADE;

--
-- Constraints for table `class_meetings`
--
ALTER TABLE `class_meetings`
  ADD CONSTRAINT `fk_sch_meeting_class` FOREIGN KEY (`class_id`) REFERENCES `academic_classes` (`class_id`),
  ADD CONSTRAINT `fk_sch_meeting_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sch_meeting_room` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`room_id`);

--
-- Constraints for table `competitions`
--
ALTER TABLE `competitions`
  ADD CONSTRAINT `fk_event_events_0_users` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `competition_attendance_metrics`
--
ALTER TABLE `competition_attendance_metrics`
  ADD CONSTRAINT `competition_attendance_metrics_ibfk_1` FOREIGN KEY (`attendance_id`) REFERENCES `attendance_records` (`attendance_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `competition_attendance_metrics_ibfk_2` FOREIGN KEY (`override_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `competition_criteria`
--
ALTER TABLE `competition_criteria`
  ADD CONSTRAINT `fk_event_criteria_0_event_events` FOREIGN KEY (`event_id`) REFERENCES `competitions` (`event_id`) ON UPDATE CASCADE;

--
-- Constraints for table `competition_entries`
--
ALTER TABLE `competition_entries`
  ADD CONSTRAINT `fk_event_entries_0_event_events` FOREIGN KEY (`event_id`) REFERENCES `competitions` (`event_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_event_entries_1_event_participants` FOREIGN KEY (`participant_id`) REFERENCES `competition_participants` (`participant_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_event_entries_2_event_teams` FOREIGN KEY (`team_id`) REFERENCES `competition_teams` (`team_id`) ON UPDATE CASCADE;

--
-- Constraints for table `competition_judges`
--
ALTER TABLE `competition_judges`
  ADD CONSTRAINT `fk_event_judges_0_event_events` FOREIGN KEY (`event_id`) REFERENCES `competitions` (`event_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_event_judges_1_users` FOREIGN KEY (`judge_user_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `competition_participants`
--
ALTER TABLE `competition_participants`
  ADD CONSTRAINT `fk_event_participant_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `competition_participant_photos`
--
ALTER TABLE `competition_participant_photos`
  ADD CONSTRAINT `fk_event_participant_photos_0_event_participants` FOREIGN KEY (`participant_id`) REFERENCES `competition_participants` (`participant_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `competition_point_awards`
--
ALTER TABLE `competition_point_awards`
  ADD CONSTRAINT `fk_event_point_awards_0_users` FOREIGN KEY (`approved_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_event_point_awards_1_event_participants` FOREIGN KEY (`participant_id`) REFERENCES `competition_participants` (`participant_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_event_point_awards_2_event_result_summaries` FOREIGN KEY (`result_id`) REFERENCES `competition_results` (`result_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_event_point_awards_3_event_teams` FOREIGN KEY (`team_id`) REFERENCES `competition_teams` (`team_id`) ON UPDATE CASCADE;

--
-- Constraints for table `competition_point_rules`
--
ALTER TABLE `competition_point_rules`
  ADD CONSTRAINT `fk_event_point_rules_0_event_events` FOREIGN KEY (`event_id`) REFERENCES `competitions` (`event_id`) ON UPDATE CASCADE;

--
-- Constraints for table `competition_reports`
--
ALTER TABLE `competition_reports`
  ADD CONSTRAINT `fk_event_generated_reports_0_event_events` FOREIGN KEY (`event_id`) REFERENCES `competitions` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_event_generated_reports_1_users` FOREIGN KEY (`generated_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `competition_results`
--
ALTER TABLE `competition_results`
  ADD CONSTRAINT `fk_event_result_summaries_0_event_entries` FOREIGN KEY (`entry_id`) REFERENCES `competition_entries` (`entry_id`) ON UPDATE CASCADE;

--
-- Constraints for table `competition_scores`
--
ALTER TABLE `competition_scores`
  ADD CONSTRAINT `fk_event_scores_0_event_judges` FOREIGN KEY (`assignment_id`) REFERENCES `competition_judges` (`assignment_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_event_scores_1_event_criteria` FOREIGN KEY (`criterion_id`) REFERENCES `competition_criteria` (`criterion_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_event_scores_2_event_entries` FOREIGN KEY (`entry_id`) REFERENCES `competition_entries` (`entry_id`) ON UPDATE CASCADE;

--
-- Constraints for table `competition_staff_requests`
--
ALTER TABLE `competition_staff_requests`
  ADD CONSTRAINT `fk_event_staff_registration_requests_0_users` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_event_staff_request_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `competition_tabulator_assignments`
--
ALTER TABLE `competition_tabulator_assignments`
  ADD CONSTRAINT `fk_event_tabulator_assignments_0_event_events` FOREIGN KEY (`event_id`) REFERENCES `competitions` (`event_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_event_tabulator_assignments_1_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `competition_team_members`
--
ALTER TABLE `competition_team_members`
  ADD CONSTRAINT `fk_event_team_members_0_event_participants` FOREIGN KEY (`participant_id`) REFERENCES `competition_participants` (`participant_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_event_team_members_1_event_teams` FOREIGN KEY (`team_id`) REFERENCES `competition_teams` (`team_id`) ON UPDATE CASCADE;

--
-- Constraints for table `counseling_appointments`
--
ALTER TABLE `counseling_appointments`
  ADD CONSTRAINT `fk_guidance_appointments_0_students` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `fk_guidance_appointments_1_guidance_staff_profiles` FOREIGN KEY (`staff_id`) REFERENCES `counselor_profiles` (`staff_id`),
  ADD CONSTRAINT `fk_guidance_appointments_2_guidance_counselor_availability` FOREIGN KEY (`availability_id`) REFERENCES `counselor_availability` (`id`);

--
-- Constraints for table `counseling_follow_ups`
--
ALTER TABLE `counseling_follow_ups`
  ADD CONSTRAINT `fk_guidance_follow_ups_0_guidance_records` FOREIGN KEY (`record_id`) REFERENCES `counseling_records` (`id`),
  ADD CONSTRAINT `fk_guidance_follow_ups_1_guidance_staff_profiles` FOREIGN KEY (`staff_id`) REFERENCES `counselor_profiles` (`staff_id`);

--
-- Constraints for table `counseling_records`
--
ALTER TABLE `counseling_records`
  ADD CONSTRAINT `fk_guidance_records_0_students` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `fk_guidance_records_1_guidance_appointments` FOREIGN KEY (`appointment_id`) REFERENCES `counseling_appointments` (`id`),
  ADD CONSTRAINT `fk_guidance_records_2_guidance_staff_profiles` FOREIGN KEY (`staff_id`) REFERENCES `counselor_profiles` (`staff_id`);

--
-- Constraints for table `counseling_referrals`
--
ALTER TABLE `counseling_referrals`
  ADD CONSTRAINT `fk_guidance_referrals_0_students` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `fk_guidance_referrals_1_guidance_staff_profiles` FOREIGN KEY (`staff_id`) REFERENCES `counselor_profiles` (`staff_id`);

--
-- Constraints for table `counselor_availability`
--
ALTER TABLE `counselor_availability`
  ADD CONSTRAINT `fk_guidance_counselor_availability_0_guidance_sta_44a23d93` FOREIGN KEY (`staff_id`) REFERENCES `counselor_profiles` (`staff_id`);

--
-- Constraints for table `counselor_profiles`
--
ALTER TABLE `counselor_profiles`
  ADD CONSTRAINT `fk_guidance_staff_profiles_0_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `departments_offices`
--
ALTER TABLE `departments_offices`
  ADD CONSTRAINT `fk_offices_building` FOREIGN KEY (`building_id`) REFERENCES `campus_buildings` (`building_id`) ON UPDATE CASCADE;

--
-- Constraints for table `department_heads`
--
ALTER TABLE `department_heads`
  ADD CONSTRAINT `fk_fe_department_heads_0_departments` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_department_heads_1_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `elections`
--
ALTER TABLE `elections`
  ADD CONSTRAINT `fk_election_elections_0_users` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `election_positions`
--
ALTER TABLE `election_positions`
  ADD CONSTRAINT `fk_election_positions_0_election_elections` FOREIGN KEY (`election_id`) REFERENCES `elections` (`election_id`) ON DELETE NO ACTION ON UPDATE CASCADE;

--
-- Constraints for table `election_results`
--
ALTER TABLE `election_results`
  ADD CONSTRAINT `fk_election_results_0_election_candidacies` FOREIGN KEY (`candidate_id`) REFERENCES `candidate_applications` (`candidate_id`) ON DELETE NO ACTION ON UPDATE CASCADE;

--
-- Constraints for table `employee_details`
--
ALTER TABLE `employee_details`
  ADD CONSTRAINT `fk_ems_employee_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `employee_documents`
--
ALTER TABLE `employee_documents`
  ADD CONSTRAINT `fk_ems_doc_employee` FOREIGN KEY (`employee_user_id`) REFERENCES `employee_details` (`user_id`),
  ADD CONSTRAINT `fk_ems_doc_uploader` FOREIGN KEY (`uploaded_by_user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD CONSTRAINT `fk_enroll_block` FOREIGN KEY (`block_id`) REFERENCES `blocks` (`block_id`),
  ADD CONSTRAINT `fk_enroll_confirm` FOREIGN KEY (`confirmed_by`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_enroll_import` FOREIGN KEY (`pre_enrollment_id`) REFERENCES `pre_enrollments` (`pre_enrollment_id`),
  ADD CONSTRAINT `fk_enroll_period` FOREIGN KEY (`period_id`) REFERENCES `academic_periods` (`period_id`),
  ADD CONSTRAINT `fk_enroll_program` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`),
  ADD CONSTRAINT `fk_enroll_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `fk_enroll_verify` FOREIGN KEY (`verified_by`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_enrollment_registration_received_by` FOREIGN KEY (`registration_received_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `enrollment_charges`
--
ALTER TABLE `enrollment_charges`
  ADD CONSTRAINT `fk_charge_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`enrollment_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_charge_shared_fee` FOREIGN KEY (`fee_id`) REFERENCES `fees` (`id`),
  ADD CONSTRAINT `fk_charge_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE;

--
-- Constraints for table `enrollment_form_signatures`
--
ALTER TABLE `enrollment_form_signatures`
  ADD CONSTRAINT `fk_registration_signature_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`enrollment_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_registration_signature_user` FOREIGN KEY (`signed_by_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `enrollment_office_actions`
--
ALTER TABLE `enrollment_office_actions`
  ADD CONSTRAINT `fk_office_actions_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`enrollment_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_office_actions_processor` FOREIGN KEY (`processor_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `enrollment_payment_allocations`
--
ALTER TABLE `enrollment_payment_allocations`
  ADD CONSTRAINT `fk_enrollment_payment_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`enrollment_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_enrollment_payment_payment` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`);

--
-- Constraints for table `enrollment_subjects`
--
ALTER TABLE `enrollment_subjects`
  ADD CONSTRAINT `fk_ensub_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`enrollment_id`),
  ADD CONSTRAINT `fk_ensub_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`);

--
-- Constraints for table `enrollment_subject_approvals`
--
ALTER TABLE `enrollment_subject_approvals`
  ADD CONSTRAINT `fk_subj_approval_enrollment_subject` FOREIGN KEY (`enrollment_subject_id`) REFERENCES `enrollment_subjects` (`enrollment_subject_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_subj_approval_user` FOREIGN KEY (`approved_by_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `equipment`
--
ALTER TABLE `equipment`
  ADD CONSTRAINT `fk_cebrms_equipment_category` FOREIGN KEY (`category_id`) REFERENCES `equipment_categories` (`category_id`),
  ADD CONSTRAINT `fk_cebrms_equipment_maint_asset` FOREIGN KEY (`maintenance_asset_id`) REFERENCES `assets` (`asset_id`) ON DELETE SET NULL;

--
-- Constraints for table `equipment_borrowers`
--
ALTER TABLE `equipment_borrowers`
  ADD CONSTRAINT `fk_cebrms_borrower_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  ADD CONSTRAINT `fk_cebrms_borrower_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `fk_cebrms_borrower_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `equipment_loans`
--
ALTER TABLE `equipment_loans`
  ADD CONSTRAINT `fk_cebrms_tx_approver` FOREIGN KEY (`approved_by`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_cebrms_tx_borrower` FOREIGN KEY (`borrower_id`) REFERENCES `equipment_borrowers` (`borrower_id`),
  ADD CONSTRAINT `fk_cebrms_tx_processor` FOREIGN KEY (`processed_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `equipment_loan_items`
--
ALTER TABLE `equipment_loan_items`
  ADD CONSTRAINT `fk_cebrms_bi_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`),
  ADD CONSTRAINT `fk_cebrms_bi_transaction` FOREIGN KEY (`transaction_id`) REFERENCES `equipment_loans` (`transaction_id`);

--
-- Constraints for table `equipment_returns`
--
ALTER TABLE `equipment_returns`
  ADD CONSTRAINT `fk_cebrms_return_borrow_item` FOREIGN KEY (`borrow_item_id`) REFERENCES `equipment_loan_items` (`borrow_item_id`),
  ADD CONSTRAINT `fk_cebrms_return_receiver` FOREIGN KEY (`received_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `equipment_scan_logs`
--
ALTER TABLE `equipment_scan_logs`
  ADD CONSTRAINT `fk_cebrms_scan_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `faculty_completion_logs`
--
ALTER TABLE `faculty_completion_logs`
  ADD CONSTRAINT `fk_fe_completion_logs_0_fe_teaching_assignments` FOREIGN KEY (`assignment_id`) REFERENCES `teaching_assignments` (`assignment_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_completion_logs_1_fe_evaluation_schedules` FOREIGN KEY (`schedule_id`) REFERENCES `faculty_evaluation_schedules` (`schedule_id`) ON UPDATE CASCADE;

--
-- Constraints for table `faculty_evaluation_questions`
--
ALTER TABLE `faculty_evaluation_questions`
  ADD CONSTRAINT `fk_fe_evaluation_questions_0_fe_evaluation_schedules` FOREIGN KEY (`schedule_id`) REFERENCES `faculty_evaluation_schedules` (`schedule_id`) ON UPDATE CASCADE;

--
-- Constraints for table `faculty_evaluation_reports`
--
ALTER TABLE `faculty_evaluation_reports`
  ADD CONSTRAINT `fk_fe_evaluation_reports_0_users` FOREIGN KEY (`approved_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_evaluation_reports_1_departments` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_evaluation_reports_2_users` FOREIGN KEY (`faculty_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_evaluation_reports_3_users` FOREIGN KEY (`generated_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_evaluation_reports_4_programs` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_evaluation_reports_5_fe_evaluation_schedules` FOREIGN KEY (`schedule_id`) REFERENCES `faculty_evaluation_schedules` (`schedule_id`) ON UPDATE CASCADE;

--
-- Constraints for table `faculty_evaluation_responses`
--
ALTER TABLE `faculty_evaluation_responses`
  ADD CONSTRAINT `fk_fe_evaluation_responses_0_fe_evaluation_questions` FOREIGN KEY (`question_id`) REFERENCES `faculty_evaluation_questions` (`question_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_evaluation_responses_1_fe_evaluation_submissions` FOREIGN KEY (`submission_id`) REFERENCES `faculty_evaluation_submissions` (`submission_id`) ON UPDATE CASCADE;

--
-- Constraints for table `faculty_evaluation_schedules`
--
ALTER TABLE `faculty_evaluation_schedules`
  ADD CONSTRAINT `fk_fe_evaluation_schedules_0_users` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_evaluation_schedules_1_users` FOREIGN KEY (`opened_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_evaluation_schedules_2_programs` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_evaluation_schedules_3_academic_periods` FOREIGN KEY (`term_id`) REFERENCES `academic_periods` (`period_id`) ON UPDATE CASCADE;

--
-- Constraints for table `faculty_evaluation_submissions`
--
ALTER TABLE `faculty_evaluation_submissions`
  ADD CONSTRAINT `fk_fe_evaluation_submissions_0_fe_teaching_assignments` FOREIGN KEY (`assignment_id`) REFERENCES `teaching_assignments` (`assignment_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_evaluation_submissions_1_fe_evaluation_schedules` FOREIGN KEY (`schedule_id`) REFERENCES `faculty_evaluation_schedules` (`schedule_id`) ON UPDATE CASCADE;

--
-- Constraints for table `fees`
--
ALTER TABLE `fees`
  ADD CONSTRAINT `fk_fees_period` FOREIGN KEY (`period_id`) REFERENCES `academic_periods` (`period_id`),
  ADD CONSTRAINT `fk_fees_program` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`),
  ADD CONSTRAINT `fk_fees_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`);

--
-- Constraints for table `grades`
--
ALTER TABLE `grades`
  ADD CONSTRAINT `fk_grade_lms_submission` FOREIGN KEY (`lms_submission_id`) REFERENCES `assignment_submissions` (`id`),
  ADD CONSTRAINT `fk_grades_shared_class` FOREIGN KEY (`class_id`) REFERENCES `academic_classes` (`class_id`),
  ADD CONSTRAINT `fk_grades_shared_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `grade_completion_tracking`
--
ALTER TABLE `grade_completion_tracking`
  ADD CONSTRAINT `fk_fe_grade_completion_0_fe_teaching_assignments` FOREIGN KEY (`assignment_id`) REFERENCES `teaching_assignments` (`assignment_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_grade_completion_2_users` FOREIGN KEY (`validated_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_grade_completion_class_enrollments` FOREIGN KEY (`enrollment_id`) REFERENCES `class_enrollments` (`enrollment_id`) ON UPDATE CASCADE;

--
-- Constraints for table `grade_release_policies`
--
ALTER TABLE `grade_release_policies`
  ADD CONSTRAINT `grade_release_policies_ibfk_1` FOREIGN KEY (`period_id`) REFERENCES `academic_periods` (`period_id`),
  ADD CONSTRAINT `grade_release_policies_ibfk_2` FOREIGN KEY (`published_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `grade_submissions`
--
ALTER TABLE `grade_submissions`
  ADD CONSTRAINT `fk_grade_submission_class` FOREIGN KEY (`offering_id`) REFERENCES `academic_classes` (`class_id`);

--
-- Constraints for table `guide_routes`
--
ALTER TABLE `guide_routes`
  ADD CONSTRAINT `fk_routes_checkpoint` FOREIGN KEY (`from_checkpoint_id`) REFERENCES `checkpoints` (`checkpoint_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_routes_destination` FOREIGN KEY (`to_destination_id`) REFERENCES `campus_destinations` (`destination_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `host_notifications`
--
ALTER TABLE `host_notifications`
  ADD CONSTRAINT `fk_notifications_host` FOREIGN KEY (`host_user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_notifications_prereg` FOREIGN KEY (`pre_reg_id`) REFERENCES `appointments_preregistrations` (`pre_reg_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_notifications_visit` FOREIGN KEY (`visit_id`) REFERENCES `visits` (`visit_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `host_schedule_overrides`
--
ALTER TABLE `host_schedule_overrides`
  ADD CONSTRAINT `fk_hso_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `host_weekly_schedules`
--
ALTER TABLE `host_weekly_schedules`
  ADD CONSTRAINT `fk_hws_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `id_card_audit_events`
--
ALTER TABLE `id_card_audit_events`
  ADD CONSTRAINT `fk_idcard_iadfc_audit_card` FOREIGN KEY (`CardId`) REFERENCES `student_id_cards` (`CardId`),
  ADD CONSTRAINT `fk_idcard_iadfc_audit_staff` FOREIGN KEY (`UserId`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `id_card_print_jobs`
--
ALTER TABLE `id_card_print_jobs`
  ADD CONSTRAINT `fk_idcard_iadfc_printrecords_0_idcard_iadfc_idcards` FOREIGN KEY (`CardId`) REFERENCES `student_id_cards` (`CardId`),
  ADD CONSTRAINT `fk_idcard_iadfc_printrecords_1_users` FOREIGN KEY (`PrintedBy`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `id_card_profiles`
--
ALTER TABLE `id_card_profiles`
  ADD CONSTRAINT `fk_idcard_person_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `fk_idcard_person_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `id_card_releases`
--
ALTER TABLE `id_card_releases`
  ADD CONSTRAINT `fk_idcard_iadfc_idreleases_0_idcard_iadfc_idcards` FOREIGN KEY (`CardId`) REFERENCES `student_id_cards` (`CardId`),
  ADD CONSTRAINT `fk_idcard_iadfc_idreleases_1_users` FOREIGN KEY (`ReleasedBy`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `inspection_findings`
--
ALTER TABLE `inspection_findings`
  ADD CONSTRAINT `fk_maint_inspection_findings_0_maint_assets` FOREIGN KEY (`asset_id`) REFERENCES `assets` (`asset_id`),
  ADD CONSTRAINT `fk_maint_inspection_findings_1_maint_inspections` FOREIGN KEY (`inspection_id`) REFERENCES `asset_inspections` (`inspection_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_maint_inspection_findings_2_maint_maintenance_requests` FOREIGN KEY (`request_id`) REFERENCES `maintenance_requests` (`request_id`);

--
-- Constraints for table `instructors`
--
ALTER TABLE `instructors`
  ADD CONSTRAINT `fk_shared_inst_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  ADD CONSTRAINT `fk_shared_inst_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `instructor_load_rules`
--
ALTER TABLE `instructor_load_rules`
  ADD CONSTRAINT `fk_sch_load_instructor` FOREIGN KEY (`instructor_id`) REFERENCES `instructors` (`instructor_id`);

--
-- Constraints for table `internship_assignments`
--
ALTER TABLE `internship_assignments`
  ADD CONSTRAINT `fk_ojt_assignment_company` FOREIGN KEY (`company_id`) REFERENCES `partner_companies` (`company_id`),
  ADD CONSTRAINT `fk_ojt_assignment_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `fk_ojt_assignment_supervisor` FOREIGN KEY (`supervisor_id`) REFERENCES `internship_supervisors` (`supervisor_id`);

--
-- Constraints for table `internship_documents`
--
ALTER TABLE `internship_documents`
  ADD CONSTRAINT `fk_ojt_doc_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `internship_assignments` (`assignment_id`),
  ADD CONSTRAINT `fk_ojt_doc_uploader` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `internship_evaluations`
--
ALTER TABLE `internship_evaluations`
  ADD CONSTRAINT `fk_ojt_eval_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `internship_assignments` (`assignment_id`),
  ADD CONSTRAINT `fk_ojt_eval_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_ojt_eval_supervisor` FOREIGN KEY (`supervisor_id`) REFERENCES `internship_supervisors` (`supervisor_id`);

--
-- Constraints for table `internship_evaluation_drafts`
--
ALTER TABLE `internship_evaluation_drafts`
  ADD CONSTRAINT `fk_ojt_draft_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `internship_assignments` (`assignment_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ojt_draft_supervisor` FOREIGN KEY (`supervisor_id`) REFERENCES `internship_supervisors` (`supervisor_id`);

--
-- Constraints for table `internship_evaluation_scores`
--
ALTER TABLE `internship_evaluation_scores`
  ADD CONSTRAINT `fk_ojt_score_criterion` FOREIGN KEY (`criterion_id`) REFERENCES `internship_evaluation_criteria` (`criterion_id`),
  ADD CONSTRAINT `fk_ojt_score_eval` FOREIGN KEY (`evaluation_id`) REFERENCES `internship_evaluations` (`evaluation_id`);

--
-- Constraints for table `internship_portal_roles`
--
ALTER TABLE `internship_portal_roles`
  ADD CONSTRAINT `fk_internship_portal_roles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `internship_progress_attachments`
--
ALTER TABLE `internship_progress_attachments`
  ADD CONSTRAINT `fk_ojt_attachment_doc` FOREIGN KEY (`document_id`) REFERENCES `internship_documents` (`document_id`),
  ADD CONSTRAINT `fk_ojt_progress_attachment` FOREIGN KEY (`progress_id`) REFERENCES `internship_progress_reports` (`progress_id`) ON DELETE CASCADE;

--
-- Constraints for table `internship_progress_reports`
--
ALTER TABLE `internship_progress_reports`
  ADD CONSTRAINT `fk_ojt_progress_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `internship_assignments` (`assignment_id`),
  ADD CONSTRAINT `fk_ojt_progress_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `internship_student_profiles`
--
ALTER TABLE `internship_student_profiles`
  ADD CONSTRAINT `fk_internship_student_profile_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `internship_supervisors`
--
ALTER TABLE `internship_supervisors`
  ADD CONSTRAINT `fk_ojt_supervisor_company` FOREIGN KEY (`company_id`) REFERENCES `partner_companies` (`company_id`),
  ADD CONSTRAINT `fk_ojt_supervisor_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `internship_supervisor_profiles`
--
ALTER TABLE `internship_supervisor_profiles`
  ADD CONSTRAINT `fk_internship_supervisor_profile_supervisor` FOREIGN KEY (`supervisor_id`) REFERENCES `internship_supervisors` (`supervisor_id`);

--
-- Constraints for table `internship_time_breaks`
--
ALTER TABLE `internship_time_breaks`
  ADD CONSTRAINT `fk_ojt_break_dtr` FOREIGN KEY (`dtr_id`) REFERENCES `internship_time_records` (`dtr_id`) ON DELETE CASCADE;

--
-- Constraints for table `internship_time_records`
--
ALTER TABLE `internship_time_records`
  ADD CONSTRAINT `fk_ojt_dtr_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `internship_assignments` (`assignment_id`),
  ADD CONSTRAINT `fk_ojt_dtr_verifier` FOREIGN KEY (`verified_by`) REFERENCES `internship_supervisors` (`supervisor_id`);

--
-- Constraints for table `learning_assignments`
--
ALTER TABLE `learning_assignments`
  ADD CONSTRAINT `fk_lms_assignments_0_academic_classes` FOREIGN KEY (`class_id`) REFERENCES `academic_classes` (`class_uid`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_lms_assignments_1_users` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_uid`);

--
-- Constraints for table `learning_discussion_posts`
--
ALTER TABLE `learning_discussion_posts`
  ADD CONSTRAINT `fk_lms_discussion_posts_0_users` FOREIGN KEY (`author_id`) REFERENCES `users` (`user_uid`),
  ADD CONSTRAINT `fk_lms_discussion_posts_1_lms_discussion_topics` FOREIGN KEY (`topic_id`) REFERENCES `learning_discussion_topics` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `learning_discussion_topics`
--
ALTER TABLE `learning_discussion_topics`
  ADD CONSTRAINT `fk_lms_discussion_topics_0_academic_classes` FOREIGN KEY (`class_id`) REFERENCES `academic_classes` (`class_uid`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_lms_discussion_topics_1_users` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_uid`);

--
-- Constraints for table `learning_materials`
--
ALTER TABLE `learning_materials`
  ADD CONSTRAINT `fk_lms_materials_0_academic_classes` FOREIGN KEY (`class_id`) REFERENCES `academic_classes` (`class_uid`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_lms_materials_1_users` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_uid`);

--
-- Constraints for table `learning_registration_classes`
--
ALTER TABLE `learning_registration_classes`
  ADD CONSTRAINT `fk_lms_registration_class_links_0_lms_registratio_6e8f1059` FOREIGN KEY (`application_id`) REFERENCES `learning_registration_requests` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_lms_registration_class_links_1_academic_classes` FOREIGN KEY (`class_id`) REFERENCES `academic_classes` (`class_uid`) ON DELETE CASCADE;

--
-- Constraints for table `learning_registration_requests`
--
ALTER TABLE `learning_registration_requests`
  ADD CONSTRAINT `fk_lms_registration_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_lms_registration_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `fk_lms_registration_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `learning_sync_logs`
--
ALTER TABLE `learning_sync_logs`
  ADD CONSTRAINT `fk_lms_sync_logs_0_users` FOREIGN KEY (`initiated_by`) REFERENCES `users` (`user_uid`) ON DELETE SET NULL;

--
-- Constraints for table `loans`
--
ALTER TABLE `loans`
  ADD CONSTRAINT `fk_loans_book` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_loans_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `lost_found_claims`
--
ALTER TABLE `lost_found_claims`
  ADD CONSTRAINT `fk_campusfind_claims_0_campusfind_items` FOREIGN KEY (`campusfind_item_id`) REFERENCES `lost_found_items` (`campusfind_item_id`) ON DELETE NO ACTION ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_campusfind_claims_1_users` FOREIGN KEY (`campusfind_claimant_user_id`) REFERENCES `users` (`user_id`) ON DELETE NO ACTION ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_campusfind_claims_2_users` FOREIGN KEY (`campusfind_reviewer_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `lost_found_items`
--
ALTER TABLE `lost_found_items`
  ADD CONSTRAINT `fk_campusfind_items_0_users` FOREIGN KEY (`campusfind_reporter_user_id`) REFERENCES `users` (`user_id`) ON DELETE NO ACTION ON UPDATE CASCADE;

--
-- Constraints for table `lost_found_view_states`
--
ALTER TABLE `lost_found_view_states`
  ADD CONSTRAINT `fk_campusfind_section_views_0_users` FOREIGN KEY (`campusfind_user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `maintenance_administrators`
--
ALTER TABLE `maintenance_administrators`
  ADD CONSTRAINT `fk_maint_maintenance_administrators_0_maint_employees` FOREIGN KEY (`employee_id`) REFERENCES `maintenance_personnel` (`employee_id`);

--
-- Constraints for table `maintenance_attachments`
--
ALTER TABLE `maintenance_attachments`
  ADD CONSTRAINT `fk_maint_attachments_0_maint_inspection_findings` FOREIGN KEY (`finding_id`) REFERENCES `inspection_findings` (`finding_id`),
  ADD CONSTRAINT `fk_maint_attachments_1_maint_maintenance_requests` FOREIGN KEY (`request_id`) REFERENCES `maintenance_requests` (`request_id`),
  ADD CONSTRAINT `fk_maint_attachments_2_maint_repair_updates` FOREIGN KEY (`update_id`) REFERENCES `repair_updates` (`update_id`),
  ADD CONSTRAINT `fk_maint_attachments_3_maint_employees` FOREIGN KEY (`uploaded_by_employee_id`) REFERENCES `maintenance_personnel` (`employee_id`);

--
-- Constraints for table `maintenance_personnel`
--
ALTER TABLE `maintenance_personnel`
  ADD CONSTRAINT `fk_maint_personnel_account` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `maintenance_requests`
--
ALTER TABLE `maintenance_requests`
  ADD CONSTRAINT `fk_maint_maintenance_requests_0_maint_assets` FOREIGN KEY (`asset_id`) REFERENCES `assets` (`asset_id`),
  ADD CONSTRAINT `fk_maint_maintenance_requests_1_maint_employees` FOREIGN KEY (`assigned_by_employee_id`) REFERENCES `maintenance_personnel` (`employee_id`),
  ADD CONSTRAINT `fk_maint_maintenance_requests_2_maint_employees` FOREIGN KEY (`assigned_to_employee_id`) REFERENCES `maintenance_personnel` (`employee_id`),
  ADD CONSTRAINT `fk_maint_maintenance_requests_3_maint_employees` FOREIGN KEY (`reported_by_employee_id`) REFERENCES `maintenance_personnel` (`employee_id`),
  ADD CONSTRAINT `fk_maint_maintenance_requests_4_maint_locations` FOREIGN KEY (`reported_location_id`) REFERENCES `asset_locations` (`location_id`),
  ADD CONSTRAINT `fk_maint_maintenance_requests_5_maint_employees` FOREIGN KEY (`verified_by_employee_id`) REFERENCES `maintenance_personnel` (`employee_id`);

--
-- Constraints for table `maintenance_request_comments`
--
ALTER TABLE `maintenance_request_comments`
  ADD CONSTRAINT `fk_maint_request_comments_0_maint_employees` FOREIGN KEY (`employee_id`) REFERENCES `maintenance_personnel` (`employee_id`),
  ADD CONSTRAINT `fk_maint_request_comments_1_maint_maintenance_requests` FOREIGN KEY (`request_id`) REFERENCES `maintenance_requests` (`request_id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_shared_notif_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `office_staff`
--
ALTER TABLE `office_staff`
  ADD CONSTRAINT `fk_office_staff_office` FOREIGN KEY (`office_id`) REFERENCES `offices` (`id`),
  ADD CONSTRAINT `fk_office_staff_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payment_invoice_shared` FOREIGN KEY (`invoice_id`) REFERENCES `billing_invoices` (`id`),
  ADD CONSTRAINT `fk_payments_application` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`);

--
-- Constraints for table `pre_enrollments`
--
ALTER TABLE `pre_enrollments`
  ADD CONSTRAINT `fk_pre_period` FOREIGN KEY (`period_id`) REFERENCES `academic_periods` (`period_id`),
  ADD CONSTRAINT `fk_pre_program` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`),
  ADD CONSTRAINT `fk_pre_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_pre_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `pre_enrollment_subjects`
--
ALTER TABLE `pre_enrollment_subjects`
  ADD CONSTRAINT `fk_presub_import` FOREIGN KEY (`pre_enrollment_id`) REFERENCES `pre_enrollments` (`pre_enrollment_id`),
  ADD CONSTRAINT `fk_presub_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`);

--
-- Constraints for table `prior_learning_application_details`
--
ALTER TABLE `prior_learning_application_details`
  ADD CONSTRAINT `fk_pl_detail_application` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prior_learning_awards`
--
ALTER TABLE `prior_learning_awards`
  ADD CONSTRAINT `fk_pl_awards_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prior_learning_certification_exams`
--
ALTER TABLE `prior_learning_certification_exams`
  ADD CONSTRAINT `fk_pl_exam_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prior_learning_creative_works`
--
ALTER TABLE `prior_learning_creative_works`
  ADD CONSTRAINT `fk_pl_creative_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prior_learning_declarations`
--
ALTER TABLE `prior_learning_declarations`
  ADD CONSTRAINT `fk_pl_declaration_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prior_learning_document_events`
--
ALTER TABLE `prior_learning_document_events`
  ADD CONSTRAINT `fk_eteeap_upload_events_0_users` FOREIGN KEY (`actor_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_upload_event_shared_upload` FOREIGN KEY (`upload_id`) REFERENCES `uploads` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prior_learning_document_receipts`
--
ALTER TABLE `prior_learning_document_receipts`
  ADD CONSTRAINT `fk_pl_receipt_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pl_receipt_requirement` FOREIGN KEY (`requirement_code`) REFERENCES `prior_learning_document_requirements` (`requirement_code`),
  ADD CONSTRAINT `fk_pl_receipt_upload` FOREIGN KEY (`linked_upload_id`) REFERENCES `uploads` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pl_receipt_user` FOREIGN KEY (`received_by_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `prior_learning_experiences`
--
ALTER TABLE `prior_learning_experiences`
  ADD CONSTRAINT `fk_pl_experiences_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prior_learning_nonformal_training`
--
ALTER TABLE `prior_learning_nonformal_training`
  ADD CONSTRAINT `fk_pl_training_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prior_learning_program_preferences`
--
ALTER TABLE `prior_learning_program_preferences`
  ADD CONSTRAINT `fk_pl_program_pref_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pl_program_pref_program` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`) ON DELETE SET NULL;

--
-- Constraints for table `prior_learning_work_references`
--
ALTER TABLE `prior_learning_work_references`
  ADD CONSTRAINT `fk_pl_work_ref_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pl_work_ref_emp` FOREIGN KEY (`employment_record_id`) REFERENCES `employment_records` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `programs`
--
ALTER TABLE `programs`
  ADD CONSTRAINT `fk_programs_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE SET NULL;

--
-- Constraints for table `program_offerings`
--
ALTER TABLE `program_offerings`
  ADD CONSTRAINT `fk_program_offering_shared` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`);

--
-- Constraints for table `program_subjects`
--
ALTER TABLE `program_subjects`
  ADD CONSTRAINT `fk_ps_program` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`),
  ADD CONSTRAINT `fk_ps_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`);

--
-- Constraints for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD CONSTRAINT `fk_lms_quizzes_0_academic_classes` FOREIGN KEY (`class_id`) REFERENCES `academic_classes` (`class_uid`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_lms_quizzes_1_users` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_uid`);

--
-- Constraints for table `quiz_answer_keys`
--
ALTER TABLE `quiz_answer_keys`
  ADD CONSTRAINT `fk_lms_quiz_answer_keys_0_lms_quiz_questions` FOREIGN KEY (`question_id`) REFERENCES `quiz_questions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD CONSTRAINT `fk_lms_quiz_attempts_0_lms_quizzes` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_lms_quiz_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD CONSTRAINT `fk_lms_quiz_questions_0_lms_quizzes` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `readmission_applications`
--
ALTER TABLE `readmission_applications`
  ADD CONSTRAINT `fk_readmit_applications_1_programs` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`),
  ADD CONSTRAINT `fk_readmit_evaluator_shared` FOREIGN KEY (`assigned_evaluator_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_readmit_student_shared` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `readmission_application_history`
--
ALTER TABLE `readmission_application_history`
  ADD CONSTRAINT `fk_readmit_application_history_0_readmit_applications` FOREIGN KEY (`application_id`) REFERENCES `readmission_applications` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `readmission_documents`
--
ALTER TABLE `readmission_documents`
  ADD CONSTRAINT `fk_readmit_documents_0_readmit_applications` FOREIGN KEY (`application_id`) REFERENCES `readmission_applications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_readmit_documents_1_readmit_requirements` FOREIGN KEY (`requirement_id`) REFERENCES `readmission_requirements` (`id`);

--
-- Constraints for table `repair_updates`
--
ALTER TABLE `repair_updates`
  ADD CONSTRAINT `fk_maint_repair_updates_0_maint_maintenance_requests` FOREIGN KEY (`request_id`) REFERENCES `maintenance_requests` (`request_id`),
  ADD CONSTRAINT `fk_maint_repair_updates_1_maint_employees` FOREIGN KEY (`updated_by_employee_id`) REFERENCES `maintenance_personnel` (`employee_id`);

--
-- Constraints for table `report_exports`
--
ALTER TABLE `report_exports`
  ADD CONSTRAINT `fk_report_admin` FOREIGN KEY (`generated_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `fk_reservations_book` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_reservations_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `rooms`
--
ALTER TABLE `rooms`
  ADD CONSTRAINT `fk_sch_room_maint_location` FOREIGN KEY (`maintenance_location_id`) REFERENCES `asset_locations` (`location_id`);

--
-- Constraints for table `schedule_sync_queue`
--
ALTER TABLE `schedule_sync_queue`
  ADD CONSTRAINT `fk_sch_sync_actor` FOREIGN KEY (`queued_by_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `scholarship_appeals`
--
ALTER TABLE `scholarship_appeals`
  ADD CONSTRAINT `fk_scholar_scholarship_appeals_0_users` FOREIGN KEY (`decided_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_scholar_scholarship_appeals_1_scholar_scholarship_awards` FOREIGN KEY (`scholarship_award_id`) REFERENCES `scholarship_awards` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_scholar_scholarship_appeals_2_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `scholarship_applications`
--
ALTER TABLE `scholarship_applications`
  ADD CONSTRAINT `fk_scholar_scholarship_applications_0_users` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_scholar_scholarship_applications_1_users` FOREIGN KEY (`decided_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_scholar_scholarship_applications_2_scholar_sch_966bff10` FOREIGN KEY (`scholarship_program_id`) REFERENCES `scholarship_programs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_scholar_scholarship_applications_3_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `scholarship_application_evaluations`
--
ALTER TABLE `scholarship_application_evaluations`
  ADD CONSTRAINT `fk_scholar_application_evaluations_0_users` FOREIGN KEY (`evaluator_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_scholar_application_evaluations_1_scholar_scho_0f7834d6` FOREIGN KEY (`scholarship_application_id`) REFERENCES `scholarship_applications` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scholarship_awards`
--
ALTER TABLE `scholarship_awards`
  ADD CONSTRAINT `fk_scholar_scholarship_awards_0_users` FOREIGN KEY (`awarded_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_scholar_scholarship_awards_1_scholar_scholarsh_da5a0353` FOREIGN KEY (`scholarship_application_id`) REFERENCES `scholarship_applications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_scholar_scholarship_awards_2_scholar_scholarsh_ed8880b1` FOREIGN KEY (`scholarship_program_id`) REFERENCES `scholarship_programs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_scholar_scholarship_awards_3_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `scholarship_documents`
--
ALTER TABLE `scholarship_documents`
  ADD CONSTRAINT `fk_scholar_application_documents_0_scholar_schola_343d3f91` FOREIGN KEY (`scholarship_application_id`) REFERENCES `scholarship_applications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_scholar_application_documents_1_scholar_schola_eef01317` FOREIGN KEY (`scholarship_requirement_id`) REFERENCES `scholarship_requirements` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_scholar_application_documents_2_users` FOREIGN KEY (`verified_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `scholarship_document_reviews`
--
ALTER TABLE `scholarship_document_reviews`
  ADD CONSTRAINT `fk_scholar_document_reviews_0_scholar_application_documents` FOREIGN KEY (`application_document_id`) REFERENCES `scholarship_documents` (`id`),
  ADD CONSTRAINT `fk_scholar_document_reviews_1_users` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `scholarship_eligibility_results`
--
ALTER TABLE `scholarship_eligibility_results`
  ADD CONSTRAINT `fk_scholar_eligibility_results_0_users` FOREIGN KEY (`checked_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_scholar_eligibility_results_1_scholar_scholars_433b4b93` FOREIGN KEY (`scholarship_application_id`) REFERENCES `scholarship_applications` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scholarship_eligibility_rules`
--
ALTER TABLE `scholarship_eligibility_rules`
  ADD CONSTRAINT `fk_scholar_eligibility_rules_0_scholar_scholarship_programs` FOREIGN KEY (`scholarship_program_id`) REFERENCES `scholarship_programs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scholarship_household_profiles`
--
ALTER TABLE `scholarship_household_profiles`
  ADD CONSTRAINT `fk_scholar_household_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `scholarship_programs`
--
ALTER TABLE `scholarship_programs`
  ADD CONSTRAINT `fk_scholar_scholarship_programs_0_users` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `scholarship_renewal_applications`
--
ALTER TABLE `scholarship_renewal_applications`
  ADD CONSTRAINT `fk_scholar_renewal_applications_0_users` FOREIGN KEY (`decided_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_scholar_renewal_applications_1_scholar_scholar_9a1e773e` FOREIGN KEY (`scholarship_award_id`) REFERENCES `scholarship_awards` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_scholar_renewal_applications_2_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `scholarship_requirements`
--
ALTER TABLE `scholarship_requirements`
  ADD CONSTRAINT `fk_scholar_scholarship_requirements_0_scholar_sch_a921b9c9` FOREIGN KEY (`scholarship_program_id`) REFERENCES `scholarship_programs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scholarship_status_history`
--
ALTER TABLE `scholarship_status_history`
  ADD CONSTRAINT `fk_scholar_application_status_histories_0_users` FOREIGN KEY (`changed_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_scholar_application_status_histories_1_scholar_0eb5d191` FOREIGN KEY (`scholarship_application_id`) REFERENCES `scholarship_applications` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scholar_notification_reads`
--
ALTER TABLE `scholar_notification_reads`
  ADD CONSTRAINT `scholar_notification_reads_ibfk_1` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`notification_id`) ON DELETE CASCADE;

--
-- Constraints for table `scholar_profile_details`
--
ALTER TABLE `scholar_profile_details`
  ADD CONSTRAINT `scholar_profile_details_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE;

--
-- Constraints for table `scholar_user_preferences`
--
ALTER TABLE `scholar_user_preferences`
  ADD CONSTRAINT `scholar_user_preferences_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `security_alerts`
--
ALTER TABLE `security_alerts`
  ADD CONSTRAINT `fk_alerts_flagged_by` FOREIGN KEY (`flagged_by_user_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_alerts_resolved_by` FOREIGN KEY (`resolved_by_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_alerts_visit` FOREIGN KEY (`visit_id`) REFERENCES `visits` (`visit_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_alerts_visitor` FOREIGN KEY (`visitor_id`) REFERENCES `visitors` (`visitor_id`) ON UPDATE CASCADE;

--
-- Constraints for table `shs_specializations`
--
ALTER TABLE `shs_specializations`
  ADD CONSTRAINT `fk_fe_shs_specializations_0_fe_shs_strands` FOREIGN KEY (`strand_id`) REFERENCES `shs_strands` (`strand_id`) ON UPDATE CASCADE;

--
-- Constraints for table `shs_strands`
--
ALTER TABLE `shs_strands`
  ADD CONSTRAINT `fk_fe_shs_strands_0_programs` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_shs_strands_1_fe_shs_tracks` FOREIGN KEY (`track_id`) REFERENCES `shs_tracks` (`track_id`) ON UPDATE CASCADE;

--
-- Constraints for table `sports_matches`
--
ALTER TABLE `sports_matches`
  ADD CONSTRAINT `fk_event_sports_matches_0_event_entries` FOREIGN KEY (`entry_a_id`) REFERENCES `competition_entries` (`entry_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_event_sports_matches_1_event_entries` FOREIGN KEY (`entry_b_id`) REFERENCES `competition_entries` (`entry_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_event_sports_matches_2_event_events` FOREIGN KEY (`event_id`) REFERENCES `competitions` (`event_id`) ON UPDATE CASCADE;

--
-- Constraints for table `staff_profiles`
--
ALTER TABLE `staff_profiles`
  ADD CONSTRAINT `fk_staff_profiles_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  ADD CONSTRAINT `fk_staff_profiles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `fk_shared_student_school` FOREIGN KEY (`school_id`) REFERENCES `schools` (`school_id`),
  ADD CONSTRAINT `fk_shared_student_specialization` FOREIGN KEY (`specialization_id`) REFERENCES `shs_specializations` (`specialization_id`),
  ADD CONSTRAINT `fk_shared_student_strand` FOREIGN KEY (`strand_id`) REFERENCES `shs_strands` (`strand_id`);

--
-- Constraints for table `student_billing_details`
--
ALTER TABLE `student_billing_details`
  ADD CONSTRAINT `fk_student_billing_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE;

--
-- Constraints for table `student_contacts`
--
ALTER TABLE `student_contacts`
  ADD CONSTRAINT `fk_student_contact_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE;

--
-- Constraints for table `student_documents`
--
ALTER TABLE `student_documents`
  ADD CONSTRAINT `fk_document_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_document_uploader` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_document_verifier` FOREIGN KEY (`verified_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `student_first_enrollments`
--
ALTER TABLE `student_first_enrollments`
  ADD CONSTRAINT `fk_first_period` FOREIGN KEY (`first_period_id`) REFERENCES `academic_periods` (`period_id`),
  ADD CONSTRAINT `fk_first_program` FOREIGN KEY (`first_program_id`) REFERENCES `programs` (`program_id`),
  ADD CONSTRAINT `fk_first_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_first_user` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `student_id_cards`
--
ALTER TABLE `student_id_cards`
  ADD CONSTRAINT `fk_idcard_iadfc_idcards_0_idcard_persons` FOREIGN KEY (`PersonId`) REFERENCES `id_card_profiles` (`PersonId`),
  ADD CONSTRAINT `fk_idcard_iadfc_idcards_1_users` FOREIGN KEY (`GeneratedBy`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `student_school_history`
--
ALTER TABLE `student_school_history`
  ADD CONSTRAINT `fk_school_history_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE;

--
-- Constraints for table `student_source_ids`
--
ALTER TABLE `student_source_ids`
  ADD CONSTRAINT `fk_student_source_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE;

--
-- Constraints for table `subjects`
--
ALTER TABLE `subjects`
  ADD CONSTRAINT `fk_subject_program` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`);

--
-- Constraints for table `tbl_audit_logs`
--
ALTER TABLE `tbl_audit_logs`
  ADD CONSTRAINT `fk_audit_logs_user_id` FOREIGN KEY (`user_id`) REFERENCES `tbl_users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `tbl_doctype_requirements`
--
ALTER TABLE `tbl_doctype_requirements`
  ADD CONSTRAINT `fk_doctype_requirements_doctype_id` FOREIGN KEY (`doctype_id`) REFERENCES `tbl_document_types` (`doctype_id`);

--
-- Constraints for table `tbl_issuances`
--
ALTER TABLE `tbl_issuances`
  ADD CONSTRAINT `fk_issuances_issued_by` FOREIGN KEY (`issued_by`) REFERENCES `tbl_users` (`user_id`),
  ADD CONSTRAINT `fk_issuances_request_id` FOREIGN KEY (`request_id`) REFERENCES `tbl_requests` (`request_id`);

--
-- Constraints for table `tbl_notifications`
--
ALTER TABLE `tbl_notifications`
  ADD CONSTRAINT `fk_notifications_request_id` FOREIGN KEY (`request_id`) REFERENCES `tbl_requests` (`request_id`),
  ADD CONSTRAINT `fk_notifications_student_id` FOREIGN KEY (`student_id`) REFERENCES `tbl_students` (`student_id`);

--
-- Constraints for table `tbl_payments`
--
ALTER TABLE `tbl_payments`
  ADD CONSTRAINT `fk_payments_request_id` FOREIGN KEY (`request_id`) REFERENCES `tbl_requests` (`request_id`),
  ADD CONSTRAINT `fk_payments_verified_by` FOREIGN KEY (`verified_by`) REFERENCES `tbl_users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `tbl_requests`
--
ALTER TABLE `tbl_requests`
  ADD CONSTRAINT `fk_requests_current_office_id` FOREIGN KEY (`current_office_id`) REFERENCES `tbl_offices` (`office_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_requests_doctype_id` FOREIGN KEY (`doctype_id`) REFERENCES `tbl_document_types` (`doctype_id`),
  ADD CONSTRAINT `fk_requests_student_id` FOREIGN KEY (`student_id`) REFERENCES `tbl_students` (`student_id`);

--
-- Constraints for table `tbl_request_attachments`
--
ALTER TABLE `tbl_request_attachments`
  ADD CONSTRAINT `fk_request_attachments_request_id` FOREIGN KEY (`request_id`) REFERENCES `tbl_requests` (`request_id`),
  ADD CONSTRAINT `fk_request_attachments_requirement_id` FOREIGN KEY (`requirement_id`) REFERENCES `tbl_doctype_requirements` (`requirement_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_request_attachments_verified_by` FOREIGN KEY (`verified_by`) REFERENCES `tbl_users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `tbl_students`
--
ALTER TABLE `tbl_students`
  ADD CONSTRAINT `fk_students_user_id` FOREIGN KEY (`user_id`) REFERENCES `tbl_users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `tbl_tracking_logs`
--
ALTER TABLE `tbl_tracking_logs`
  ADD CONSTRAINT `fk_tracking_logs_handled_by` FOREIGN KEY (`handled_by`) REFERENCES `tbl_users` (`user_id`),
  ADD CONSTRAINT `fk_tracking_logs_office_id` FOREIGN KEY (`office_id`) REFERENCES `tbl_offices` (`office_id`),
  ADD CONSTRAINT `fk_tracking_logs_request_id` FOREIGN KEY (`request_id`) REFERENCES `tbl_requests` (`request_id`);

--
-- Constraints for table `tbl_users`
--
ALTER TABLE `tbl_users`
  ADD CONSTRAINT `fk_users_office_id` FOREIGN KEY (`office_id`) REFERENCES `tbl_offices` (`office_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_users_role_id` FOREIGN KEY (`role_id`) REFERENCES `tbl_roles` (`role_id`);

--
-- Constraints for table `tbl_workflow_steps`
--
ALTER TABLE `tbl_workflow_steps`
  ADD CONSTRAINT `fk_workflow_steps_doctype_id` FOREIGN KEY (`doctype_id`) REFERENCES `tbl_document_types` (`doctype_id`),
  ADD CONSTRAINT `fk_workflow_steps_office_id` FOREIGN KEY (`office_id`) REFERENCES `tbl_offices` (`office_id`);

--
-- Constraints for table `teaching_assignments`
--
ALTER TABLE `teaching_assignments`
  ADD CONSTRAINT `fk_fe_teaching_assignments_0_academic_classes` FOREIGN KEY (`class_id`) REFERENCES `academic_classes` (`class_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fe_teaching_assignments_1_users` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `fk_tickets_office` FOREIGN KEY (`office_id`) REFERENCES `offices` (`id`),
  ADD CONSTRAINT `fk_tickets_transaction` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`),
  ADD CONSTRAINT `fk_tickets_window` FOREIGN KEY (`window_id`) REFERENCES `windows` (`id`);

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `fk_transactions_office` FOREIGN KEY (`office_id`) REFERENCES `offices` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_shared_user_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `user_access_roles`
--
ALTER TABLE `user_access_roles`
  ADD CONSTRAINT `fk_user_role_role` FOREIGN KEY (`role_id`) REFERENCES `access_roles` (`role_id`),
  ADD CONSTRAINT `fk_user_role_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `user_auth_credentials`
--
ALTER TABLE `user_auth_credentials`
  ADD CONSTRAINT `fk_user_auth_canonical` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_mfa_methods`
--
ALTER TABLE `user_mfa_methods`
  ADD CONSTRAINT `fk_shared_mfa_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD CONSTRAINT `fk_shared_profile_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `user_source_accounts`
--
ALTER TABLE `user_source_accounts`
  ADD CONSTRAINT `fk_user_source_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `visitor_checkpoint_logs`
--
ALTER TABLE `visitor_checkpoint_logs`
  ADD CONSTRAINT `fk_checklogs_checkpoint` FOREIGN KEY (`checkpoint_id`) REFERENCES `checkpoints` (`checkpoint_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_checklogs_user` FOREIGN KEY (`scanned_by_user_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_checklogs_visit` FOREIGN KEY (`visit_id`) REFERENCES `visits` (`visit_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `visits`
--
ALTER TABLE `visits`
  ADD CONSTRAINT `fk_visits_checkin_guard` FOREIGN KEY (`check_in_guard_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_visits_checkout_guard` FOREIGN KEY (`check_out_guard_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_visits_destination` FOREIGN KEY (`destination_id`) REFERENCES `campus_destinations` (`destination_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_visits_host` FOREIGN KEY (`host_user_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_visits_prereg` FOREIGN KEY (`pre_reg_id`) REFERENCES `appointments_preregistrations` (`pre_reg_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_visits_visitor` FOREIGN KEY (`visitor_id`) REFERENCES `visitors` (`visitor_id`) ON UPDATE CASCADE;

--
-- Constraints for table `voter_face_templates`
--
ALTER TABLE `voter_face_templates`
  ADD CONSTRAINT `fk_election_face_data_0_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE NO ACTION ON UPDATE CASCADE;

--
-- Constraints for table `voter_face_verifications`
--
ALTER TABLE `voter_face_verifications`
  ADD CONSTRAINT `fk_election_face_verifications_0_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE NO ACTION ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_election_face_verifications_1_election_elections` FOREIGN KEY (`election_id`) REFERENCES `elections` (`election_id`) ON DELETE NO ACTION ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_election_face_verifications_2_users` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`user_id`) ON DELETE NO ACTION ON UPDATE CASCADE;

--
-- Constraints for table `votes`
--
ALTER TABLE `votes`
  ADD CONSTRAINT `fk_election_vote_records_0_election_positions` FOREIGN KEY (`position_id`) REFERENCES `election_positions` (`position_id`) ON DELETE NO ACTION ON UPDATE CASCADE;

--
-- Constraints for table `windows`
--
ALTER TABLE `windows`
  ADD CONSTRAINT `fk_windows_office` FOREIGN KEY (`office_id`) REFERENCES `offices` (`id`),
  ADD CONSTRAINT `fk_windows_transaction` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`),
  ADD CONSTRAINT `fk_windows_user` FOREIGN KEY (`assigned_user_id`) REFERENCES `users` (`user_id`);
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

--
-- Dumping data for table `pma__export_templates`
--

INSERT INTO `pma__export_templates` (`id`, `username`, `export_type`, `template_name`, `template_data`) VALUES
(1, 'root', 'database', 'asd', '{\"quick_or_custom\":\"quick\",\"what\":\"sql\",\"structure_or_data_forced\":\"0\",\"table_select[]\":[\"academic_classes\",\"academic_periods\",\"access_permissions\",\"access_roles\",\"access_role_permissions\",\"activity_logs\",\"adjustments\",\"admission_applicants\",\"admission_exam_results\",\"admission_interviews\",\"admission_interview_slots\",\"announcements\",\"applications\",\"application_enrollment_links\",\"appointments_preregistrations\",\"assessments\",\"assets\",\"asset_inspections\",\"asset_locations\",\"assignment_submissions\",\"attendance_change_requests\",\"attendance_email_receipts\",\"attendance_face_templates\",\"attendance_member_files\",\"attendance_notification_history\",\"attendance_notification_queue\",\"attendance_records\",\"attendance_sessions\",\"auth_password_resets\",\"auth_sessions\",\"ballots\",\"billing_enrollment_details\",\"billing_invoices\",\"billing_period_settings\",\"blocks\",\"books\",\"book_orders\",\"book_requests\",\"campus_buildings\",\"campus_charge_inbox\",\"campus_destinations\",\"campus_events\",\"campus_event_audience\",\"campus_event_breaks\",\"campus_event_presence_events\",\"candidate_applications\",\"candidate_documents\",\"checkpoints\",\"class_enrollments\",\"class_id_mappings\",\"class_meetings\",\"competitions\",\"competition_attendance_metrics\",\"competition_criteria\",\"competition_entries\",\"competition_judges\",\"competition_participants\",\"competition_participant_photos\",\"competition_point_awards\",\"competition_point_rules\",\"competition_reports\",\"competition_results\",\"competition_scores\",\"competition_staff_requests\",\"competition_sync_logs\",\"competition_sync_queue\",\"competition_tabulator_assignments\",\"competition_teams\",\"competition_team_members\",\"counseling_appointments\",\"counseling_follow_ups\",\"counseling_integration_settings\",\"counseling_records\",\"counseling_referrals\",\"counselor_availability\",\"counselor_profiles\",\"credits\",\"data_migration_checks\",\"data_migration_summary\",\"departments\",\"departments_offices\",\"department_heads\",\"discount_rules\",\"education_records\",\"elections\",\"election_positions\",\"election_results\",\"employee_details\",\"employee_documents\",\"employment_records\",\"enrollments\",\"enrollment_billing_inbox\",\"enrollment_billing_sync_state\",\"enrollment_charges\",\"enrollment_discounts\",\"enrollment_form_signatures\",\"enrollment_office_actions\",\"enrollment_payment_allocations\",\"enrollment_subjects\",\"enrollment_subject_approvals\",\"equipment\",\"equipment_borrowers\",\"equipment_categories\",\"equipment_loans\",\"equipment_loan_items\",\"equipment_returns\",\"equipment_scan_logs\",\"evaluations\",\"event_attendance_appeals\",\"event_attendance_flags\",\"event_checkin_challenges\",\"event_checkin_rate_limits\",\"event_checkpoints\",\"event_checkpoint_results\",\"event_face_templates\",\"event_scan_attempts\",\"event_user_preferences\",\"faculty_completion_logs\",\"faculty_evaluation_questions\",\"faculty_evaluation_reports\",\"faculty_evaluation_responses\",\"faculty_evaluation_schedules\",\"faculty_evaluation_submissions\",\"faculty_evaluation_webhook_events\",\"fees\",\"grades\",\"grade_completion_tracking\",\"grade_kiosk_extra_enrollments\",\"grade_publication_outbox\",\"grade_release_policies\",\"grade_submissions\",\"grade_submission_rows\",\"graduate_tracer_records\",\"guide_routes\",\"host_notifications\",\"host_schedule_overrides\",\"host_weekly_schedules\",\"id_card_audit_events\",\"id_card_print_jobs\",\"id_card_profiles\",\"id_card_releases\",\"inspection_findings\",\"instructors\",\"instructor_load_rules\",\"internship_app_students\",\"internship_app_supervisors\",\"internship_app_users\",\"internship_assignments\",\"internship_documents\",\"internship_document_requirements\",\"internship_evaluations\",\"internship_evaluation_criteria\",\"internship_evaluation_drafts\",\"internship_evaluation_scores\",\"internship_password_reset_requests\",\"internship_portal_roles\",\"internship_progress_attachments\",\"internship_progress_reports\",\"internship_student_profiles\",\"internship_supervisors\",\"internship_supervisor_profiles\",\"internship_time_breaks\",\"internship_time_records\",\"learning_assignments\",\"learning_discussion_posts\",\"learning_discussion_topics\",\"learning_materials\",\"learning_registration_classes\",\"learning_registration_requests\",\"learning_sync_logs\",\"loans\",\"login_attempts\",\"lost_found_claims\",\"lost_found_items\",\"lost_found_revisions\",\"lost_found_view_states\",\"maintenance_administrators\",\"maintenance_attachments\",\"maintenance_personnel\",\"maintenance_requests\",\"maintenance_request_comments\",\"messages\",\"notifications\",\"offices\",\"office_staff\",\"onecampus_heartbeats\",\"online_payments\",\"partner_companies\",\"payments\",\"payment_requests\",\"portfolio_assessments\",\"portfolio_rubric_forms\",\"pre_enrollments\",\"pre_enrollment_subjects\",\"prior_learning_academic_decisions\",\"prior_learning_application_details\",\"prior_learning_awards\",\"prior_learning_certification_exams\",\"prior_learning_completion_plans\",\"prior_learning_completion_tasks\",\"prior_learning_creative_works\",\"prior_learning_declarations\",\"prior_learning_document_events\",\"prior_learning_document_receipts\",\"prior_learning_document_requirements\",\"prior_learning_experiences\",\"prior_learning_finance_clearances\",\"prior_learning_form_approvals\",\"prior_learning_form_field_reviews\",\"prior_learning_form_responses\",\"prior_learning_nonformal_training\",\"prior_learning_panels\",\"prior_learning_panel_members\",\"prior_learning_panel_votes\",\"prior_learning_program_preferences\",\"prior_learning_registrar_clearances\",\"prior_learning_screenings\",\"prior_learning_work_references\",\"privacy_acknowledgements\",\"programs\",\"program_offerings\",\"program_representatives\",\"program_subjects\",\"quizzes\",\"quiz_answer_keys\",\"quiz_attempts\",\"quiz_questions\",\"readmission_applications\",\"readmission_application_history\",\"readmission_documents\",\"readmission_requirements\",\"repair_updates\",\"report_exports\",\"reservations\",\"rooms\",\"schedule_sync_queue\",\"schema_migrations\",\"scholarship_appeals\",\"scholarship_applications\",\"scholarship_application_evaluations\",\"scholarship_awards\",\"scholarship_cache\",\"scholarship_cache_locks\",\"scholarship_documents\",\"scholarship_document_reviews\",\"scholarship_eligibility_results\",\"scholarship_eligibility_rules\",\"scholarship_failed_jobs\",\"scholarship_household_profiles\",\"scholarship_jobs\",\"scholarship_job_batches\",\"scholarship_programs\",\"scholarship_renewal_applications\",\"scholarship_requirements\",\"scholarship_status_history\",\"scholar_announcements\",\"scholar_application_documents\",\"scholar_application_evaluations\",\"scholar_application_status_histories\",\"scholar_audit_logs\",\"scholar_cache\",\"scholar_cache_locks\",\"scholar_document_reviews\",\"scholar_eligibility_results\",\"scholar_eligibility_rules\",\"scholar_failed_jobs\",\"scholar_household_profiles\",\"scholar_jobs\",\"scholar_job_batches\",\"scholar_notifications\",\"scholar_notification_reads\",\"scholar_password_reset_tokens\",\"scholar_personal_access_tokens\",\"scholar_profile_details\",\"scholar_renewal_applications\",\"scholar_scholarship_appeals\",\"scholar_scholarship_applications\",\"scholar_scholarship_awards\",\"scholar_scholarship_programs\",\"scholar_scholarship_requirements\",\"scholar_sessions\",\"scholar_settings\",\"scholar_student_profiles\",\"scholar_users\",\"scholar_user_preferences\",\"schools\",\"security_alerts\",\"shs_specializations\",\"shs_strands\",\"shs_tracks\",\"sports_matches\",\"staff_profiles\",\"students\",\"student_billing_details\",\"student_contacts\",\"student_devices\",\"student_device_change_requests\",\"student_documents\",\"student_first_enrollments\",\"student_id_cards\",\"student_school_history\",\"student_source_ids\",\"subjects\",\"sync_outbox\",\"system_settings\",\"tbl_audit_logs\",\"tbl_doctype_requirements\",\"tbl_document_types\",\"tbl_issuances\",\"tbl_notifications\",\"tbl_offices\",\"tbl_payments\",\"tbl_requests\",\"tbl_request_attachments\",\"tbl_roles\",\"tbl_students\",\"tbl_tracking_logs\",\"tbl_users\",\"tbl_workflow_steps\",\"teaching_assignments\",\"tickets\",\"transactions\",\"uploads\",\"users\",\"user_access_roles\",\"user_auth_credentials\",\"user_mfa_methods\",\"user_profiles\",\"user_source_accounts\",\"venues\",\"visitors\",\"visitor_checkpoint_logs\",\"visits\",\"voter_face_templates\",\"voter_face_verifications\",\"votes\",\"vw_account_billing_access\",\"vw_available_programs\",\"vw_billing_accounts\",\"vw_billing_audit\",\"vw_billing_bills\",\"vw_billing_enrollments\",\"vw_billing_enrollment_subjects\",\"vw_billing_fees\",\"vw_billing_payments\",\"vw_billing_programs\",\"vw_billing_students\",\"vw_billing_terms\",\"vw_class_load_slip_details\",\"vw_enrollment_admin_accounts\",\"vw_event_student_profiles\",\"vw_event_user_access\",\"vw_grade_academic_periods\",\"vw_grade_class_enrollments\",\"vw_grade_student_roster\",\"vw_grade_subject_catalog\",\"vw_prior_learning_application_summary\",\"vw_prior_learning_document_checklist\",\"vw_program_blocks\",\"vw_registration_form_part_a\",\"vw_registration_form_part_b\",\"vw_registration_form_part_c_offices\",\"vw_registration_form_part_c_payments\",\"vw_registration_form_part_d_schedule\",\"vw_student_load_slip_lines\",\"vw_student_published_grades\",\"windows\"],\"table_structure[]\":[\"academic_classes\",\"academic_periods\",\"access_permissions\",\"access_roles\",\"access_role_permissions\",\"activity_logs\",\"adjustments\",\"admission_applicants\",\"admission_exam_results\",\"admission_interviews\",\"admission_interview_slots\",\"announcements\",\"applications\",\"application_enrollment_links\",\"appointments_preregistrations\",\"assessments\",\"assets\",\"asset_inspections\",\"asset_locations\",\"assignment_submissions\",\"attendance_change_requests\",\"attendance_email_receipts\",\"attendance_face_templates\",\"attendance_member_files\",\"attendance_notification_history\",\"attendance_notification_queue\",\"attendance_records\",\"attendance_sessions\",\"auth_password_resets\",\"auth_sessions\",\"ballots\",\"billing_enrollment_details\",\"billing_invoices\",\"billing_period_settings\",\"blocks\",\"books\",\"book_orders\",\"book_requests\",\"campus_buildings\",\"campus_charge_inbox\",\"campus_destinations\",\"campus_events\",\"campus_event_audience\",\"campus_event_breaks\",\"campus_event_presence_events\",\"candidate_applications\",\"candidate_documents\",\"checkpoints\",\"class_enrollments\",\"class_id_mappings\",\"class_meetings\",\"competitions\",\"competition_attendance_metrics\",\"competition_criteria\",\"competition_entries\",\"competition_judges\",\"competition_participants\",\"competition_participant_photos\",\"competition_point_awards\",\"competition_point_rules\",\"competition_reports\",\"competition_results\",\"competition_scores\",\"competition_staff_requests\",\"competition_sync_logs\",\"competition_sync_queue\",\"competition_tabulator_assignments\",\"competition_teams\",\"competition_team_members\",\"counseling_appointments\",\"counseling_follow_ups\",\"counseling_integration_settings\",\"counseling_records\",\"counseling_referrals\",\"counselor_availability\",\"counselor_profiles\",\"credits\",\"data_migration_checks\",\"data_migration_summary\",\"departments\",\"departments_offices\",\"department_heads\",\"discount_rules\",\"education_records\",\"elections\",\"election_positions\",\"election_results\",\"employee_details\",\"employee_documents\",\"employment_records\",\"enrollments\",\"enrollment_billing_inbox\",\"enrollment_billing_sync_state\",\"enrollment_charges\",\"enrollment_discounts\",\"enrollment_form_signatures\",\"enrollment_office_actions\",\"enrollment_payment_allocations\",\"enrollment_subjects\",\"enrollment_subject_approvals\",\"equipment\",\"equipment_borrowers\",\"equipment_categories\",\"equipment_loans\",\"equipment_loan_items\",\"equipment_returns\",\"equipment_scan_logs\",\"evaluations\",\"event_attendance_appeals\",\"event_attendance_flags\",\"event_checkin_challenges\",\"event_checkin_rate_limits\",\"event_checkpoints\",\"event_checkpoint_results\",\"event_face_templates\",\"event_scan_attempts\",\"event_user_preferences\",\"faculty_completion_logs\",\"faculty_evaluation_questions\",\"faculty_evaluation_reports\",\"faculty_evaluation_responses\",\"faculty_evaluation_schedules\",\"faculty_evaluation_submissions\",\"faculty_evaluation_webhook_events\",\"fees\",\"grades\",\"grade_completion_tracking\",\"grade_kiosk_extra_enrollments\",\"grade_publication_outbox\",\"grade_release_policies\",\"grade_submissions\",\"grade_submission_rows\",\"graduate_tracer_records\",\"guide_routes\",\"host_notifications\",\"host_schedule_overrides\",\"host_weekly_schedules\",\"id_card_audit_events\",\"id_card_print_jobs\",\"id_card_profiles\",\"id_card_releases\",\"inspection_findings\",\"instructors\",\"instructor_load_rules\",\"internship_app_students\",\"internship_app_supervisors\",\"internship_app_users\",\"internship_assignments\",\"internship_documents\",\"internship_document_requirements\",\"internship_evaluations\",\"internship_evaluation_criteria\",\"internship_evaluation_drafts\",\"internship_evaluation_scores\",\"internship_password_reset_requests\",\"internship_portal_roles\",\"internship_progress_attachments\",\"internship_progress_reports\",\"internship_student_profiles\",\"internship_supervisors\",\"internship_supervisor_profiles\",\"internship_time_breaks\",\"internship_time_records\",\"learning_assignments\",\"learning_discussion_posts\",\"learning_discussion_topics\",\"learning_materials\",\"learning_registration_classes\",\"learning_registration_requests\",\"learning_sync_logs\",\"loans\",\"login_attempts\",\"lost_found_claims\",\"lost_found_items\",\"lost_found_revisions\",\"lost_found_view_states\",\"maintenance_administrators\",\"maintenance_attachments\",\"maintenance_personnel\",\"maintenance_requests\",\"maintenance_request_comments\",\"messages\",\"notifications\",\"offices\",\"office_staff\",\"onecampus_heartbeats\",\"online_payments\",\"partner_companies\",\"payments\",\"payment_requests\",\"portfolio_assessments\",\"portfolio_rubric_forms\",\"pre_enrollments\",\"pre_enrollment_subjects\",\"prior_learning_academic_decisions\",\"prior_learning_application_details\",\"prior_learning_awards\",\"prior_learning_certification_exams\",\"prior_learning_completion_plans\",\"prior_learning_completion_tasks\",\"prior_learning_creative_works\",\"prior_learning_declarations\",\"prior_learning_document_events\",\"prior_learning_document_receipts\",\"prior_learning_document_requirements\",\"prior_learning_experiences\",\"prior_learning_finance_clearances\",\"prior_learning_form_approvals\",\"prior_learning_form_field_reviews\",\"prior_learning_form_responses\",\"prior_learning_nonformal_training\",\"prior_learning_panels\",\"prior_learning_panel_members\",\"prior_learning_panel_votes\",\"prior_learning_program_preferences\",\"prior_learning_registrar_clearances\",\"prior_learning_screenings\",\"prior_learning_work_references\",\"privacy_acknowledgements\",\"programs\",\"program_offerings\",\"program_representatives\",\"program_subjects\",\"quizzes\",\"quiz_answer_keys\",\"quiz_attempts\",\"quiz_questions\",\"readmission_applications\",\"readmission_application_history\",\"readmission_documents\",\"readmission_requirements\",\"repair_updates\",\"report_exports\",\"reservations\",\"rooms\",\"schedule_sync_queue\",\"schema_migrations\",\"scholarship_appeals\",\"scholarship_applications\",\"scholarship_application_evaluations\",\"scholarship_awards\",\"scholarship_cache\",\"scholarship_cache_locks\",\"scholarship_documents\",\"scholarship_document_reviews\",\"scholarship_eligibility_results\",\"scholarship_eligibility_rules\",\"scholarship_failed_jobs\",\"scholarship_household_profiles\",\"scholarship_jobs\",\"scholarship_job_batches\",\"scholarship_programs\",\"scholarship_renewal_applications\",\"scholarship_requirements\",\"scholarship_status_history\",\"scholar_announcements\",\"scholar_application_documents\",\"scholar_application_evaluations\",\"scholar_application_status_histories\",\"scholar_audit_logs\",\"scholar_cache\",\"scholar_cache_locks\",\"scholar_document_reviews\",\"scholar_eligibility_results\",\"scholar_eligibility_rules\",\"scholar_failed_jobs\",\"scholar_household_profiles\",\"scholar_jobs\",\"scholar_job_batches\",\"scholar_notifications\",\"scholar_notification_reads\",\"scholar_password_reset_tokens\",\"scholar_personal_access_tokens\",\"scholar_profile_details\",\"scholar_renewal_applications\",\"scholar_scholarship_appeals\",\"scholar_scholarship_applications\",\"scholar_scholarship_awards\",\"scholar_scholarship_programs\",\"scholar_scholarship_requirements\",\"scholar_sessions\",\"scholar_settings\",\"scholar_student_profiles\",\"scholar_users\",\"scholar_user_preferences\",\"schools\",\"security_alerts\",\"shs_specializations\",\"shs_strands\",\"shs_tracks\",\"sports_matches\",\"staff_profiles\",\"students\",\"student_billing_details\",\"student_contacts\",\"student_devices\",\"student_device_change_requests\",\"student_documents\",\"student_first_enrollments\",\"student_id_cards\",\"student_school_history\",\"student_source_ids\",\"subjects\",\"sync_outbox\",\"system_settings\",\"tbl_audit_logs\",\"tbl_doctype_requirements\",\"tbl_document_types\",\"tbl_issuances\",\"tbl_notifications\",\"tbl_offices\",\"tbl_payments\",\"tbl_requests\",\"tbl_request_attachments\",\"tbl_roles\",\"tbl_students\",\"tbl_tracking_logs\",\"tbl_users\",\"tbl_workflow_steps\",\"teaching_assignments\",\"tickets\",\"transactions\",\"uploads\",\"users\",\"user_access_roles\",\"user_auth_credentials\",\"user_mfa_methods\",\"user_profiles\",\"user_source_accounts\",\"venues\",\"visitors\",\"visitor_checkpoint_logs\",\"visits\",\"voter_face_templates\",\"voter_face_verifications\",\"votes\",\"vw_account_billing_access\",\"vw_available_programs\",\"vw_billing_accounts\",\"vw_billing_audit\",\"vw_billing_bills\",\"vw_billing_enrollments\",\"vw_billing_enrollment_subjects\",\"vw_billing_fees\",\"vw_billing_payments\",\"vw_billing_programs\",\"vw_billing_students\",\"vw_billing_terms\",\"vw_class_load_slip_details\",\"vw_enrollment_admin_accounts\",\"vw_event_student_profiles\",\"vw_event_user_access\",\"vw_grade_academic_periods\",\"vw_grade_class_enrollments\",\"vw_grade_student_roster\",\"vw_grade_subject_catalog\",\"vw_prior_learning_application_summary\",\"vw_prior_learning_document_checklist\",\"vw_program_blocks\",\"vw_registration_form_part_a\",\"vw_registration_form_part_b\",\"vw_registration_form_part_c_offices\",\"vw_registration_form_part_c_payments\",\"vw_registration_form_part_d_schedule\",\"vw_student_load_slip_lines\",\"vw_student_published_grades\",\"windows\"],\"table_data[]\":[\"academic_classes\",\"academic_periods\",\"access_permissions\",\"access_roles\",\"access_role_permissions\",\"activity_logs\",\"adjustments\",\"admission_applicants\",\"admission_exam_results\",\"admission_interviews\",\"admission_interview_slots\",\"announcements\",\"applications\",\"application_enrollment_links\",\"appointments_preregistrations\",\"assessments\",\"assets\",\"asset_inspections\",\"asset_locations\",\"assignment_submissions\",\"attendance_change_requests\",\"attendance_email_receipts\",\"attendance_face_templates\",\"attendance_member_files\",\"attendance_notification_history\",\"attendance_notification_queue\",\"attendance_records\",\"attendance_sessions\",\"auth_password_resets\",\"auth_sessions\",\"ballots\",\"billing_enrollment_details\",\"billing_invoices\",\"billing_period_settings\",\"blocks\",\"books\",\"book_orders\",\"book_requests\",\"campus_buildings\",\"campus_charge_inbox\",\"campus_destinations\",\"campus_events\",\"campus_event_audience\",\"campus_event_breaks\",\"campus_event_presence_events\",\"candidate_applications\",\"candidate_documents\",\"checkpoints\",\"class_enrollments\",\"class_id_mappings\",\"class_meetings\",\"competitions\",\"competition_attendance_metrics\",\"competition_criteria\",\"competition_entries\",\"competition_judges\",\"competition_participants\",\"competition_participant_photos\",\"competition_point_awards\",\"competition_point_rules\",\"competition_reports\",\"competition_results\",\"competition_scores\",\"competition_staff_requests\",\"competition_sync_logs\",\"competition_sync_queue\",\"competition_tabulator_assignments\",\"competition_teams\",\"competition_team_members\",\"counseling_appointments\",\"counseling_follow_ups\",\"counseling_integration_settings\",\"counseling_records\",\"counseling_referrals\",\"counselor_availability\",\"counselor_profiles\",\"credits\",\"data_migration_checks\",\"data_migration_summary\",\"departments\",\"departments_offices\",\"department_heads\",\"discount_rules\",\"education_records\",\"elections\",\"election_positions\",\"election_results\",\"employee_details\",\"employee_documents\",\"employment_records\",\"enrollments\",\"enrollment_billing_inbox\",\"enrollment_billing_sync_state\",\"enrollment_charges\",\"enrollment_discounts\",\"enrollment_form_signatures\",\"enrollment_office_actions\",\"enrollment_payment_allocations\",\"enrollment_subjects\",\"enrollment_subject_approvals\",\"equipment\",\"equipment_borrowers\",\"equipment_categories\",\"equipment_loans\",\"equipment_loan_items\",\"equipment_returns\",\"equipment_scan_logs\",\"evaluations\",\"event_attendance_appeals\",\"event_attendance_flags\",\"event_checkin_challenges\",\"event_checkin_rate_limits\",\"event_checkpoints\",\"event_checkpoint_results\",\"event_face_templates\",\"event_scan_attempts\",\"event_user_preferences\",\"faculty_completion_logs\",\"faculty_evaluation_questions\",\"faculty_evaluation_reports\",\"faculty_evaluation_responses\",\"faculty_evaluation_schedules\",\"faculty_evaluation_submissions\",\"faculty_evaluation_webhook_events\",\"fees\",\"grades\",\"grade_completion_tracking\",\"grade_kiosk_extra_enrollments\",\"grade_publication_outbox\",\"grade_release_policies\",\"grade_submissions\",\"grade_submission_rows\",\"graduate_tracer_records\",\"guide_routes\",\"host_notifications\",\"host_schedule_overrides\",\"host_weekly_schedules\",\"id_card_audit_events\",\"id_card_print_jobs\",\"id_card_profiles\",\"id_card_releases\",\"inspection_findings\",\"instructors\",\"instructor_load_rules\",\"internship_app_students\",\"internship_app_supervisors\",\"internship_app_users\",\"internship_assignments\",\"internship_documents\",\"internship_document_requirements\",\"internship_evaluations\",\"internship_evaluation_criteria\",\"internship_evaluation_drafts\",\"internship_evaluation_scores\",\"internship_password_reset_requests\",\"internship_portal_roles\",\"internship_progress_attachments\",\"internship_progress_reports\",\"internship_student_profiles\",\"internship_supervisors\",\"internship_supervisor_profiles\",\"internship_time_breaks\",\"internship_time_records\",\"learning_assignments\",\"learning_discussion_posts\",\"learning_discussion_topics\",\"learning_materials\",\"learning_registration_classes\",\"learning_registration_requests\",\"learning_sync_logs\",\"loans\",\"login_attempts\",\"lost_found_claims\",\"lost_found_items\",\"lost_found_revisions\",\"lost_found_view_states\",\"maintenance_administrators\",\"maintenance_attachments\",\"maintenance_personnel\",\"maintenance_requests\",\"maintenance_request_comments\",\"messages\",\"notifications\",\"offices\",\"office_staff\",\"onecampus_heartbeats\",\"online_payments\",\"partner_companies\",\"payments\",\"payment_requests\",\"portfolio_assessments\",\"portfolio_rubric_forms\",\"pre_enrollments\",\"pre_enrollment_subjects\",\"prior_learning_academic_decisions\",\"prior_learning_application_details\",\"prior_learning_awards\",\"prior_learning_certification_exams\",\"prior_learning_completion_plans\",\"prior_learning_completion_tasks\",\"prior_learning_creative_works\",\"prior_learning_declarations\",\"prior_learning_document_events\",\"prior_learning_document_receipts\",\"prior_learning_document_requirements\",\"prior_learning_experiences\",\"prior_learning_finance_clearances\",\"prior_learning_form_approvals\",\"prior_learning_form_field_reviews\",\"prior_learning_form_responses\",\"prior_learning_nonformal_training\",\"prior_learning_panels\",\"prior_learning_panel_members\",\"prior_learning_panel_votes\",\"prior_learning_program_preferences\",\"prior_learning_registrar_clearances\",\"prior_learning_screenings\",\"prior_learning_work_references\",\"privacy_acknowledgements\",\"programs\",\"program_offerings\",\"program_representatives\",\"program_subjects\",\"quizzes\",\"quiz_answer_keys\",\"quiz_attempts\",\"quiz_questions\",\"readmission_applications\",\"readmission_application_history\",\"readmission_documents\",\"readmission_requirements\",\"repair_updates\",\"report_exports\",\"reservations\",\"rooms\",\"schedule_sync_queue\",\"schema_migrations\",\"scholarship_appeals\",\"scholarship_applications\",\"scholarship_application_evaluations\",\"scholarship_awards\",\"scholarship_cache\",\"scholarship_cache_locks\",\"scholarship_documents\",\"scholarship_document_reviews\",\"scholarship_eligibility_results\",\"scholarship_eligibility_rules\",\"scholarship_failed_jobs\",\"scholarship_household_profiles\",\"scholarship_jobs\",\"scholarship_job_batches\",\"scholarship_programs\",\"scholarship_renewal_applications\",\"scholarship_requirements\",\"scholarship_status_history\",\"scholar_announcements\",\"scholar_application_documents\",\"scholar_application_evaluations\",\"scholar_application_status_histories\",\"scholar_audit_logs\",\"scholar_cache\",\"scholar_cache_locks\",\"scholar_document_reviews\",\"scholar_eligibility_results\",\"scholar_eligibility_rules\",\"scholar_failed_jobs\",\"scholar_household_profiles\",\"scholar_jobs\",\"scholar_job_batches\",\"scholar_notifications\",\"scholar_notification_reads\",\"scholar_password_reset_tokens\",\"scholar_personal_access_tokens\",\"scholar_profile_details\",\"scholar_renewal_applications\",\"scholar_scholarship_appeals\",\"scholar_scholarship_applications\",\"scholar_scholarship_awards\",\"scholar_scholarship_programs\",\"scholar_scholarship_requirements\",\"scholar_sessions\",\"scholar_settings\",\"scholar_student_profiles\",\"scholar_users\",\"scholar_user_preferences\",\"schools\",\"security_alerts\",\"shs_specializations\",\"shs_strands\",\"shs_tracks\",\"sports_matches\",\"staff_profiles\",\"students\",\"student_billing_details\",\"student_contacts\",\"student_devices\",\"student_device_change_requests\",\"student_documents\",\"student_first_enrollments\",\"student_id_cards\",\"student_school_history\",\"student_source_ids\",\"subjects\",\"sync_outbox\",\"system_settings\",\"tbl_audit_logs\",\"tbl_doctype_requirements\",\"tbl_document_types\",\"tbl_issuances\",\"tbl_notifications\",\"tbl_offices\",\"tbl_payments\",\"tbl_requests\",\"tbl_request_attachments\",\"tbl_roles\",\"tbl_students\",\"tbl_tracking_logs\",\"tbl_users\",\"tbl_workflow_steps\",\"teaching_assignments\",\"tickets\",\"transactions\",\"uploads\",\"users\",\"user_access_roles\",\"user_auth_credentials\",\"user_mfa_methods\",\"user_profiles\",\"user_source_accounts\",\"venues\",\"visitors\",\"visitor_checkpoint_logs\",\"visits\",\"voter_face_templates\",\"voter_face_verifications\",\"votes\",\"vw_account_billing_access\",\"vw_available_programs\",\"vw_billing_accounts\",\"vw_billing_audit\",\"vw_billing_bills\",\"vw_billing_enrollments\",\"vw_billing_enrollment_subjects\",\"vw_billing_fees\",\"vw_billing_payments\",\"vw_billing_programs\",\"vw_billing_students\",\"vw_billing_terms\",\"vw_class_load_slip_details\",\"vw_enrollment_admin_accounts\",\"vw_event_student_profiles\",\"vw_event_user_access\",\"vw_grade_academic_periods\",\"vw_grade_class_enrollments\",\"vw_grade_student_roster\",\"vw_grade_subject_catalog\",\"vw_prior_learning_application_summary\",\"vw_prior_learning_document_checklist\",\"vw_program_blocks\",\"vw_registration_form_part_a\",\"vw_registration_form_part_b\",\"vw_registration_form_part_c_offices\",\"vw_registration_form_part_c_payments\",\"vw_registration_form_part_d_schedule\",\"vw_student_load_slip_lines\",\"vw_student_published_grades\",\"windows\"],\"aliases_new\":\"\",\"output_format\":\"sendit\",\"filename_template\":\"@DATABASE@\",\"remember_template\":\"on\",\"charset\":\"utf-8\",\"compression\":\"none\",\"maxsize\":\"\",\"codegen_structure_or_data\":\"data\",\"codegen_format\":\"0\",\"csv_separator\":\",\",\"csv_enclosed\":\"\\\"\",\"csv_escaped\":\"\\\"\",\"csv_terminated\":\"AUTO\",\"csv_null\":\"NULL\",\"csv_columns\":\"something\",\"csv_structure_or_data\":\"data\",\"excel_null\":\"NULL\",\"excel_columns\":\"something\",\"excel_edition\":\"win\",\"excel_structure_or_data\":\"data\",\"json_structure_or_data\":\"data\",\"json_unicode\":\"something\",\"latex_caption\":\"something\",\"latex_structure_or_data\":\"structure_and_data\",\"latex_structure_caption\":\"Structure of table @TABLE@\",\"latex_structure_continued_caption\":\"Structure of table @TABLE@ (continued)\",\"latex_structure_label\":\"tab:@TABLE@-structure\",\"latex_relation\":\"something\",\"latex_comments\":\"something\",\"latex_mime\":\"something\",\"latex_columns\":\"something\",\"latex_data_caption\":\"Content of table @TABLE@\",\"latex_data_continued_caption\":\"Content of table @TABLE@ (continued)\",\"latex_data_label\":\"tab:@TABLE@-data\",\"latex_null\":\"\\\\textit{NULL}\",\"mediawiki_structure_or_data\":\"structure_and_data\",\"mediawiki_caption\":\"something\",\"mediawiki_headers\":\"something\",\"htmlword_structure_or_data\":\"structure_and_data\",\"htmlword_null\":\"NULL\",\"ods_null\":\"NULL\",\"ods_structure_or_data\":\"data\",\"odt_structure_or_data\":\"structure_and_data\",\"odt_relation\":\"something\",\"odt_comments\":\"something\",\"odt_mime\":\"something\",\"odt_columns\":\"something\",\"odt_null\":\"NULL\",\"pdf_report_title\":\"\",\"pdf_structure_or_data\":\"structure_and_data\",\"phparray_structure_or_data\":\"data\",\"sql_include_comments\":\"something\",\"sql_header_comment\":\"\",\"sql_use_transaction\":\"something\",\"sql_compatibility\":\"NONE\",\"sql_structure_or_data\":\"structure_and_data\",\"sql_create_table\":\"something\",\"sql_auto_increment\":\"something\",\"sql_create_view\":\"something\",\"sql_procedure_function\":\"something\",\"sql_create_trigger\":\"something\",\"sql_backquotes\":\"something\",\"sql_type\":\"INSERT\",\"sql_insert_syntax\":\"both\",\"sql_max_query_size\":\"50000\",\"sql_hex_for_binary\":\"something\",\"sql_utc_time\":\"something\",\"texytext_structure_or_data\":\"structure_and_data\",\"texytext_null\":\"NULL\",\"xml_structure_or_data\":\"data\",\"xml_export_events\":\"something\",\"xml_export_functions\":\"something\",\"xml_export_procedures\":\"something\",\"xml_export_tables\":\"something\",\"xml_export_triggers\":\"something\",\"xml_export_views\":\"something\",\"xml_export_contents\":\"something\",\"yaml_structure_or_data\":\"data\",\"\":null,\"lock_tables\":null,\"as_separate_files\":null,\"csv_removeCRLF\":null,\"excel_removeCRLF\":null,\"json_pretty_print\":null,\"htmlword_columns\":null,\"ods_columns\":null,\"sql_dates\":null,\"sql_relation\":null,\"sql_mime\":null,\"sql_disable_fk\":null,\"sql_views_as_tables\":null,\"sql_metadata\":null,\"sql_create_database\":null,\"sql_drop_table\":null,\"sql_if_not_exists\":null,\"sql_simple_view_export\":null,\"sql_view_current_user\":null,\"sql_or_replace_view\":null,\"sql_truncate\":null,\"sql_delayed\":null,\"sql_ignore\":null,\"texytext_columns\":null}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Dumping data for table `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"adfc_onecampus\",\"table\":\"users\"}]');

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data for table `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2026-11-15 08:19:17', '{\"Console\\/Mode\":\"collapse\"}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indexes for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indexes for table `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indexes for table `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indexes for table `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indexes for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indexes for table `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indexes for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indexes for table `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indexes for table `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indexes for table `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indexes for table `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indexes for table `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indexes for table `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
