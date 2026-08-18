<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Cart"%>
<%@ page import="com.tap.model.CartItem"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodHub Cart</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: Arial, sans-serif;
}

body {
	background: #f5f5f5;
}

/* Navbar */
.navbar {
	background: #fc8019;
	color: #fff;
	height: 70px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 0 60px;
}

.logo {
	font-size: 30px;
	font-weight: bold;
}

.navbar ul {
	display: flex;
	list-style: none;
}

.navbar ul li {
	margin-left: 30px;
}

.navbar ul li a {
	color: white;
	text-decoration: none;
	font-weight: bold;
}

/* Cart */
.container {
	width: 85%;
	margin: 40px auto;
}

.cart-box {
	background: white;
	border-radius: 12px;
	box-shadow: 0 5px 15px rgba(0, 0, 0, .15);
	padding: 25px;
}

.cart-title {
	font-size: 35px;
	color: #fc8019;
	margin-bottom: 20px;
}

.cart-header {
	display: grid;
	grid-template-columns: 3fr 1fr 1fr 2fr 1fr;
	background: #fc8019;
	color: white;
	padding: 15px;
	border-radius: 8px;
	font-weight: bold;
}

.cart-item {
	display: grid;
	grid-template-columns: 3fr 1fr 1fr 2fr 1fr;
	padding: 20px;
	border-bottom: 1px solid #ddd;
	align-items: center;
}

.item-name {
	font-size: 18px;
	font-weight: bold;
}

.price {
	color: #ff5722;
	font-weight: bold;
}

.total {
	color: green;
	font-weight: bold;
}

.quantity-box {
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 10px;
}

.quantity-box button {
	width: 35px;
	height: 35px;
	border: none;
	border-radius: 50%;
	background: #fc8019;
	color: white;
	font-size: 20px;
	cursor: pointer;
}

.quantity {
	font-size: 18px;
	font-weight: bold;
}

.remove {
	background: red;
	color: white;
	border: none;
	padding: 10px 15px;
	border-radius: 5px;
	cursor: pointer;
}

.grand-total {
	text-align: right;
	margin-top: 25px;
	font-size: 28px;
	color: #e53935;
	font-weight: bold;
}

.bottom-buttons {
	display: flex;
	justify-content: space-between;
	margin-top: 30px;
}

.btn {
	padding: 15px 35px;
	border-radius: 30px;
	color: white;
	text-decoration: none;
	font-weight: bold;
}

.add {
	background: #ff5722;
}

.checkout {
	background: #2e7d32;
}

/* Empty Cart */
.cart-empty {
	display: none;
	text-align: center;
	background: white;
	padding: 80px;
	border-radius: 12px;
	box-shadow: 0 5px 15px rgba(0, 0, 0, .15);
}

.cart-empty h1 {
	color: #fc8019;
	font-size: 40px;
}

.cart-empty p {
	margin: 20px 0;
	font-size: 20px;
}

.cart-empty a {
	text-decoration: none;
	background: #fc8019;
	color: white;
	padding: 15px 30px;
	border-radius: 30px;
}
</style>

</head>

<body>

	<div class="navbar">

		<div class="logo">FoodHub</div>

		<ul>
			<li><a href="restaurant">Home</a></li>
			<li><a href="#">Cart</a></li>
			<li><a href="#">Orders</a></li>
			<li><a href="#">Profile</a></li>
		</ul>

	</div>

	<div class="container">

		<div class="cart-box">

			<h1 class="cart-title">Your Cart</h1>
			<p>Review your selected food items</p>

			<%
			
			Cart cart = (Cart) session.getAttribute("cart");
			Integer restaurantId = (Integer) session.getAttribute("restaurantId");

			double grandTotal = 0;
			if (cart != null && !cart.getItems().isEmpty()) {
			%>

			<div class="cart-header">

				<div>Item</div>
				<div>Price</div>
				<div>Total</div>
				<div>Quantity</div>
				<div>Action</div>

			</div>
			<%
			for (CartItem item : cart.getItems().values()) {
			    grandTotal += item.getTotalPrice();
			%>

			<div class="cart-item">

				<div class="item-name"><%=item.getName()%></div>

				<div class="price">
					₹<%=item.getPrice()%></div>

				<div class="total">
					₹<%=item.getTotalPrice()%></div>


				<div class="quantity-box">
                      
					<form action="cartServlet" method="post">
						<input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
						<input type="hidden" name="restaurantId"
							value="<%=item.getRestaurantId()%>"> <input
							type="hidden" name="action" value="update"> <input
							type="hidden" name="quantity" value="<%=item.getQty()-1%>">
						<button class="quantity-btn" type="submit">-</button>

					</form>

					<div class="quantity"><%=item.getQty()%></div>
					<form action="cartServlet" method="post">
						<input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
						<input type="hidden" name="restaurantId"
							value="<%=item.getRestaurantId()%>"> <input
							type="hidden" name="action" value="update"> <input
							type="hidden" name="quantity" value="<%=item.getQty()+1%>">
						<button class="quantity-btn" type="submit">+</button>

					</form>



				</div>

				<div>
					<form action="cartServlet" method="post">
						<input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
						<input type="hidden" name="restaurantId"
							value="<%=item.getRestaurantId()%>"> <input
							type="hidden" name="action" value="delete">
						<button class="remove-btn" type="submit">Remove</button>

					</form>


				</div>

			</div>
			<%
			}
			}
			%>

			<div class="cart-summary">
				<div class="total-text">Grand Total</div>
				<div class="total-price">
					₹<%=grandTotal%></div>
			</div>
			<div
				style="display: flex; justify-content: space-between; align-items: center; margin-top: 20px; padding: 10px 0;">

				<!-- Left Button -->
				<a
					style="padding: 12px 25px; border-radius: 8px; text-decoration: none; font-weight: bold; font-size: 16px; background-color: #6c757d; color: white;"
					href="menu?restaurantId=<%=restaurantId%>"> Add More Items </a>

				<!-- Right Button -->
				<a
					style="padding: 12px 25px; border-radius: 8px; text-decoration: none; font-weight: bold; font-size: 16px; background-color: #28a745; color: white;"
					href="checkout.jsp"> Proceed to Checkout </a>

			</div>


		</div>
	



		<div class="cart-empty">

			<h1>🛒 Your Cart is Empty</h1>

			<p>Please add some food items from the menu.</p>

			<a href="checkout-btn" href="restaurant"> Browse Restaurants </a>

		</div>


	</div>

</body>
</html>