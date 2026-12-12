
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.Map, java.util.Collections, com.foody.model.User" %>

<%
    User admin = (User) session.getAttribute("user");

    if (admin == null || !"admin".equalsIgnoreCase(admin.getRole())) {
        response.sendRedirect(request.getContextPath() + "/signin.html");
        return;
    }

    String adminName = admin.getName();

    int totalOrders = request.getAttribute("totalOrders") != null
            ? (Integer) request.getAttribute("totalOrders") : 0;

    double totalRevenue = request.getAttribute("totalRevenue") != null
            ? (Double) request.getAttribute("totalRevenue") : 0.0;

    int totalCustomers = request.getAttribute("totalCustomers") != null
            ? (Integer) request.getAttribute("totalCustomers") : 0;

    int totalRestaurants = request.getAttribute("totalRestaurants") != null
            ? (Integer) request.getAttribute("totalRestaurants") : 0;

    Map<String, Integer> orderStatusCounts =
            (Map<String, Integer>) request.getAttribute("orderStatusCounts");

    Map<String, Integer> paymentMethodCounts =
            (Map<String, Integer>) request.getAttribute("paymentMethodCounts");

    if (orderStatusCounts == null) {
        orderStatusCounts = Collections.emptyMap();
    }

    if (paymentMethodCounts == null) {
        paymentMethodCounts = Collections.emptyMap();
    }

    String[] statusKeys = {
        "PENDING",
        "CONFIRMED",
        "PREPARING",
        "OUT_FOR_DELIVERY",
        "DELIVERED",
        "CANCELLED"
    };

    String[] statusLabels = {
        "Pending",
        "Confirmed",
        "Preparing",
        "Out for Delivery",
        "Delivered",
        "Cancelled"
    };

    String[] paymentKeys = {
        "COD",
        "UPI",
        "CARD",
        "NET_BANKING"
    };

    String[] paymentLabels = {
        "Cash on Delivery",
        "UPI",
        "Card",
        "Net Banking"
    };

    int totalPaymentOrders = 0;

    for (String key : paymentKeys) {
        totalPaymentOrders += paymentMethodCounts.getOrDefault(key, 0);
    }
%>

<%!
    private String escapeReportHtml(String value) {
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

    <title>Reports | OotaReady Admin</title>

    <link rel="stylesheet"
        href="<%= request.getContextPath() %>/admin-dashboard.css">

    <link rel="stylesheet"
        href="<%= request.getContextPath() %>/admin-reports.css">

</head>

<body>

<div class="admin-layout">

    <!-- SIDEBAR -->
    <aside class="sidebar">

        <div class="logo">
            Oota<span>Ready</span>
            <small>ADMIN PANEL</small>
        </div>

        <nav class="sidebar-nav">

            <a href="<%= request.getContextPath() %>/adminDashboard"
                class="nav-link">
                Dashboard
            </a>

            <a href="<%= request.getContextPath() %>/adminRestaurants"
                class="nav-link">
                Restaurants
            </a>

            <a href="<%= request.getContextPath() %>/adminRestaurants?section=menu"
                class="nav-link">
                Menu Management
            </a>

            <a href="<%= request.getContextPath() %>/adminOrders"
                class="nav-link">
                Orders
            </a>

            <a href="<%= request.getContextPath() %>/adminCustomers"
                class="nav-link">
                Customers
            </a>

            <a href="<%= request.getContextPath() %>/adminReports"
                class="nav-link active">
                Reports
            </a>

        </nav>

        <div class="sidebar-bottom">

            <a href="<%= request.getContextPath() %>/callLogout"
                class="logout-link">
                Logout
            </a>

        </div>

    </aside>


    <!-- MAIN CONTENT -->
    <main class="main-content">


        <!-- TOPBAR -->
        <header class="topbar">

            <div>
                <p class="welcome-label">ADMINISTRATION</p>
                <h1>Reports & Analytics</h1>
            </div>

            <div class="admin-profile">

                <div class="admin-avatar">

                    <%= adminName != null && !adminName.trim().isEmpty()
                            ? escapeReportHtml(adminName.substring(0, 1).toUpperCase())
                            : "A" %>

                </div>

                <div>
                    <strong><%= escapeReportHtml(adminName) %></strong>
                    <span>Administrator</span>
                </div>

            </div>

        </header>


        <!-- PAGE INTRODUCTION -->
        <section class="report-welcome">

            <div>

                <p class="welcome-label">BUSINESS INSIGHTS</p>

                <h2>Reports & Analytics</h2>

                <p>
                    Monitor your platform performance and understand your business activity.
                </p>

            </div>

            <div class="report-welcome-icon">
                OR
            </div>

        </section>


        <!-- BUSINESS STATISTICS -->
        <section class="report-overview-section">

            <div class="report-section-heading">

                <div>
                    <h2>Business Overview</h2>
                    <p>Your overall platform statistics</p>
                </div>

            </div>


            <div class="report-stats-grid">


                <!-- TOTAL ORDERS -->
                <div class="report-stat-card">

                    <div class="report-stat-icon orders-icon">
                        O
                    </div>

                    <div class="report-stat-details">

                        <span>Total Orders</span>

                        <h3><%= totalOrders %></h3>

                        <p>All order records</p>

                    </div>

                </div>


                <!-- TOTAL REVENUE -->
                <div class="report-stat-card">

                    <div class="report-stat-icon revenue-icon">
                        ₹
                    </div>

                    <div class="report-stat-details">

                        <span>Delivered Revenue</span>

                        <h3>₹<%= String.format("%.2f", totalRevenue) %></h3>

                        <p>Revenue from delivered orders</p>

                    </div>

                </div>


                <!-- TOTAL CUSTOMERS -->
                <div class="report-stat-card">

                    <div class="report-stat-icon customers-icon">
                        C
                    </div>

                    <div class="report-stat-details">

                        <span>Total Customers</span>

                        <h3><%= totalCustomers %></h3>

                        <p>Registered customer accounts</p>

                    </div>

                </div>


                <!-- TOTAL RESTAURANTS -->
                <div class="report-stat-card">

                    <div class="report-stat-icon restaurants-icon">
                        R
                    </div>

                    <div class="report-stat-details">

                        <span>Total Restaurants</span>

                        <h3><%= totalRestaurants %></h3>

                        <p>Including inactive restaurants</p>

                    </div>

                </div>


            </div>

        </section>


        <!-- ORDER STATUS REPORT -->
        <section class="report-section">

            <div class="report-section-heading">

                <div>

                    <h2>Order Status Report</h2>

                    <p>
                        Distribution of orders across different statuses
                    </p>

                </div>

                <span class="report-total">
                    <%= totalOrders %> Orders
                </span>

            </div>


            <div class="report-list">

                <%
                    for (int i = 0; i < statusKeys.length; i++) {

                        int count =
                                orderStatusCounts.getOrDefault(statusKeys[i], 0);

                        int percentage = totalOrders > 0
                                ? (int) Math.round(count * 100.0 / totalOrders)
                                : 0;

                        String statusClass =
                                statusKeys[i].toLowerCase().replace("_", "-");
                %>

                <div class="report-list-item">

                    <div class="report-item-heading">

                        <span class="report-status-label <%= statusClass %>">
                            <%= statusLabels[i] %>
                        </span>

                        <strong>
                            <%= count %>
                            <small>(<%= percentage %>%)</small>
                        </strong>

                    </div>

                    <div class="report-progress-track">

                        <div class="report-progress-fill <%= statusClass %>"
                             style="width: <%= percentage %>%;">
                        </div>

                    </div>

                </div>

                <%
                    }
                %>

            </div>

        </section>


        <!-- PAYMENT METHOD REPORT -->
        <section class="report-section">

            <div class="report-section-heading">

                <div>

                    <h2>Payment Method Report</h2>

                    <p>
                        Orders grouped by selected payment methods
                    </p>

                </div>

                <span class="report-total">
                    <%= totalPaymentOrders %> Payments
                </span>

            </div>


            <div class="payment-report-grid">

                <%
                    for (int i = 0; i < paymentKeys.length; i++) {

                        int count =
                                paymentMethodCounts.getOrDefault(paymentKeys[i], 0);

                        int percentage = totalPaymentOrders > 0
                                ? (int) Math.round(count * 100.0 / totalPaymentOrders)
                                : 0;

                        String paymentClass =
                                paymentKeys[i].toLowerCase().replace("_", "-");
                %>

                <div class="payment-report-card">

                    <div class="payment-card-heading">

                        <h3><%= paymentLabels[i] %></h3>

                        <span class="payment-count">
                            <%= count %>
                        </span>

                    </div>

                    <div class="payment-progress-track">

                        <div class="payment-progress-fill <%= paymentClass %>"
                             style="width: <%= percentage %>%;">
                        </div>

                    </div>

                    <p><%= percentage %>% of all orders</p>

                </div>

                <%
                    }
                %>

            </div>

        </section>


        <!-- REPORT INFORMATION -->
        <section class="report-note">

            <h3>Report Information</h3>

            <p>
                Total revenue represents the sum of delivered orders only.
                Order and payment reports include all recorded orders,
                regardless of their current status.
            </p>

        </section>


        <!-- FOOTER -->
        <footer class="admin-footer">

            © 2026 OotaReady. Admin Dashboard.

        </footer>

    </main>

</div>

</body>
</html>
