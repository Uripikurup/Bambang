/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.7.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: pimpin_core
-- ------------------------------------------------------
-- Server version	8.0.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `cfg_feature_flags`
--

DROP TABLE IF EXISTS `cfg_feature_flags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cfg_feature_flags` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `feature_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `environment` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_enabled` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_cfg_feature_flags_feature_environment` (`feature_id`,`environment`),
  KEY `idx_cfg_feature_flags_feature_id` (`feature_id`),
  KEY `idx_cfg_feature_flags_environment` (`environment`),
  KEY `idx_cfg_feature_flags_feature_env` (`feature_id`,`environment`,`is_enabled`),
  CONSTRAINT `fk_cfg_feature_flags_feature_id` FOREIGN KEY (`feature_id`) REFERENCES `cfg_features` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Feature flags - feature toggle per environment';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cfg_features`
--

DROP TABLE IF EXISTS `cfg_features`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cfg_features` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `module` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_cfg_features_code` (`code`),
  KEY `idx_cfg_features_code` (`code`),
  KEY `idx_cfg_features_module` (`module`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Feature registry - feature/capability definitions';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cfg_menus`
--

DROP TABLE IF EXISTS `cfg_menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cfg_menus` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_menu_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `menu_type` enum('GROUP','ITEM','DIVIDER') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ITEM' COMMENT 'Jenis menu: GROUP=folder, ITEM=link, DIVIDER=pemisah',
  `code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `route` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'URL eksternal (jika bukan internal route)',
  `target` enum('_self','_blank') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '_self' COMMENT 'Target link (tab yang sama / tab baru)',
  `meta_json` json DEFAULT NULL COMMENT 'Metadata UI (badge, feature_flag, css_class, dll)',
  `module_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'FK to m_modules.id',
  `scope_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'FK to m_scopes.id',
  `company_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Company khusus jika scope = TENANT',
  `display_order` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `is_visible` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'Apakah menu ditampilkan di sidebar/topbar',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_cfg_menus_code` (`code`),
  KEY `idx_cfg_menus_parent` (`parent_menu_id`),
  KEY `idx_cfg_menus_code` (`code`),
  KEY `idx_cfg_menus_display_order` (`display_order`),
  KEY `idx_cfg_menus_is_active` (`is_active`),
  KEY `idx_cfg_menus_parent_order` (`parent_menu_id`,`display_order`,`is_active`),
  KEY `idx_cfg_menus_visible` (`is_visible`,`is_active`),
  KEY `idx_cfg_menus_type` (`menu_type`),
  KEY `fk_cfg_menus_module_id` (`module_id`),
  KEY `fk_cfg_menus_scope_id` (`scope_id`),
  KEY `idx_cfg_menus_company_id` (`company_id`),
  KEY `idx_cfg_menus_scope_company` (`scope_id`,`company_id`,`is_active`,`is_visible`),
  CONSTRAINT `fk_cfg_menus_module_id` FOREIGN KEY (`module_id`) REFERENCES `m_modules` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_cfg_menus_parent_menu_id` FOREIGN KEY (`parent_menu_id`) REFERENCES `cfg_menus` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_cfg_menus_scope_id` FOREIGN KEY (`scope_id`) REFERENCES `m_scopes` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Menu configuration - menu structure untuk unified UI';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cfg_pages`
--

DROP TABLE IF EXISTS `cfg_pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cfg_pages` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `page_code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `route_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path_hint` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `menu_suggest_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Suggested menu code for menu builder mapping',
  `human_title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `module_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'FK to m_modules.id',
  `permission_code` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('LIVE','UNDER_CONSTRUCTION','MAINTENANCE','DEPRECATED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'LIVE',
  `tags` json DEFAULT NULL,
  `meta_json` json DEFAULT NULL COMMENT 'Additional page metadata (icon, UI hints, flags, etc)',
  `icon` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon_color` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `page_code` (`page_code`),
  UNIQUE KEY `route_name` (`route_name`),
  KEY `idx_cfg_pages_status` (`status`),
  KEY `idx_cfg_pages_permission` (`permission_code`),
  KEY `idx_cfg_pages_module_id` (`module_id`),
  CONSTRAINT `fk_cfg_pages_module_id` FOREIGN KEY (`module_id`) REFERENCES `m_modules` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cfg_policies`
--

DROP TABLE IF EXISTS `cfg_policies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cfg_policies` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `policy_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `module` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_cfg_policies_code` (`code`),
  KEY `idx_cfg_policies_code` (`code`),
  KEY `idx_cfg_policies_policy_type` (`policy_type`),
  KEY `idx_cfg_policies_module` (`module`),
  KEY `idx_cfg_policies_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Policy definitions - basic policy configurations';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cfg_settings`
--

DROP TABLE IF EXISTS `cfg_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cfg_settings` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `setting_key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `setting_value` text COLLATE utf8mb4_unicode_ci,
  `data_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'string',
  `environment` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_cfg_settings_key_environment` (`setting_key`,`environment`),
  KEY `idx_cfg_settings_key` (`setting_key`),
  KEY `idx_cfg_settings_environment` (`environment`),
  CONSTRAINT `chk_cfg_settings_data_type` CHECK ((`data_type` in (_utf8mb4'string',_utf8mb4'number',_utf8mb4'boolean',_utf8mb4'json')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='System settings - key-value configuration';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `log_access_events`
--

DROP TABLE IF EXISTS `log_access_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `log_access_events` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `endpoint` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `method` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_code` int DEFAULT NULL,
  `response_time_ms` int DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `accessed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  KEY `idx_log_access_events_user_id` (`user_id`),
  KEY `idx_log_access_events_endpoint` (`endpoint`),
  KEY `idx_log_access_events_method` (`method`),
  KEY `idx_log_access_events_status_code` (`status_code`),
  KEY `idx_log_access_events_accessed_at` (`accessed_at`),
  KEY `idx_log_access_events_user_time` (`user_id`,`accessed_at` DESC),
  KEY `idx_log_access_events_endpoint_time` (`endpoint`,`accessed_at` DESC),
  CONSTRAINT `fk_log_access_events_user_id` FOREIGN KEY (`user_id`) REFERENCES `m_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Access logs - append-only log untuk API access';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `log_activity_events`
--

DROP TABLE IF EXISTS `log_activity_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `log_activity_events` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `module` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `old_value` json DEFAULT NULL,
  `new_value` json DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `performed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  KEY `idx_log_activity_events_user_id` (`user_id`),
  KEY `idx_log_activity_events_entity` (`entity_type`,`entity_id`),
  KEY `idx_log_activity_events_action` (`action`),
  KEY `idx_log_activity_events_module` (`module`),
  KEY `idx_log_activity_events_performed_at` (`performed_at`),
  KEY `idx_log_activity_events_user_time` (`user_id`,`performed_at` DESC),
  KEY `idx_log_activity_events_entity_time` (`entity_type`,`entity_id`,`performed_at` DESC),
  CONSTRAINT `fk_log_activity_events_user_id` FOREIGN KEY (`user_id`) REFERENCES `m_users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_log_activity_events_action` CHECK ((`action` in (_utf8mb4'create',_utf8mb4'update',_utf8mb4'delete',_utf8mb4'approve',_utf8mb4'reject',_utf8mb4'cancel')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Activity logs - append-only log untuk user activities';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `log_login_events`
--

DROP TABLE IF EXISTS `log_login_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `log_login_events` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `failure_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logged_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  KEY `idx_log_login_events_user_id` (`user_id`),
  KEY `idx_log_login_events_username` (`username`),
  KEY `idx_log_login_events_status` (`status`),
  KEY `idx_log_login_events_logged_at` (`logged_at`),
  KEY `idx_log_login_events_user_time` (`user_id`,`logged_at` DESC),
  KEY `idx_log_login_events_status_time` (`status`,`logged_at` DESC),
  CONSTRAINT `fk_log_login_events_user_id` FOREIGN KEY (`user_id`) REFERENCES `m_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `chk_log_login_events_status` CHECK ((`status` in (_utf8mb4'success',_utf8mb4'failure',_utf8mb4'locked')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Login logs - append-only log untuk login attempts';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `m_areas`
--

DROP TABLE IF EXISTS `m_areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `m_areas` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_m_areas_branch_code` (`branch_id`,`code`),
  KEY `idx_m_areas_branch_id` (`branch_id`),
  KEY `idx_m_areas_code` (`code`),
  KEY `idx_m_areas_is_active` (`is_active`),
  CONSTRAINT `fk_m_areas_branch_id` FOREIGN KEY (`branch_id`) REFERENCES `m_branches` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Area master data - wilayah sebagai Single Source of Truth';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `m_branches`
--

DROP TABLE IF EXISTS `m_branches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `m_branches` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_m_branches_company_code` (`company_id`,`code`),
  KEY `idx_m_branches_company_id` (`company_id`),
  KEY `idx_m_branches_code` (`code`),
  KEY `idx_m_branches_is_active` (`is_active`),
  CONSTRAINT `fk_m_branches_company_id` FOREIGN KEY (`company_id`) REFERENCES `m_companies` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Branch master data - cabang sebagai Single Source of Truth';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `m_clients`
--

DROP TABLE IF EXISTS `m_clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `m_clients` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_person` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_m_clients_company_code` (`company_id`,`code`),
  KEY `idx_m_clients_company_id` (`company_id`),
  KEY `idx_m_clients_code` (`code`),
  KEY `idx_m_clients_is_active` (`is_active`),
  CONSTRAINT `fk_m_clients_company_id` FOREIGN KEY (`company_id`) REFERENCES `m_companies` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Client master data - klien sebagai Single Source of Truth';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `m_companies`
--

DROP TABLE IF EXISTS `m_companies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `m_companies` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_m_companies_code` (`code`),
  KEY `idx_m_companies_code` (`code`),
  KEY `idx_m_companies_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Company master data - menyimpan informasi perusahaan/organization';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `m_departments`
--

DROP TABLE IF EXISTS `m_departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `m_departments` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `division_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `parent_department_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_m_departments_division_code` (`division_id`,`code`),
  KEY `idx_m_departments_division_id` (`division_id`),
  KEY `idx_m_departments_code` (`code`),
  KEY `idx_m_departments_parent` (`parent_department_id`),
  KEY `idx_m_departments_is_active` (`is_active`),
  CONSTRAINT `fk_m_departments_division_id` FOREIGN KEY (`division_id`) REFERENCES `m_divisions` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_m_departments_parent_department_id` FOREIGN KEY (`parent_department_id`) REFERENCES `m_departments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Department master data - departemen dalam division hierarchy';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `m_divisions`
--

DROP TABLE IF EXISTS `m_divisions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `m_divisions` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `parent_division_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_m_divisions_company_code` (`company_id`,`code`),
  KEY `idx_m_divisions_company_id` (`company_id`),
  KEY `idx_m_divisions_code` (`code`),
  KEY `idx_m_divisions_parent` (`parent_division_id`),
  KEY `idx_m_divisions_is_active` (`is_active`),
  CONSTRAINT `fk_m_divisions_company_id` FOREIGN KEY (`company_id`) REFERENCES `m_companies` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_m_divisions_parent_division_id` FOREIGN KEY (`parent_division_id`) REFERENCES `m_divisions` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Division master data - divisi dalam company hierarchy';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `m_modules`
--

DROP TABLE IF EXISTS `m_modules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `m_modules` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID v7',
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Unique module code (e.g. CORE, HRIS, OSS, DEMO)',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Module display name',
  `sort_order` int NOT NULL DEFAULT '0' COMMENT 'Ordering of modules in UI/menu',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'UI icon class (e.g. ti ti-flask)',
  `color` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'UI color theme (primary, secondary, etc)',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT 'Module description / purpose',
  `is_active` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'Active status (1=active, 0=inactive)',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_m_modules_code` (`code`),
  KEY `idx_m_modules_is_active` (`is_active`),
  KEY `idx_m_modules_sort_order` (`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Module master data - logical grouping for menus, pages, and permissions';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `m_permissions`
--

DROP TABLE IF EXISTS `m_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `m_permissions` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `resource` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `module` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_m_permissions_code` (`code`),
  KEY `idx_m_permissions_code` (`code`),
  KEY `idx_m_permissions_resource` (`resource`),
  KEY `idx_m_permissions_module` (`module`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Permission master data - definisi permissions untuk RBAC';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `m_positions`
--

DROP TABLE IF EXISTS `m_positions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `m_positions` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `department_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_m_positions_department_code` (`department_id`,`code`),
  KEY `idx_m_positions_department_id` (`department_id`),
  KEY `idx_m_positions_code` (`code`),
  KEY `idx_m_positions_is_active` (`is_active`),
  CONSTRAINT `fk_m_positions_department_id` FOREIGN KEY (`department_id`) REFERENCES `m_departments` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Position master data - jabatan/position dalam department';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `m_roles`
--

DROP TABLE IF EXISTS `m_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `m_roles` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_system_role` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_m_roles_code` (`code`),
  KEY `idx_m_roles_code` (`code`),
  KEY `idx_m_roles_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Role master data - definisi roles untuk RBAC';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `m_scopes`
--

DROP TABLE IF EXISTS `m_scopes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `m_scopes` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID v7',
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Unique scope code (e.g. PERSONAL, TEAM, COMPANY, GLOBAL)',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Scope display name',
  `sort_order` int NOT NULL DEFAULT '0' COMMENT 'Ordering for UI or evaluation priority',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'UI icon class',
  `color` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'UI color theme',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT 'Scope behavior description',
  `is_active` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'Active status',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_m_scopes_code` (`code`),
  KEY `idx_m_scopes_is_active` (`is_active`),
  KEY `idx_m_scopes_sort_order` (`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Scope master data - defines data visibility boundaries for access control';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `m_users`
--

DROP TABLE IF EXISTS `m_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `m_users` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `last_login_at` datetime DEFAULT NULL COMMENT '(UTC)',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_m_users_username` (`username`),
  UNIQUE KEY `uk_m_users_email` (`email`),
  KEY `idx_m_users_username` (`username`),
  KEY `idx_m_users_email` (`email`),
  KEY `idx_m_users_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='User master data - menyimpan informasi user account untuk authentication';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `rel_menu_roles`
--

DROP TABLE IF EXISTS `rel_menu_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rel_menu_roles` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `menu_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_rel_menu_roles_menu_role` (`menu_id`,`role_id`),
  KEY `idx_rel_menu_roles_menu_id` (`menu_id`),
  KEY `idx_rel_menu_roles_role_id` (`role_id`),
  CONSTRAINT `fk_rel_menu_roles_menu_id` FOREIGN KEY (`menu_id`) REFERENCES `cfg_menus` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rel_menu_roles_role_id` FOREIGN KEY (`role_id`) REFERENCES `m_roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Junction table untuk relasi many-to-many antara menus dan roles';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `rel_role_permissions`
--

DROP TABLE IF EXISTS `rel_role_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rel_role_permissions` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `permission_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `granted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `granted_by` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_rel_role_permissions_role_permission` (`role_id`,`permission_id`),
  KEY `fk_rel_role_permissions_granted_by` (`granted_by`),
  KEY `idx_rel_role_permissions_role_id` (`role_id`),
  KEY `idx_rel_role_permissions_permission_id` (`permission_id`),
  CONSTRAINT `fk_rel_role_permissions_granted_by` FOREIGN KEY (`granted_by`) REFERENCES `m_users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_rel_role_permissions_permission_id` FOREIGN KEY (`permission_id`) REFERENCES `m_permissions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rel_role_permissions_role_id` FOREIGN KEY (`role_id`) REFERENCES `m_roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Junction table untuk relasi many-to-many antara roles dan permissions';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `rel_user_companies`
--

DROP TABLE IF EXISTS `rel_user_companies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rel_user_companies` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID v7',
  `user_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'FK to m_users.id',
  `company_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'FK to m_companies.id',
  `is_primary` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Primary company context',
  `is_active` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'Active relation',
  `joined_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `left_at` datetime DEFAULT NULL COMMENT '(UTC)',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_company_active` (`user_id`,`company_id`,`is_active`),
  KEY `idx_user` (`user_id`),
  KEY `idx_company` (`company_id`),
  CONSTRAINT `fk_rel_user_companies_company` FOREIGN KEY (`company_id`) REFERENCES `m_companies` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_rel_user_companies_user` FOREIGN KEY (`user_id`) REFERENCES `m_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `rel_user_roles`
--

DROP TABLE IF EXISTS `rel_user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rel_user_roles` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Company context for role assignment',
  `assigned_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `assigned_by` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime DEFAULT NULL COMMENT '(UTC)',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_role_company_active` (`user_id`,`role_id`,`company_id`,`is_active`),
  KEY `fk_rel_user_roles_assigned_by` (`assigned_by`),
  KEY `idx_rel_user_roles_user_id` (`user_id`),
  KEY `idx_rel_user_roles_role_id` (`role_id`),
  KEY `idx_rel_user_roles_is_active` (`is_active`),
  KEY `idx_rel_user_roles_user_active` (`user_id`,`is_active`),
  KEY `fk_rel_user_roles_company` (`company_id`),
  CONSTRAINT `fk_rel_user_roles_assigned_by` FOREIGN KEY (`assigned_by`) REFERENCES `m_users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_rel_user_roles_company` FOREIGN KEY (`company_id`) REFERENCES `m_companies` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_rel_user_roles_role_id` FOREIGN KEY (`role_id`) REFERENCES `m_roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rel_user_roles_user_id` FOREIGN KEY (`user_id`) REFERENCES `m_users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Junction table untuk relasi many-to-many antara users dan roles';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trans_account_invitations`
--

DROP TABLE IF EXISTS `trans_account_invitations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trans_account_invitations` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL COMMENT '(UTC)',
  `accepted_at` datetime DEFAULT NULL COMMENT '(UTC)',
  `revoked_at` datetime DEFAULT NULL COMMENT '(UTC)',
  `invited_by` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'admin user id',
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  KEY `idx_inv_user` (`user_id`),
  KEY `idx_inv_expires` (`expires_at`),
  CONSTRAINT `fk_inv_user` FOREIGN KEY (`user_id`) REFERENCES `m_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trans_email_verifications`
--

DROP TABLE IF EXISTS `trans_email_verifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trans_email_verifications` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL COMMENT '(UTC)',
  `verified_at` datetime DEFAULT NULL COMMENT '(UTC)',
  `revoked_at` datetime DEFAULT NULL COMMENT '(UTC)',
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  KEY `idx_trans_email_verifications_user_id` (`user_id`),
  KEY `idx_trans_email_verifications_expires_at` (`expires_at`),
  KEY `idx_trans_email_verifications_verified_at` (`verified_at`),
  KEY `idx_trans_email_verifications_revoked_at` (`revoked_at`),
  CONSTRAINT `fk_trans_email_verifications_user_id` FOREIGN KEY (`user_id`) REFERENCES `m_users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Email verification tokens - hashed token, expiry, verified/revoked timestamps';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trans_employee_base`
--

DROP TABLE IF EXISTS `trans_employee_base`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trans_employee_base` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `employee_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `area_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_trans_employee_base_employee_number` (`employee_number`),
  KEY `idx_trans_employee_base_user_id` (`user_id`),
  KEY `idx_trans_employee_base_employee_number` (`employee_number`),
  KEY `idx_trans_employee_base_company_id` (`company_id`),
  KEY `idx_trans_employee_base_branch_id` (`branch_id`),
  KEY `idx_trans_employee_base_area_id` (`area_id`),
  KEY `idx_trans_employee_base_is_active` (`is_active`),
  KEY `idx_trans_employee_base_company_active` (`company_id`,`is_active`),
  CONSTRAINT `fk_trans_employee_base_area_id` FOREIGN KEY (`area_id`) REFERENCES `m_areas` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_trans_employee_base_branch_id` FOREIGN KEY (`branch_id`) REFERENCES `m_branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_trans_employee_base_company_id` FOREIGN KEY (`company_id`) REFERENCES `m_companies` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_trans_employee_base_user_id` FOREIGN KEY (`user_id`) REFERENCES `m_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Employee base identity - minimal identity untuk referensi OSS/Clover tanpa depend ke HRIS';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trans_password_resets`
--

DROP TABLE IF EXISTS `trans_password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trans_password_resets` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL COMMENT '(UTC)',
  `used_at` datetime DEFAULT NULL COMMENT '(UTC)',
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_trans_password_resets_token_hash` (`token_hash`),
  KEY `idx_trans_password_resets_user_id` (`user_id`),
  KEY `idx_trans_password_resets_expires_at` (`expires_at`),
  KEY `idx_trans_password_resets_used_at` (`used_at`),
  KEY `idx_trans_password_resets_user_active` (`user_id`,`used_at`,`expires_at`),
  CONSTRAINT `fk_trans_password_resets_user_id` FOREIGN KEY (`user_id`) REFERENCES `m_users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Password reset tokens - one-time token for resetting password (store token hash only)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trans_phone_verifications`
--

DROP TABLE IF EXISTS `trans_phone_verifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trans_phone_verifications` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'uuid v7',
  `user_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'E.164 format, e.g. +628123456789',
  `otp_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'hashed OTP, never store plaintext',
  `expires_at` datetime NOT NULL COMMENT '(UTC)',
  `verified_at` datetime DEFAULT NULL COMMENT '(UTC)',
  `attempts` int NOT NULL DEFAULT '0' COMMENT 'number of verification attempts',
  `sent_at` datetime NOT NULL COMMENT '(UTC)',
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  KEY `idx_phone_verif_user` (`user_id`),
  KEY `idx_phone_verif_phone` (`phone`),
  KEY `idx_phone_verif_expires` (`expires_at`),
  KEY `idx_phone_verif_verified` (`verified_at`),
  CONSTRAINT `fk_phone_verif_user` FOREIGN KEY (`user_id`) REFERENCES `m_users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Phone verification via OTP (stateful, hashed OTP, UTC)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trans_reporting_lines`
--

DROP TABLE IF EXISTS `trans_reporting_lines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trans_reporting_lines` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supervisor_user_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subordinate_user_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `effective_from` date NOT NULL,
  `effective_to` date DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  KEY `idx_trans_reporting_lines_supervisor` (`supervisor_user_id`),
  KEY `idx_trans_reporting_lines_subordinate` (`subordinate_user_id`),
  KEY `idx_trans_reporting_lines_effective` (`effective_from`,`effective_to`),
  KEY `idx_trans_reporting_lines_is_active` (`is_active`),
  KEY `idx_trans_reporting_lines_subordinate_active` (`subordinate_user_id`,`is_active`,`effective_from`,`effective_to`),
  CONSTRAINT `fk_trans_reporting_lines_subordinate_user_id` FOREIGN KEY (`subordinate_user_id`) REFERENCES `m_users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_trans_reporting_lines_supervisor_user_id` FOREIGN KEY (`supervisor_user_id`) REFERENCES `m_users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_trans_reporting_lines_dates` CHECK (((`effective_to` is null) or (`effective_to` >= `effective_from`)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Reporting lines - supervisor-subordinate relationships dengan effective dates';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trans_user_credentials`
--

DROP TABLE IF EXISTS `trans_user_credentials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trans_user_credentials` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_changed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `must_change_password` tinyint(1) NOT NULL DEFAULT '0',
  `failed_login_attempts` int NOT NULL DEFAULT '0',
  `locked_until` datetime DEFAULT NULL COMMENT '(UTC)',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_trans_user_credentials_user_id` (`user_id`),
  KEY `idx_trans_user_credentials_user_id` (`user_id`),
  CONSTRAINT `fk_trans_user_credentials_user_id` FOREIGN KEY (`user_id`) REFERENCES `m_users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='User credentials - menyimpan password hash dan account lockout information';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trans_user_sessions`
--

DROP TABLE IF EXISTS `trans_user_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trans_user_sessions` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL COMMENT '(UTC)',
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(UTC)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_trans_user_sessions_token` (`session_token`),
  KEY `idx_trans_user_sessions_user_id` (`user_id`),
  KEY `idx_trans_user_sessions_token` (`session_token`),
  KEY `idx_trans_user_sessions_expires_at` (`expires_at`),
  CONSTRAINT `fk_trans_user_sessions_user_id` FOREIGN KEY (`user_id`) REFERENCES `m_users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='User sessions - menyimpan active user sessions untuk SSO';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'pimpin_core'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-01-08 16:39:00
