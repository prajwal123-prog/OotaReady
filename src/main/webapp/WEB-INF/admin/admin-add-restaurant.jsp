
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.foody.model.User"%>

<%
User admin = (User) session.getAttribute("user");

if (admin == null || !"admin".equalsIgnoreCase(admin.getRole())) {
	response.sendRedirect(request.getContextPath() + "/signin.html");
	return;
}
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Add Restaurant | OotaReady</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/admin-dashboard.css">

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/admin-restaurants.css">

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/admin-add-restaurant.css">

</head>

<body>

	<div class="admin-layout">

		<!-- SIDEBAR -->
		<aside class="sidebar">

			<div class="logo">
				Oota<span>Ready</span> <small>ADMIN PANEL</small>
			</div>

			<nav class="sidebar-nav">

				<a href="<%=request.getContextPath()%>/adminDashboard"
					class="nav-link"> Dashboard </a> <a
					href="<%=request.getContextPath()%>/adminRestaurants"
					class="nav-link active"> Restaurants </a> <a
					href="<%=request.getContextPath()%>/adminRestaurants?section=menu"
					class="nav-link"> Menu Management </a> <a
					href="<%=request.getContextPath()%>/adminOrders"
					class="nav-link"> Orders </a> <a
					href="<%=request.getContextPath()%>/adminCustomers"
					class="nav-link"> Customers </a> <a
					href="<%=request.getContextPath()%>/adminReports"
					class="nav-link"> Reports </a>

			</nav>

			<div class="sidebar-bottom">

				<a href="<%=request.getContextPath()%>/callLogout"
					class="logout-link"> Logout </a>

			</div>

		</aside>


		<!-- MAIN CONTENT -->
		<main class="main-content">

			<!-- TOPBAR -->
			<header class="topbar">

				<div>
					<p class="welcome-label">RESTAURANT MANAGEMENT</p>
					<h1>Add Restaurant</h1>
				</div>

				<div class="admin-profile">

					<div class="admin-avatar">
						<%=admin.getName() != null && !admin.getName().trim().isEmpty() ? admin.getName().substring(0, 1).toUpperCase()
		: "A"%>
					</div>

					<div>
						<strong><%=admin.getName()%></strong> <span>Administrator</span>
					</div>

				</div>

			</header>


			<!-- FORM INTRODUCTION -->
			<section class="restaurant-welcome">

				<div>
					<p class="welcome-label">NEW RESTAURANT</p>

					<h2>Add a Restaurant</h2>

					<p>Enter the restaurant information to add it to OotaReady.</p>
				</div>

			</section>


			<!-- ADD RESTAURANT FORM -->
			<section class="add-restaurant-section">

				<div class="form-heading">
					<h2>Restaurant Information</h2>
					<p>Fields marked with * are required.</p>
				</div>


				<form action="<%=request.getContextPath()%>/adminSaveRestaurant"
					method="post" class="restaurant-form">

					<div class="form-group">

						<label for="name">Restaurant Name *</label> <input type="text"
							id="name" name="name" placeholder="Enter restaurant name"
							maxlength="200" required>

					</div>


					<div class="form-row">

						<div class="form-group">

							<label for="cuisineType">Cuisine Type</label> <input type="text"
								id="cuisineType" name="cuisineType"
								placeholder="Example: Indian, Chinese" maxlength="150">

						</div>


						<div class="form-group">

							<label for="deliveryTime">Delivery Time (minutes)</label> <input
								type="number" id="deliveryTime" name="deliveryTime"
								placeholder="Example: 30" min="1" max="300">

						</div>

					</div>


					<div class="form-group">

						<label for="address">Restaurant Address</label>

						<textarea id="address" name="address" rows="4"
							placeholder="Enter complete restaurant address"></textarea>

					</div>


					<div class="form-row">

						<div class="form-group">

							<label for="rating">Rating</label> <input type="number"
								id="rating" name="rating" placeholder="Example: 4.5" min="0"
								max="5" step="0.1">

						</div>


						<div class="form-group">

							<label for="isActive">Restaurant Status *</label> <select
								id="isActive" name="isActive" required>

								<option value="true" selected>Active</option>
								<option value="false">Inactive</option>

							</select>

						</div>

					</div>


					<div class="form-group">

						<label for="imagePath">Restaurant Image Path</label> <input
							type="text" id="imagePath" name="imagePath"
							placeholder="Example: images/restaurants/restaurant.jpg">

					</div>


					<div class="form-actions">

						<a href="<%=request.getContextPath()%>/adminRestaurants"
							class="cancel-btn"> Cancel </a>

						<button type="submit" class="save-restaurant-btn">Save
							Restaurant</button>

					</div>

				</form>

			</section>


			<!-- FOOTER -->
			<footer class="admin-footer"> © 2026 OotaReady. Admin Panel.
			</footer>

		</main>

	</div>

</body>
</html>
