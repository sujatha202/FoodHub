# 🍔 FoodHub - Java Full Stack Food Delivery Application

FoodHub is a Java Full Stack Food Delivery Web Application that allows users to browse restaurants, view menus, add food items to a cart, place orders, and view order confirmation.

## 🚀 Project Overview

FoodHub provides a simple and user-friendly food ordering experience.

Users can:

- Register and create an account
- Login securely
- Browse restaurants
- View restaurant menus
- Add food items to the cart
- Increase or decrease item quantities
- Remove items from the cart
- Proceed to checkout
- Enter delivery details
- Select payment mode
- Place an order
- View order confirmation
- View profile information

## 🛠️ Technologies Used

### Frontend

- HTML5
- CSS3
- JavaScript
- JSP

### Backend

- Java
- Servlets
- JDBC
- DAO Design Pattern

### Database

- MySQL

### Libraries & Tools

- MySQL Connector/J
- jBCrypt
- Eclipse IDE
- Apache Tomcat
- Git
- GitHub

## ✨ Key Features

### 👤 User Management

- User Registration
- User Login
- User Profile
- Password encryption using BCrypt

### 🍽️ Restaurant Management

- Restaurant listing
- Restaurant details
- Restaurant ratings
- Cuisine information
- Menu display

### 🛒 Shopping Cart

- Add food items
- Increase quantity
- Decrease quantity
- Remove items
- Dynamic total calculation

### 💳 Checkout

- Customer name
- Phone number
- Delivery address
- Payment mode selection
- Order total
- Delivery charges
- GST calculation

### 📦 Order Management

- Place orders
- Store order details
- Store order items
- Order status
- Order confirmation page

## 🏗️ Project Architecture

The project follows the MVC and DAO-based architecture.

```text
FoodHub
│
├── src
│   └── main
│       ├── java
│       │   └── com.tap
│       │       ├── DAO
│       │       ├── DAOImpl
│       │       ├── model
│       │       ├── servlet
│       │       └── utility
│       │
│       └── webapp
│           ├── images
│           ├── WEB-INF
│           ├── cart.jsp
│           ├── checkout.jsp
│           ├── menu.jsp
│           ├── orderSuccess.jsp
│           ├── profile.jsp
│           └── restaurant.jsp
│
├── .gitignore
└── README.md
