
package com.foody.controllers;

import java.io.IOException;
import java.util.List;

import com.foody.dao.RestaurentDAO;
import com.foody.daoimpl.RestDAOImpl;
import com.foody.model.Restaurent;
import com.foody.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminRestaurants")
public class AdminRestaurantServlet extends HttpServlet {

    private RestaurentDAO restaurentDAO;

    @Override
    public void init() {
        restaurentDAO = new RestDAOImpl();
    }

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

        List<Restaurent> restaurants = restaurentDAO.getAllRestaurent();

        req.setAttribute("restaurants", restaurants);

        req.getRequestDispatcher("/WEB-INF/admin/admin-restaurants.jsp")
           .forward(req, resp);
    }
}
