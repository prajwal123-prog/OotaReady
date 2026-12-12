
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="java.util.Map"%>
<%@ page import="com.foody.model.User"%>
<%@ page import="com.foody.model.Order"%>
<%@ page import="com.foody.model.OrderItem"%>
<%@ page import="com.foody.model.Menu"%>
<%@ page import="com.foody.model.Restaurent"%>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/signin.html");
        return;
    }

    String contextPath = request.getContextPath();

    List<Order> orders =
        (List<Order>) request.getAttribute("orders");

    Map<Integer, Restaurent> restaurants =
        (Map<Integer, Restaurent>) request.getAttribute("restaurants");

    Map<Integer, List<OrderItem>> orderItems =
        (Map<Integer, List<OrderItem>>) request.getAttribute("orderItems");

    Map<Integer, List<Menu>> orderMenus =
        (Map<Integer, List<Menu>>) request.getAttribute("orderMenus");

    boolean hasOrders = orders != null && !orders.isEmpty();
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>OotaReady | My Orders</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link
	href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&display=swap"
	rel="stylesheet">

<link rel="stylesheet" href="<%= contextPath %>/orders.css?v=1">

</head>

<body>

	<!-- NAVBAR -->
	<nav class="navbar">

		<div class="nav-container">

			<a href="<%= contextPath %>/callHome" class="logo"> OotaReady<span>.</span>
			</a>

			<div class="nav-links">

				<a href="<%= contextPath %>/callHome">Home</a> <a
					href="<%= contextPath %>/callHome#restaurants"> Restaurants </a> <a
					href="<%= contextPath %>/callHome#popular"> Dishes </a> <a
					href="<%= contextPath %>/cart.jsp"> Cart </a> <a
					href="<%= contextPath %>/callProfile"> Profile </a>

			</div>

		</div>

	</nav>


	<!-- ORDERS PAGE -->
	<main class="orders-container">

		<!-- PAGE HEADING -->
		<div class="orders-heading">

			<div>

				<span class="eyebrow">YOUR ACCOUNT</span>

				<h1>My Orders</h1>

				<p>View your previous purchases and order details.</p>

			</div>

			<a href="<%= contextPath %>/callProfile" class="back-profile-button">
				← Back to Profile </a>

		</div>


		<!-- ORDER COUNT -->
		<div class="orders-summary">

			<div>
				<span class="summary-label">TOTAL ORDERS</span>

				<h2><%= hasOrders ? orders.size() : 0 %></h2>
			</div>

			<div class="orders-icon">
				<img src="<%= contextPath %>/images/order-illustration.png"
					alt="My Orders">
			</div>

		</div>


		<!-- ORDER LIST -->
		<% if (hasOrders) { %>

		<div class="orders-list">

			<% for (Order order : orders) {

                    int orderId = order.getOrderId();

                    Restaurent restaurant =
                        restaurants != null ? restaurants.get(orderId) : null;

                    List<OrderItem> items =
                        orderItems != null ? orderItems.get(orderId) : null;

                    List<Menu> menus =
                        orderMenus != null ? orderMenus.get(orderId) : null;

                    String restaurantName =
                        restaurant != null ? restaurant.getName() : "Restaurant";

                    String restaurantImage =
                        restaurant != null ? restaurant.getImagePath() : null;

                    String status =
                        order.getStatus() != null ? order.getStatus() : "Unknown";

                    String payment =
                        order.getPaymentMethod() != null
                            ? order.getPaymentMethod() : "Not available";

                    java.sql.Timestamp orderDate = order.getOrderDate();

                %>

			<section class="order-card">

				<!-- ORDER HEADER -->
				<div class="order-header">

					<div class="order-reference">

						<span class="order-label">ORDER ID</span>

						<h2>
							#<%= orderId %></h2>

						<p>
							<%= orderDate != null
                                        ? orderDate.toString()
                                        : "Date not available" %>
						</p>

					</div>

					<span class="order-status"> <%= status %>
					</span>

				</div>


				<!-- RESTAURANT -->
				<div class="restaurant-details">

					<% if (restaurantImage != null
                                    && !restaurantImage.trim().isEmpty()) { %>

					<img src="<%= contextPath %>/<%= restaurantImage %>"
						alt="<%= restaurantName %>" class="restaurant-image">

					<% } else { %>

					<div class="restaurant-placeholder">🍽️</div>

					<% } %>

					<div>

						<span class="detail-label">ORDERED FROM</span>

						<h3><%= restaurantName %></h3>

					</div>

				</div>


				<!-- ORDERED ITEMS -->
				<div class="ordered-items">

					<h3>Ordered Items</h3>

					<% if (items != null && !items.isEmpty()) { %>

					<% for (int i = 0; i < items.size(); i++) {

                                    OrderItem item = items.get(i);

                                    Menu menu = (menus != null && i < menus.size())
                                        ? menus.get(i) : null;

                                %>

					<div class="ordered-item">

						<div class="item-information">

							<strong> <%= menu != null
                                                    ? menu.getItemName()
                                                    : "Food item unavailable" %>
							</strong> <span> Quantity: <%= item.getQuantity() %>
							</span>

						</div>

						<span class="item-price"> ₹<%= String.format("%.2f", item.getItemPrice()) %>
						</span>

					</div>

					<% } %>

					<% } else { %>

					<p class="no-items">Order item details are unavailable.</p>

					<% } %>

				</div>


				<!-- ORDER FOOTER -->
				<div class="order-footer">

					<div class="payment-information">

						<span class="detail-label"> PAYMENT METHOD </span> <strong><%= payment %></strong>

					</div>

					<div class="order-total">

						<span>TOTAL PAID</span> <strong> ₹<%= String.format("%.2f", order.getAmount()) %>
						</strong>

					</div>

				</div>

			</section>

			<% } %>

		</div>

		<% } else { %>


		<!-- EMPTY ORDERS -->
		<div class="empty-orders">

			<div class="empty-orders-icon">📦</div>

			<h2>No Orders Yet</h2>

			<p>You haven't placed any orders yet. Explore restaurants and
				discover delicious food.</p>

			<a href="<%= contextPath %>/callHome" class="explore-button">
				Explore Restaurants </a>

		</div>

		<% } %>

	</main>


	<!-- FOOTER -->
	<footer class="footer">

		<h2>
			OotaReady<span>.</span>
		</h2>

		<p>Good food. Great mood. Delivered with love.</p>

		<p class="copyright">© 2026 OotaReady. All rights reserved.</p>

	</footer>

</body>
</html>
