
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

@WebServlet("/adminDeactivateRestaurant")
public class AdminDeactivateRestaurantServlet extends HttpServlet {

    private RestaurentDAO restaurentDAO;

    @Override
    public void init() throws ServletException {
        restaurentDAO = new RestDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check login
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/signin.html");
            return;
        }

        // Check admin permission
        User user = (User) session.getAttribute("user");

        if (!"admin".equalsIgnoreCase(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/callHome");
            return;
        }

        try {
            int restaurantId = Integer.parseInt(
                    req.getParameter("restaurantId"));

            Restaurent restaurant =
                    restaurentDAO.getRestaurent(restaurantId);

            if (restaurant == null) {
                resp.sendRedirect(
                        req.getContextPath() + "/adminRestaurants?error=notfound");
                return;
            }

            // Soft delete: preserve restaurant and order history
            restaurant.setActive(false);

            restaurentDAO.updateRestaurent(restaurant);

            resp.sendRedirect(
                    req.getContextPath() + "/adminRestaurants?success=deactivated");

        } catch (IllegalArgumentException e) {

            resp.sendRedirect(
                    req.getContextPath() + "/adminRestaurants?error=invalid");

        }
    }
}
