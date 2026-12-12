
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page
	import="java.util.List, com.foody.model.Restaurent, com.foody.model.Cart, com.foody.model.CartItem, com.foody.model.Menu, com.foody.model.Address, com.foody.model.User"%>

<%
    // Calculate cart quantity
    Cart cart = (Cart) session.getAttribute("cart");

    int cartCount = 0;

    if (cart != null && cart.getItems() != null) {

        for (CartItem cartItem : cart.getItems().values()) {

            cartCount += cartItem.getQuantity();
        }
    }

    // Get delivery address from RestaurantServlet
    Address deliveryAddress =
            (Address) request.getAttribute("deliveryAddress");

    // Check customer login
    User loggedInUser =
            (User) session.getAttribute("user");

    boolean customerLoggedIn = loggedInUser != null
            && "customer".equalsIgnoreCase(loggedInUser.getRole());

%>

<%!
    // Escape customer-provided text before displaying it
    private String escapeHomeText(String value) {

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

<meta name="theme-color" content="#ff5000">

<title>OotaReady | Food Delivered With Love</title>

<link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">

<script src="<%= request.getContextPath() %>/script.js" defer></script>

</head>


<body>


	<!-- NAVIGATION -->

	<nav class="navbar">

		<a href="<%= request.getContextPath() %>/callHome" class="logo">
			OotaReady<span>.</span>
		</a>


		<!-- DYNAMIC DELIVERY LOCATION -->

		<a href="<%= request.getContextPath() %>/changeAddress"
			class="delivery-location"> <span class="pin">📍</span> <span>

				<small>Deliver to</small> <strong> <% if (deliveryAddress != null) { %>

					<%= escapeHomeText(deliveryAddress.getCity()) %> - <%= escapeHomeText(deliveryAddress.getPincode()) %>

					<% } else if (customerLoggedIn) { %> Add Delivery Address <% } else { %>

					Set Delivery Location <% } %> ▾

			</strong>

		</span>

		</a>


		<!-- SEARCH BAR -->

		<form class="search-bar" id="searchForm">

			<span>⌕</span> <input type="search" id="searchInput"
				placeholder="Search food or restaurants..."
				aria-label="Search food or restaurants">

			<button type="submit">Search</button>

		</form>


		<!-- NAVIGATION ACTIONS -->

		<div class="nav-actions">

			<a href="#restaurants">Restaurants</a> <a href="#popular">Dishes</a>

			<a href="<%= request.getContextPath() %>/cart.jsp" class="cart-nav">

				🛒 Cart <span id="navCartCount"><%= cartCount %></span>

			</a> <a href="<%= request.getContextPath() %>/signin.html"
				class="signin-link"> Sign In </a> <a
				href="<%= request.getContextPath() %>/callProfile"
				class="profile-link"> 👤 Profile </a>

		</div>

	</nav>


	<main>


		<!-- HERO -->

		<section class="hero">

			<div class="hero-content">

				<span class="eyebrow"> GOOD FOOD, GOOD MOOD </span>

				<h1>
					Your cravings.<br> Our <span>delivery.</span>
				</h1>

				<p>From flavour-packed biryani to cheesy pizza, discover
					delicious food from your favourite restaurants, delivered to your
					doorstep.</p>

				<a href="#restaurants" class="primary-link"> Explore food <span>→</span>
				</a>


				<div class="hero-stats">

					<div>
						<strong>Fresh</strong> <small>Every order</small>
					</div>

					<div>
						<strong>Delicious</strong> <small>Every bite</small>
					</div>

					<div>
						<strong>Foodie</strong> <small>Every day</small>
					</div>

				</div>

			</div>


			<div class="hero-visual">

				<video class="hero-video" autoplay muted loop playsinline
					preload="metadata">

					<source src="<%= request.getContextPath() %>/videos/oota-hero.mp4"
						type="video/mp4">

					Your browser does not support video playback.

				</video>


				<div class="hero-badge">

					<span>🍽️</span>

					<div>

						<strong>Made for food lovers</strong> <small>Your next
							favourite meal awaits</small>

					</div>

				</div>

			</div>

		</section>



		<!-- CATEGORIES -->

		<section class="section" id="categories">

			<div class="section-heading">

				<div>

					<span class="eyebrow">EXPLORE</span>

					<h2>What are you craving?</h2>

				</div>

			</div>


			<div class="category-grid">


				<a class="category-card"
					href="<%= request.getContextPath() %>/category?category=Burgers"
					data-category="burger"> <img
					src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&amp;fit=crop&amp;w=300&amp;q=80"
					alt="Burger"
					onerror="this.onerror=null;this.src='https://placehold.co/300x200/fff0e5/ff5000?text=Burger'">

					<h3>Burgers</h3>

				</a> <a class="category-card"
					href="<%= request.getContextPath() %>/category?category=Pizza"
					data-category="pizza"> <img
					src="https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&amp;fit=crop&amp;w=300&amp;q=80"
					alt="Pizza"
					onerror="this.onerror=null;this.src='https://placehold.co/300x200/fff0e5/ff5000?text=Pizza'">

					<h3>Pizza</h3>

				</a> <a class="category-card"
					href="<%= request.getContextPath() %>/category?category=Biriyani"
					data-category="biryani"> <img
					src="https://i.pinimg.com/736x/22/7c/7a/227c7a722bf31271b6fb0966e46712d0.jpg"
					alt="Biryani"
					onerror="this.onerror=null;this.src='https://placehold.co/300x200/fff0e5/ff5000?text=Biryani'">

					<h3>Biryani</h3>

				</a> <a class="category-card"
					href="<%= request.getContextPath() %>/category?category=Desserts"
					data-category="dessert"> <img
					src="https://images.unsplash.com/photo-1551024506-0bccd828d307?auto=format&amp;fit=crop&amp;w=300&amp;q=80"
					alt="Dessert"
					onerror="this.onerror=null;this.src='https://placehold.co/300x200/fff0e5/ff5000?text=Desserts'">

					<h3>Desserts</h3>

				</a> <a class="category-card"
					href="<%= request.getContextPath() %>/category?category=Starters"
					data-category="starters"> <img
					src="https://media1.agfg.com.au/images/listing/145931/gallery/indus-indian-nepalese-restaurant-ipswich-12.jpg"
					alt="Starters"
					onerror="this.onerror=null;this.src='https://placehold.co/300x200/fff0e5/ff5000?text=Starters'">

					<h3>Starters</h3>

				</a>


			</div>

		</section>



		<!-- OFFER -->

		<section class="offer-banner">

			<div class="offer-content">

				<span class="eyebrow"> A LITTLE SOMETHING SPECIAL </span>

				<h2>
					Big flavours.<br> Happy prices.
				</h2>

				<p>Explore your next favourite meal on Foodie.</p>

				<a href="#popular" class="primary-link"> Explore dishes → </a>

			</div>


			<div class="offer-art" aria-hidden="true">🍕</div>

		</section>



		<!-- RESTAURANTS -->

		<section class="section" id="restaurants">

			<div class="section-heading">

				<div>

					<span class="eyebrow">DISCOVER PLACES</span>

					<h2>Popular restaurants</h2>

					<p class="section-description">Something delicious is waiting
						for you.</p>

				</div>

			</div>


			<div class="restaurant-grid">


				<%

                    List<Restaurent> allrestaurents =
                            (List<Restaurent>) request.getAttribute("allrestaurents");

                    if (allrestaurents != null) {

                        for (Restaurent rest : allrestaurents) {

                %>


				<a
					href="<%= request.getContextPath() %>/menu?restaurentId=<%= rest.getRestId() %>"
					style="display: block; color: #25221f !important; text-decoration: none !important;">


					<article class="restaurant-card">


						<div class="restaurant-image">

							<img src="<%= rest.getImagePath() %>"
								alt="<%= escapeHomeText(rest.getName()) %>" loading="lazy"
								onerror="this.onerror=null;this.src='https://placehold.co/600x400/fff0e5/ff5000?text=Burgers'">

						</div>


						<div class="restaurant-info">


							<div class="restaurant-title">

								<h3>
									<%= escapeHomeText(rest.getName()) %>
								</h3>

								<span class="rating"> ★ <%= rest.getRating() %>
								</span>

							</div>


							<p>
								<%= escapeHomeText(rest.getCuisineType()) %>
							</p>


							<div class="restaurant-meta">

								<span> <%= rest.getDeliveryTime() %>min
								</span>

							</div>


						</div>


					</article>


				</a>


				<%

                        }

                    }

                %>


			</div>

		</section>



		<!-- MENU AND ADD TO CART -->

		<section class="section" id="popular">


			<div class="section-heading">

				<div>

					<span class="eyebrow"> MADE TO MAKE YOU HUNGRY </span>

					<h2>Popular dishes</h2>

					<p class="section-description">Pick your favourites and add
						them to your cart.</p>

				</div>

			</div>



			<div class="food-grid" id="foodGrid">


				<%

                    List<Menu> menus =
                            (List<Menu>) request.getAttribute("menus");

                    if (menus != null) {

                        for (Menu menu : menus) {

                %>


				<article class="food-card" data-id="burger"
					data-name="Classic Burger" data-price="149" data-category="burger">


					<div class="food-image">

						<img src="<%= menu.getImagePath() %>"
							alt="<%= escapeHomeText(menu.getItemName()) %>" loading="lazy"
							onerror="this.onerror=null;this.src='https://placehold.co/500x300/fff0e5/ff5000?text=Classic+Burger'">

					</div>


					<div class="food-details">


						<span class="food-category"> <%= escapeHomeText(menu.getCategory()) %>
						</span>


						<h3>
							<%= escapeHomeText(menu.getItemName()) %>
						</h3>


						<p>
							<%= escapeHomeText(menu.getDescription()) %>
						</p>


						<div class="food-bottom">


							<strong> ₹<%= menu.getPrice() %>
							</strong>


							<form action="<%= request.getContextPath() %>/callCart"
								method="post">


								<input type="hidden" name="menuId"
									value="<%= menu.getMenuID() %>"> <input type="hidden"
									name="restaurentId" value="<%= menu.getRestId() %>"> <input
									type="hidden" name="quantity" value="1"> <input
									type="hidden" name="action" value="add"> <input
									type="hidden" name="imagePath"
									value="<%= menu.getImagePath() %>">


								<button type="submit" class="add-button" data-add="dessert">

									+ Add</button>


							</form>


						</div>


					</div>


				</article>


				<%

                        }

                    }

                %>


			</div>


			<p class="no-results" id="noResults" hidden>No matching dishes
				found. Try another search.</p>


		</section>


	</main>



	<!-- FOOTER -->

	<footer class="footer">


		<a href="<%= request.getContextPath() %>/callHome" class="logo">

			OotaReady<span>.</span>

		</a>


		<p>Good food. Great mood. Delivered with love.</p>


		<div class="footer-links">

			<a href="#restaurants">Restaurants</a> <a href="#popular">Menu</a> <a
				href="<%= request.getContextPath() %>/callProfile"> My Account </a>

		</div>


		<p class="copyright">© 2026 OotaReady. All rights reserved.</p>


	</footer>



	<!-- TOAST MESSAGE -->

	<div class="toast" id="toast" role="status" aria-live="polite"></div>


</body>

</html>
