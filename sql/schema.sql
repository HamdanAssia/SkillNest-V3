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
    id INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(150) NOT NULL,
    description VARCHAR(255) NOT NULL,
    formateur VARCHAR(100) NOT NULL,
    niveau ENUM('debutant', 'intermediaire', 'avance') NOT NULL,
    langue ENUM('fr', 'ar', 'en') NOT NULL DEFAULT 'fr',
    duree_heures INT NOT NULL CHECK( duree_heures > 0),
    prix DECIMAL(8,2) NOT NULL DEFAULT 0 CHECK ( prix >= 0),
    note DECIMAL(2,1) NULL CHECK(note BETWEEN 0 AND 5),
    inscrits INT NOT NULL DEFAULT 0 CHECK ( inscrits >= 0),
    etat ENUM('publie', 'brouillon') NOT NULL DEFAULT 'brouillon',
    date_publication DATE NULL,
    category_id INT NOT NULL,

    

    FOREIGN KEY (category_id) REFERENCES categories(id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('apprenant', 'admin') NOT NULL DEFAULT 'apprenant',
    date_creation   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
    
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_user INT NOT NULL,
    id_courses INT NOT NULL,
    enroll_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    progression INT NOT NULL DEFAULT 0 CHECK ( progression BETWEEN 0 AND 100),
    UNIQUE (id_user, id_courses),

    FOREIGN KEY (id_user) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (id_courses) REFERENCES courses(id) ON DELETE RESTRICT
)
