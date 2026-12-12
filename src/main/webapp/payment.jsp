
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.foody.model.Cart,com.foody.model.CartItem"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Complete Payment - OotaReady</title>

<link rel="stylesheet" href="payment.css?v=2">

</head>

<body>

	<!-- NAVBAR -->
	<header class="navbar">

		<div class="logo">OotaReady</div>

		<nav>
			<a href="callHome">Home</a> <a href="callHome#restaurants">Restaurants</a>
			<a href="cart.jsp">Cart</a> <a href="callProfile">Profile</a>
		</nav>

	</header>


	<!-- MAIN CONTENT -->
	<main class="payment-container">

		<div class="page-heading">
			<h1>Complete Your Payment</h1>
			<p>Review your order and complete the payment.</p>
		</div>


		<div class="payment-layout">

			<!-- LEFT SECTION -->
			<section class="payment-left">

				<!-- PAYMENT METHOD -->
				<div class="checkout-card">

					<h2>Selected Payment Method</h2>

					<div class="selected-payment">

						<span class="payment-icon">📱</span>

						<div>
							<h3><%=request.getParameter("payment") %></h3>
						</div>

						<span class="selected-badge">Selected</span>

					</div>

				</div>


				<!-- PAYMENT INFORMATION -->
				<div class="checkout-card">

					<h2>Payment Information</h2>

					<div class="secure-message">

						<span>🔒</span>

						<p>Your payment information is protected. Complete your
							payment securely.</p>

					</div>


				</div>


				<!-- SECURITY -->
				<div class="security-note">

					<span>🛡️</span>

					<p>OotaReady never asks you to share your UPI PIN, password or
						OTP with anyone.</p>

				</div>

			</section>


			<%

                Cart cart = (Cart) session.getAttribute("cart");

                double totalPrice = 0;
                int deliveryFee = 0;
                double grandTotal = 0;

                if (cart != null && cart.getItems() != null) {

                    for (CartItem cartItem : cart.getItems().values()) {

                        totalPrice += cartItem.getTotalPrice();

                    }

                }

                int GST = (int) (totalPrice * 0.05);

                if (totalPrice >= 499 || totalPrice == 0) {

                    deliveryFee = 0;

                } else {

                    deliveryFee = 30;

                }

                int platformFee = 5;

                grandTotal = totalPrice + GST + deliveryFee + platformFee;

            %>


			<!-- RIGHT SECTION -->
			<aside class="order-summary">

				<h2>Order Summary</h2>

				<div class="summary-row">

					<span>Items Total</span> <strong>₹<%=totalPrice %></strong>

				</div>


				<div class="summary-row">

					<span>Delivery Fee</span>

					<%

                        if (deliveryFee == 0) {

                    %>

					<strong> <del>₹30</del> <span class="free">FREE</span>
					</strong>

					<%

                        } else {

                    %>

					<strong>₹<%= deliveryFee %></strong>

					<%

                        }

                    %>

				</div>


				<div class="summary-row">

					<span>Platform Fee</span> <strong>₹<%=platformFee %></strong>

				</div>


				<div class="summary-row">

					<span>GST</span> <strong>₹<%=GST %></strong>

				</div>


				<div class="summary-divider"></div>


				<div class="total-row">

					<span>Total Amount</span> <strong>₹<%=grandTotal %></strong>

				</div>


				<form action="callPayment" method="post">

					<input type="hidden" name="payment" 
					       value="<%=request.getAttribute("paymentMethod")%>"> 
					       
					<input type="submit" name="grandTotal" class="pay-button" value="Pay ₹<%=grandTotal %>">

				</form>


				<a href="checkout.jsp" class="back-link"> ← Back to Checkout </a>

			</aside>

		</div>

	</main>


	<!-- FOOTER -->
	<footer class="footer">

		<div class="footer-content">

			<div class="footer-brand">

				<h2>OotaReady</h2>

				<p>Delicious food, delivered to your doorstep.</p>

			</div>


			<div class="footer-links">

				<a href="#">About Us</a> <a href="#">Contact Us</a> <a href="#">Privacy
					Policy</a> <a href="#">Terms & Conditions</a>

			</div>

		</div>


		<div class="copyright">© 2026 OotaReady. All rights reserved.</div>

	</footer>

</body>
</html>
