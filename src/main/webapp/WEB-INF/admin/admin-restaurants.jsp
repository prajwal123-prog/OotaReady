
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.foody.model.Restaurent"%>
<%@ page import="com.foody.model.User"%>

<%
User admin = (User) session.getAttribute("user");

if (admin == null) {
	response.sendRedirect(request.getContextPath() + "/signin.html");
	return;
}

if (!"admin".equalsIgnoreCase(admin.getRole())) {
	response.sendRedirect(request.getContextPath() + "/callHome");
	return;
}

List<Restaurent> restaurants = (List<Restaurent>) request.getAttribute("restaurants");

String success = request.getParameter("success");
String error = request.getParameter("error");
%>

<%
boolean menuSection = "menu".equalsIgnoreCase(request.getParameter("section"));
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Restaurant Management | OotaReady</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/admin-dashboard.css">

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/admin-restaurants.css">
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
					class="<%=menuSection ? "nav-link" : "nav-link active"%>">
					Restaurants </a> <a
					href="<%=request.getContextPath()%>/adminRestaurants?section=menu"
					class="<%=menuSection ? "nav-link active" : "nav-link"%>"> Menu
					Management </a> <a href="<%=request.getContextPath()%>/adminOrders"
					class="nav-link"> Orders </a> <a
					href="<%=request.getContextPath()%>/adminCustomers"
					class="nav-link"> Customers </a> <a
					href="<%= request.getContextPath() %>/adminReports"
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
					<p class="welcome-label">ADMINISTRATION</p>
					<h1>Restaurant Management</h1>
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


			<!-- SUCCESS / ERROR MESSAGES -->

			<%
			if ("deactivated".equals(success)) {
			%>

			<div class="success-message">Restaurant deactivated
				successfully.</div>

			<%
			} else if ("activated".equals(success)) {
			%>

			<div class="success-message">Restaurant activated successfully.
			</div>

			<%
			} else if ("added".equals(success)) {
			%>

			<div class="success-message">Restaurant added successfully.</div>

			<%
			} else if ("updated".equals(success)) {
			%>

			<div class="success-message">Restaurant updated successfully.</div>

			<%
			} else if ("notfound".equals(error)) {
			%>

			<div class="error-message">Restaurant not found.</div>

			<%
			} else if ("invalid".equals(error)) {
			%>

			<div class="error-message">Invalid restaurant request.</div>

			<%
			}
			%>


			<!-- PAGE INTRODUCTION -->

			<section class="restaurant-welcome">

				<div>
					<p class="welcome-label">RESTAURANT CONTROL</p>

					<h2>Manage Restaurants</h2>

					<p>View and manage all restaurants registered on OotaReady.</p>
				</div>

				<div class="restaurant-count">

					<span>Total Restaurants</span> <strong> <%=restaurants != null ? restaurants.size() : 0%>
					</strong>

				</div>

			</section>


			<!-- RESTAURANT TABLE -->

			<section class="restaurant-section">

				<div class="restaurant-section-heading">

					<div>
						<h2>All Restaurants</h2>
						<p>Restaurant details and availability</p>
					</div>

					<a href="<%=request.getContextPath()%>/adminAddRestaurant"
						class="add-restaurant-btn"> + Add Restaurant </a>

				</div>


				<div class="restaurant-table-wrapper">

					<table class="restaurant-table">

						<thead>

							<tr>
								<th>ID</th>
								<th>Restaurant</th>
								<th>Cuisine</th>
								<th>Delivery Time</th>
								<th>Rating</th>
								<th>Status</th>
								<th>Actions</th>
							</tr>

						</thead>


						<tbody>

							<%
							if (restaurants != null && !restaurants.isEmpty()) {
							%>

							<%
							for (Restaurent restaurant : restaurants) {
							%>

							<tr>

								<td><%=restaurant.getRestId()%></td>


								<td class="restaurant-name">

									<div>
										<strong> <%=restaurant.getName()%>
										</strong> <span> <%=restaurant.getAddress() != null ? restaurant.getAddress() : "Address not available"%>
										</span>
									</div>

								</td>


								<td><%=restaurant.getCuisineType() != null ? restaurant.getCuisineType() : "Not specified"%></td>


								<td><%=restaurant.getDeliveryTime()%> min</td>


								<td><%=restaurant.getRating()%> ★</td>


								<td>
									<%
									if (restaurant.isActive()) {
									%> <span class="status-active"> Active </span> <%
 } else {
 %> <span class="status-inactive"> Inactive </span> <%
 }
 %>

								</td>


								<!-- ACTION DROPDOWN -->

								<td class="restaurant-actions"><details
										class="action-dropdown">

										<summary class="action-trigger"
											aria-label="Restaurant actions" title="More actions">

											<span></span> <span></span> <span></span>

										</summary>


										<div class="action-menu">

											<a class="action-item edit-action"
												href="<%=request.getContextPath()%>/adminEditRestaurant?id=<%=restaurant.getRestId()%>">

												<span class="action-icon">✎</span> <span>Edit
													Restaurant</span>

											</a> <a class="action-item manage-action"
												href="<%=request.getContextPath()%>/adminMenus?restaurantId=<%=restaurant.getRestId()%>">

												<span class="action-icon">☷</span> <span>Manage Menu</span>

											</a>


											<div class="action-divider"></div>


											<%
											if (restaurant.isActive()) {
											%>

											<form
												action="<%=request.getContextPath()%>/adminDeactivateRestaurant"
												method="post"
												onsubmit="return confirm('Are you sure you want to deactivate this restaurant? It will remain in the database and its order history will be preserved.');">

												<input type="hidden" name="restaurantId"
													value="<%=restaurant.getRestId()%>">

												<button type="submit" class="action-item deactivate-action">

													<span class="action-icon">◉</span> <span>Deactivate</span>

												</button>

											</form>

											<%
											} else {
											%>

											<form
												action="<%=request.getContextPath()%>/adminActivateRestaurant"
												method="post"
												onsubmit="return confirm('Do you want to activate this restaurant again?');">

												<input type="hidden" name="restaurantId"
													value="<%=restaurant.getRestId()%>">

												<button type="submit" class="action-item activate-action">

													<span class="action-icon">✓</span> <span>Activate</span>

												</button>

											</form>

											<%
											}
											%>

										</div>

									</details></td>

							</tr>

							<%
							}
							%>

							<%
							} else {
							%>

							<tr>

								<td colspan="7" class="empty-message">No restaurants found.
								</td>

							</tr>

							<%
							}
							%>

						</tbody>

					</table>

				</div>

			</section>


			<!-- FOOTER -->

			<footer class="admin-footer"> © 2026 OotaReady. Admin Panel.
			</footer>

		</main>

	</div>

</body>
</html>
