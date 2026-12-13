<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.foody.model.Cart,com.foody.model.CartItem"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Order Successful - OotaReady</title>
<link rel="stylesheet"
	href="<%= request.getContextPath() %>/ordersuccess.css?v=10">
</head>

<body>

	<!-- NAVBAR -->
	<header class="navbar">
		<div class="logo">OotaReady</div>
		<nav>
			<a href="callHome">Home</a> <a href="callHome#restaurants">Restaurants</a>
			<a href="cart.jsp">Cart</a> <a href="callProfile">Profile</a>
		</nav>
	</header>

	<!-- SUCCESS CONTENT -->
	<main class="success-container">

		<section class="success-card">


			<!-- SUCCESS ANIMATION -->
			<div id="orderRiderFrame" class="success-icon">

				<video id="orderRiderVideo" autoplay muted loop playsinline
					preload="auto">

					<source
						src="<%= request.getContextPath() %>/videos/order-success-rider.mp4"
						type="video/mp4">

				</video>

			</div>



			<h1>Order Placed Successfully!</h1>

			<p class="success-message">Thank you for ordering with OotaReady.
				Your delicious food is on its way!</p>

			<span class="order-status">Order Confirmed</span>

			<!-- ORDER DETAILS -->
			<div class="order-details">

				<div class="detail-row">
					<span>Order ID</span> <strong># <%=request.getAttribute("orderId") %></strong>
				</div>

				<div class="detail-row">
					<span>Payment Method</span> <strong><%=request.getParameter("payment") %></strong>
				</div>

				<div class="detail-row">
					<span>Total Amount</span> <strong class="amount"> ₹<%=request.getAttribute("grandTotal")%>
					</strong>
				</div>

				<div class="detail-row">
					<span>Payment Status</span> <strong class="paid-status">Paid</strong>
				</div>

			</div>


			<!-- DELIVERY INFORMATION -->
			<%
    com.foody.model.Address deliveryAddress =
            (com.foody.model.Address) request.getAttribute("deliveryAddress");
%>

			<div class="delivery-info">
				<div class="delivery-icon">📍</div>
				<div>
					<h3>Delivery Address</h3>

					<% if (deliveryAddress != null) { %>

					<p>
						<strong><%= deliveryAddress.getFullName() %></strong><br>
						<%= deliveryAddress.getMobile() %><br>
						<%= deliveryAddress.getHouse() %>,
						<%= deliveryAddress.getStreet() %><br>

						<% if (deliveryAddress.getLandmark() != null &&
                       !deliveryAddress.getLandmark().trim().isEmpty()) { %>
						Near
						<%= deliveryAddress.getLandmark() %><br>
						<% } %>

						<%= deliveryAddress.getCity() %>,
						<%= deliveryAddress.getState() %>
						-
						<%= deliveryAddress.getPincode() %><br> <strong><%= deliveryAddress.getAddressType() %></strong>
					</p>

					<% if (deliveryAddress.getInstructions() != null &&
                   !deliveryAddress.getInstructions().trim().isEmpty()) { %>
					<p>
						Delivery Instructions:
						<%= deliveryAddress.getInstructions() %>
					</p>
					<% } %>

					<% } else { %>
					<p>Delivery address is unavailable.</p>
					<% } %>
				</div>
			</div>


			<!-- ACTION BUTTONS -->
			<div class="success-actions">

				<a href="callHome" class="continue-button"> Continue Shopping </a> <a
					href="callOrders" class="orders-button"> View My Orders </a>

			</div>

		</section>

	</main>

	<!-- FOOTER -->
	<footer class="footer">

		<div class="footer-content">

			<div class="footer-brand">
				<h2>OotaReady</h2>
				<p>Delicious food, delivered to your doorstep.</p>
			</div>

			<div class="footer-links">
				<a href="#">About Us</a> <a href="#">Contact Us</a> <a href="#">Privacy
					Policy</a> <a href="#">Terms & Conditions</a>
			</div>

		</div>

		<div class="copyright">© 2026 OotaReady. All rights reserved.</div>

	</footer>

</body>
</html>