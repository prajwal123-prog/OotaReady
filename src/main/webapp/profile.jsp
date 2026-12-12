
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.foody.model.User"%>

<%
User user = (User) session.getAttribute("user");

if (user == null) {
	response.sendRedirect(request.getContextPath() + "/signin.html");
	return;
}

String name = user.getName();
String email = user.getEmail();
String phone = user.getPhone();
String address = user.getAddress();

String displayName = (name != null && !name.trim().isEmpty()) ? name.trim() : "User";

String firstLetter = displayName.substring(0, 1).toUpperCase();

String displayEmail = (email != null && !email.trim().isEmpty()) ? email.trim() : "Email not available";

String displayPhone = (phone != null && !phone.trim().isEmpty()) ? phone.trim() : "Not available";

String displayAddress = (address != null && !address.trim().isEmpty()) ? address.trim() : "No address added yet.";

String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>OotaReady | My Profile</title>

<!-- DM Sans Font -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link
	href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&display=swap"
	rel="stylesheet">

<!-- Profile CSS -->
<link rel="stylesheet" href="<%=contextPath%>/profile.css?v=9">
</head>

<body>

	<!-- NAVBAR -->
	<nav class="navbar">

		<div class="nav-container">

			<a href="<%=contextPath%>/callHome" class="logo"> OotaReady<span>.</span>
			</a>

			<div class="nav-links">

				<a href="<%=contextPath%>/callHome">Home</a> <a
					href="<%=contextPath%>/callHome#restaurants"> Restaurants </a> <a
					href="<%=contextPath%>/callHome#popular"> Dishes </a> <a
					href="<%=contextPath%>/cart.jsp"> Cart </a> <a
					href="<%=contextPath%>/callProfile" class="active"> Profile </a>

			</div>

		</div>

	</nav>


	<!-- PROFILE PAGE -->
	<main class="profile-container">

		<!-- PAGE HEADING -->
		<div class="page-heading">

			<div>

				<span class="eyebrow">YOUR ACCOUNT</span>

				<h1>My Profile</h1>

				<p>Manage your personal information and OotaReady account.</p>

			</div>

		</div>


		<!-- MAIN PROFILE LAYOUT -->
		<div class="profile-layout">


			<!-- LEFT SIDEBAR -->
			<aside class="profile-sidebar">


				<!-- USER INFORMATION -->
				<div class="user-card">

					<div class="profile-avatar">
						<%=firstLetter%>
					</div>

					<h2><%=displayName%></h2>

					<p><%=displayEmail%></p>

					<span class="member-badge"> OotaReady Member </span>

				</div>


				<!-- SIDEBAR MENU -->
				<div class="sidebar-menu">

					<span class="sidebar-label"> ACCOUNT MENU </span> <a
						href="#personal" class="selected"> <span class="menu-icon">👤</span>

						<span>Personal Information</span>

					</a> <a href="#addresses"> <span class="menu-icon">📍</span> <span>Saved
							Addresses</span>

					</a> <a href="<%=contextPath%>/callOrders"> <span
						class="menu-icon">📦</span> <span>My Orders</span> <span
						class="menu-arrow">›</span>

					</a> <a href="#payments"> <span class="menu-icon">💳</span> <span>Payment
							Methods</span>

					</a> <a href="#settings"> <span class="menu-icon">⚙️</span> <span>Account
							Settings</span>

					</a>


					<div class="sidebar-divider"></div>


					<a href="<%=contextPath%>/signin.html" class="logout-link"> <span
						class="menu-icon">↪</span> <span>Logout</span>

					</a>

				</div>

			</aside>



			<!-- RIGHT PROFILE CONTENT -->
			<section class="profile-content">


				<!-- PERSONAL INFORMATION -->
				<div class="profile-card" id="personal">

					<div class="card-heading">

						<div>

							<span class="section-label"> ACCOUNT DETAILS </span>

							<h2>Personal Information</h2>

							<p>Your personal account details.</p>

						</div>

						<span class="card-icon">👤</span>

					</div>


					<div class="info-grid">

						<div class="info-field">

							<label>FULL NAME</label>

							<p><%=displayName%></p>

						</div>


						<div class="info-field">

							<label>EMAIL ADDRESS</label>

							<p><%=displayEmail%></p>

						</div>


						<div class="info-field">

							<label>PHONE NUMBER</label>

							<p><%=displayPhone%></p>

						</div>

					</div>

				</div>



				<!-- SAVED ADDRESSES -->
				<div class="profile-card" id="addresses">

					<div class="card-heading">

						<div>

							<span class="section-label"> DELIVERY DETAILS </span>

							<h2>Saved Addresses</h2>

							<p>Your saved delivery location.</p>

						</div>

						<span class="card-icon">📍</span>

					</div>


					<div class="address-item">

						<div class="address-icon">⌂</div>

						<div class="address-details">

							<div class="address-title">

								<strong>Home</strong> <span class="default-badge">
									DEFAULT </span>

							</div>

							<p><%=displayAddress%></p>

							<small> Phone: <%=displayPhone%>
							</small>

						</div>

					</div>

				</div>



				<!-- MY ORDERS -->
				<div class="profile-card orders-card">

					<div class="orders-card-content">

						<div class="orders-icon">
							<img src="<%=contextPath%>/images/order-illustration.png"
								alt="My Orders">
						</div>

						<div class="orders-text">

							<span class="section-label"> ORDER ACTIVITY </span>

							<h2>My Orders</h2>

							<p>View your complete order history, track current orders and
								check your previous purchases.</p>

						</div>

					</div>


					<a href="<%=contextPath%>/callOrders" class="view-orders-button">

						View My Orders <span>→</span>

					</a>

				</div>



				<!-- PAYMENT METHODS -->
				<div class="profile-card" id="payments">

					<div class="card-heading">

						<div>

							<span class="section-label"> PAYMENT PREFERENCES </span>

							<h2>Payment Methods</h2>

							<p>Available payment options for your orders.</p>

						</div>

						<span class="card-icon">💳</span>

					</div>


					<div class="payment-item">

						<div class="payment-icon">₹</div>

						<div class="payment-details">

							<strong>UPI Payment</strong>

							<p>Pay securely using your UPI application.</p>

						</div>

						<span class="payment-status"> Available </span>

					</div>


					<div class="payment-item">

						<div class="payment-icon">💵</div>

						<div class="payment-details">

							<strong>Cash on Delivery</strong>

							<p>Pay when your food arrives.</p>

						</div>

						<span class="payment-status"> Available </span>

					</div>

				</div>



				<!-- ACCOUNT SETTINGS -->
				<div class="profile-card" id="settings">

					<div class="card-heading">

						<div>

							<span class="section-label"> ACCOUNT SECURITY </span>

							<h2>Account Settings</h2>

							<p>Manage your account and security preferences.</p>

						</div>

						<span class="card-icon">⚙️</span>

					</div>


					<div class="support-links">


						<a href="<%=request.getContextPath()%>/changePassword"> <span
							class="support-icon">🔐</span>
							<div>
								<strong>Change Password</strong>
								
								<p>Keep your account secure.</p>
								
							</div> <span class="arrow">›</span>
							
						</a> 
						
						<a href="<%=contextPath%>/signin.html" class="logout-setting">

							<span class="support-icon">↪</span>

							<div>

								<strong>Logout</strong>

								<p>Sign out of your account.</p>

							</div> <span class="arrow">›</span>

						</a>

					</div>

				</div>


			</section>

		</div>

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
