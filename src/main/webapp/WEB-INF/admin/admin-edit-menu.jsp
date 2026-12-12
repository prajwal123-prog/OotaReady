
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.foody.model.Menu"%>
<%@ page import="com.foody.model.User"%>

<%
User user = (User) session.getAttribute("user");

if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
	response.sendRedirect(request.getContextPath() + "/signin.html");
	return;
}

Menu menu = (Menu) request.getAttribute("menu");
Integer restaurantId = (Integer) request.getAttribute("restaurantId");

if (menu == null || restaurantId == null) {
	response.sendRedirect(request.getContextPath() + "/adminRestaurants");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Menu Item | OotaReady Admin</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/admin-edit-menu.css">
</head>

<body>

	<div class="admin-container">

		<aside class="sidebar">
			<div class="logo">OotaReady</div>
			<p class="sidebar-label">ADMIN PANEL</p>

			<nav>
				<a href="<%=request.getContextPath()%>/adminDashboard"
					class="nav-link"> Dashboard </a> <a
					href="<%=request.getContextPath()%>/adminRestaurants"
					class="nav-link"> Restaurant Management </a> <a
					href="<%=request.getContextPath()%>/adminRestaurants"
					class="nav-link active"> Menu Management </a> <a
					href="<%=request.getContextPath()%>/adminOrders" class="nav-link">
					Orders </a> <a href="<%=request.getContextPath()%>/adminCustomers"
					class="nav-link"> Customers </a> <a
					href="<%=request.getContextPath()%>/adminReports"
					class="nav-link"> Reports </a>
			</nav>

			<a class="logout" href="<%=request.getContextPath()%>/callLogout">
				Logout </a>
		</aside>

		<main class="main-content">

			<header class="topbar">
				<div>
					<h2>Edit Menu Item</h2>
					<p>Update the details of this menu item</p>
				</div>

				<div class="admin-info">
					<span>Administrator</span>
				</div>
			</header>

			<section class="form-container">

				<div class="form-heading">
					<h2>Edit Menu Item</h2>
					<p>Make the necessary changes and save them.</p>
				</div>

				<form action="<%=request.getContextPath()%>/adminUpdateMenu"
					method="post">

					<input type="hidden" name="menuId" value="<%=menu.getMenuID()%>">

					<input type="hidden" name="restaurantId"
						value="<%=restaurantId%>">

					<div class="form-group">
						<label>Item Name</label> <input type="text" name="itemName"
							value="<%=menu.getItemName()%>" required>
					</div>

					<div class="form-group">
						<label>Description</label>
						<textarea name="description" rows="4"><%=menu.getDescription() == null ? "" : menu.getDescription()%></textarea>
					</div>

					<div class="form-row">

						<div class="form-group">
							<label>Price (₹)</label> <input type="number" name="price"
								step="0.01" min="0.01" value="<%=menu.getPrice()%>" required>
						</div>

						<div class="form-group">
							<label>Category</label> <input type="text" name="category"
								value="<%=menu.getCategory()%>" required>
						</div>

					</div>

					<div class="form-group">
						<label>Image Path</label> <input type="text" name="imagePath"
							value="<%=menu.getImagePath() == null ? "" : menu.getImagePath()%>">
					</div>

					<div class="form-row">

						<div class="form-group">
							<label>Availability</label> <select name="isAvailable">
								<option value="true"
									<%=menu.getIsAvailable() ? "selected" : ""%>>
									Available</option>

								<option value="false"
									<%=!menu.getIsAvailable() ? "selected" : ""%>>
									Unavailable</option>
							</select>
						</div>

						<div class="form-group">
							<label>Popular Item</label> <select name="isPopular">
								<option value="true" <%=menu.isPopular() ? "selected" : ""%>>
									Yes</option>

								<option value="false" <%=!menu.isPopular() ? "selected" : ""%>>
									No</option>
							</select>
						</div>

					</div>

					<div class="form-actions">

						<button type="submit" class="save-btn">Save Changes</button>

						<a class="cancel-btn"
							href="<%=request.getContextPath()%>/adminMenus?restaurantId=<%=restaurantId%>">
							Cancel </a>

					</div>

				</form>

			</section>

		</main>

	</div>

</body>
</html>
