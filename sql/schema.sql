SET NAMES utf8mb4;

DROP DATABASE IF EXISTS skillnest;
CREATE DATABASE skillnest CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE skillnest;


--  category table

CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL,
    cree_le DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE courses (
    id_courses INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(100) NOT NULL,
    description VARCHAR(100) NOT NULL,
    formateur VARCHAR(20) NOT NULL,
    niveau ENUM('debutant', 'intermediaire', 'avance') NOT NULL,
    langue ENUM('fr', 'ar', 'en') NOT NULL DEFAULT 'fr',
    duree_heures INT NOT NULL CHECK( duree_heures > 0),
    prix DECIMAL(8,2) NOT NULL DEFAULT 0 CHECK ( prix >= 0),
    note DECIMAL(2,1) NULL CHECK(note BETWEEN 0 AND 5),
    students_count INT NOT NULL DEFAULT 0 CHECK ( students_count >= 0),
    etat ENUM('publie', 'brouillon') NOT NULL DEFAULT 'brouillon',
    date_publication DATE NULL,
    category_id INT NOT NULL,

    

    FOREIGN KEY (category_id) REFERENCES categories(id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

CREATE TABLE users (
    id_users INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('apprenant', 'admin') NOT NULL DEFAULT 'apprenant',
    date_creation   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
    
);

CREATE TABLE lessons (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    titre VARCHAR(100) not null,
    position INT NOT NULL CHECK (position > 0),
    duree_lesson INT NOT NULL CHECK( duree_lesson > 0),
    UNIQUE (course_id, position),

    FOREIGN KEY (course_id) REFERENCES courses(id_courses) ON DELETE cascade
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_user INT NOT NULL,
    id_courses INT NOT NULL,
    enroll_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    progression INT NOT NULL DEFAULT 0 CHECK ( progression BETWEEN 0 AND 100),
    UNIQUE (id_user, id_courses),

    FOREIGN KEY (id_user) REFERENCES users(id_users) ON DELETE CASCADE,
    FOREIGN KEY (id_courses) REFERENCES courses(id_courses) ON DELETE RESTRICT
)
