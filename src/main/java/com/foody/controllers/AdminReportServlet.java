
package com.foody.controllers;

import java.io.IOException;
import java.util.Map;

import com.foody.daoimpl.AdminDAOImpl;
import com.foody.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminReports")
public class AdminReportServlet extends HttpServlet {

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

        // Retrieve report statistics
        AdminDAOImpl adminDAO = new AdminDAOImpl();

        req.setAttribute("totalOrders", adminDAO.getTotalOrders());
        req.setAttribute("totalRevenue", adminDAO.getTotalRevenue());
        req.setAttribute("totalCustomers", adminDAO.getTotalCustomers());
        req.setAttribute("totalRestaurants", adminDAO.getTotalRestaurants());

        Map<String, Integer> orderStatusCounts =
                adminDAO.getOrderStatusCounts();

        Map<String, Integer> paymentMethodCounts =
                adminDAO.getPaymentMethodCounts();

        req.setAttribute("orderStatusCounts", orderStatusCounts);
        req.setAttribute("paymentMethodCounts", paymentMethodCounts);

        // Open Reports page
        RequestDispatcher rd =
                req.getRequestDispatcher("/WEB-INF/admin/admin-reports.jsp");

        rd.forward(req, resp);
    }
}
