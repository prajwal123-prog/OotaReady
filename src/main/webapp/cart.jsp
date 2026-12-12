
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.foody.model.Cart,com.foody.model.CartItem"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>OotaReady | My Cart</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/cart.css?v=2">
</head>

<body>

	<!-- Navbar -->
	<nav class="navbar">
		<a href="callHome" class="logo">OotaReady<span>.</span></a>

		<div class="nav-links">
			<a href="callHome">Home</a> <a href="callHome#restaurants">Restaurants</a>
			<a href="callHome#popular">Dishes</a> <a href="#" class="active">Cart</a>
			<a href="signin.html">Sign In</a>
		</div>
	</nav>

	<!-- Main Cart Section -->
	<main class="cart-container">

		<%
		Cart cart = (Cart) session.getAttribute("cart");

		int totalPrice = 0;
		boolean isCartEmpty = true;

		if (cart != null && cart.getItems() != null && !cart.getItems().isEmpty()) {

			isCartEmpty = false;

			for (CartItem cartItem : cart.getItems().values()) {
				totalPrice += cartItem.getTotalPrice();
			}
		}
		%>

		<div class="cart-layout <%=isCartEmpty ? "cart-layout-empty" : ""%>">

			<!-- Cart Items -->
			<section class="cart-items">

				<div class="restaurant-heading">
					<div>
						<h3>🍽️ Your Selected Items</h3>
						<p>From your favourite restaurants</p>
					</div>
				</div>

				<%
				if (isCartEmpty) {
				%>

				<!-- EMPTY CART -->
				<div class="empty-cart">

					<span>🛍️</span>

					<h3>Your cart is looking hungry!</h3>

					<p>Add your favourite dishes to get started.</p>

					<a href="callHome#restaurants" class="primary-link"> Explore
						dishes → </a>

				</div>

				<%
				} else {
				%>

				<!-- CART ITEMS -->
				<%
				for (CartItem cartItem : cart.getItems().values()) {
				%>

				<div class="cart-item">

					<img src="<%=cartItem.getImagePath()%>"
						alt="<%=cartItem.getItemName()%>">

					<div class="item-details">

						<h3><%=cartItem.getItemName()%></h3>

						<p class="item-price">
							₹<%=cartItem.getPrice()%>
						</p>

						<form action="callCart" method="post">

							<input type="hidden" name="action" value="delete"> <input
								type="hidden" name="restaurentId"
								value="<%=cartItem.getRestId()%>"> <input type="hidden"
								name="menuId" value="<%=cartItem.getMenuId()%>">

							<button type="submit" class="remove-btn">Remove</button>

						</form>

					</div>

					<div class="quantity-control">

						<!-- Decrease Quantity -->
						<form action="callCart" method="post">

							<input type="hidden" name="menuId"
								value="<%=cartItem.getMenuId()%>"> <input type="hidden"
								name="restaurentId" value="<%=cartItem.getRestId()%>"> <input
								type="hidden" name="action" value="update"> <input
								type="hidden" name="quantity" value="-1">

							<button type="submit">−</button>

						</form>

						<span><%=cartItem.getQuantity()%></span>

						<!-- Increase Quantity -->
						<form action="callCart" method="post">

							<input type="hidden" name="menuId"
								value="<%=cartItem.getMenuId()%>"> <input type="hidden"
								name="restaurentId" value="<%=cartItem.getRestId()%>"> <input
								type="hidden" name="action" value="update"> <input
								type="hidden" name="quantity" value="1">

							<button type="submit">+</button>

						</form>

					</div>

					<div class="item-total">
						<strong> ₹<%=cartItem.getTotalPrice()%>
						</strong>
					</div>

				</div>

				<%
				}
				%>

				<!-- Add More Items -->
				<a
					href="menu?restaurentId=<%=session.getAttribute("restaurentId")%>"
					class="add-more"> <span>＋</span> Add More Items

				</a>

				<%
				}
				%>

			</section>

			<!-- Order Summary -->
			<%
			if (!isCartEmpty) {
			%>

			<aside class="order-summary">

				<h2>Order Summary</h2>

				<div class="summary-row">
					<span>Item Total</span> <span>₹<%=totalPrice%></span>
				</div>

				<%
				int delFee = 0;

				if (totalPrice >= 499 || totalPrice == 0) {
					delFee = 0;
				} else {
					delFee = 30;
				}
				%>

				<div class="summary-row">
					<span>Delivery Fee</span> <span>₹<%=delFee%></span>
				</div>

				<div class="summary-row">
					<span>Platform Fee</span> <span>₹5</span>
				</div>

				<%
				int GST = (int) (totalPrice * 0.05f);
				%>

				<div class="summary-row">
					<span>GST &amp; Taxes</span> <span>₹<%=GST%></span>
				</div>


				<div class="summary-divider"></div>

				<!-- Grand Total -->
				<div class="total-row">

					<strong>Grand Total</strong> <strong> ₹<%=totalPrice + delFee + GST + 5%>
					</strong>

				</div>

				<a href="<%=request.getContextPath()%>/callCheckOut"
					class="checkout-btn"> 
					Proceed to Checkout <span>→</span>
				</a>
				<p class="secure-text">🔒 Safe and secure checkout</p>

			</aside>

			<%
			}
			%>

		</div>

	</main>

	<!-- Footer -->
	<footer class="footer">

		<h2>
			OotaReady<span>.</span>
		</h2>

		<p>Good food. Great mood. Delivered with love.</p>

		<p class="copyright">© 2026 OotaReady. All rights reserved.</p>

	</footer>

</body>
</html>
