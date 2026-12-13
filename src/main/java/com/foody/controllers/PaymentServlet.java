
package com.foody.controllers;

import java.io.IOException;

import com.foody.daoimpl.AddressDAOImpl;
import com.foody.daoimpl.OrderDAOImpl;
import com.foody.daoimpl.OrderItemDAOImpl;

import com.foody.model.Address;
import com.foody.model.Cart;
import com.foody.model.CartItem;
import com.foody.model.Order;
import com.foody.model.OrderItem;
import com.foody.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callPayment")
public class PaymentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check customer login
        if (session == null || session.getAttribute("user") == null) {

            resp.sendRedirect(req.getContextPath() + "/signin.html");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (!"customer".equalsIgnoreCase(user.getRole())) {

            resp.sendRedirect(req.getContextPath() + "/callHome");
            return;
        }

        // Get customer's cart
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.getItems() == null
                || cart.getItems().isEmpty()) {

            resp.sendRedirect(req.getContextPath() + "/cart.jsp");
            return;
        }

        // Get restaurant ID
        Integer restaurantId =
                (Integer) session.getAttribute("restaurentId");

        if (restaurantId == null) {

            resp.sendRedirect(req.getContextPath() + "/cart.jsp");
            return;
        }

        int userId = user.getId();

        // Get selected payment method
        String paymentMethod = req.getParameter("payment");

        if (paymentMethod == null || paymentMethod.trim().isEmpty()) {

            resp.sendRedirect(req.getContextPath() + "/callCheckOut");
            return;
        }

        paymentMethod = paymentMethod.trim().toUpperCase();

        // Check payment method
        if (!paymentMethod.equals("COD")
                && !paymentMethod.equals("UPI")
                && !paymentMethod.equals("CARD")
                && !paymentMethod.equals("NET_BANKING")) {

            resp.sendRedirect(req.getContextPath() + "/callCheckOut");
            return;
        }

        // =====================================
        // RETRIEVE DELIVERY ADDRESS
        // =====================================

        AddressDAOImpl addressDAO = new AddressDAOImpl();

        Integer selectedAddressId =
                (Integer) session.getAttribute("selectedAddressId");

        Address deliveryAddress = null;

        // Get selected address
        if (selectedAddressId != null) {

            deliveryAddress = addressDAO.getAddressById(
                    selectedAddressId, userId);
        }

        // Use default address if no address is selected
        if (deliveryAddress == null) {

            deliveryAddress = addressDAO.getDefaultAddress(userId);
        }

        // Stop order placement if no address exists
        if (deliveryAddress == null) {

            resp.sendRedirect(
                    req.getContextPath() + "/changeAddress?error=noaddress");
            return;
        }

        // Maintain selected address in session
        session.setAttribute(
                "selectedAddressId",
                deliveryAddress.getAddressId());


        // =====================================
        // CALCULATE ORDER AMOUNT
        // =====================================

        double totalAmount = 0;
        double grandTotal = 0;
        double GST = 0;

        int deliveryFee = 0;
        int platformFee = 5;

        // Calculate total price of cart items
        for (CartItem cartItem : cart.getItems().values()) {

            totalAmount += cartItem.getTotalPrice();
        }

        // Calculate GST
        GST = totalAmount * 0.05;

        // Calculate delivery fee
        if (totalAmount >= 499) {

            deliveryFee = 0;

        } else {

            deliveryFee = 30;
        }

        // Calculate grand total
        grandTotal = totalAmount + GST + platformFee + deliveryFee;


        // =====================================
        // CREATE ORDER
        // =====================================

        Order order = new Order(
                userId,
                restaurantId,
                grandTotal,
                "PENDING",
                paymentMethod
        );

        // Save delivery address with the order

        order.setDeliveryFullName(deliveryAddress.getFullName());

        order.setDeliveryMobile(deliveryAddress.getMobile());

        order.setDeliveryHouse(deliveryAddress.getHouse());

        order.setDeliveryStreet(deliveryAddress.getStreet());

        order.setDeliveryLandmark(deliveryAddress.getLandmark());

        order.setDeliveryCity(deliveryAddress.getCity());

        order.setDeliveryState(deliveryAddress.getState());

        order.setDeliveryPincode(deliveryAddress.getPincode());

        order.setDeliveryAddressType(deliveryAddress.getAddressType());

        order.setDeliveryInstructions(deliveryAddress.getInstructions());


        // Save order in database
        OrderDAOImpl orderDAO = new OrderDAOImpl();

        int orderId = orderDAO.addOrders(order);


        // =====================================
        // SAVE ORDER ITEMS
        // =====================================

        if (orderId > 0) {

            OrderItemDAOImpl orderItemDAO = new OrderItemDAOImpl();

            for (CartItem cartItem : cart.getItems().values()) {

                int menuId = cartItem.getMenuId();

                int quantity = cartItem.getQuantity();

                double totalPrice = cartItem.getTotalPrice();

                OrderItem orderItem = new OrderItem(
                        orderId,
                        menuId,
                        quantity,
                        totalPrice
                );

                orderItemDAO.addItem(orderItem);
            }

            // Clear cart after successful order
            session.removeAttribute("cart");

            session.removeAttribute("restaurentId");

         // Send order details to success page
            req.setAttribute("orderId", orderId);

            req.setAttribute("grandTotal", grandTotal);

            req.setAttribute("deliveryAddress", deliveryAddress);

            req.setAttribute("paymentMethod", paymentMethod);

            req.getRequestDispatcher("/ordersuccess.jsp")
                    .forward(req, resp);
            return;

        } else {

            System.out.println(
                    "Order insertion failed. Check OrderDAOImpl.");

            resp.sendRedirect(
                    req.getContextPath() + "/callCheckOut?error=orderfailed");

            return;
        }

    }
}
