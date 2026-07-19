CREATE DATABASE ecommerce_db;
USE ecommerce_db;

CREATE TABLE users (
 user_id INT PRIMARY KEY AUTO_INCREMENT,
 user_name VARCHAR(100),
 email VARCHAR(100) UNIQUE
);

describe users;