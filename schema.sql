-- ===================================================
-- MySQL Database Setup Script for Todo Application
-- Database Name: todo
-- Tables: category (categories) & todo (todos)
-- ===================================================

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS `todo` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `todo`;

-- 2. Table: category (เก็บค่าหมวดหมู่)
CREATE TABLE IF NOT EXISTS `categories` (
    `id` BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL COMMENT 'ชื่อหมวดหมู่',
    `description` TEXT NULL COMMENT 'รายละเอียดหมวดหมู่',
    `color` VARCHAR(7) NULL DEFAULT '#3B82F6' COMMENT 'สีของหมวดหมู่ (HEX)',
    `created_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Table: todo (เก็บสิ่งที่ต้องทำ)
CREATE TABLE IF NOT EXISTS `todos` (
    `id` BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `category_id` BIGINT UNSIGNED NULL COMMENT 'FK อ้างอิง categories.id',
    `title` VARCHAR(255) NOT NULL COMMENT 'หัวข้อสิ่งที่ต้องทำ',
    `description` TEXT NULL COMMENT 'รายละเอียดเพิ่มเติม',
    `is_completed` TINYINT(1) NOT NULL DEFAULT 0 COMMENT 'สถานะทำเสร็จหรือยัง (0=ยังไม่เสร็จ, 1=เสร็จแล้ว)',
    `due_date` DATETIME NULL COMMENT 'วันเวลาที่กำหนดส่ง',
    `created_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT `fk_todos_category` FOREIGN KEY (`category_id`) REFERENCES `categories`(`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Sample Data (ข้อมูลตัวอย่าง)
INSERT INTO `categories` (`name`, `description`, `color`) VALUES
('ทั่วไป', 'หมวดหมู่ทั่วไปสำหรับงานประจำวัน', '#6B7280'),
('งาน', 'งานที่เกี่ยวข้องกับบริษัทหรือโปรเจกต์', '#EF4444'),
('ส่วนตัว', 'เรื่องส่วนตัวและการเรียนรู้', '#10B981');

INSERT INTO `todos` (`category_id`, `title`, `description`, `is_completed`, `due_date`) VALUES
(1, 'ซื้อของเข้าบ้าน', 'ซื้อนม ไข่ไก่ และขนมปัง', 0, NOW() + INTERVAL 1 DAY),
(2, 'ประชุมทีมประจำสัปดาห์', 'เตรียมสไลด์นำเสนอความก้าวหน้าโปรเจกต์', 0, NOW() + INTERVAL 2 DAY),
(3, 'ออกกำลังกาย 30 นาที', 'วิ่งเหยาะๆ ที่สวนสาธารณะ', 1, NOW());
