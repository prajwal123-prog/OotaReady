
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

@WebServlet("/adminUpdateRestaurant")
public class AdminUpdateRestaurantServlet extends HttpServlet {

    private RestaurentDAO restaurentDAO;

    @Override
    public void init() {
        restaurentDAO = new RestDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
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
            int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

            String name = req.getParameter("name");
            String cuisineType = req.getParameter("cuisineType");
            String deliveryTimeValue = req.getParameter("deliveryTime");
            String address = req.getParameter("address");
            String ratingValue = req.getParameter("rating");
            String activeValue = req.getParameter("isActive");
            String imagePath = req.getParameter("imagePath");

            if (name == null || name.trim().isEmpty()) {
                resp.sendRedirect(req.getContextPath()
                        + "/adminEditRestaurant?id=" + restaurantId + "&error=invalid");
                return;
            }

            int deliveryTime = 0;

            if (deliveryTimeValue != null && !deliveryTimeValue.trim().isEmpty()) {
                deliveryTime = Integer.parseInt(deliveryTimeValue);

                if (deliveryTime < 1 || deliveryTime > 300) {
                    throw new IllegalArgumentException("Invalid delivery time");
                }
            }

            float rating = 0.0f;

            if (ratingValue != null && !ratingValue.trim().isEmpty()) {
                rating = Float.parseFloat(ratingValue);

                if (rating < 0 || rating > 5) {
                    throw new IllegalArgumentException("Invalid rating");
                }
            }

            boolean isActive = Boolean.parseBoolean(activeValue);

            Restaurent restaurant = new Restaurent(
                    restaurantId,
                    name.trim(),
                    cuisineType != null ? cuisineType.trim() : "",
                    deliveryTime,
                    address != null ? address.trim() : "",
                    rating,
                    isActive,
                    imagePath != null ? imagePath.trim() : ""
            );

            restaurentDAO.updateRestaurent(restaurant);

            resp.sendRedirect(req.getContextPath()
                    + "/adminRestaurants?success=updated");

        } catch (IllegalArgumentException e) {

            resp.sendRedirect(req.getContextPath()
                    + "/adminAddRestaurant?error=invalid");

        }
    }
}
