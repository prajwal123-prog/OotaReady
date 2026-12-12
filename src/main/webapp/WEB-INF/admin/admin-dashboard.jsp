
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.foody.model.User"%>

<%
User admin = (User) session.getAttribute("user");

if (admin == null || !"admin".equalsIgnoreCase(admin.getRole())) {
	response.sendRedirect(request.getContextPath() + "/signin.html");
	return;
}

String adminName = admin.getName();

int totalOrders = request.getAttribute("totalOrders") != null ? (Integer) request.getAttribute("totalOrders") : 0;

double totalRevenue = request.getAttribute("totalRevenue") != null ? (Double) request.getAttribute("totalRevenue")
		: 0.0;

int totalCustomers = request.getAttribute("totalCustomers") != null ? (Integer) request.getAttribute("totalCustomers")
		: 0;

int totalRestaurants = request.getAttribute("totalRestaurants") != null
		? (Integer) request.getAttribute("totalRestaurants")
		: 0;
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard | OotaReady</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/admin-dashboard.css">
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
					class="nav-link active"> Dashboard </a> <a
					href="<%=request.getContextPath()%>/adminRestaurants"
					class="nav-link"> Restaurants </a> <a
					href="<%=request.getContextPath()%>/adminRestaurants?section=menu"
					class="nav-link"> Menu Management </a> <a
					href="<%=request.getContextPath()%>/adminOrders" class="nav-link">
					Orders </a> <a href="<%=request.getContextPath()%>/adminCustomers"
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
					<h1>Dashboard</h1>
				</div>

				<div class="admin-profile">

					<div class="admin-avatar">
						<%=adminName != null && !adminName.trim().isEmpty() ? adminName.substring(0, 1).toUpperCase() : "A"%>
					</div>

					<div>
						<strong><%=adminName%></strong> <span>Administrator</span>
					</div>

				</div>

			</header>


			<!-- WELCOME SECTION -->
			<section class="welcome-section">

				<div>

					<p class="welcome-label">OVERVIEW</p>

					<h2>
						Welcome back,
						<%=adminName%>!
					</h2>

					<p>Here's what's happening with your food delivery business.</p>

				</div>

				<div class="welcome-icon">OR</div>

			</section>


			<!-- BUSINESS STATISTICS -->
			<section class="stats-section">

				<div class="section-heading">

					<h2>Business Overview</h2>

					<p>Your platform performance at a glance</p>

				</div>


				<div class="stats-grid">

					<!-- TOTAL ORDERS -->
					<div class="stat-card">

						<span>Total Orders</span>

						<h3><%=totalOrders%></h3>

						<p>All customer orders</p>

					</div>


					<!-- TOTAL REVENUE -->
					<div class="stat-card">

						<span>Total Revenue</span>

						<h3>
							₹<%=String.format("%.2f", totalRevenue)%>
						</h3>

						<p>Overall order revenue</p>

					</div>


					<!-- TOTAL CUSTOMERS -->
					<div class="stat-card">

						<span>Total Customers</span>

						<h3><%=totalCustomers%></h3>

						<p>Registered customers</p>

					</div>


					<!-- TOTAL RESTAURANTS -->
					<div class="stat-card">

						<span>Total Restaurants</span>

						<h3><%=totalRestaurants%></h3>

						<p>Restaurants on OotaReady</p>

					</div>

				</div>

			</section>


			<!-- MANAGEMENT SECTION -->
			<section class="management-section">

				<div class="section-heading">

					<h2>Management</h2>

					<p>Manage your food delivery platform</p>

				</div>


				<div class="management-grid">


					<!-- RESTAURANT MANAGEMENT -->
					<div class="management-card">

						<h3>Restaurant Management</h3>

						<p>Add, update, activate and manage restaurants.</p>

						<a href="<%=request.getContextPath()%>/adminRestaurants"
							class="management-action"> Manage Restaurants </a>

					</div>


					<!-- MENU MANAGEMENT -->
					<div class="management-card">

						<h3>Menu Management</h3>

						<p>Select a restaurant to view and manage its menu items.</p>

						<a
							href="<%=request.getContextPath()%>/adminRestaurants?section=menu"
							class="management-action"> Choose Restaurant </a>

					</div>


					<!-- ORDER MANAGEMENT -->
					<div class="management-card">

						<h3>Order Management</h3>

						<p>View customer orders and update their order status.</p>

						<a href="<%=request.getContextPath()%>/adminOrders"
							class="management-action"> Manage Orders </a>

					</div>


					<!-- CUSTOMER MANAGEMENT -->
					<div class="management-card">

						<h3>Customer Management</h3>

						<p>View and manage registered customer information.</p>

						<a href="<%=request.getContextPath()%>/adminCustomers"
							class="management-action"> View Customer </a>

					</div>

					<!-- REPORTS MANAGEMENT -->
					<div class="management-card">

						<h3>Reports & Analytics</h3>

						<p>View business statistics, order performance and payment
							reports.</p>

						<a href="<%= request.getContextPath() %>/adminReports"
							class="management-action"> View Reports </a>

					</div>




				</div>

			</section>


			<!-- FOOTER -->
			<footer class="admin-footer"> © 2026 OotaReady. Admin
				Dashboard. </footer>

		</main>

	</div>

</body>
</html>
