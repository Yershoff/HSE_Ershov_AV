-- MySQL dump 10.13  Distrib 8.0.43, for macOS 15 (arm64)
-- Host: localhost    Database: university_db
-- ------------------------------------------------------
-- Server version: 8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT = @@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS = @@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION = @@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE = @@TIME_ZONE */;
/*!40103 SET TIME_ZONE = '+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS = @@UNIQUE_CHECKS, UNIQUE_CHECKS = 0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS = @@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS = 0 */;
/*!40101 SET @OLD_SQL_MODE = @@SQL_MODE, SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES = @@SQL_NOTES, SQL_NOTES = 0 */;



-- ======================================================
-- Таблица: enrollments (Записи студентов на предметы)
-- ======================================================
DROP TABLE IF EXISTS `enrollments`;
/*!40101 SET @saved_cs_client = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

CREATE TABLE `enrollments` (
    `enrollment_id` INT          NOT NULL AUTO_INCREMENT,
    `student_id`    INT          NOT NULL,
    `subject_id`    INT          NOT NULL,
    `academic_year` VARCHAR(9)   NOT NULL,
    `semester`      INT          NOT NULL,
    `enrolled_date` DATE         DEFAULT NULL,
    
    PRIMARY KEY (`enrollment_id`),
    UNIQUE KEY `uk_enrollments` (`student_id`, `subject_id`, `academic_year`, `semester`),
    KEY `idx_enrollments_student` (`student_id`),
    KEY `idx_enrollments_subject` (`subject_id`),
    
    CONSTRAINT `enrollments_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE,
    CONSTRAINT `enrollments_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`) ON DELETE CASCADE,
    CONSTRAINT `enrollments_chk_1`  CHECK (`semester` IN (1, 2))
) 
ENGINE = InnoDB 
AUTO_INCREMENT = 22 
DEFAULT CHARSET = utf8mb4 
COLLATE = utf8mb4_0900_ai_ci;

/*!40101 SET character_set_client = @saved_cs_client */;



-- ======================================================
-- Таблица: grades (Оценки студентов)
-- ======================================================
DROP TABLE IF EXISTS `grades`;
/*!40101 SET @saved_cs_client = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

CREATE TABLE `grades` (
    `grade_id`      INT          NOT NULL AUTO_INCREMENT,
    `student_id`    INT          NOT NULL,
    `subject_id`    INT          NOT NULL,
    `teacher_id`    INT          NOT NULL,
    `grade`         INT          NOT NULL,
    `grade_date`    DATE         DEFAULT NULL,
    `academic_year` VARCHAR(9)   NOT NULL,
    `semester`      INT          NOT NULL,
    
    PRIMARY KEY (`grade_id`),
    KEY `idx_grades_student` (`student_id`),
    KEY `idx_grades_subject` (`subject_id`),
    KEY `idx_grades_teacher` (`teacher_id`),
    
    CONSTRAINT `grades_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE,
    CONSTRAINT `grades_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`) ON DELETE CASCADE,
    CONSTRAINT `grades_ibfk_3` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`teacher_id`) ON DELETE CASCADE,
    CONSTRAINT `grades_chk_1`   CHECK (`grade` BETWEEN 1 AND 5),
    CONSTRAINT `grades_chk_2`   CHECK (`semester` IN (1, 2))
) 
ENGINE = InnoDB 
AUTO_INCREMENT = 27 
DEFAULT CHARSET = utf8mb4 
COLLATE = utf8mb4_0900_ai_ci;

/*!40101 SET character_set_client = @saved_cs_client */;



-- ======================================================
-- Таблица: students (Студенты)
-- ======================================================
DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

CREATE TABLE `students` (
    `student_id`   INT          NOT NULL AUTO_INCREMENT,
    `full_name`    VARCHAR(255) NOT NULL,
    `birth_date`   DATE         NOT NULL,
    `email`        VARCHAR(50)  DEFAULT NULL,
    `phone`        VARCHAR(20)  NOT NULL,
    `group_number` VARCHAR(20)  DEFAULT NULL,
    
    PRIMARY KEY (`student_id`),
    KEY `idx_students_full_name` (`full_name`),
    KEY `idx_students_email` (`email`),
    
    CONSTRAINT `students_chk_1` CHECK (`email` LIKE '%@%' OR `email` IS NULL)
) 
ENGINE = InnoDB 
AUTO_INCREMENT = 9 
DEFAULT CHARSET = utf8mb4 
COLLATE = utf8mb4_0900_ai_ci;

/*!40101 SET character_set_client = @saved_cs_client */;



-- ======================================================
-- Таблица: subjects (Предметы)
-- ======================================================
DROP TABLE IF EXISTS `subjects`;
/*!40101 SET @saved_cs_client = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

CREATE TABLE `subjects` (
    `subject_id`   INT          NOT NULL AUTO_INCREMENT,
    `subject_name` VARCHAR(255) NOT NULL,
    `category`     VARCHAR(50)  NOT NULL,
    `description`  TEXT         DEFAULT NULL,
    `credits`      INT          DEFAULT NULL,
    
    PRIMARY KEY (`subject_id`),
    
    CONSTRAINT `subjects_chk_1` CHECK (`category` IN ('Математические', 'Гуманитарные', 'Естественные', 'Прочие'))
) 
ENGINE = InnoDB 
AUTO_INCREMENT = 7 
DEFAULT CHARSET = utf8mb4 
COLLATE = utf8mb4_0900_ai_ci;

/*!40101 SET character_set_client = @saved_cs_client */;



-- ======================================================
-- Таблица: teachers (Преподаватели)
-- ======================================================
DROP TABLE IF EXISTS `teachers`;
/*!40101 SET @saved_cs_client = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

CREATE TABLE `teachers` (
    `teacher_id`  INT          NOT NULL AUTO_INCREMENT,
    `full_name`   VARCHAR(255) NOT NULL,
    `birth_date`  DATE         NOT NULL,
    `email`       VARCHAR(50)  DEFAULT NULL,
    `phone`       VARCHAR(20)  NOT NULL,
    `department`  VARCHAR(100) NOT NULL,
    
    PRIMARY KEY (`teacher_id`),
    KEY `idx_teachers_full_name` (`full_name`),
    KEY `idx_teachers_email` (`email`),
    
    CONSTRAINT `teachers_chk_1` CHECK (`email` LIKE '%@%' OR `email` IS NULL)
) 
ENGINE = InnoDB 
AUTO_INCREMENT = 5 
DEFAULT CHARSET = utf8mb4 
COLLATE = utf8mb4_0900_ai_ci;

/*!40101 SET character_set_client = @saved_cs_client */;



-- ======================================================
-- Таблица: teaching_assignments (Назначения преподавателей)
-- ======================================================
DROP TABLE IF EXISTS `teaching_assignments`;
/*!40101 SET @saved_cs_client = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

CREATE TABLE `teaching_assignments` (
    `assignment_id` INT          NOT NULL AUTO_INCREMENT,
    `teacher_id`    INT          NOT NULL,
    `subject_id`    INT          NOT NULL,
    `academic_year` VARCHAR(9)   NOT NULL,
    `semester`      INT          NOT NULL,
    `assigned_date` DATE         DEFAULT NULL,
    
    PRIMARY KEY (`assignment_id`),
    UNIQUE KEY `uk_teaching` (`teacher_id`, `subject_id`, `academic_year`, `semester`),
    KEY `idx_teaching_assignments_teacher` (`teacher_id`),
    KEY `idx_teaching_assignments_subject` (`subject_id`),
    
    CONSTRAINT `teaching_assignments_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`teacher_id`) ON DELETE CASCADE,
    CONSTRAINT `teaching_assignments_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`) ON DELETE CASCADE,
    CONSTRAINT `teaching_assignments_chk_1` CHECK (`semester` IN (1, 2))
) 
ENGINE = InnoDB 
AUTO_INCREMENT = 15 
DEFAULT CHARSET = utf8mb4 
COLLATE = utf8mb4_0900_ai_ci;

/*!40101 SET character_set_client = @saved_cs_client */;



-- Восстановление настроек MySQL
/*!40103 SET TIME_ZONE = @OLD_TIME_ZONE */;
/*!40101 SET SQL_MODE = @OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS = @OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS = @OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT = @OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS = @OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION = @OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES = @OLD_SQL_NOTES */;
