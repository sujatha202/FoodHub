CREATE DATABASE IF NOT EXISTS tap_project;
USE tap_project;

CREATE TABLE IF NOT EXISTS user (
    userId INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    address TEXT,
    role VARCHAR(50),
    lastLoginTime DATETIME,
    createDate DATETIME
);

CREATE TABLE IF NOT EXISTS restaurant (
    restaurantId INT PRIMARY KEY,
    name VARCHAR(100),
    cuisineType VARCHAR(100),
    deliveryTime INT,
    address TEXT,
    adminUserId INT,
    rating DOUBLE,
    isActive BOOLEAN,
    imagePath VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS menu (
    menuId INT AUTO_INCREMENT PRIMARY KEY,
    restaurantId INT,
    itemName VARCHAR(100),
    description TEXT,
    price DOUBLE,
    isAvailable BOOLEAN,
    category VARCHAR(100),
    createdAt DATETIME,
    updatedAt DATETIME,
    deletedAt DATETIME,
    imagePath VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS ordertable (
    orderId INT AUTO_INCREMENT PRIMARY KEY,
    userId INT,
    restaurantId INT,
    totalAmount DOUBLE,
    status VARCHAR(50),
    paymentMode VARCHAR(50),
    createdAt DATETIME,
    updatedAt DATETIME
);

CREATE TABLE IF NOT EXISTS orders (
    orderId INT AUTO_INCREMENT PRIMARY KEY,
    userId INT,
    restaurantId INT,
    deliveryAddress TEXT,
    phoneNumber VARCHAR(20),
    paymentMode VARCHAR(50),
    totalAmount DOUBLE,
    status VARCHAR(50),
    orderDate DATETIME
);
