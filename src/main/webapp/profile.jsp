<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.tap.model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.html");
        return;
    }
%>

<!DOCTYPE html>


<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Profile | FoodHub</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            background: #f5f6f8;
            color: #333;
        }

        /* ================= NAVBAR ================= */

        .navbar {
            width: 100%;
            height: 70px;
            background: #ff5722;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 5%;
            box-shadow: 0 3px 10px rgba(0,0,0,0.15);
        }

        .logo {
            color: white;
            font-size: 27px;
            font-weight: bold;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 28px;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            font-size: 15px;
            font-weight: 500;
            transition: 0.3s;
        }

        .nav-links a:hover {
            color: #ffe0d4;
        }

        .active {
            font-weight: bold !important;
            border-bottom: 2px solid white;
            padding-bottom: 5px;
        }

        /* ================= HERO ================= */

        .profile-banner {
            width: 100%;
            background: linear-gradient(135deg, #ff5722, #ff7043);
            padding: 45px 6%;
            color: white;
        }

        .banner-content {
            max-width: 1200px;
            margin: auto;
        }

        .banner-content h1 {
            font-size: 38px;
            margin-bottom: 10px;
        }

        .banner-content p {
            font-size: 17px;
            opacity: 0.9;
        }

        /* ================= MAIN ================= */

        .main-container {
            width: 90%;
            max-width: 1200px;
            margin: 35px auto 50px;
        }

        .profile-layout {
            display: grid;
            grid-template-columns: 320px 1fr;
            gap: 30px;
        }

        /* ================= LEFT CARD ================= */

        .profile-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            text-align: center;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
            height: fit-content;
        }

        .profile-image {
            width: 135px;
            height: 135px;
            border-radius: 50%;
            overflow: hidden;
            margin: 0 auto 20px;
            border: 5px solid #ff5722;
            background: #eee;
        }

        .profile-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }

        .profile-card h2 {
            font-size: 25px;
            margin-bottom: 7px;
        }

        .role {
            color: #ff5722;
            font-weight: bold;
            margin-bottom: 25px;
        }

        .profile-menu {
            border-top: 1px solid #eee;
            padding-top: 20px;
        }

        .profile-menu a {
            display: block;
            text-decoration: none;
            color: #444;
            padding: 13px;
            border-radius: 8px;
            margin-bottom: 7px;
            text-align: left;
            transition: 0.3s;
        }

        .profile-menu a:hover,
        .profile-menu .selected {
            background: #fff1ec;
            color: #ff5722;
            font-weight: bold;
        }

        /* ================= RIGHT CONTENT ================= */

        .content-area {
            display: flex;
            flex-direction: column;
            gap: 25px;
        }

        /* Statistics */

        .stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 13px;
            box-shadow: 0 5px 18px rgba(0,0,0,0.07);
        }

        .stat-icon {
            font-size: 28px;
            margin-bottom: 12px;
        }

        .stat-card h3 {
            font-size: 27px;
            margin-bottom: 5px;
        }

        .stat-card p {
            color: #777;
            font-size: 14px;
        }

        /* Information */

        .info-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.07);
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .section-header h2 {
            font-size: 22px;
        }

        .edit-btn {
            background: #ff5722;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 7px;
            cursor: pointer;
            font-weight: bold;
        }

        .edit-btn:hover {
            background: #e64a19;
        }

        .details-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .detail {
            background: #f8f9fa;
            padding: 18px;
            border-radius: 9px;
            border-left: 4px solid #ff5722;
        }

        .detail label {
            display: block;
            color: #888;
            font-size: 13px;
            margin-bottom: 7px;
        }

        .detail p {
            font-size: 16px;
            font-weight: 600;
        }

        /* ================= ORDERS ================= */

        .order-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.07);
        }

        .order-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 0;
            border-bottom: 1px solid #eee;
        }

        .order-item:last-child {
            border-bottom: none;
        }

        .order-left {
            display: flex;
            align-items: center;
            gap: 18px;
        }

        .food-icon {
            width: 55px;
            height: 55px;
            border-radius: 10px;
            background: #fff1ec;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 27px;
        }

        .order-info h3 {
            font-size: 16px;
            margin-bottom: 5px;
        }

        .order-info p {
            color: #777;
            font-size: 13px;
            margin-bottom: 3px;
        }

        .order-right {
            text-align: right;
        }

        .price {
            font-weight: bold;
            font-size: 16px;
            margin-bottom: 7px;
        }

        .status {
            display: inline-block;
            background: #e8f7ed;
            color: #28a745;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .view-orders {
            display: block;
            text-align: center;
            margin-top: 20px;
            padding: 12px;
            border: 1px solid #ff5722;
            color: #ff5722;
            text-decoration: none;
            border-radius: 7px;
            font-weight: bold;
        }

        .view-orders:hover {
            background: #ff5722;
            color: white;
        }

        /* ================= FOOTER ================= */

        footer {
            width: 100%;
            background: #222;
            color: white;
            text-align: center;
            padding: 25px;
            margin-top: 20px;
        }

        footer p {
            font-size: 14px;
            color: #ddd;
        }

        /* ================= RESPONSIVE ================= */

        @media (max-width: 900px) {

            .profile-layout {
                grid-template-columns: 1fr;
            }

            .profile-card {
                width: 100%;
            }

            .stats {
                grid-template-columns: 1fr 1fr;
            }
        }

        @media (max-width: 650px) {

            .navbar {
                height: auto;
                padding: 18px 5%;
                flex-direction: column;
                gap: 15px;
            }

            .nav-links {
                gap: 15px;
                flex-wrap: wrap;
                justify-content: center;
            }

            .banner-content h1 {
                font-size: 30px;
            }

            .stats {
                grid-template-columns: 1fr;
            }

            .details-grid {
                grid-template-columns: 1fr;
            }

            .section-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .order-item {
                align-items: flex-start;
                gap: 15px;
            }

            .order-left {
                gap: 10px;
            }

            .order-right {
                text-align: left;
            }
        }

    </style>
</head>

<body>

    <!-- ================= NAVBAR ================= -->

    <nav class="navbar">

        <div class="logo">
            🍔 FoodHub
        </div>

        <div class="nav-links">

            <a href="index.html">🏠 Home</a>

            <a href="restaurant.html">🍽 Restaurants</a>

            <a href="cart.html">🛒 Cart</a>

            <a href="profile.html" class="active">👤 Profile</a>

            <a href="login.html">🔐 Logout</a>

        </div>

    </nav>


    <!-- ================= BANNER ================= -->

    <section class="profile-banner">

        <div class="banner-content">

            <h1>My Profile</h1>

            <p>
                Manage your account, personal information and orders
            </p>

        </div>

    </section>


    <!-- ================= MAIN ================= -->

    <main class="main-container">

        <div class="profile-layout">


            <!-- ================= LEFT PROFILE ================= -->

            <aside class="profile-card">

                
            

                <p class="role">
                    Customer
                </p>


                <div class="profile-menu">

                    <a href="profile.html" class="selected">
                        👤 My Profile
                    </a>

                    <a href="order.html">
                        📦 My Orders
                    </a>

                    <a href="cart.html">
                        🛒 My Cart
                    </a>

                    <a href="index.html">
                        🏠 Home
                    </a>

                    <a href="login.html">
                        🚪 Logout
                    </a>

                </div>

            </aside>


            <!-- ================= RIGHT CONTENT ================= -->

            <section class="content-area">


                <!-- STATISTICS -->

                <div class="stats">

                    <div class="stat-card">

                        <div class="stat-icon">
                            📦
                        </div>

                        <h3>25</h3>

                        <p>Total Orders</p>

                    </div>


                    <div class="stat-card">

                        <div class="stat-icon">
                            ❤️
                        </div>

                        <h3>12</h3>

                        <p>Favorite Items</p>

                    </div>


                    <div class="stat-card">

                        <div class="stat-icon">
                            ⭐
                        </div>

                        <h3>4.8</h3>

                        <p>Your Rating</p>

                    </div>

                </div>


                <!-- PERSONAL INFORMATION -->

                <div class="info-card">

                    <div class="section-header">

                        <h2>👤 Personal Information</h2>

                        <button class="edit-btn"
                                onclick="editProfile()">
                            ✏ Edit Profile
                        </button>

                    </div>


                    <div class="details-grid">

                        <div class="detail">

                            <label>Full Name</label>

                            <p><%= user.getUserName() %></p>

                        </div>


                        <div class="detail">

                            <label>Email Address</label>

                            <p><%= user.getEmail() %></p>

                        </div>


                        <div class="detail">

                            <label>Phone Number</label>

                            <p>+91 9876543210</p>

                        </div>


                        <div class="detail">

                            <label>Role</label>

                            <p><%= user.getRole() %></p>

                        </div>


                        <div class="detail">

                            <label>Address</label>

                            <p><%= user.getAddress() %></p>

                        </div>


                        <div class="detail">

                            <label>Member Since</label>

                            <p>July 2026</p>

                        </div>

                    </div>

                </div>


                <!-- RECENT ORDERS -->

                <div class="order-card">

                    <div class="section-header">

                        <h2>📦 Recent Orders</h2>

                    </div>


                    <!-- ORDER 1 -->

                    <div class="order-item">

                        <div class="order-left">

                            <div class="food-icon">
                                🍛
                            </div>

                            <div class="order-info">

                                <h3>Chicken Biryani</h3>

                                <p>Order #1001</p>

                                <p>18 August 2026</p>

                            </div>

                        </div>


                        <div class="order-right">

                            <div class="price">
                                ₹250
                            </div>

                            <span class="status">
                                Delivered
                            </span>

                        </div>

                    </div>


                    <!-- ORDER 2 -->

                    <div class="order-item">

                        <div class="order-left">

                            <div class="food-icon">
                                🍔
                            </div>

                            <div class="order-info">

                                <h3>Veg Burger</h3>

                                <p>Order #1002</p>

                                <p>17 August 2026</p>

                            </div>

                        </div>


                        <div class="order-right">

                            <div class="price">
                                ₹150
                            </div>

                            <span class="status">
                                Delivered
                            </span>

                        </div>

                    </div>


                    <!-- ORDER 3 -->

                    <div class="order-item">

                        <div class="order-left">

                            <div class="food-icon">
                                🍕
                            </div>

                            <div class="order-info">

                                <h3>Cheese Pizza</h3>

                                <p>Order #1003</p>

                                <p>15 August 2026</p>

                            </div>

                        </div>


                        <div class="order-right">

                            <div class="price">
                                ₹350
                            </div>

                            <span class="status">
                                Delivered
                            </span>

                        </div>

                    </div>


                    <a href="order.html" class="view-orders">
                        View All Orders →
                    </a>

                </div>

            </section>

        </div>

    </main>


    <!-- ================= FOOTER ================= -->

    <footer>

        <p>
            © 2026 FoodHub. All Rights Reserved.
        </p>

    </footer>


    <!-- ================= JAVASCRIPT ================= -->

    <script>

        function editProfile() {

            alert("Edit Profile feature will be connected to your User database.");

        }

    </script>

</body>
</html>