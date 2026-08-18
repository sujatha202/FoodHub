<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Menu"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>FoodHub | Menu</title>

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
	gap: 35px;
}

nav ul li {
	cursor: pointer;
	transition: .3s;
}

nav ul li:hover {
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
	margin-bottom: 15px;
}

.hero p {
	font-size: 20px;
	color: #d1d5db;
}

/* ================= HEADING ================= */
.heading {
	text-align: center;
	margin: 45px 0;
	color: #1e293b;
	font-size: 34px;
}

/* ================= MENU ================= */
.container {
	width: 90%;
	margin: 40px auto;
	display: flex;
	flex-wrap: wrap;
	justify-content: center;
	gap: 25px;
}

.card {
	width: 280px;
	background: #fff;
	border-radius: 12px;
	overflow: hidden;
	box-shadow: 0 5px 15px rgba(0, 0, 0, .15);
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
}

.price {
	float: right;
	color: #ff9800;
	font-size: 22px;
	font-weight: bold;
}

.content p {
	margin-top: 15px;
	color: #555;
	line-height: 24px;
}

button {
	margin-top: 20px;
	width: 100%;
	padding: 12px;
	border: none;
	border-radius: 8px;
	background: #ff6b00;
	color: white;
	font-size: 16px;
	font-weight: bold;
	cursor: pointer;
	transition: .3s;
}

button:hover {
	background: #e65c00;
}

/* ================= FOOTER ================= */
footer {
	background: #1e293b;
	color: white;
	text-align: center;
	padding: 25px;
}

footer p {
	margin: 8px;
}
</style>

</head>

<body>

	<nav>

		<div class="logo">FoodHub</div>

		<ul>
			<li>🏠 Home</li>
			<li>🍽 Restaurants</li>
			<li>🛒 Cart</li>
			<li>👤 Profile</li>
		</ul>

	</nav>

	<section class="hero">

		<h1>Restaurant Menu</h1>

		<p>Choose your favourite dishes and order instantly.</p>


	</section>
	<h1 class="heading">Today's Special Menu</h1>

	<div class="container">

		<%
		List<Menu> allMenusByRestaurant = (List<Menu>) request.getAttribute("allMenusByRestaurant");

		for (Menu menu : allMenusByRestaurant) {
		%>

		<div class="card">

			<img src="<%=request.getContextPath()%>/<%=menu.getImagePath()%>"
				alt="<%=menu.getItemName()%>">

			<div class="content">
				<h2><%=menu.getItemName()%></h2>

				<p class="description">
					<%=menu.getDescription()%>
				</p>

				<span class="price"> ₹<%=menu.getPrice()%> –
				</span>
				<form action="cartServlet" method="post">

					<input type="hidden" name="menuId" value="<%=menu.getMenuId()%>">

					<input type="hidden" name="restaurantId"
						value="<%=menu.getRestaurantId()%>"> 
						<input type="hidden" name="qty" value="1"> 
						<input type="hidden" name="action" value="add">
					<button type="submit">Add to Cart</button>

				</form>
			</div>

		</div>

		<%
		}
		%>

	</div>


	<footer>

		<h2>FoodHub</h2>

		<p>Fresh Food • Fast Delivery • Happy Customers</p>

		<p>Email : support@foodhub.com</p>

		<p>Phone : +91 9876543210</p>

		<p>© 2026 FoodHub. All Rights Reserved.</p>

	</footer>
</body>
</html>