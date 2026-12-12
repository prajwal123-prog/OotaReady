
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.foody.model.Cart, com.foody.model.CartItem, com.foody.model.Address, com.foody.model.User, java.util.HashMap" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !"customer".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/signin.html");
        return;
    }

    Address selectedAddress =
            (Address) request.getAttribute("selectedAddress");

    Cart cart = (Cart) session.getAttribute("cart");

    double totalPrice = 0.0;

    if (cart != null && cart.getItems() != null) {

        for (CartItem cartItem : cart.getItems().values()) {
            totalPrice += cartItem.getTotalPrice();
        }
    }

    double gst = totalPrice * 0.05;

    int delFee = (totalPrice >= 499 || totalPrice == 0) ? 0 : 30;

    int platformFee = 5;

    double grandTotal = totalPrice + gst + delFee + platformFee;
%>

<%!
    private String escapeCheckout(String value) {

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

    <title>Checkout | OotaReady</title>

    <link rel="stylesheet"
        href="<%= request.getContextPath() %>/checkout.css">

</head>

<body>

    <!-- NAVBAR -->

    <header class="navbar">

        <div class="logo">
            Oota<span>Ready</span>
        </div>

        <nav>

            <a href="<%= request.getContextPath() %>/callHome">
                Home
            </a>

            <a href="<%= request.getContextPath() %>/callHome#restaurants">
                Restaurants
            </a>

            <a href="<%= request.getContextPath() %>/cart.jsp">
                Cart
            </a>

        </nav>

    </header>


    <main class="checkout-container">

        <div class="back-to-cart">

            <a href="<%= request.getContextPath() %>/cart.jsp">
                <span>←</span> Back to Cart
            </a>

        </div>


        <h1>Checkout</h1>

        <p class="subtitle">
            Complete your order in a few simple steps.
        </p>


        <form action="<%= request.getContextPath() %>/callCheckOut"
              method="post">

            <div class="checkout-layout">

                <!-- LEFT SECTION -->

                <section class="checkout-left">


                    <!-- DELIVERY ADDRESS -->

                    <div class="checkout-card">

                        <div class="section-heading">

                            <h2>Delivery Address</h2>

                            <a href="<%= request.getContextPath() %>/changeAddress"
                               class="change-link">

                                Change Address

                            </a>

                        </div>


                        <% if (selectedAddress != null) { %>


                            <div class="selected-address">

                                <div class="address-icon">
                                    ⌂
                                </div>


                                <div class="address-details">

                                    <div class="address-title">

                                        <h3>
                                            <%= escapeCheckout(selectedAddress.getFullName()) %>
                                        </h3>

                                        <span class="address-tag">
                                            <%= escapeCheckout(selectedAddress.getAddressType()) %>
                                        </span>

                                    </div>


                                    <p>
                                        <%= escapeCheckout(selectedAddress.getHouse()) %>,
                                        <%= escapeCheckout(selectedAddress.getStreet()) %>
                                    </p>


                                    <% if (selectedAddress.getLandmark() != null
                                            && !selectedAddress.getLandmark().trim().isEmpty()) { %>

                                        <p>
                                            Near <%= escapeCheckout(selectedAddress.getLandmark()) %>
                                        </p>

                                    <% } %>


                                    <p>
                                        <%= escapeCheckout(selectedAddress.getCity()) %>,
                                        <%= escapeCheckout(selectedAddress.getState()) %>
                                        - <%= escapeCheckout(selectedAddress.getPincode()) %>
                                    </p>


                                    <p class="phone">
                                        Mobile: +91 <%= escapeCheckout(selectedAddress.getMobile()) %>
                                    </p>


                                    <% if (selectedAddress.getInstructions() != null
                                            && !selectedAddress.getInstructions().trim().isEmpty()) { %>

                                        <p class="delivery-instructions">
                                            Instructions:
                                            <%= escapeCheckout(selectedAddress.getInstructions()) %>
                                        </p>

                                    <% } %>


                                    <% if (selectedAddress.isDefault()) { %>

                                        <span class="address-tag">
                                            DEFAULT ADDRESS
                                        </span>

                                    <% } %>

                                </div>

                            </div>


                        <% } else { %>


                            <div class="no-address-message">

                                <h3>No delivery address selected</h3>

                                <p>
                                    Please add and select a delivery address before proceeding.
                                </p>

                                <a href="<%= request.getContextPath() %>/changeAddress"
                                   class="change-link">

                                    + Add Delivery Address

                                </a>

                            </div>


                        <% } %>

                    </div>


                    <!-- PAYMENT METHOD -->

                    <div class="checkout-card">

                        <h2>Select Payment Method</h2>

                        <div class="payment-options">


                            <label class="payment-option">

                                <input type="radio"
                                       name="payment"
                                       value="UPI"
                                       checked>

                                <span class="payment-icon">📱</span>

                                <div>

                                    <h3>UPI</h3>

                                    <p>Google Pay, PhonePe, Paytm</p>

                                </div>

                            </label>


                            <label class="payment-option">

                                <input type="radio"
                                       name="payment"
                                       value="CARD">

                                <span class="payment-icon">💳</span>

                                <div>

                                    <h3>Credit / Debit Card</h3>

                                    <p>Pay securely using your card</p>

                                </div>

                            </label>


                            <label class="payment-option">

                                <input type="radio"
                                       name="payment"
                                       value="NET_BANKING">

                                <span class="payment-icon">🏦</span>

                                <div>

                                    <h3>Net Banking</h3>

                                    <p>All major banks supported</p>

                                </div>

                            </label>


                            <label class="payment-option">

                                <input type="radio"
                                       name="payment"
                                       value="COD">

                                <span class="payment-icon">💵</span>

                                <div>

                                    <h3>Cash on Delivery</h3>

                                    <p>Pay when your order arrives</p>

                                </div>

                            </label>


                        </div>

                    </div>


                </section>


                <!-- RIGHT SECTION -->

                <aside class="checkout-right">

                    <div class="checkout-card order-card">

                        <h2>Order Summary</h2>

                        <div class="order-subtitle">

                            <p>
                                Review your items before placing your order.
                            </p>

                        </div>


                        <!-- ORDER ITEMS -->

                        <div class="order-items">

                            <%

                                if (cart != null && cart.getItems() != null) {

                                    for (CartItem cartItems : cart.getItems().values()) {

                            %>

                            <div class="order-item">

                                <div class="item-details">

                                    <h4>
                                        <%= escapeCheckout(cartItems.getItemName()) %>
                                    </h4>

                                    <p>
                                        Quantity: <%= cartItems.getQuantity() %>
                                    </p>

                                </div>

                                <strong>
                                    ₹<%= String.format("%.2f", cartItems.getTotalPrice()) %>
                                </strong>

                            </div>

                            <%

                                    }

                                }

                            %>

                        </div>


                        <!-- PRICE DETAILS -->

                        <div class="price-details">


                            <div>

                                <span>Item Total</span>

                                <strong>
                                    ₹<%= String.format("%.2f", totalPrice) %>
                                </strong>

                            </div>


                            <div>

                                <span>Delivery Fee</span>

                                <% if (delFee == 0) { %>

                                    <strong class="free-delivery">
                                        <del>₹30</del> FREE
                                    </strong>

                                <% } else { %>

                                    <strong>
                                        ₹<%= delFee %>
                                    </strong>

                                <% } %>

                            </div>


                            <% if (totalPrice > 0 && totalPrice < 499) { %>

                                <p class="free-delivery-message">

                                    Add ₹<%= String.format("%.2f", 499 - totalPrice) %>
                                    more to get FREE delivery!

                                </p>

                            <% } else if (totalPrice >= 499) { %>

                                <p class="free-delivery-unlocked">

                                    🎉 Congratulations! You've unlocked FREE delivery.

                                </p>

                            <% } %>


                            <div>

                                <span>Platform Fee</span>

                                <strong>₹<%= platformFee %></strong>

                            </div>


                            <div>

                                <span>Taxes (5% GST)</span>

                                <strong>
                                    ₹<%= String.format("%.2f", gst) %>
                                </strong>

                            </div>


                        </div>


                        <!-- GRAND TOTAL -->

                        <div class="grand-total">

                            <span>Grand Total</span>

                            <strong>
                                ₹<%= String.format("%.2f", grandTotal) %>
                            </strong>

                        </div>


                        <!-- PROCEED TO PAYMENT -->

                        <input type="submit"
                               class="place-order-btn"
                               value="Proceed to Payment"
                               <%= selectedAddress == null || cart == null
                                        || cart.getItems() == null
                                        || cart.getItems().isEmpty()
                                        ? "disabled" : "" %>>


                        <% if (selectedAddress == null) { %>

                            <p class="secure-text">
                                Please add a delivery address to continue.
                            </p>

                        <% } else { %>

                            <p class="secure-text">
                                🔒 Your payment information is secure.
                            </p>

                        <% } %>


                    </div>

                </aside>

            </div>

        </form>

    </main>

</body>
</html>
