
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List, com.foody.model.User"%>

<%
User admin = (User) session.getAttribute("user");

if (admin == null || !"admin".equalsIgnoreCase(admin.getRole())) {
	response.sendRedirect(request.getContextPath() + "/signin.html");
	return;
}

String adminName = admin.getName();

List<User> customers = (List<User>) request.getAttribute("customers");

int totalCustomers = customers != null ? customers.size() : 0;
%>

<%!private String escapeHtml(String value) {
		if (value == null) {
			return "";
		}

		return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;")
				.replace("'", "&#39;");
	}%>

<!DOCTYPE html>
<html lang="en">


<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Customer Management | OotaReady</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/admin-dashboard.css">

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/admin-customers.css">

<script src="<%=request.getContextPath()%>/admin-customers.js" defer></script>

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
					class="nav-link"> Restaurants </a> <a
					href="<%=request.getContextPath()%>/adminRestaurants"
					class="nav-link"> Menu Management </a> <a
					href="<%=request.getContextPath()%>/adminOrders" class="nav-link">
					Orders </a> <a href="<%=request.getContextPath()%>/adminCustomers"
					class="nav-link active"> Customers </a> <a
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
					<p class="welcome-label">ADMINISTRATION</p>
					<h1>Customer Management</h1>
				</div>

				<div class="admin-profile">

					<div class="admin-avatar">
						<%=adminName != null && !adminName.trim().isEmpty() ? escapeHtml(adminName.substring(0, 1).toUpperCase()) : "A"%>
					</div>

					<div>
						<strong><%=escapeHtml(adminName)%></strong> <span>Administrator</span>
					</div>

				</div>

			</header>


			<!-- PAGE INTRODUCTION -->
			<section class="customer-welcome">

				<div>

					<p class="welcome-label">CUSTOMER DIRECTORY</p>

					<h2>Registered Customers</h2>

					<p>View and manage customer information registered on
						OotaReady.</p>

				</div>

				<div class="customer-count">

					<span>Total Customers</span> <strong><%=totalCustomers%></strong>

				</div>

			</section>


			<!-- CUSTOMER TABLE SECTION -->
			<section class="customer-section">

				<div class="customer-section-heading">

					<div>

						<h2>All Customers</h2>

						<p>Customer accounts registered on your platform</p>

					</div>

					<!-- CUSTOMER SEARCH -->
					<div class="customer-search">

						<input type="search" id="customerSearch"
							placeholder="Search by name, email or phone..."
							aria-label="Search customers" autocomplete="off">

					</div>

				</div>


				<!-- CUSTOMER TABLE -->
				<div class="customer-table-wrapper">

					<table class="customer-table">

						<thead>

							<tr>
								<th>ID</th>
								<th>Customer</th>
								<th>Email Address</th>
								<th>Phone</th>
								<th>Address</th>
							</tr>

						</thead>


						<tbody id="customerTableBody">

							<%
							if (customers != null && !customers.isEmpty()) {

								for (User customer : customers) {
							%>

							<tr class="customer-row">

								<td class="customer-id">#<%=customer.getId()%>
								</td>

								<td class="customer-name"><strong> <%=escapeHtml(customer.getName())%>
								</strong></td>

								<td class="customer-email"><%=escapeHtml(customer.getEmail())%>
								</td>

								<td class="customer-phone"><%=customer.getPhone() != null && !customer.getPhone().trim().isEmpty() ? escapeHtml(customer.getPhone())
		: "Not provided"%></td>

								<td class="customer-address"><%=escapeHtml(customer.getAddress())%>
								</td>

							</tr>

							<%
							}

							} else {
							%>

							<tr>
								<td colspan="5" class="customer-empty">No registered
									customers found.</td>
							</tr>

							<%
							}
							%>

							<!-- SEARCH EMPTY MESSAGE -->
							<tr id="customerSearchEmpty" hidden>

								<td colspan="5" class="customer-empty">No customers match
									your search.</td>

							</tr>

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
