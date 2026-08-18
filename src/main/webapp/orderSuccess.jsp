```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String customerName = (String) session.getAttribute("customerName");
    String paymentMode = (String) session.getAttribute("paymentMode");

    Double grandTotal = (Double) session.getAttribute("grandTotal");

    String orderId = (String) session.getAttribute("orderId");

    if (customerName == null) {
        customerName = "Customer";
    }

    if (paymentMode == null) {
        paymentMode = "Online Payment";
    }

    if (grandTotal == null) {
        grandTotal = 0.0;
    }

    if (orderId == null) {
        orderId = "FH" + System.currentTimeMillis();
    }
%>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>FoodHub | Order Confirmed</title>


    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, Helvetica, sans-serif;
        }


        body {

            min-height: 100vh;

            background:
                radial-gradient(
                    circle at 10% 20%,
                    rgba(255, 107, 0, 0.15),
                    transparent 30%
                ),

                radial-gradient(
                    circle at 90% 80%,
                    rgba(255, 107, 0, 0.12),
                    transparent 30%
                ),

                linear-gradient(
                    135deg,
                    #fff7ed,
                    #f8fafc
                );

            color: #333;
        }


        /* ================= NAVBAR ================= */

        .navbar {

            height: 70px;

            background: #1e293b;

            display: flex;

            align-items: center;

            justify-content: space-between;

            padding: 0 7%;
        }


        .logo {

            font-size: 28px;

            font-weight: bold;

            color: #ff6b00;
        }


        .logo span {

            color: white;
        }


        .nav-links {

            display: flex;

            gap: 30px;
        }


        .nav-links a {

            color: white;

            text-decoration: none;

            font-size: 15px;

            transition: 0.3s;
        }


        .nav-links a:hover {

            color: #ff6b00;
        }


        /* ================= MAIN ================= */

        .confirmation-container {

            width: 90%;

            max-width: 650px;

            margin: 60px auto;

            text-align: center;
        }


        /* ================= SUCCESS ICON ================= */

        .success-icon {

            width: 90px;

            height: 90px;

            margin: 0 auto 25px;

            border-radius: 50%;

            background: #22c55e;

            color: white;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 48px;

            font-weight: bold;

            box-shadow:
                0 10px 30px rgba(34, 197, 94, 0.25);

            animation: pop 0.6s ease;
        }


        @keyframes pop {

            0% {
                transform: scale(0);
            }

            70% {
                transform: scale(1.15);
            }

            100% {
                transform: scale(1);
            }
        }


        /* ================= CARD ================= */

        .confirmation-card {

            background: white;

            padding: 40px;

            border-radius: 18px;

            box-shadow:
                0 10px 35px rgba(0, 0, 0, 0.10);

            border: 1px solid
                rgba(255, 107, 0, 0.08);
        }


        .confirmation-card h1 {

            font-size: 30px;

            color: #1e293b;

            margin-bottom: 10px;
        }


        .confirmation-card .message {

            color: #777;

            font-size: 15px;

            line-height: 1.6;

            margin-bottom: 30px;
        }


        /* ================= ORDER DETAILS ================= */

        .order-details {

            background: #fff7ed;

            border: 1px solid #ffe0cc;

            border-radius: 12px;

            padding: 20px;

            text-align: left;

            margin-bottom: 25px;
        }


        .detail-row {

            display: flex;

            justify-content: space-between;

            padding: 12px 0;

            border-bottom: 1px solid #f0d9c8;

            font-size: 14px;
        }


        .detail-row:last-child {

            border-bottom: none;
        }


        .detail-label {

            color: #777;
        }


        .detail-value {

            font-weight: bold;

            color: #333;
        }


        .total-row .detail-value {

            color: #ff6b00;

            font-size: 18px;
        }


        /* ================= DELIVERY ================= */

        .delivery-box {

            background: #f0fdf4;

            border: 1px solid #bbf7d0;

            border-radius: 12px;

            padding: 18px;

            margin-bottom: 28px;

            color: #15803d;
        }


        .delivery-title {

            font-size: 14px;

            font-weight: bold;

            margin-bottom: 7px;
        }


        .delivery-time {

            font-size: 22px;

            font-weight: bold;
        }


        /* ================= BUTTONS ================= */

        .buttons {

            display: flex;

            gap: 12px;

            justify-content: center;
        }


        .btn {

            padding: 13px 25px;

            border-radius: 8px;

            text-decoration: none;

            font-size: 14px;

            font-weight: bold;

            transition: 0.3s;
        }


        .home-btn {

            background: #ff6b00;

            color: white;
        }


        .home-btn:hover {

            background: #e85d00;

            transform: translateY(-2px);
        }


        .orders-btn {

            background: white;

            color: #ff6b00;

            border: 1px solid #ff6b00;
        }


        .orders-btn:hover {

            background: #fff7ed;
        }


        /* ================= FOOTER TEXT ================= */

        .thank-you {

            margin-top: 25px;

            color: #888;

            font-size: 13px;
        }


        /* ================= MOBILE ================= */

        @media (max-width: 600px) {

            .navbar {

                padding: 0 20px;
            }


            .nav-links {

                display: none;
            }


            .confirmation-container {

                width: 94%;

                margin: 35px auto;
            }


            .confirmation-card {

                padding: 25px 20px;
            }


            .confirmation-card h1 {

                font-size: 25px;
            }


            .buttons {

                flex-direction: column;
            }


            .btn {

                width: 100%;
            }
        }

    </style>

</head>


<body>


<!-- ================= NAVBAR ================= -->

<nav class="navbar">

    <div class="logo">

        Food<span>Hub</span>

    </div>


    <div class="nav-links">

        <a href="home.jsp">
            Home
        </a>

        <a href="restaurant.jsp">
            Restaurants
        </a>

        <a href="cart.jsp">
            Cart
        </a>

        <a href="profile.jsp">
            Profile
        </a>

    </div>

</nav>


<!-- ================= CONFIRMATION ================= -->

<div class="confirmation-container">


    <div class="success-icon">

        ✓

    </div>


    <div class="confirmation-card">


        <h1>
            Order Confirmed!
        </h1>


        <p class="message">

            Thank you, <strong><%= customerName %></strong>!

            <br>

            Your order has been successfully placed
            and is being prepared.

        </p>


        <!-- ORDER DETAILS -->

        <div class="order-details">


            <div class="detail-row">

                <span class="detail-label">
                    Order ID
                </span>

                <span class="detail-value">
                    #<%= orderId %>
                </span>

            </div>


            <div class="detail-row">

                <span class="detail-label">
                    Customer
                </span>

                <span class="detail-value">
                    <%= customerName %>
                </span>

            </div>


            <div class="detail-row">

                <span class="detail-label">
                    Payment Method
                </span>

                <span class="detail-value">
                    <%= paymentMode %>
                </span>

            </div>


            <div class="detail-row total-row">

                <span class="detail-label">
                    Total Amount
                </span>

                <span class="detail-value">

                    &#8377;<%= String.format("%.2f", grandTotal) %>

                </span>

            </div>


        </div>


        <!-- DELIVERY -->

        <div class="delivery-box">

            <div class="delivery-title">

                Estimated Delivery

            </div>


            <div class="delivery-time">

                25–35 Minutes

            </div>

        </div>


        <!-- BUTTONS -->

        <div class="buttons">


            <a
                href="home.jsp"
                class="btn home-btn">

                Continue Shopping

            </a>


            <a
                href="profile.jsp"
                class="btn orders-btn">

                View My Orders

            </a>


        </div>


        <div class="thank-you">

            Thank you for choosing FoodHub.

        </div>


    </div>


</div>


</body>

</html>
```
