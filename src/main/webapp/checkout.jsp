<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>FoodHub | Checkout</title>

</head>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: Arial, Helvetica, sans-serif;
}

body {
    margin: 0;
    min-height: 100vh;

    background:
        radial-gradient(circle at 10% 20%, rgba(255, 107, 0, 0.20), transparent 30%),
        radial-gradient(circle at 90% 80%, rgba(255, 107, 0, 0.16), transparent 30%),
        linear-gradient(135deg, #fff7ed, #f8fafc);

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

/* ================= HEADER ================= */
.page-header {
	text-align: center;
	padding: 35px 20px 20px;
}

.page-header h1 {
	font-size: 32px;
	color: #1e293b;
	margin-bottom: 8px;
}

.page-header p {
	color: #777;
}

/* ================= MAIN ================= */
.checkout-container {
	width: 90%;
	max-width: 1200px;
	margin: 20px auto 50px;
	display: grid;
	grid-template-columns: 1.6fr 1fr;
	gap: 30px;
}

/* ================= CARD ================= */
.card {
    background: #ffffff;
    border-radius: 16px;
    padding: 28px;

    box-shadow:
        0 10px 30px rgba(0, 0, 0, 0.10);

    border: 1px solid rgba(255, 107, 0, 0.08);
}

.card-title {
	font-size: 22px;
	font-weight: bold;
	color: #1e293b;
	margin-bottom: 25px;
}

.card-title span {
	color: #ff6b00;
}

/* ================= FORM ================= */
.input-group {
	margin-bottom: 20px;
}

.input-group label {
	display: block;
	margin-bottom: 8px;
	font-size: 14px;
	font-weight: bold;
	color: #444;
}

.required {
	color: red;
}

.input-group input, .input-group textarea, .input-group select {
	width: 100%;
	padding: 13px 14px;
	border: 1px solid #ddd;
	border-radius: 8px;
	font-size: 15px;
	outline: none;
	transition: 0.3s;
}

.input-group input:focus, .input-group textarea:focus, .input-group select:focus
	{
	border-color: #ff6b00;
	box-shadow: 0 0 0 3px rgba(255, 107, 0, 0.1);
}

.input-group textarea {
	height: 110px;
	resize: vertical;
}

/* ================= PAYMENT INFO ================= */
.payment-info {
	background: #fff7f1;
	border: 1px solid #ffe0cc;
	border-radius: 8px;
	padding: 13px;
	margin-bottom: 20px;
	font-size: 13px;
	color: #777;
}

/* ================= BUTTON ================= */
.place-btn {
	width: 100%;
	padding: 15px;
	border: none;
	border-radius: 8px;
	background: #ff6b00;
	color: white;
	font-size: 17px;
	font-weight: bold;
	cursor: pointer;
	transition: 0.3s;
}

.place-btn:hover {
	background: #e85d00;
	transform: translateY(-2px);
}

/* ================= CART ITEM ================= */
.cart-item {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 15px 0;
	border-bottom: 1px solid #eee;
}

.item-name {
	font-size: 16px;
	font-weight: bold;
	margin-bottom: 5px;
}

.item-quantity {
	color: #777;
	font-size: 13px;
}

.item-price {
	font-weight: bold;
}

/* ================= BILL ================= */
.bill {
	margin-top: 20px;
}

.bill-row {
	display: flex;
	justify-content: space-between;
	margin-bottom: 14px;
	color: #555;
	font-size: 14px;
}

.grand-total {
	display: flex;
	justify-content: space-between;
	border-top: 1px solid #ddd;
	padding-top: 18px;
	margin-top: 18px;
	font-size: 20px;
	font-weight: bold;
	color: #ff6b00;
}

/* ================= DELIVERY ================= */
.delivery-box {
	margin-top: 22px;
	padding: 15px;
	text-align: center;
	border-radius: 8px;
	background: #f1fff5;
	border: 1px solid #c9f0d4;
	color: #198754;
	font-weight: bold;
	font-size: 14px;
}

/* ================= BACK BUTTON ================= */
.back-cart {
	display: block;
	text-align: center;
	margin-top: 18px;
	color: #ff6b00;
	text-decoration: none;
	font-weight: bold;
}

.back-cart:hover {
	text-decoration: underline;
}

/* ================= RESPONSIVE ================= */
@media ( max-width : 850px) {
	.checkout-container {
		grid-template-columns: 1fr;
	}
	.nav-links {
		gap: 15px;
	}
}

@media ( max-width : 600px) {
	.navbar {
		padding: 0 20px;
	}
	.nav-links {
		display: none;
	}
	.checkout-container {
		width: 94%;
	}
	.card {
		padding: 20px;
	}
	.page-header h1 {
		font-size: 27px;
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

			<a href="home.html">Home</a> <a href="restaurant.html">Restaurants</a>

			<a href="cart.html">Cart</a> <a href="profile.html">Profile</a>

		</div>

	</nav>


	<!-- ================= PAGE HEADER ================= -->

	<section class="page-header">

		<h1>Checkout</h1>

		<p>Complete your delivery details and place your order</p>

	</section>


	<!-- ================= CHECKOUT ================= -->

	<div class="checkout-container">


		<!-- ================= LEFT ================= -->

		<div class="card">

			<div class="card-title">

				<span>📍</span> Delivery Information

			</div>


			<form id="checkoutForm">


				<!-- NAME -->

				<div class="input-group">

					<label> Full Name <span class="required">*</span>
					</label> <input type="text" id="fullName"
						placeholder="Enter your full name" required>

				</div>


				<!-- PHONE -->

				<div class="input-group">

					<label> Phone Number <span class="required">*</span>
					</label> <input type="tel" id="phone"
						placeholder="Enter 10-digit mobile number" maxlength="10"
						pattern="[0-9]{10}" required>

				</div>


				<!-- ADDRESS -->

				<div class="input-group">

					<label> Delivery Address <span class="required">*</span>
					</label>

					<textarea id="address"
						placeholder="House No, Street, Area, City, State, PIN Code"
						required></textarea>

				</div>


				<!-- PAYMENT -->

				<div class="input-group">

					<label> Payment Method <span class="required">*</span>
					</label> <select id="paymentMode" required>

						<option value="">Select Payment Method</option>

						<option value="UPI">UPI</option>

						<option value="COD">Cash on Delivery</option>

						<option value="Debit Card">Debit Card</option>

						<option value="Credit Card">Credit Card</option>

						<option value="Net Banking">Net Banking</option>

					</select>

				</div>


				<div class="payment-info">🔒 Your payment information is
					secure. We never store your card details.</div>


				<!-- PLACE ORDER -->

				<button type="submit" class="place-btn">🛍️ Place Order</button>


			</form>

		</div>


		<!-- ================= RIGHT ================= -->

		<div class="card">


			<div class="card-title">

				<span>🛒</span> Order Summary

			</div>


			<!-- ITEM 1 -->

			<div class="cart-item">

				<div>

					<div class="item-name">Chicken Biryani</div>

					<div class="item-quantity">Quantity: 2</div>

				</div>

				<div class="item-price">₹360</div>

			</div>


			<!-- ITEM 2 -->

			<div class="cart-item">

				<div>

					<div class="item-name">Chicken 65</div>

					<div class="item-quantity">Quantity: 1</div>

				</div>

				<div class="item-price">₹180</div>

			</div>


			<!-- ITEM 3 -->

			<div class="cart-item">

				<div>

					<div class="item-name">Butter Naan</div>

					<div class="item-quantity">Quantity: 2</div>

				</div>

				<div class="item-price">₹100</div>

			</div>


			<!-- BILL -->

			<div class="bill">


				<div class="bill-row">

					<span>Item Total</span> <span>₹640</span>

				</div>


				<div class="bill-row">

					<span>Delivery Charges</span> <span>₹30</span>

				</div>


				<div class="bill-row">

					<span>GST (5%)</span> <span>₹32</span>

				</div>


				<div class="grand-total">

					<span>Grand Total</span> <span>₹702</span>

				</div>


			</div>


			<!-- DELIVERY -->

			<div class="delivery-box">🚚 Estimated Delivery: 25–35 Minutes

			</div>


			<a href="cart.html" class="back-cart"> ← Back to Cart </a>


		</div>


	</div>


	<script>

    document
        .getElementById("checkoutForm")
        .addEventListener("submit", function(event) {

            event.preventDefault();

            const name =
                document.getElementById("fullName").value;

            const phone =
                document.getElementById("phone").value;

            const address =
                document.getElementById("address").value;

            const payment =
                document.getElementById("paymentMode").value;


            if (phone.length !== 10) {

                alert("Please enter a valid 10-digit phone number.");

                return;

            }


         
            // Later you can replace this with:
            window.location.href = "OrderSuccess.html";

        });

</script>


</body>

</html>
```
