
package com.foody.controllers;

import java.io.IOException;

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

@WebServlet("/adminEditRestaurant")
public class AdminEditRestaurantServlet extends HttpServlet {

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

        try {
            int restaurantId = Integer.parseInt(req.getParameter("id"));

            Restaurent restaurant = restaurentDAO.getRestaurent(restaurantId);

            if (restaurant == null) {
                resp.sendRedirect(req.getContextPath() + "/adminRestaurants?error=notfound");
                return;
            }

            req.setAttribute("restaurant", restaurant);

            req.getRequestDispatcher("/WEB-INF/admin/admin-edit-restaurant.jsp")
               .forward(req, resp);

        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/adminRestaurants?error=invalid");
        }
    }
}
