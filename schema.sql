-- delete database 
DROP DATABASE IF EXISTS skillnest;
-- create database
CREATE DATABASE skillnest;
-- use database
USE skillnest;

-- create table inside database
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT NULL,
    created_at DATE DEFAULT(CURRENT_DATE)
);