
package com.foody.controllers;

import java.io.IOException;

import com.foody.daoimpl.AdminDAOImpl;
import com.foody.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/signin.html");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (!"admin".equalsIgnoreCase(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/callHome");
            return;
        }

        AdminDAOImpl adminDAO = new AdminDAOImpl();

        req.setAttribute("totalOrders", adminDAO.getTotalOrders());
        req.setAttribute("totalRevenue", adminDAO.getTotalRevenue());
        req.setAttribute("totalCustomers", adminDAO.getTotalCustomers());
        req.setAttribute("totalRestaurants", adminDAO.getTotalRestaurants());

        req.getRequestDispatcher("/WEB-INF/admin/admin-dashboard.jsp")
           .forward(req, resp);
    }
}
