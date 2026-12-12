
package com.foody.controllers;

import java.io.IOException;
import java.util.Set;

import com.foody.daoimpl.OrderDAOImpl;
import com.foody.model.Order;
import com.foody.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminUpdateOrderStatus")
public class AdminUpdateOrderStatusServlet extends HttpServlet {

    private static final Set<String> VALID_STATUSES = Set.of(
            "PENDING",
            "CONFIRMED",
            "PREPARING",
            "OUT_FOR_DELIVERY",
            "DELIVERED",
            "CANCELLED"
    );

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Verify admin login
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/signin.html");
            return;
        }

        User admin = (User) session.getAttribute("user");

        if (!"admin".equalsIgnoreCase(admin.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/callHome");
            return;
        }

        try {

            int orderId = Integer.parseInt(req.getParameter("orderId"));
            String status = req.getParameter("status");

            // Validate order ID and status
            if (orderId <= 0 || status == null
                    || !VALID_STATUSES.contains(status)) {

                resp.sendRedirect(req.getContextPath()
                        + "/adminOrders?error=invalid");
                return;
            }

            OrderDAOImpl orderDAO = new OrderDAOImpl();

            // Verify that the order exists
            Order order = orderDAO.getOrder(orderId);

            if (order == null) {
                resp.sendRedirect(req.getContextPath()
                        + "/adminOrders?error=invalid");
                return;
            }

            // Update only the order status
            orderDAO.updateOrderStatus(orderId, status);

            resp.sendRedirect(req.getContextPath()
                    + "/adminOrders?success=updated");

        } catch (NumberFormatException e) {

            resp.sendRedirect(req.getContextPath()
                    + "/adminOrders?error=invalid");
        }
    }
}
