
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.foody.model.User" %>
<%@ page import="com.foody.model.Restaurent" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/signin.html");
        return;
    }

    Restaurent restaurant = (Restaurent) request.getAttribute("restaurant");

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
    <title>Add Menu Item | OotaReady Admin</title>
    <link rel="stylesheet" href="<%= contextPath %>/admin-add-menu.css">
</head>
<body>

<div class="admin-layout">

    <aside class="sidebar">
        <div class="brand">
            <h2>OotaReady</h2>
            <span>ADMIN PANEL</span>
        </div>

        <nav class="sidebar-nav">
            <a href="<%= contextPath %>/adminDashboard" class="nav-link">Dashboard</a>
            <a href="<%= contextPath %>/adminRestaurants" class="nav-link">Restaurant Management</a>
            <a href="<%= contextPath %>/adminMenus?restaurantId=<%= restaurant.getRestId() %>"
               class="nav-link active">Menu Management</a>
            <a href="<%= contextPath %>/callLogout" class="nav-link">Logout</a>
        </nav>
    </aside>

    <main class="main-content">

        <header class="topbar">
            <div>
                <h2>Add Menu Item</h2>
                <p>Add a new food item to your restaurant</p>
            </div>

            <div class="admin-profile">
                <span>Admin</span>
            </div>
        </header>

        <section class="content-section">

            <div class="page-heading">
                <div>
                    <h1>Add Food Item</h1>
                    <p>Restaurant: <strong><%= restaurant.getName() %></strong></p>
                </div>

                <a class="back-btn"
                   href="<%= contextPath %>/adminMenus?restaurantId=<%= restaurant.getRestId() %>">
                    Back to Menu
                </a>
            </div>

            <div class="table-container" style="padding: 30px;">

                <form action="<%= contextPath %>/adminAddMenu"
                      method="post">

                    <input type="hidden" name="restaurantId"
                           value="<%= restaurant.getRestId() %>">

                    <div class="form-group">
                        <label for="itemName">Food Item Name</label>
                        <input type="text" id="itemName" name="itemName"
                               placeholder="Enter food item name" required>
                    </div>

                    <div class="form-group">
                        <label for="description">Description</label>
                        <textarea id="description" name="description"
                                  placeholder="Enter food description"
                                  rows="4"></textarea>
                    </div>

                    <div class="form-group">
                        <label for="price">Price (₹)</label>
                        <input type="number" id="price" name="price"
                               placeholder="Enter price" min="0.01"
                               step="0.01" required>
                    </div>

                    <div class="form-group">
                        <label for="category">Category</label>
                        <select id="category" name="category" required>
                            <option value="">Select Category</option>
                            <option value="Breakfast">Breakfast</option>
                            <option value="Lunch">Lunch</option>
                            <option value="Dinner">Dinner</option>
                            <option value="Snacks">Snacks</option>
                            <option value="Desserts">Desserts</option>
                            <option value="Desserts">Starters</option>
                            <option value="Beverages">Beverages</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="imagePath">Image Path</label>
                        <input type="text" id="imagePath" name="imagePath"
                               placeholder="Example: images/menu/biryani.jpg">
                    </div>

                    <div class="form-group">
                        <label>
                            <input type="checkbox" name="isAvailable" value="true" checked>
                            Available
                        </label>
                    </div>

                    <div class="form-group">
                        <label>
                            <input type="checkbox" name="isPopular" value="true">
                            Mark as Popular
                        </label>
                    </div>

                    <div class="action-buttons">
                        <button type="submit" class="add-btn">Add Menu Item</button>

                        <a class="back-btn"
                           href="<%= contextPath %>/adminMenus?restaurantId=<%= restaurant.getRestId() %>">
                            Cancel
                        </a>
                    </div>

                </form>

            </div>

        </section>
    </main>
</div>

</body>
</html>
