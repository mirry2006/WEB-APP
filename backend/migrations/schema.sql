-- Database schema for GreenField Institute Student Registration System
-- ============================================================
--  GreenField Institute — Database Schema
--  Compatible with: MySQL 8.0+ / MariaDB 10.5+
-- ============================================================

CREATE DATABASE IF NOT EXISTS `greenfield institute` DEFAULT CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
USE `greenfield institute`;

-- ------------------------------------------------------------
--  COURSES
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS courses (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    code VARCHAR(50) NOT NULL UNIQUE,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    credits INT NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
--  STUDENTS
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS students (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    username VARCHAR(255) NOT NULL,
    name VARCHAR(255) DEFAULT NULL,
    registration_number VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(20) DEFAULT NULL,
    address TEXT DEFAULT NULL,
    date_of_birth DATE DEFAULT NULL,
    course_id INT UNSIGNED DEFAULT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_students_registration_number (registration_number),
    UNIQUE KEY uq_students_email (email),
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
--  STUDENT COURSE REGISTRATIONS
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS student_courses (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    student_id INT UNSIGNED NOT NULL,
    course_id INT UNSIGNED NOT NULL,
    registered_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_student_courses_student_course (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
--  ADMINS
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS admins (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_admins_username (username),
    UNIQUE KEY uq_admins_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
--  SEED DATA
-- ------------------------------------------------------------
INSERT IGNORE INTO admins (username, password, email) VALUES
('admin', '$2y$10$eSW89scFyhjHrhFFvq58Ae1zWGdUkrJg7zmQrAjUW3FF2rLX9j89a', 'admin@greenfield.edu');

INSERT IGNORE INTO students (username, name, registration_number, password, email, phone, address, date_of_birth, course_id) VALUES
('Brenda Atieno', 'Brenda Atieno', 'REG1001', '$2y$10$rZlxaRpbkzQZJyuwFEkU/.w1byZ5tgqSDDHEPElhch3KpeV/pCs/y', 'brenda@greenfield.edu', '', '', '2000-01-01', NULL),
('George Kmau', 'George Kmau', 'REG1002', '$2y$10$72eE5kW/Hu.vSxi62McqbuON5XTc2.VWtzN/tcQOOCZi24RQq0bF2', 'george@greenfield.edu', '', '', '2000-01-01', NULL),
('Test User', 'Test User', 'REG1003', '$2y$10$LDN53W0PnKlR/2yBhyMFSOM91qfpGl1yfu8ZKWxTsoQSqS6W0blGW', 'muthem116@gmail.com', '', '', '2000-01-01', NULL);

INSERT IGNORE INTO courses (id, code, title, description, credits) VALUES
(1, 'CS101', 'Introduction to Programming', 'Learn the fundamentals of programming and logic using PHP.', 3),
(2, 'WEB202', 'Web Development Fundamentals', 'Build websites with HTML, CSS, JavaScript and server-side PHP.', 4),
(3, 'DB303', 'Database Design', 'Design relational databases and interact with MySQL using PHP.', 3);
