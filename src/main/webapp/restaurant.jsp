<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List,com.tap.model.Restaurant"%>


<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>🍟 Food Delivery Restaurants</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: Arial, Helvetica, sans-serif;
}

body {
	background: #f4f6f9;
}

/* ================= NAVBAR ================= */
nav {
	background: #1e293b;
	color: white;
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 18px 70px;
	position: sticky;
	top: 0;
}

.logo {
	font-size: 30px;
	font-weight: bold;
	color: #ff9800;
}

nav ul {
    list-style: none;
    display: flex;
    gap: 25px;
    margin: 0;
    padding: 0;
}

nav ul li a {
    text-decoration: none;
    color: white;
    font-size: 17px;
    font-weight: 500;
    transition: 0.3s;
}

nav ul li a:hover {
    color: #ff9800;
}

/* ================= HERO ================= */
.hero {
	background: linear-gradient(to right, #1e293b, #334155);
	color: white;
	text-align: center;
	padding: 70px 20px;
}

.hero h1 {
	font-size: 45px;
	margin-bottom: 20px;
}

.hero p {
	font-size: 20px;
	color: #d1d5db;
}

/* ================= HEADING ================= */
.heading {
	text-align: center;
	margin-top: 50px;
	font-size: 34px;
	color: #1e293b;
}

/* ================= RESTAURANTS ================= */
.container {
	width: 90%;
	margin: auto;
	display: flex;
	flex-wrap: wrap;
	justify-content: center;
	gap: 30px;
	padding: 50px 0;
}

.card {
	width: 360px;
	background: white;
	border-radius: 15px;
	overflow: hidden;
	box-shadow: 0px 6px 18px rgba(0, 0, 0, 0.15);
	transition: 0.4s;
}

.card:hover {
	transform: translateY(-10px);
}

.card img {
	width: 100%;
	height: 220px;
	object-fit: cover;
}

.content {
	padding: 20px;
}

.content h2 {
	color: #1e293b;
	margin-bottom: 12px;
}

.rating {
	display: inline-block;
	background: #16a34a;
	color: white;
	padding: 5px 12px;
	border-radius: 20px;
	font-size: 14px;
	margin-bottom: 10px;
}

.time {
	float: right;
	color: #ff9800;
	font-weight: bold;
}

.content h4 {
	margin-top: 15px;
	color: #475569;
}

.content p {
	margin-top: 10px;
	color: #555;
	line-height: 24px;
}

/* ================= FOOTER ================= */
.card-footer {
	margin-top: 15px;
}

.view-menu-btn {
	display: block;
	width: 100%;
	text-align: center;
	background: #ff6b00;
	color: white;
	padding: 10px;
	border-radius: 8px;
	text-decoration: none;
	font-weight: bold;
}

.view-menu-btn:hover {
	background: #e65c00;
}

footer {
	background: #1e293b;
	color: white;
	text-align: center;
	padding: 25px;
	margin-top: 50px;
}

footer p {
	margin: 8px;
}
</style>

</head>

<body>

	<!-- ================= NAVBAR ================= -->

	<nav>

		<div class="logo">FoodHub</div>

		<ul>

			<ul>
				<li><a href="index.html">🏠 Home</a></li>
				<li><a href="restaurants.html">🍽 Restaurants</a></li>
				<li><a href="cart.html">🛒 Cart</a></li>
				<li><a href="login.html">🔐 Sign In</a></li>
				<li><a href="register.html">📝 Sign Up</a></li>
				<li><a href="profile.html">👤 Profile</a></li>
			</ul>
		</ul>

	</nav>

	<!-- ================= HERO ================= -->

	<section class="hero">

		<h1>Delicious Food Delivered Fast</h1>

		<p>Discover your favourite restaurants and enjoy fresh meals at
			your doorstep.</p>

	</section>

	<h1 class="heading">Popular Restaurants</h1>





	<!-- ================= RESTAURANTS ================= -->
	<div class="container">

		<%
		List<Restaurant> allRestaurants = (List<Restaurant>) request.getAttribute("allRestaurants");
		for (Restaurant restaurant : allRestaurants) {
		%>
		<div class="card">

			<img
				src="<%=request.getContextPath() + "/" + restaurant.getImagePath()%>"
				alt="<%=restaurant.getName()%>">

			<div class="content">

				<h2>
					🥘<%=restaurant.getName()%></h2>

				<span class="rating">⭐ <%=restaurant.getRating()%></span> <span
					class="time"><%=restaurant.getDeliveryTime()%> mins</span>

				<h4>Cuisine</h4>
				<p>
					🍜<%=restaurant.getCuisineType()%></p>

				<h4>Address</h4>
				<p>
					📍<%=restaurant.getAddress()%></p>

				<h4>Description</h4>
				<p>Enjoy freshly baked cheesy pizzas with premium toppings and
					delicious garlic bread.</p>

				<!-- ADD THIS HERE -->
				<div class="card-footer">
					<a href="menu?restaurantId=<%=restaurant.getRestaurantId()%>"
						class="view-menu-btn"> View Menu </a>
				</div>

			</div>

		</div>

		<%
		}
		%>



	</div>

	</div>

	<!-- ================= FOOTER ================= -->

	<footer>

		<h2>FoodHub</h2>

		<p>Fresh Food • Fast Delivery • Happy Customers</p>

		<p>Email : support@foodhub.com</p>

		<p>Phone : +91 9876543210</p>

		<p>© 2026 FoodHub. All Rights Reserved.</p>

	</footer>

</body>
</html>