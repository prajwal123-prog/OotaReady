
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.foody.model.Restaurent"%>
<%@ page import="com.foody.model.User"%>

<%
    User loggedUser = (User) session.getAttribute("user");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/signin.html");
        return;
    }

    if (!"admin".equalsIgnoreCase(loggedUser.getRole())) {
        response.sendRedirect(request.getContextPath() + "/callHome");
        return;
    }

    Restaurent restaurant = (Restaurent) request.getAttribute("restaurant");

    if (restaurant == null) {
        response.sendRedirect(request.getContextPath() + "/adminRestaurants");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Edit Restaurant | OotaReady Admin</title>

<link rel="stylesheet"
	href="<%= request.getContextPath() %>/admin-dashboard.css">

<link rel="stylesheet"
	href="<%= request.getContextPath() %>/admin-restaurants.css">

<link rel="stylesheet"
	href="<%= request.getContextPath() %>/admin-add-restaurant.css">
</head>

<body>

	<div class="admin-layout">

		<!-- SIDEBAR -->
		<aside class="sidebar">

			<div class="logo">
				Oota<span>Ready</span> <small>ADMIN PANEL</small>
			</div>

			<nav class="sidebar-nav">

				<a href="<%= request.getContextPath() %>/adminDashboard"
					class="nav-link"> Dashboard </a> <a
					href="<%= request.getContextPath() %>/adminRestaurants"
					class="nav-link active"> Restaurants </a> <a
					href="<%= request.getContextPath() %>/adminRestaurants"
					class="nav-link"> Menu Management </a> <a
					href="<%= request.getContextPath() %>/adminOrders" class="nav-link">
					Orders </a> <a href="<%= request.getContextPath() %>/adminCustomers"
					class="nav-link"> Customers </a> <a
					href="<%= request.getContextPath() %>/adminReports"
					class="nav-link"> Reports </a>

			</nav>

			<div class="sidebar-bottom">

				<a href="<%= request.getContextPath() %>/callLogout"
					class="logout-link"> Logout </a>

			</div>

		</aside>


		<!-- MAIN CONTENT -->
		<main class="main-content">

			<!-- TOPBAR -->
			<header class="topbar">

				<div>
					<p class="welcome-label">RESTAURANT MANAGEMENT</p>
					<h1>Edit Restaurant</h1>
				</div>

				<div class="admin-profile">

					<div class="admin-avatar">
						<%= loggedUser.getName() != null
                        && !loggedUser.getName().trim().isEmpty()
                        ? loggedUser.getName().substring(0, 1).toUpperCase()
                        : "A" %>
					</div>

					<div>
						<strong><%= loggedUser.getName() %></strong> <span>Administrator</span>
					</div>

				</div>

			</header>


			<!-- FORM HEADING -->
			<section class="form-heading">

				<h2>Update Restaurant Details</h2>

				<p>Modify the restaurant information and save your changes.</p>

			</section>


			<!-- EDIT RESTAURANT FORM -->
			<section class="add-restaurant-section">

				<form action="<%= request.getContextPath() %>/adminUpdateRestaurant"
					method="post" class="restaurant-form">

					<input type="hidden" name="restaurantId"
						value="<%= restaurant.getRestId() %>">


					<div class="form-group">

						<label>Restaurant Name *</label> <input type="text" name="name"
							value="<%= restaurant.getName() %>" maxlength="200" required>

					</div>


					<div class="form-group">

						<label>Cuisine Type</label> <input type="text" name="cuisineType"
							value="<%= restaurant.getCuisineType() %>" maxlength="150">

					</div>


					<div class="form-row">

						<div class="form-group">

							<label>Delivery Time (minutes)</label> <input type="number"
								name="deliveryTime" value="<%= restaurant.getDeliveryTime() %>"
								min="1" max="300">

						</div>


						<div class="form-group">

							<label>Rating</label> <input type="number" name="rating"
								value="<%= restaurant.getRating() %>" min="0" max="5" step="0.1">

						</div>

					</div>


					<div class="form-group">

						<label>Restaurant Address</label>

						<textarea name="address" rows="3"><%= restaurant.getAddress() != null
                                  ? restaurant.getAddress() : "" %></textarea>

					</div>


					<div class="form-group">

						<label>Restaurant Image Path</label> <input type="text"
							name="imagePath"
							value="<%= restaurant.getImagePath() != null
                               ? restaurant.getImagePath() : "" %>">

					</div>


					<div class="form-group">

						<label>Restaurant Status</label> <select name="isActive">

							<option value="true"
								<%= restaurant.isActive() ? "selected" : "" %>>Active</option>

							<option value="false"
								<%= !restaurant.isActive() ? "selected" : "" %>>
								Inactive</option>

						</select>

					</div>


					<!-- FORM ACTIONS -->
					<div class="form-actions">

						<a href="<%= request.getContextPath() %>/adminRestaurants"
							class="cancel-btn"> Cancel </a>

						<button type="submit" class="save-restaurant-btn">Update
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
