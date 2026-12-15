
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List, com.foody.model.Menu, com.foody.model.Address, com.foody.model.User"%>

<%
    // ADDED: Get delivery address from MenuServlet
    Address deliveryAddress =
            (Address) request.getAttribute("deliveryAddress");

    // ADDED: Check logged-in customer
    User loggedInUser =
            (User) session.getAttribute("user");

    boolean customerLoggedIn = loggedInUser != null
            && "customer".equalsIgnoreCase(loggedInUser.getRole());
%>

<%!
    // ADDED: Safely display customer address information
    private String escapeMenuText(String value) {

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

    <title>OotaReady | Menu</title>

    <link rel="stylesheet" href="menu.css">

    <!-- Existing Menu Search JavaScript -->
    <script src="<%= request.getContextPath() %>/menu-search.js" defer></script>

</head>

<body>

    <!-- Navigation Bar -->

    <nav class="navbar">

        <a href="<%= request.getContextPath() %>/callHome" class="logo">
            OotaReady<span>.</span>
        </a>

        <!-- DELIVERY LOCATION - DYNAMIC -->

        <a href="<%= request.getContextPath() %>/changeAddress"
           class="location">

            <span>📍</span>

            <div>

                <small>Deliver to</small>

                <strong>

                    <% if (deliveryAddress != null) { %>

                        <%= escapeMenuText(deliveryAddress.getCity()) %>
                        - <%= escapeMenuText(deliveryAddress.getPincode()) %>

                    <% } else if (customerLoggedIn) { %>

                        Add Delivery Address

                    <% } else { %>

                        Set Delivery Location

                    <% } %>

                    ▾

                </strong>

            </div>

        </a>


        <!-- EXISTING SEARCH BAR -->

        <div class="search-box">

            <span>⌕</span>

            <!-- Existing Search Input ID -->

            <input
                type="text"
                id="menuSearchInput"
                placeholder="Search food or dishes..."
                autocomplete="off">

            <!-- Existing Search Button ID -->

            <button type="button" id="menuSearchButton">
                Search
            </button>

        </div>


        <!-- EXISTING NAVIGATION LINKS -->

        <div class="nav-links">

            <a href="callHome">Home</a>

            <a href="callHome#restaurants">Restaurants</a>

            <a href="callHome#popular">Dishes</a>

            <a href="cart.jsp">Cart 🛒</a>

            <a href="signin.html" class="signin">Sign In</a>

        </div>

    </nav>


    <!-- Restaurant Heading -->

    <section class="restaurant-header">

        <div>

            <span class="tag">EXPLORE OUR MENU</span>

            <h1>
                Delicious food, <span>made for you.</span>
            </h1>

            <p>
                Discover your favourite dishes, freshly prepared and delivered
                straight to your doorstep.
            </p>

            <div class="restaurant-info">

                <span>★ 4.5 Rating</span>

                <span>Fresh Food</span>

                <span>Quality Ingredients</span>

            </div>

        </div>

        <div class="restaurant-icon">🍽️</div>

    </section>


    <!-- Menu Section -->

    <main class="menu-container">

        <div class="menu-heading">

            <div>

                <span class="tag">TASTY CHOICES</span>

                <h2>Our Menu</h2>

                <p>Choose your favourite dishes from our menu.</p>

            </div>

            <span class="item-count">Popular Choices</span>

        </div>


        <!-- Category Navigation -->

        <div class="categories">

            <button class="category active">All Items</button>

        </div>


        <!-- Menu Cards -->

        <div class="menu-grid" id="menuGrid">

            <%

                List<Menu> menus =
                        (List<Menu>)request.getAttribute("menus");

                if (menus != null && !menus.isEmpty()) {

                    for(Menu menu : menus) {

            %>

            <!-- Food Card 1 -->

            <div class="food-card">

                <div class="food-image">

                    <img src="<%=menu.getImagePath() %>"
                         alt="<%=menu.getItemName()%>">

                    <span class="available">Available</span>

                </div>

                <div class="food-details">

                    <span class="food-category"><%= menu.getCategory() %>></span>

                    <h3><%=menu.getItemName() %></h3>

                    <p>
                        <%= menu.getDescription() %>
                    </p>

                    <div class="food-bottom">

                        <strong>₹<%= menu.getPrice() %></strong>

                        <form action="callCart" method="post">

                            <input type="hidden"
                                   name="menuId"
                                   value="<%=menu.getMenuID() %>">

                            <input type="hidden"
                                   name="restaurentId"
                                   value="<%=menu.getRestId() %>">

                            <input type="hidden"
                                   name="quantity"
                                   value="1">

                            <input type="hidden"
                                   name="action"
                                   value="add">

                            <input type="hidden"
                                   name="imagePath"
                                   value="<%=menu.getImagePath()%>">

                            <button type="submit">+ Add</button>

                        </form>

                    </div>

                </div>

            </div>

            <%

                    }

                }

            %>


            <%

                List<Menu> allMenus =
                        (List<Menu>)request.getAttribute("allMenus");

            %>


            <%

                if (allMenus != null && !allMenus.isEmpty()) {

                    for(Menu menu : allMenus) {

            %>

            <!-- Food Card 1 -->

            <div class="food-card">

                <div class="food-image">

                    <img src="<%=menu.getImagePath() %>"
                         alt="<%=menu.getItemName()%>">

                    <span class="available">Available</span>

                </div>

                <div class="food-details">

                    <span class="food-category"><%= menu.getCategory() %>></span>

                    <h3><%=menu.getItemName() %></h3>

                    <p>
                        <%= menu.getDescription() %>
                    </p>

                    <div class="food-bottom">

                        <strong>₹<%= menu.getPrice() %></strong>

                        <form action="callCart" method="post">

                            <input type="hidden"
                                   name="menuId"
                                   value="<%=menu.getMenuID() %>">

                            <input type="hidden"
                                   name="restaurentId"
                                   value="<%=menu.getRestId() %>">

                            <input type="hidden"
                                   name="quantity"
                                   value="1">

                            <input type="hidden"
                                   name="action"
                                   value="add">

                            <input type="hidden"
                                   name="imagePath"
                                   value="<%=menu.getImagePath()%>">

                            <button type="submit">+ Add</button>

                        </form>

                    </div>

                </div>

            </div>

            <%

                    }

                }

            %>


        </div>


        <!-- Existing No Search Results Message -->

        <p class="no-results"
           id="menuNoResults"
           hidden>

            No matching dishes found. Try another search.

        </p>


    </main>


    <!-- Footer -->

    <footer class="footer">

        <a href="home.html" class="logo">
            OotaReady<span>.</span>
        </a>

        <p>Good food. Great mood. Delivered with love.</p>

        <div class="footer-links">

            <a href="home.html">Home</a>

            <a href="#">Restaurants</a>

            <a href="#">Contact</a>

        </div>

        <small>© 2026 OotaReady. All rights reserved.</small>

    </footer>

</body>

</html>
