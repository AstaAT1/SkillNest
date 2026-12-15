-- delete database -- we use IF EXISTS to check if this database already here or not , if not: dont give me error
DROP DATABASE IF EXISTS skillnest;
-- create database
CREATE DATABASE skillnest;
-- use database
USE skillnest;

    -- create table inside database 
-- create table categories
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT NULL,
    created_at DATE DEFAULT(CURRENT_DATE)
);

-- create table courses
CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    category_id INT NOT NULL,
    title VARCHAR(50) NOT NULL,
    description TEXT NULL,
    trainer VARCHAR(50) NOT NULL,
    level ENUM('debutant' , 'intermediaire' , 'avance') NOT NULL,
    language ENUM('fr','en','ar') NOT NULL DEFAULT('fr'),
    duration_hours INT NOT NULL CHECK(duration_hours > 0),
    price DECIMAL(8,2) NOT NULL CHECK(price >= 0) DEFAULT(0),
    rating DECIMAL(2,1) NULL CHECK(rating <= 5 AND rating >= 0),
    enrollments INT NOT NULL CHECK(enrollments >= 0) DEFAULT(0),
    status ENUM('draft' , 'published') NOT NULL DEFAULT('draft'),
    published_at DATE NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id) 
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
