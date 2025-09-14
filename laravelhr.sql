-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 03 Mar 2023 pada 11.27
-- Versi server: 10.4.24-MariaDB
-- Versi PHP: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laravelhr`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `approvals`
--

CREATE TABLE `approvals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint(20) NOT NULL,
  `requester_id` bigint(20) DEFAULT NULL,
  `requester` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`requester`)),
  `meta_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`meta_data`)),
  `cancel_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `requested_at` timestamp NULL DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `rejected_at` timestamp NULL DEFAULT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `done_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `approval_rules`
--

CREATE TABLE `approval_rules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED NOT NULL,
  `approval_type_id` bigint(20) UNSIGNED NOT NULL,
  `need_approval` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `approval_rule_levels`
--

CREATE TABLE `approval_rule_levels` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `approval_rule_id` bigint(20) UNSIGNED NOT NULL,
  `approver_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `level_approval` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `approval_steps`
--

CREATE TABLE `approval_steps` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `approval_id` bigint(20) UNSIGNED NOT NULL,
  `approver_id` bigint(20) DEFAULT NULL,
  `approver` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`approver`)),
  `level` int(11) NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `rejected_at` timestamp NULL DEFAULT NULL,
  `notified_at` timestamp NULL DEFAULT NULL,
  `void_at` timestamp NULL DEFAULT NULL,
  `done_at` timestamp NULL DEFAULT NULL,
  `rejected_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `approved_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `approval_types`
--

CREATE TABLE `approval_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `group` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `approval_types`
--

INSERT INTO `approval_types` (`id`, `label`, `type`, `group`, `created_at`, `updated_at`) VALUES
(1, 'Create Leave', 'create_leave', 'leave', '2023-03-03 03:17:43', '2023-03-03 03:17:43'),
(2, 'Attendance Without Schedule', 'attendance_without_schedule', 'attendance', '2023-03-03 03:17:43', '2023-03-03 03:17:43');

-- --------------------------------------------------------

--
-- Struktur dari tabel `attendances`
--

CREATE TABLE `attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `is_force_clock_out` tinyint(1) NOT NULL DEFAULT 0,
  `is_offline_clock_in` tinyint(1) NOT NULL DEFAULT 0,
  `is_offline_clock_out` tinyint(1) NOT NULL DEFAULT 0,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `clock_in` time DEFAULT NULL,
  `clock_out` time DEFAULT NULL,
  `date_clock` date DEFAULT NULL,
  `latitude_clock_in` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `longitude_clock_in` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude_clock_out` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `longitude_clock_out` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes_clock_in` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes_clock_out` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `files_clock_in` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`files_clock_in`)),
  `files_clock_out` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`files_clock_out`)),
  `image_id_clock_in` bigint(20) DEFAULT NULL,
  `image_id_clock_out` bigint(20) DEFAULT NULL,
  `address_clock_in` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_clock_out` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_outside_radius_clock_in` tinyint(1) NOT NULL DEFAULT 0,
  `is_outside_radius_clock_out` tinyint(1) NOT NULL DEFAULT 0,
  `is_need_approval_clock_in` tinyint(1) NOT NULL DEFAULT 0,
  `is_need_approval_clock_out` tinyint(1) NOT NULL DEFAULT 0,
  `clock_in_approved_at` timestamp NULL DEFAULT NULL,
  `clock_out_approved_at` timestamp NULL DEFAULT NULL,
  `clock_in_approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `clock_out_approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `is_late_clock_in` tinyint(1) NOT NULL DEFAULT 0,
  `is_early_clock_out` tinyint(1) NOT NULL DEFAULT 0,
  `total_work_hours` time DEFAULT NULL,
  `total_late_clock_in` time DEFAULT NULL,
  `total_early_clock_out` time DEFAULT NULL,
  `source_clock_in` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_clock_in` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source_clock_out` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_clock_out` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `attendance_offline_logs`
--

CREATE TABLE `attendance_offline_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `is_offline_clock_in` tinyint(1) NOT NULL DEFAULT 0,
  `is_offline_clock_out` tinyint(1) NOT NULL DEFAULT 0,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `clock_in` time DEFAULT NULL,
  `clock_out` time DEFAULT NULL,
  `date_clock` date DEFAULT NULL,
  `latitude_clock_in` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `longitude_clock_in` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude_clock_out` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `longitude_clock_out` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_id_clock_in` bigint(20) DEFAULT NULL,
  `image_id_clock_out` bigint(20) DEFAULT NULL,
  `files_clock_in` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`files_clock_in`)),
  `files_clock_out` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`files_clock_out`)),
  `notes_clock_in` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes_clock_out` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_clock_in` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_clock_out` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_work_hours` time DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reject_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source_clock_in` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_clock_in` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source_clock_out` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_clock_out` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `bpjsk_settings`
--

CREATE TABLE `bpjsk_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `registration_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bpjs_office` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `minimum_value` int(11) DEFAULT NULL,
  `valid_month` date NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `bpjstk_components`
--

CREATE TABLE `bpjstk_components` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company_precentage` decimal(8,2) NOT NULL,
  `employee_precentage` decimal(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `bpjstk_components`
--

INSERT INTO `bpjstk_components` (`id`, `key_name`, `name`, `company_precentage`, `employee_precentage`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'old_age', 'Jaminan Hari Tua', '3.70', '2.00', '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL),
(2, 'life_insurance', 'Jaminan Kematian', '0.30', '0.00', '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL),
(3, 'pension_time', 'Jaminan Pensiun', '2.00', '1.00', '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `bpjstk_risk_levels`
--

CREATE TABLE `bpjstk_risk_levels` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `precentage` decimal(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `bpjstk_risk_levels`
--

INSERT INTO `bpjstk_risk_levels` (`id`, `name`, `precentage`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Sangat Rendah', '0.24', '2023-03-03 03:15:04', '2023-03-03 03:15:04', NULL),
(2, 'Rendah', '0.54', '2023-03-03 03:15:04', '2023-03-03 03:15:04', NULL),
(3, 'Sedang', '0.89', '2023-03-03 03:15:04', '2023-03-03 03:15:04', NULL),
(4, 'Tinggi', '1.27', '2023-03-03 03:15:04', '2023-03-03 03:15:04', NULL),
(5, 'Sangat Tinggi', '1.74', '2023-03-03 03:15:04', '2023-03-03 03:15:04', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `bpjstk_settings`
--

CREATE TABLE `bpjstk_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `registration_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bpjs_office` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `minimum_value` int(11) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `valid_month` date NOT NULL,
  `bpjstk_risk_level_id` bigint(20) UNSIGNED DEFAULT NULL,
  `old_age` tinyint(1) NOT NULL DEFAULT 0,
  `life_insurance` tinyint(1) NOT NULL DEFAULT 0,
  `pension_time` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `branches`
--

CREATE TABLE `branches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `telegram_chat_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `zip_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `longitude` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `radius` int(11) NOT NULL,
  `timezone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `radius_tracker` int(11) DEFAULT NULL,
  `tracker_interval` time DEFAULT NULL,
  `npwp_list_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `branches`
--

INSERT INTO `branches` (`id`, `telegram_chat_id`, `name`, `address`, `state`, `city`, `zip_code`, `latitude`, `longitude`, `radius`, `timezone`, `radius_tracker`, `tracker_interval`, `npwp_list_id`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, NULL, 'HQ', 'Jl Dummy', 'Jawa Tengah', 'Semarang', '52212', '-5.836311069120119', '112.66920386677617', 500, 'Asia/Jakarta', NULL, NULL, 1, '2023-03-03 03:16:51', '2023-03-03 03:16:51', NULL),
(2, NULL, 'HM', 'Jl Dummy', 'Jawa Tengah', 'Semarang', '52212', '-5.836311069120119', '112.66920386677617', 500, 'Asia/Jakarta', NULL, NULL, 1, '2023-03-03 03:16:51', '2023-03-03 03:16:51', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `breaks`
--

CREATE TABLE `breaks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attendance_id` bigint(20) UNSIGNED NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `total_work_hours` time DEFAULT NULL,
  `latitude_start_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `longitude_start_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude_end_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `longitude_end_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_start_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_end_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note_start_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note_end_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_id_start_break` bigint(20) DEFAULT NULL,
  `image_id_end_break` bigint(20) DEFAULT NULL,
  `files_start_break` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`files_start_break`)),
  `files_end_break` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`files_end_break`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `break_offline_attendances`
--

CREATE TABLE `break_offline_attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attendance_offline_log_id` bigint(20) UNSIGNED NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `total_work_hours` time DEFAULT NULL,
  `latitude_start_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `longitude_start_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude_end_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `longitude_end_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_start_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_end_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note_start_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note_end_break` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_id_start_break` bigint(20) DEFAULT NULL,
  `image_id_end_break` bigint(20) DEFAULT NULL,
  `files_start_break` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`files_start_break`)),
  `files_end_break` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`files_end_break`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `company_informations`
--

CREATE TABLE `company_informations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `logo` bigint(20) DEFAULT NULL,
  `company_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'BeetleHr',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `designations`
--

CREATE TABLE `designations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `designations`
--

INSERT INTO `designations` (`id`, `name`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Team Leader', '2023-03-03 03:16:51', '2023-03-03 03:16:51', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `employees`
--

CREATE TABLE `employees` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `designation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `phone_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `employee_external_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` bigint(20) UNSIGNED DEFAULT NULL,
  `employee_input_order` int(11) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `gender` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ptkp_tax_list_id` bigint(20) UNSIGNED DEFAULT NULL,
  `employment_status_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payroll_group_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_use_bpjsk` tinyint(1) NOT NULL DEFAULT 0,
  `bpjsk_number_card` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bpjsk_setting_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bpjsk_specific_amount` decimal(48,4) DEFAULT NULL,
  `is_use_bpjstk` tinyint(1) NOT NULL DEFAULT 0,
  `bpjstk_number_card` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bpjstk_setting_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bpjstk_old_age` tinyint(1) NOT NULL DEFAULT 0,
  `bpjstk_life_insurance` tinyint(1) NOT NULL DEFAULT 0,
  `bpjstk_pension_time` tinyint(1) NOT NULL DEFAULT 0,
  `bpjstk_specific_amount` decimal(48,4) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `account_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `manager_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `employees`
--

INSERT INTO `employees` (`id`, `user_id`, `branch_id`, `designation_id`, `phone_number`, `start_date`, `end_date`, `address`, `account_number`, `employee_external_id`, `image`, `employee_input_order`, `birth_date`, `gender`, `ptkp_tax_list_id`, `employment_status_id`, `payroll_group_id`, `is_use_bpjsk`, `bpjsk_number_card`, `bpjsk_setting_id`, `bpjsk_specific_amount`, `is_use_bpjstk`, `bpjstk_number_card`, `bpjstk_setting_id`, `bpjstk_old_age`, `bpjstk_life_insurance`, `bpjstk_pension_time`, `bpjstk_specific_amount`, `created_at`, `updated_at`, `deleted_at`, `account_name`, `bank_name`, `manager_id`) VALUES
(1, 3, 1, 1, '+298866051', '2022-01-01', '2070-01-01', 'Jl Impian', '12412312312', '23030001', NULL, 1, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, NULL, '2023-03-03 03:17:34', '2023-03-03 03:17:34', NULL, NULL, NULL, NULL),
(2, 4, 1, 1, '+6856108654332', '2022-01-01', '2070-01-01', 'Jl Impian', '12412312312', '23030002', NULL, 2, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, NULL, '2023-03-03 03:17:38', '2023-03-03 03:17:38', NULL, NULL, NULL, NULL),
(3, 5, 1, 1, '+6767885613', '2022-01-01', '2070-01-01', 'Jl Impian', '12412312312', '23030003', NULL, 3, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, NULL, '2023-03-03 03:17:39', '2023-03-03 03:17:39', NULL, NULL, NULL, NULL),
(4, 6, 1, 1, '+9724175370114', '2022-01-01', '2070-01-01', 'Jl Impian', '12412312312', '23030004', NULL, 4, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, NULL, '2023-03-03 03:17:41', '2023-03-03 03:17:41', NULL, NULL, NULL, NULL),
(5, 7, 1, 1, '+50638019074', '2022-01-01', '2070-01-01', 'Jl Impian', '12412312312', '23030005', NULL, 5, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, 0, 0, NULL, '2023-03-03 03:17:42', '2023-03-03 03:17:42', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `employee_groups`
--

CREATE TABLE `employee_groups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `group_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `employee_resigns`
--

CREATE TABLE `employee_resigns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `is_according_procedure` tinyint(1) NOT NULL DEFAULT 0,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `end_contract` date NOT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `file` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `reject_reason` text COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `employment_statuses`
--

CREATE TABLE `employment_statuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pkwt_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  `employment_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `employment_statuses`
--

INSERT INTO `employment_statuses` (`id`, `name`, `pkwt_type`, `status`, `employment_type`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Full Time', 'pkwtt', 1, 'pegawai tetap', '2023-03-03 03:16:51', '2023-03-03 03:16:51', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `files`
--

CREATE TABLE `files` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `extension` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `path_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `groups`
--

CREATE TABLE `groups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `holiday_calendars`
--

CREATE TABLE `holiday_calendars` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `leaves`
--

CREATE TABLE `leaves` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `leave_type_id` bigint(20) UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reject_reason` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file` bigint(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `leave_quotas`
--

CREATE TABLE `leave_quotas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `leave_type_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `quota` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `leave_types`
--

CREATE TABLE `leave_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` bigint(20) UNSIGNED NOT NULL,
  `quota` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(2, '2022_10_06_000001_create_users_table', 1),
(3, '2022_10_06_000002_create_password_resets_table', 1),
(4, '2022_10_06_000003_create_failed_jobs_table', 1),
(5, '2022_10_06_000005_create_permission_tables', 1),
(6, '2022_10_06_000006_create_modules_table', 1),
(7, '2022_10_06_000007_create_jobs_table', 1),
(8, '2022_10_06_000008_create_notifications_table', 1),
(9, '2022_10_06_000009_create_files_table', 1),
(10, '2022_10_06_000010_create_company_informations_table', 1),
(11, '2022_10_06_000011_create_employment_statuses_table', 1),
(12, '2022_10_06_000012_create_payroll_groups_table', 1),
(13, '2022_10_06_000013_create_npwp_lists_table', 1),
(14, '2022_10_06_000014_create_bpjsk_settings_table', 1),
(15, '2022_10_06_000015_create_bpjstk_risk_levels_table', 1),
(16, '2022_10_06_000016_create_bpjstk_settings_table', 1),
(17, '2022_10_06_000017_create_bpjstk_components_table', 1),
(18, '2022_10_06_000018_create_ptkp_tax_lists_table', 1),
(19, '2022_10_06_000019_create_branches_table', 1),
(20, '2022_10_06_000020_create_designations_table', 1),
(21, '2022_10_06_000021_create_employees_table', 1),
(22, '2022_10_06_000022_create_employee_resigns_table', 1),
(23, '2022_12_08_012433_change_logo_field_type_company_informations_table', 1),
(24, '2022_12_08_035625_add_path_name_field_to_files_table', 1),
(25, '2022_12_08_044926_add_status_field_to_company_informations_table', 1),
(26, '2022_12_10_071837_create_groups_table', 1),
(27, '2022_12_10_071840_create_employee_groups_table', 1),
(28, '2022_12_12_061234_update_field_bpjstk_settings_table', 1),
(29, '2022_12_13_025218_create_leave_types_table', 1),
(30, '2022_12_13_052347_create_leave_quotas_table', 1),
(31, '2022_12_13_053658_create_holiday_calendars_table', 1),
(32, '2022_12_13_091200_create_overtime_settings_table', 1),
(33, '2022_12_13_111118_create_overtime_rules_table', 1),
(34, '2022_12_14_013245_create_settings_table', 1),
(35, '2022_12_14_025803_create_payroll_employee_base_salaries_table', 1),
(36, '2022_12_15_013501_create_payroll_components_table', 1),
(37, '2022_12_15_014256_create_payroll_employee_components_table', 1),
(38, '2022_12_15_014717_create_payroll_branch_components_table', 1),
(39, '2022_12_15_080356_create_approval_types_table', 1),
(40, '2022_12_15_081015_create_approval_rules_table', 1),
(41, '2022_12_15_081045_create_approval_rule_levels_table', 1),
(42, '2022_12_19_015935_add_is_default_field_to_roles_table', 1),
(43, '2022_12_19_023232_add_several_field_to_permissions_table', 1),
(44, '2022_12_20_213706_create_shifts_table', 1),
(45, '2022_12_21_043314_change_nip_field_employees_table', 1),
(46, '2022_12_21_085705_change_end_date_fields_in_employees_table', 1),
(47, '2022_12_21_113958_add_finance_fields_to_employees_table', 1),
(48, '2022_12_23_025615_create_schedules_table', 1),
(49, '2022_12_23_032348_create_attendances_table', 1),
(50, '2022_12_23_033627_create_attendance_offline_logs_table', 1),
(51, '2022_12_23_034101_create_breaks_table', 1),
(52, '2022_12_23_034345_create_break_offline_attendances_table', 1),
(53, '2022_12_24_034002_create_leaves_table', 1),
(54, '2022_12_27_033821_add_reject_reason_field_to_employee_resigns_table', 1),
(55, '2022_12_27_044216_create_payroll_slips_table', 1),
(56, '2022_12_27_044542_create_payroll_employee_slips_table', 1),
(57, '2022_12_27_045109_create_payroll_slip_components_table', 1),
(58, '2022_12_27_090000_create_pph_range_rules_table', 1),
(59, '2022_12_27_131820_add_several_fields_to_payroll_employee_slips_table', 1),
(60, '2022_12_28_035423_add_end_date_fields_to_payroll_slips_table', 1),
(61, '2022_12_28_074534_create_notice_boards_table', 1),
(62, '2022_12_29_015145_add_manager_id_fields_to_employees_table', 1),
(63, '2022_12_29_020603_create_approvals_table', 1),
(64, '2022_12_29_020953_create_approval_steps_table', 1),
(65, '2022_12_29_102055_add_fcm_token_field_to_users_table', 1),
(66, '2023_01_12_082846_add_soft_delete_field_to_shifts_table', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(2, 'App\\Models\\User', 3),
(2, 'App\\Models\\User', 4),
(2, 'App\\Models\\User', 5),
(2, 'App\\Models\\User', 6),
(2, 'App\\Models\\User', 7);

-- --------------------------------------------------------

--
-- Struktur dari tabel `modules`
--

CREATE TABLE `modules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `module_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inActive',
  `version` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `modules`
--

INSERT INTO `modules` (`id`, `module_name`, `description`, `status`, `version`, `created_at`, `updated_at`) VALUES
(1, 'Employee', 'Module for manage employee', 'inActive', '1.0.0', '2023-03-03 03:16:50', '2023-03-03 03:16:50');

-- --------------------------------------------------------

--
-- Struktur dari tabel `notice_boards`
--

CREATE TABLE `notice_boards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start` timestamp NULL DEFAULT NULL,
  `end` timestamp NULL DEFAULT NULL,
  `file` bigint(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `npwp_lists`
--

CREATE TABLE `npwp_lists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `npwp_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `npwp_company_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `number_npwp` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kpp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active_month` date NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `npwp_lists`
--

INSERT INTO `npwp_lists` (`id`, `npwp_name`, `npwp_company_name`, `number_npwp`, `address`, `postal_code`, `city`, `kpp`, `active_month`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Dummy', 'Dummy Corp', '244412321212', 'Jl Simpang Lima', '52212', 'Semarang', 'Dummy', '2023-03-03', 0, '2023-03-03 03:16:50', '2023-03-03 03:16:50', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `overtime_rules`
--

CREATE TABLE `overtime_rules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `clock_in` time NOT NULL,
  `clock_out` time NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `overtime_settings`
--

CREATE TABLE `overtime_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `payroll_branch_components`
--

CREATE TABLE `payroll_branch_components` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED NOT NULL,
  `component_id` bigint(20) UNSIGNED NOT NULL,
  `default_amount` decimal(48,4) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `payroll_components`
--

CREATE TABLE `payroll_components` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_mandatory` tinyint(1) NOT NULL DEFAULT 0,
  `is_editable` tinyint(1) NOT NULL DEFAULT 0,
  `is_taxable` tinyint(1) NOT NULL DEFAULT 0,
  `custom_attribute` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`custom_attribute`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `payroll_components`
--

INSERT INTO `payroll_components` (`id`, `name`, `type`, `is_mandatory`, `is_editable`, `is_taxable`, `custom_attribute`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Potongan Terlambat', 'deduction', 1, 0, 0, '{\"action\":\"deduction_late\"}', '2023-03-03 03:17:42', '2023-03-03 03:17:42', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `payroll_employee_base_salaries`
--

CREATE TABLE `payroll_employee_base_salaries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(48,4) NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `payroll_employee_components`
--

CREATE TABLE `payroll_employee_components` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `component_id` bigint(20) UNSIGNED NOT NULL,
  `default_amount` decimal(48,4) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `payroll_employee_slips`
--

CREATE TABLE `payroll_employee_slips` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `payroll_slip_id` bigint(20) UNSIGNED NOT NULL,
  `payroll_employee_base_salary_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(48,4) DEFAULT NULL,
  `earning_total` decimal(48,4) DEFAULT NULL,
  `deduction_total` decimal(48,4) DEFAULT NULL,
  `total_amount` decimal(48,4) DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `paid_on` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `bpjsk_value` decimal(48,4) DEFAULT NULL,
  `jkk` decimal(48,4) DEFAULT NULL,
  `jht` decimal(48,4) DEFAULT NULL,
  `jkm` decimal(48,4) DEFAULT NULL,
  `jp` decimal(48,4) DEFAULT NULL,
  `tax_value` decimal(48,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `payroll_groups`
--

CREATE TABLE `payroll_groups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `payroll_groups`
--

INSERT INTO `payroll_groups` (`id`, `name`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Struktural', '2023-03-03 03:16:50', '2023-03-03 03:16:50', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `payroll_slips`
--

CREATE TABLE `payroll_slips` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `total_amount` decimal(48,4) DEFAULT NULL,
  `date` date NOT NULL,
  `is_all_branch` tinyint(1) NOT NULL DEFAULT 0,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `payroll_slip_components`
--

CREATE TABLE `payroll_slip_components` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payroll_employee_slip_id` bigint(20) UNSIGNED NOT NULL,
  `payroll_component_id` bigint(20) UNSIGNED NOT NULL,
  `value` decimal(48,4) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_group` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`, `label`, `group`, `sub_group`) VALUES
(1, 'view_general_dashboard', 'web', '2023-03-03 03:16:42', '2023-03-03 03:16:42', 'View Dashboard Overview', 'general', 'dashboard'),
(2, 'view_employee_management_employee', 'web', '2023-03-03 03:16:42', '2023-03-03 03:16:42', 'View Employee', 'employee_management', 'employee'),
(3, 'view_employee_management_resign_management', 'web', '2023-03-03 03:16:42', '2023-03-03 03:16:42', 'View Resign Management', 'employee_management', 'resign_management'),
(4, 'view_employee_management_attendance', 'web', '2023-03-03 03:16:42', '2023-03-03 03:16:42', 'View Attendance', 'employee_management', 'attendance'),
(5, 'view_employee_management_shift', 'web', '2023-03-03 03:16:42', '2023-03-03 03:16:42', 'View Shift', 'employee_management', 'shift'),
(6, 'view_employee_management_schedule', 'web', '2023-03-03 03:16:42', '2023-03-03 03:16:42', 'View Schedule', 'employee_management', 'schedule'),
(7, 'view_employee_management_leave', 'web', '2023-03-03 03:16:42', '2023-03-03 03:16:42', 'View Leave', 'employee_management', 'leave'),
(8, 'view_employee_management_approval', 'web', '2023-03-03 03:16:42', '2023-03-03 03:16:42', 'View Approval', 'employee_management', 'approval'),
(9, 'view_payroll_management_payroll', 'web', '2023-03-03 03:16:42', '2023-03-03 03:16:42', 'View Payroll', 'payroll_management', 'payroll'),
(10, 'view_notice_board_management', 'web', '2023-03-03 03:16:42', '2023-03-03 03:16:42', 'View Notive Board', 'notice_board_management', 'notice_board'),
(11, 'view_company_profile', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Profile', 'setting_company', 'profile'),
(12, 'view_company_npwp', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Npwp', 'setting_company', 'npwp'),
(13, 'view_company_branch', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Branch', 'setting_company', 'branch'),
(14, 'view_company_bpjs_kesehatan', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Bpjs Kesehatan', 'setting_company', 'bpjs_kesehatan'),
(15, 'view_company_bpjs_ketenagakerjaan', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Bpjs Ketenagakerjaan', 'setting_company', 'bpjs_ketenegakerjaan'),
(16, 'view_employee_general', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View General', 'setting_employee', 'general'),
(17, 'view_employee_designation', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Designation', 'setting_employee', 'designation'),
(18, 'view_employee_employment_status', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Employment Status', 'setting_employee', 'employment_status'),
(19, 'view_employee_group', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Group', 'setting_employee', 'group'),
(20, 'view_approval_rule', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Rule', 'setting_approval', 'rules'),
(21, 'view_leave_management_general', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Leave Management', 'setting_leave_management', 'general'),
(22, 'view_leave_management_leave_type', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Leave Type', 'setting_leave_management', 'leave_type'),
(23, 'view_leave_management_leave_quota', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Leave Quota', 'setting_leave_management', 'leave_quota'),
(24, 'view_attendance_general', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View General', 'setting_attendance', 'general'),
(25, 'view_attendance', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Attendance', 'setting_attendance', 'attendance'),
(26, 'view_attendance_holiday_calendar', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Holiday Calendar', 'setting_attendance', 'holiday_calendar'),
(27, 'view_payroll_general', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View General', 'setting_payroll', 'general'),
(28, 'view_payroll_group', 'web', '2023-03-03 03:16:43', '2023-03-03 03:16:43', 'View Payroll Group', 'setting_payroll', 'group'),
(29, 'view_payroll_employee_base_salaries', 'web', '2023-03-03 03:16:44', '2023-03-03 03:16:44', 'View Employee Base Salaries', 'setting_payroll', 'employee_base_salaries'),
(30, 'view_payroll_payroll_components', 'web', '2023-03-03 03:16:44', '2023-03-03 03:16:44', 'View Payroll Components', 'setting_payroll', 'payroll_components'),
(31, 'view_systems_authentication', 'web', '2023-03-03 03:16:44', '2023-03-03 03:16:44', 'View Authentication', 'setting_systems', 'authentication'),
(32, 'view_systems_role_management', 'web', '2023-03-03 03:16:44', '2023-03-03 03:16:44', 'View Role Management', 'setting_systems', 'role_management');

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pph_range_rules`
--

CREATE TABLE `pph_range_rules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `start_range` bigint(20) NOT NULL,
  `end_range` bigint(20) NOT NULL,
  `percentage` decimal(8,2) NOT NULL,
  `rate_layer` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pph_range_rules`
--

INSERT INTO `pph_range_rules` (`id`, `start_range`, `end_range`, `percentage`, `rate_layer`, `created_at`, `updated_at`) VALUES
(1, 0, 50000000, '5.00', 1, '2023-03-03 03:17:43', '2023-03-03 03:17:43'),
(2, 50000000, 250000000, '15.00', 2, '2023-03-03 03:17:44', '2023-03-03 03:17:44'),
(3, 250000000, 500000000, '25.00', 3, '2023-03-03 03:17:44', '2023-03-03 03:17:44'),
(4, 500000000, 5000000000, '30.00', 4, '2023-03-03 03:17:44', '2023-03-03 03:17:44');

-- --------------------------------------------------------

--
-- Struktur dari tabel `ptkp_tax_lists`
--

CREATE TABLE `ptkp_tax_lists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `ptkp_tax_lists`
--

INSERT INTO `ptkp_tax_lists` (`id`, `description`, `name`, `value`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Tidak Kawin Tanpa Tanggungan', 'TK/0', 54000000, '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL),
(2, 'Tidak Kawin 1 Tanggungan', 'TK/1', 58500000, '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL),
(3, 'Tidak Kawin 2 Tanggungan', 'TK/2', 63000000, '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL),
(4, 'Tidak Kawin 3 Tanggungan', 'TK/3', 67500000, '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL),
(5, 'Kawin Tanpa Tanggungan', 'K/0', 58500000, '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL),
(6, 'Kawin 1 Tanggungan', 'K/1', 63000000, '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL),
(7, 'Kawin 2 Tanggungan', 'K/2', 67500000, '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL),
(8, 'Kawin 3 Tanggungan', 'K/3', 72000000, '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL),
(9, 'Kawin Penghasilan Istri Digabung dengan Suami Tanpa Tanggungan', 'HB/0', 112500000, '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL),
(10, 'Kawin Penghasilan Istri Digabung dengan Suami 1 Tanggungan', 'HB/1', 117000000, '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL),
(11, 'Kawin Penghasilan Istri Digabung dengan Suami 2 Tanggungan', 'HB/2', 121500000, '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL),
(12, 'Kawin Penghasilan Istri Digabung dengan Suami 3 Tanggungan', 'HB/3', 126000000, '2023-03-03 03:15:09', '2023-03-03 03:15:09', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`, `is_default`) VALUES
(1, 'admin', 'web', '2023-03-03 03:16:44', '2023-03-03 03:16:44', 1),
(2, 'employee', 'web', '2023-03-03 03:16:47', '2023-03-03 03:16:47', 1),
(3, 'super admin', 'web', '2023-03-03 03:16:47', '2023-03-03 03:16:47', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(1, 3),
(2, 1),
(2, 3),
(3, 1),
(3, 3),
(4, 1),
(4, 3),
(5, 1),
(5, 3),
(6, 1),
(6, 3),
(7, 1),
(7, 3),
(8, 1),
(8, 3),
(9, 1),
(9, 3),
(10, 1),
(10, 3),
(11, 1),
(11, 3),
(12, 1),
(12, 3),
(13, 1),
(13, 3),
(14, 1),
(14, 3),
(15, 1),
(15, 3),
(16, 1),
(16, 3),
(17, 1),
(17, 3),
(18, 1),
(18, 3),
(19, 1),
(19, 3),
(20, 1),
(20, 3),
(21, 1),
(21, 3),
(22, 1),
(22, 3),
(23, 1),
(23, 3),
(24, 1),
(24, 3),
(25, 1),
(25, 3),
(26, 1),
(26, 3),
(27, 1),
(27, 3),
(28, 1),
(28, 3),
(29, 1),
(29, 3),
(30, 1),
(30, 3),
(31, 1),
(31, 3),
(32, 1),
(32, 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `schedules`
--

CREATE TABLE `schedules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shift_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `date` date NOT NULL,
  `is_leave` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'date_reset_leave_quota', '2023-01-01', '2023-03-03 03:16:41', '2023-03-03 03:16:41'),
(2, 'close_break_page', '1', '2023-03-03 03:16:41', '2023-03-03 03:16:41'),
(3, 'tolerance_notification', '15', '2023-03-03 03:16:42', '2023-03-03 03:16:42'),
(4, 'tolerance_clock_in', '15', '2023-03-03 03:16:42', '2023-03-03 03:16:42'),
(5, 'tolerance_clock_out', '18', '2023-03-03 03:16:42', '2023-03-03 03:16:42'),
(6, 'is_absent_force_clock_out', '0', '2023-03-03 03:16:42', '2023-03-03 03:16:42'),
(7, 'time_for_force_clockout_type', 'minutes', '2023-03-03 03:16:42', '2023-03-03 03:16:42'),
(8, 'time_for_force_clockout_fixed', NULL, '2023-03-03 03:16:42', '2023-03-03 03:16:42'),
(9, 'time_for_force_clockout_minutes', '30', '2023-03-03 03:16:42', '2023-03-03 03:16:42'),
(10, 'payroll_istaxable', '1', '2023-03-03 03:16:42', '2023-03-03 03:16:42'),
(11, 'lock_user_device', '1', '2023-03-03 03:16:42', '2023-03-03 03:16:42'),
(12, 'editable_employee_external_id', '1', '2023-03-03 03:16:42', '2023-03-03 03:16:42');

-- --------------------------------------------------------

--
-- Struktur dari tabel `shifts`
--

CREATE TABLE `shifts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_night_shift` tinyint(1) NOT NULL DEFAULT 0,
  `start_time` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `end_time` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `shifts`
--

INSERT INTO `shifts` (`id`, `branch_id`, `name`, `is_night_shift`, `start_time`, `end_time`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Shift Normal', 0, '08:00', '18:00', '2023-03-03 03:17:43', '2023-03-03 03:17:43', NULL),
(2, 1, 'Shift Malam', 1, '19:00', '02:00', '2023-03-03 03:17:43', '2023-03-03 03:17:43', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_device` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `fcm_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `user_device`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `deleted_at`, `fcm_token`) VALUES
(1, NULL, 'Admin', 'admin@beetlehr.com', NULL, '$2y$10$obJYNbtDQP6ADd1r2nGCRuIesFU/4IuTTGZVqjAO6dz50lFEy0I.O', NULL, '2023-03-03 03:16:50', '2023-03-03 03:16:50', NULL, NULL),
(2, NULL, 'employee', 'employee@beetlehr.com', NULL, '$2y$10$kJilIJi0zG3m0ljfZuNMk.m9LnBcKKTPIkro/GT8ZssWlLBAGv7VG', NULL, '2023-03-03 03:16:50', '2023-03-03 03:16:50', NULL, NULL),
(3, NULL, 'Hana Gasti Halimah', 'uwais.zahra@example.org', '2023-03-03 03:17:33', '$2y$10$3DVynfuBgBnpvxth.rYCqewISyj6v5SrSXxXHBNCxqCqroo6zvUUe', NULL, '2023-03-03 03:17:33', '2023-03-03 03:17:33', NULL, NULL),
(4, NULL, 'Wakiman Prasasta', 'prayogo.waluyo@example.org', '2023-03-03 03:17:37', '$2y$10$N1.Ua3SCo76.pTi14uA89OrhbFR504lMMIQ/V2tYeZgEd7AV2j5Z2', NULL, '2023-03-03 03:17:37', '2023-03-03 03:17:37', NULL, NULL),
(5, NULL, 'Latika Zulaikha Suryatmi S.Gz', 'pradana.cindy@example.net', '2023-03-03 03:17:38', '$2y$10$pu0ExNJwkQm9U5wsKmvzzOr6hqMxoHzXhvYi0b.YomF36s7SxEiPW', NULL, '2023-03-03 03:17:38', '2023-03-03 03:17:38', NULL, NULL),
(6, NULL, 'Jindra Emin Putra', 'nashiruddin.jayeng@example.net', '2023-03-03 03:17:39', '$2y$10$5ab5ly7ltnfQQZDcrsoz3ubUFfd8vRuNWKEemrig3at7jyvpQab.O', NULL, '2023-03-03 03:17:39', '2023-03-03 03:17:39', NULL, NULL),
(7, NULL, 'Rini Laksita', 'hartati.cahya@example.net', '2023-03-03 03:17:42', '$2y$10$bjZkk6Kkc4bJpzc6XGgWB.qFquaC2gpxH5AdBJfibX6fM07UsOWnW', NULL, '2023-03-03 03:17:42', '2023-03-03 03:17:42', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `approvals`
--
ALTER TABLE `approvals`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `approval_rules`
--
ALTER TABLE `approval_rules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `approval_rules_branch_id_foreign` (`branch_id`),
  ADD KEY `approval_rules_approval_type_id_foreign` (`approval_type_id`);

--
-- Indeks untuk tabel `approval_rule_levels`
--
ALTER TABLE `approval_rule_levels`
  ADD PRIMARY KEY (`id`),
  ADD KEY `approval_rule_levels_approval_rule_id_foreign` (`approval_rule_id`),
  ADD KEY `approval_rule_levels_employee_id_foreign` (`employee_id`);

--
-- Indeks untuk tabel `approval_steps`
--
ALTER TABLE `approval_steps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `approval_steps_approval_id_foreign` (`approval_id`);

--
-- Indeks untuk tabel `approval_types`
--
ALTER TABLE `approval_types`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attendances_user_id_foreign` (`user_id`),
  ADD KEY `attendances_clock_in_approved_by_foreign` (`clock_in_approved_by`),
  ADD KEY `attendances_clock_out_approved_by_foreign` (`clock_out_approved_by`);

--
-- Indeks untuk tabel `attendance_offline_logs`
--
ALTER TABLE `attendance_offline_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attendance_offline_logs_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `bpjsk_settings`
--
ALTER TABLE `bpjsk_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `bpjstk_components`
--
ALTER TABLE `bpjstk_components`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `bpjstk_risk_levels`
--
ALTER TABLE `bpjstk_risk_levels`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `bpjstk_settings`
--
ALTER TABLE `bpjstk_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bpjstk_settings_bpjstk_risk_level_id_foreign` (`bpjstk_risk_level_id`);

--
-- Indeks untuk tabel `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`id`),
  ADD KEY `branches_npwp_list_id_foreign` (`npwp_list_id`);

--
-- Indeks untuk tabel `breaks`
--
ALTER TABLE `breaks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `breaks_attendance_id_foreign` (`attendance_id`);

--
-- Indeks untuk tabel `break_offline_attendances`
--
ALTER TABLE `break_offline_attendances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `break_offline_attendances_attendance_offline_log_id_foreign` (`attendance_offline_log_id`);

--
-- Indeks untuk tabel `company_informations`
--
ALTER TABLE `company_informations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `designations`
--
ALTER TABLE `designations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employees_phone_number_unique` (`phone_number`),
  ADD UNIQUE KEY `employees_nip_unique` (`employee_external_id`),
  ADD KEY `employees_user_id_foreign` (`user_id`),
  ADD KEY `employees_branch_id_foreign` (`branch_id`),
  ADD KEY `employees_designation_id_foreign` (`designation_id`),
  ADD KEY `employees_image_foreign` (`image`),
  ADD KEY `employees_ptkp_tax_list_id_foreign` (`ptkp_tax_list_id`),
  ADD KEY `employees_employment_status_id_foreign` (`employment_status_id`),
  ADD KEY `employees_payroll_group_id_foreign` (`payroll_group_id`),
  ADD KEY `employees_bpjsk_setting_id_foreign` (`bpjsk_setting_id`),
  ADD KEY `employees_bpjstk_setting_id_foreign` (`bpjstk_setting_id`);

--
-- Indeks untuk tabel `employee_groups`
--
ALTER TABLE `employee_groups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_groups_group_id_foreign` (`group_id`),
  ADD KEY `employee_groups_employee_id_foreign` (`employee_id`);

--
-- Indeks untuk tabel `employee_resigns`
--
ALTER TABLE `employee_resigns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_resigns_employee_id_foreign` (`employee_id`),
  ADD KEY `employee_resigns_file_foreign` (`file`);

--
-- Indeks untuk tabel `employment_statuses`
--
ALTER TABLE `employment_statuses`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `groups`
--
ALTER TABLE `groups`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `holiday_calendars`
--
ALTER TABLE `holiday_calendars`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `leaves`
--
ALTER TABLE `leaves`
  ADD PRIMARY KEY (`id`),
  ADD KEY `leaves_employee_id_foreign` (`employee_id`),
  ADD KEY `leaves_leave_type_id_foreign` (`leave_type_id`);

--
-- Indeks untuk tabel `leave_quotas`
--
ALTER TABLE `leave_quotas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `leave_quotas_leave_type_id_foreign` (`leave_type_id`),
  ADD KEY `leave_quotas_employee_id_foreign` (`employee_id`);

--
-- Indeks untuk tabel `leave_types`
--
ALTER TABLE `leave_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `leave_types_branch_id_foreign` (`branch_id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indeks untuk tabel `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indeks untuk tabel `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `notice_boards`
--
ALTER TABLE `notice_boards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notice_boards_branch_id_foreign` (`branch_id`);

--
-- Indeks untuk tabel `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indeks untuk tabel `npwp_lists`
--
ALTER TABLE `npwp_lists`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `overtime_rules`
--
ALTER TABLE `overtime_rules`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `overtime_settings`
--
ALTER TABLE `overtime_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indeks untuk tabel `payroll_branch_components`
--
ALTER TABLE `payroll_branch_components`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payroll_branch_components_branch_id_foreign` (`branch_id`),
  ADD KEY `payroll_branch_components_component_id_foreign` (`component_id`);

--
-- Indeks untuk tabel `payroll_components`
--
ALTER TABLE `payroll_components`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `payroll_employee_base_salaries`
--
ALTER TABLE `payroll_employee_base_salaries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payroll_employee_base_salaries_employee_id_foreign` (`employee_id`);

--
-- Indeks untuk tabel `payroll_employee_components`
--
ALTER TABLE `payroll_employee_components`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payroll_employee_components_employee_id_foreign` (`employee_id`),
  ADD KEY `payroll_employee_components_component_id_foreign` (`component_id`);

--
-- Indeks untuk tabel `payroll_employee_slips`
--
ALTER TABLE `payroll_employee_slips`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payroll_employee_slips_employee_id_foreign` (`employee_id`),
  ADD KEY `payroll_employee_slips_payroll_slip_id_foreign` (`payroll_slip_id`),
  ADD KEY `payroll_employee_slips_payroll_employee_base_salary_id_foreign` (`payroll_employee_base_salary_id`);

--
-- Indeks untuk tabel `payroll_groups`
--
ALTER TABLE `payroll_groups`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `payroll_slips`
--
ALTER TABLE `payroll_slips`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payroll_slips_branch_id_foreign` (`branch_id`),
  ADD KEY `payroll_slips_created_by_foreign` (`created_by`);

--
-- Indeks untuk tabel `payroll_slip_components`
--
ALTER TABLE `payroll_slip_components`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payroll_slip_components_payroll_employee_slip_id_foreign` (`payroll_employee_slip_id`),
  ADD KEY `payroll_slip_components_payroll_component_id_foreign` (`payroll_component_id`);

--
-- Indeks untuk tabel `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`),
  ADD UNIQUE KEY `permissions_name_unique` (`name`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indeks untuk tabel `pph_range_rules`
--
ALTER TABLE `pph_range_rules`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `ptkp_tax_lists`
--
ALTER TABLE `ptkp_tax_lists`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indeks untuk tabel `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indeks untuk tabel `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `schedules_shift_id_foreign` (`shift_id`),
  ADD KEY `schedules_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_unique` (`key`);

--
-- Indeks untuk tabel `shifts`
--
ALTER TABLE `shifts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shifts_branch_id_foreign` (`branch_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `approvals`
--
ALTER TABLE `approvals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `approval_rules`
--
ALTER TABLE `approval_rules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `approval_rule_levels`
--
ALTER TABLE `approval_rule_levels`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `approval_steps`
--
ALTER TABLE `approval_steps`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `approval_types`
--
ALTER TABLE `approval_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `attendance_offline_logs`
--
ALTER TABLE `attendance_offline_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `bpjsk_settings`
--
ALTER TABLE `bpjsk_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `bpjstk_components`
--
ALTER TABLE `bpjstk_components`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `bpjstk_risk_levels`
--
ALTER TABLE `bpjstk_risk_levels`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `bpjstk_settings`
--
ALTER TABLE `bpjstk_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `branches`
--
ALTER TABLE `branches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `breaks`
--
ALTER TABLE `breaks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `break_offline_attendances`
--
ALTER TABLE `break_offline_attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `company_informations`
--
ALTER TABLE `company_informations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `designations`
--
ALTER TABLE `designations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `employees`
--
ALTER TABLE `employees`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `employee_groups`
--
ALTER TABLE `employee_groups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `employee_resigns`
--
ALTER TABLE `employee_resigns`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `employment_statuses`
--
ALTER TABLE `employment_statuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `files`
--
ALTER TABLE `files`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `groups`
--
ALTER TABLE `groups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `holiday_calendars`
--
ALTER TABLE `holiday_calendars`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `leaves`
--
ALTER TABLE `leaves`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `leave_quotas`
--
ALTER TABLE `leave_quotas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `leave_types`
--
ALTER TABLE `leave_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT untuk tabel `modules`
--
ALTER TABLE `modules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `notice_boards`
--
ALTER TABLE `notice_boards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `npwp_lists`
--
ALTER TABLE `npwp_lists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `overtime_rules`
--
ALTER TABLE `overtime_rules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `overtime_settings`
--
ALTER TABLE `overtime_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `payroll_branch_components`
--
ALTER TABLE `payroll_branch_components`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `payroll_components`
--
ALTER TABLE `payroll_components`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `payroll_employee_base_salaries`
--
ALTER TABLE `payroll_employee_base_salaries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `payroll_employee_components`
--
ALTER TABLE `payroll_employee_components`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `payroll_employee_slips`
--
ALTER TABLE `payroll_employee_slips`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `payroll_groups`
--
ALTER TABLE `payroll_groups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `payroll_slips`
--
ALTER TABLE `payroll_slips`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `payroll_slip_components`
--
ALTER TABLE `payroll_slip_components`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pph_range_rules`
--
ALTER TABLE `pph_range_rules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `ptkp_tax_lists`
--
ALTER TABLE `ptkp_tax_lists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `schedules`
--
ALTER TABLE `schedules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `shifts`
--
ALTER TABLE `shifts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `approval_rules`
--
ALTER TABLE `approval_rules`
  ADD CONSTRAINT `approval_rules_approval_type_id_foreign` FOREIGN KEY (`approval_type_id`) REFERENCES `approval_types` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `approval_rules_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `approval_rule_levels`
--
ALTER TABLE `approval_rule_levels`
  ADD CONSTRAINT `approval_rule_levels_approval_rule_id_foreign` FOREIGN KEY (`approval_rule_id`) REFERENCES `approval_rules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `approval_rule_levels_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `approval_steps`
--
ALTER TABLE `approval_steps`
  ADD CONSTRAINT `approval_steps_approval_id_foreign` FOREIGN KEY (`approval_id`) REFERENCES `approvals` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `attendances`
--
ALTER TABLE `attendances`
  ADD CONSTRAINT `attendances_clock_in_approved_by_foreign` FOREIGN KEY (`clock_in_approved_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `attendances_clock_out_approved_by_foreign` FOREIGN KEY (`clock_out_approved_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `attendances_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `attendance_offline_logs`
--
ALTER TABLE `attendance_offline_logs`
  ADD CONSTRAINT `attendance_offline_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `bpjstk_settings`
--
ALTER TABLE `bpjstk_settings`
  ADD CONSTRAINT `bpjstk_settings_bpjstk_risk_level_id_foreign` FOREIGN KEY (`bpjstk_risk_level_id`) REFERENCES `bpjstk_risk_levels` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `branches`
--
ALTER TABLE `branches`
  ADD CONSTRAINT `branches_npwp_list_id_foreign` FOREIGN KEY (`npwp_list_id`) REFERENCES `npwp_lists` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `breaks`
--
ALTER TABLE `breaks`
  ADD CONSTRAINT `breaks_attendance_id_foreign` FOREIGN KEY (`attendance_id`) REFERENCES `attendances` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `break_offline_attendances`
--
ALTER TABLE `break_offline_attendances`
  ADD CONSTRAINT `break_offline_attendances_attendance_offline_log_id_foreign` FOREIGN KEY (`attendance_offline_log_id`) REFERENCES `attendance_offline_logs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_bpjsk_setting_id_foreign` FOREIGN KEY (`bpjsk_setting_id`) REFERENCES `bpjsk_settings` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_bpjstk_setting_id_foreign` FOREIGN KEY (`bpjstk_setting_id`) REFERENCES `bpjstk_settings` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_designation_id_foreign` FOREIGN KEY (`designation_id`) REFERENCES `designations` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_employment_status_id_foreign` FOREIGN KEY (`employment_status_id`) REFERENCES `employment_statuses` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_image_foreign` FOREIGN KEY (`image`) REFERENCES `files` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_payroll_group_id_foreign` FOREIGN KEY (`payroll_group_id`) REFERENCES `payroll_groups` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ptkp_tax_list_id_foreign` FOREIGN KEY (`ptkp_tax_list_id`) REFERENCES `ptkp_tax_lists` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `employee_groups`
--
ALTER TABLE `employee_groups`
  ADD CONSTRAINT `employee_groups_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_groups_group_id_foreign` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `employee_resigns`
--
ALTER TABLE `employee_resigns`
  ADD CONSTRAINT `employee_resigns_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_resigns_file_foreign` FOREIGN KEY (`file`) REFERENCES `files` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `leaves`
--
ALTER TABLE `leaves`
  ADD CONSTRAINT `leaves_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `leaves_leave_type_id_foreign` FOREIGN KEY (`leave_type_id`) REFERENCES `leave_types` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `leave_quotas`
--
ALTER TABLE `leave_quotas`
  ADD CONSTRAINT `leave_quotas_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `leave_quotas_leave_type_id_foreign` FOREIGN KEY (`leave_type_id`) REFERENCES `leave_types` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `leave_types`
--
ALTER TABLE `leave_types`
  ADD CONSTRAINT `leave_types_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `notice_boards`
--
ALTER TABLE `notice_boards`
  ADD CONSTRAINT `notice_boards_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `payroll_branch_components`
--
ALTER TABLE `payroll_branch_components`
  ADD CONSTRAINT `payroll_branch_components_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `payroll_branch_components_component_id_foreign` FOREIGN KEY (`component_id`) REFERENCES `payroll_components` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `payroll_employee_base_salaries`
--
ALTER TABLE `payroll_employee_base_salaries`
  ADD CONSTRAINT `payroll_employee_base_salaries_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `payroll_employee_components`
--
ALTER TABLE `payroll_employee_components`
  ADD CONSTRAINT `payroll_employee_components_component_id_foreign` FOREIGN KEY (`component_id`) REFERENCES `payroll_components` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `payroll_employee_components_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `payroll_employee_slips`
--
ALTER TABLE `payroll_employee_slips`
  ADD CONSTRAINT `payroll_employee_slips_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `payroll_employee_slips_payroll_employee_base_salary_id_foreign` FOREIGN KEY (`payroll_employee_base_salary_id`) REFERENCES `payroll_employee_base_salaries` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `payroll_employee_slips_payroll_slip_id_foreign` FOREIGN KEY (`payroll_slip_id`) REFERENCES `payroll_slips` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `payroll_slips`
--
ALTER TABLE `payroll_slips`
  ADD CONSTRAINT `payroll_slips_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `payroll_slips_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `payroll_slip_components`
--
ALTER TABLE `payroll_slip_components`
  ADD CONSTRAINT `payroll_slip_components_payroll_component_id_foreign` FOREIGN KEY (`payroll_component_id`) REFERENCES `payroll_components` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `payroll_slip_components_payroll_employee_slip_id_foreign` FOREIGN KEY (`payroll_employee_slip_id`) REFERENCES `payroll_employee_slips` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `schedules`
--
ALTER TABLE `schedules`
  ADD CONSTRAINT `schedules_shift_id_foreign` FOREIGN KEY (`shift_id`) REFERENCES `shifts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `schedules_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `shifts`
--
ALTER TABLE `shifts`
  ADD CONSTRAINT `shifts_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
