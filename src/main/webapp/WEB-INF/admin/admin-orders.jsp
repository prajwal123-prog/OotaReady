
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page
	import="java.util.List, com.foody.model.Order, com.foody.model.User"%>

<%
    User admin = (User) session.getAttribute("user");

    if (admin == null || !"admin".equalsIgnoreCase(admin.getRole())) {
        response.sendRedirect(request.getContextPath() + "/signin.html");
        return;
    }

    String adminName = admin.getName();

    List<Order> orders =
            (List<Order>) request.getAttribute("orders");

    int totalOrders = orders != null ? orders.size() : 0;

    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>

<%!
    private String escapeOrderHtml(String value) {
        if (value == null) {
            return "";
        }

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Order Management | OotaReady</title>

<link rel="stylesheet"
	href="<%= request.getContextPath() %>/admin-dashboard.css">

<link rel="stylesheet"
	href="<%= request.getContextPath() %>/admin-orders.css">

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
					class="nav-link"> Restaurants </a> <a
					href="<%= request.getContextPath() %>/adminRestaurants"
					class="nav-link"> Menu Management </a> <a
					href="<%= request.getContextPath() %>/adminOrders"
					class="nav-link active"> Orders </a> <a
					href="<%= request.getContextPath() %>/adminCustomers"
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
					<p class="welcome-label">ADMINISTRATION</p>
					<h1>Order Management</h1>
				</div>

				<div class="admin-profile">

					<div class="admin-avatar">

						<%= adminName != null && !adminName.trim().isEmpty()
                            ? escapeOrderHtml(adminName.substring(0, 1).toUpperCase())
                            : "A" %>

					</div>

					<div>

						<strong><%= escapeOrderHtml(adminName) %></strong> <span>Administrator</span>

					</div>

				</div>

			</header>


			<!-- PAGE INTRODUCTION -->
			<section class="order-welcome">

				<div>

					<p class="welcome-label">ORDER DIRECTORY</p>

					<h2>Manage Customer Orders</h2>

					<p>Monitor orders, review payment information and update order
						statuses.</p>

				</div>

				<div class="order-count">

					<span>Total Orders</span> <strong><%= totalOrders %></strong>

				</div>

			</section>


			<!-- ORDER MANAGEMENT -->
			<section class="order-section">

				<div class="order-section-heading">

					<div>

						<h2>All Orders</h2>

						<p>View and manage orders placed on OotaReady.</p>

					</div>

				</div>


				<!-- SUCCESS AND ERROR MESSAGES -->
				<% if ("updated".equals(success)) { %>

				<div class="order-success-message">Order status updated
					successfully.</div>

				<% } %>

				<% if ("invalid".equals(error)) { %>

				<div class="order-error-message">Invalid order or status.
					Please try again.</div>

				<% } %>


				<!-- ORDER TABLE -->
				<div class="order-table-wrapper">

					<table class="order-table">

						<thead>

							<tr>

								<th>Order ID</th>
								<th>Customer ID</th>
								<th>Restaurant ID</th>
								<th>Order Date</th>
								<th>Total Amount</th>
								<th>Payment</th>
								<th>Status</th>
								<th>Update Status</th>

							</tr>

						</thead>


						<tbody>

							<%
                            if (orders != null && !orders.isEmpty()) {

                                for (Order order : orders) {

                                    String currentStatus = order.getStatus() != null
                                            ? order.getStatus() : "PENDING";

                                    String statusClass =
                                            currentStatus.toLowerCase().replace("_", "-");
                        %>

							<tr>

								<td class="order-id">#<%= order.getOrderId() %>
								</td>

								<td><span class="order-reference"> #<%= order.getUserId() %>
								</span></td>

								<td><span class="order-reference"> #<%= order.getRestId() %>
								</span></td>

								<td class="order-date"><%= order.getOrderDate() != null
                                        ? order.getOrderDate() : "Not available" %>
								</td>

								<td class="order-amount">₹<%= String.format("%.2f", order.getAmount()) %>
								</td>

								<td class="order-payment"><%= escapeOrderHtml(order.getPaymentMethod()) %>
								</td>

								<td><span class="order-status <%= statusClass %>"> <%= escapeOrderHtml(currentStatus.replace("_", " ")) %>
								</span></td>

								<td>

									<form
										action="<%= request.getContextPath() %>/adminUpdateOrderStatus"
										method="post" class="order-status-form">

										<input type="hidden" name="orderId"
											value="<%= order.getOrderId() %>"> <select
											name="status" required>

											<option value="PENDING"
												<%= "PENDING".equals(currentStatus) ? "selected" : "" %>>
												Pending</option>

											<option value="CONFIRMED"
												<%= "CONFIRMED".equals(currentStatus) ? "selected" : "" %>>
												Confirmed</option>

											<option value="PREPARING"
												<%= "PREPARING".equals(currentStatus) ? "selected" : "" %>>
												Preparing</option>

											<option value="OUT_FOR_DELIVERY"
												<%= "OUT_FOR_DELIVERY".equals(currentStatus) ? "selected" : "" %>>
												Out for Delivery</option>

											<option value="DELIVERED"
												<%= "DELIVERED".equals(currentStatus) ? "selected" : "" %>>
												Delivered</option>

											<option value="CANCELLED"
												<%= "CANCELLED".equals(currentStatus) ? "selected" : "" %>>
												Cancelled</option>

										</select>

										<button type="submit">Update</button>

									</form>

								</td>

							</tr>

							<%
                                }

                            } else {
                        %>

							<tr>

								<td colspan="8" class="order-empty">No orders have been
									placed yet.</td>

							</tr>

							<%
                            }
                        %>

						</tbody>

					</table>

				</div>

			</section>


			<!-- FOOTER -->
			<footer class="admin-footer"> © 2026 OotaReady. Admin
				Dashboard. </footer>

		</main>

	</div>

</body>
</html>
