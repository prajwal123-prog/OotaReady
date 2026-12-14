
package com.foody.controllers;

import java.io.IOException;

import com.foody.daoimpl.MenuDAOImpl;
import com.foody.daoimpl.RestDAOImpl;
import com.foody.model.Menu;
import com.foody.model.Restaurent;
import com.foody.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminAddMenu")
public class AdminAddMenuServlet extends HttpServlet {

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
            resp.sendRedirect(req.getContextPath() + "/signin.html");
            return;
        }

        try {
            int restId = Integer.parseInt(req.getParameter("restaurantId"));

            RestDAOImpl restDAO = new RestDAOImpl();
            Restaurent restaurant = restDAO.getRestaurent(restId);

            if (restaurant == null) {
                resp.sendRedirect(req.getContextPath() + "/adminRestaurants");
                return;
            }

            req.setAttribute("restaurant", restaurant);

            req.getRequestDispatcher("/WEB-INF/admin/adminAddMenu.jsp").forward(req, resp);

        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/adminRestaurants");
        }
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
            resp.sendRedirect(req.getContextPath() + "/signin.html");
            return;
        }

        int restId;

        try {
            restId = Integer.parseInt(req.getParameter("restaurantId"));

            String itemName = req.getParameter("itemName");
            String description = req.getParameter("description");
            String priceValue = req.getParameter("price");
            String category = req.getParameter("category");
            String imagePath = req.getParameter("imagePath");

            if (itemName == null || itemName.trim().isEmpty()
                    || priceValue == null || category == null
                    || category.trim().isEmpty()) {

                resp.sendRedirect(req.getContextPath()
                        + "/adminAddMenu?restaurantId=" + restId);
                return;
            }

            double price = Double.parseDouble(priceValue);

            if (price <= 0 || !Double.isFinite(price)) {
                resp.sendRedirect(req.getContextPath()
                        + "/adminAddMenu?restaurantId=" + restId);
                return;
            }

            RestDAOImpl restDAO = new RestDAOImpl();
            Restaurent restaurant = restDAO.getRestaurent(restId);

            if (restaurant == null) {
                resp.sendRedirect(req.getContextPath() + "/adminRestaurants");
                return;
            }

            boolean isAvailable =
                    "true".equals(req.getParameter("isAvailable"));

            boolean isPopular =
                    "true".equals(req.getParameter("isPopular"));

            Menu menu = new Menu(
                    restId,
                    itemName.trim(),
                    description == null ? "" : description.trim(),
                    price,
                    isAvailable,
                    category.trim(),
                    imagePath == null || imagePath.trim().isEmpty()
                            ? null : imagePath.trim(),
                    isPopular
            );

            MenuDAOImpl menuDAO = new MenuDAOImpl();
            menuDAO.addMenu(menu);

            resp.sendRedirect(req.getContextPath()
                    + "/adminMenus?restaurantId=" + restId + "&success=added");

        } catch (NumberFormatException e) {

            resp.sendRedirect(req.getContextPath() + "/adminRestaurants");
        }
    }
}
