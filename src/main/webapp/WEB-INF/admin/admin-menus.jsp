
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.foody.model.Menu"%>
<%@ page import="com.foody.model.Restaurent"%>
<%@ page import="com.foody.model.User"%>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/signin.html");
        return;
    }

    Restaurent restaurant =
            (Restaurent) request.getAttribute("restaurant");

    List<Menu> menus =
            (List<Menu>) request.getAttribute("menus");

    if (restaurant == null) {
        response.sendRedirect(request.getContextPath() + "/adminRestaurants");
        return;
    }

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Menu Management | OotaReady Admin</title>

<link rel="stylesheet" href="<%= contextPath %>/admin-menus.css">
</head>

<body>

	<div class="admin-layout">

		<!-- Sidebar -->
		<aside class="sidebar">

			<div class="brand">
				<h2>OotaReady</h2>
				<span>ADMIN PANEL</span>
			</div>

			<nav class="sidebar-nav">

				<a href="<%= contextPath %>/adminDashboard" class="nav-link">
					Dashboard </a> <a href="<%= contextPath %>/adminRestaurants"
					class="nav-link"> Restaurant Management </a> <a
					href="<%= contextPath %>/adminMenus?restaurantId=<%= request.getParameter("restaurantId") %>"
					class="nav-link active"> Menu Management </a> <a
					href="<%= contextPath %>/callLogout"> Logout </a>

			</nav>

		</aside>


		<!-- Main Content -->
		<main class="main-content">

			<header class="topbar">

				<div>
					<h2>Menu Management</h2>
					<p>Manage restaurant food items</p>
				</div>

				<div class="admin-profile">
					<span>Admin</span>
				</div>

			</header>


			<section class="content-section">

				<div class="page-heading">

					<div>
						<h1><%= restaurant.getName() %></h1>

						<p>
							<%= restaurant.getCuisineType() %>
							&nbsp; | &nbsp;
							<%= restaurant.getAddress() %>
						</p>
					</div>

					<a class="back-btn" href="<%= contextPath %>/adminRestaurants">
						Back to Restaurants </a>

				</div>


				<!-- Messages -->
				<%
                String success = request.getParameter("success");
                String error = request.getParameter("error");

                if ("added".equals(success)) {
            %>
				<div class="success-message">Menu item added successfully.</div>
				<%
                } else if ("updated".equals(success)) {
            %>
				<div class="success-message">Menu item updated successfully.</div>
				<%
                } else if ("deleted".equals(success)) {
            %>
				<div class="success-message">Menu item deleted successfully.</div>
				<%
                }

                if ("used".equals(error)) {
            %>
				<div class="error-message">This menu item cannot be deleted
					because it is associated with existing orders.</div>
				<%
                } else if ("notfound".equals(error)) {
            %>
				<div class="error-message">Menu item not found.</div>
				<%
                } else if ("invalid".equals(error)) {
            %>
				<div class="error-message">Invalid menu item details.</div>
				<%
                }
            %>


				<!-- Menu Header -->
				<div class="section-header">

					<div>
						<h2>Food Items</h2>

						<p>
							Total items: <strong><%= menus == null ? 0 : menus.size() %></strong>
						</p>
					</div>

					<a class="add-btn"
						href="<%= contextPath %>/adminAddMenu?restaurantId=<%= restaurant.getRestId() %>">
						+ Add Menu Item </a>

				</div>


				<!-- Menu Table -->
				<div class="table-container">

					<table>

						<thead>
							<tr>
								<th>ID</th>
								<th>Food Item</th>
								<th>Category</th>
								<th>Price</th>
								<th>Availability</th>
								<th>Popular</th>
								<th>Actions</th>
							</tr>
						</thead>

						<tbody>

							<%
                        if (menus != null && !menus.isEmpty()) {

                            for (Menu menu : menus) {
                    %>

							<tr>

								<td><%= menu.getMenuID() %></td>

								<td>
									<div class="food-name">
										<strong><%= menu.getItemName() %></strong> <small> <%= menu.getDescription() == null
                                                ? ""
                                                : menu.getDescription() %>
										</small>
									</div>
								</td>

								<td><%= menu.getCategory() %></td>

								<td>₹<%= String.format("%.2f", menu.getPrice()) %>
								</td>

								<td>
									<% if (menu.getIsAvailable()) { %> <span class="status available">
										Available </span> <% } else { %> <span class="status unavailable">
										Unavailable </span> <% } %>
								</td>

								<td><%= menu.isPopular() ? "Yes" : "No" %></td>

								<td>

									<div class="action-buttons">

										<a class="edit-btn"
											href="<%= contextPath %>/adminEditMenu?menuId=<%= menu.getMenuID() %>&restaurantId=<%= restaurant.getRestId() %>">
											Edit </a>

										<form action="<%= contextPath %>/adminDeleteMenu"
											method="post"
											onsubmit="return confirm('Are you sure you want to permanently delete this menu item?');">

											<input type="hidden" name="menuId"
												value="<%= menu.getMenuID() %>"> <input
												type="hidden" name="restaurantId"
												value="<%= restaurant.getRestId() %>">

											<button type="submit" class="delete-btn">Delete</button>

										</form>

									</div>

								</td>

							</tr>

							<%
                            }

                        } else {
                    %>

							<tr>
								<td colspan="7" class="empty-message">No menu items found
									for this restaurant. Add your first menu item.</td>
							</tr>

							<%
                        }
                    %>

						</tbody>

					</table>

				</div>

			</section>

		</main>

	</div>

</body>
</html>
