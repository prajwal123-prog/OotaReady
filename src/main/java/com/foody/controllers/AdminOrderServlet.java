
package com.foody.controllers;

import java.io.IOException;
import java.util.List;

import com.foody.daoimpl.OrderDAOImpl;
import com.foody.model.Order;
import com.foody.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminOrders")
public class AdminOrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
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

        // Fetch all orders
        OrderDAOImpl orderDAO = new OrderDAOImpl();

        List<Order> orders = orderDAO.getAllOrders();

        req.setAttribute("orders", orders);

        // Open order management page
        RequestDispatcher rd =
                req.getRequestDispatcher("/WEB-INF/admin/admin-orders.jsp");

        rd.forward(req, resp);
    }
}
