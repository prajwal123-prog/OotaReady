
package com.foody.controllers;

import java.io.IOException;

import com.foody.daoimpl.MenuDAOImpl;
import com.foody.model.Menu;
import com.foody.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminUpdateMenu")
public class AdminUpdateMenuServlet extends HttpServlet {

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

        String contextPath = req.getContextPath();

        try {
            int menuId = Integer.parseInt(req.getParameter("menuId"));
            int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

            String itemName = req.getParameter("itemName");
            String description = req.getParameter("description");
            String category = req.getParameter("category");
            String imagePath = req.getParameter("imagePath");

            double price = Double.parseDouble(req.getParameter("price"));

            boolean isAvailable =
                    Boolean.parseBoolean(req.getParameter("isAvailable"));

            boolean isPopular =
                    Boolean.parseBoolean(req.getParameter("isPopular"));

            if (menuId <= 0 || restaurantId <= 0
                    || itemName == null || itemName.trim().isEmpty()
                    || category == null || category.trim().isEmpty()
                    || price <= 0 || Double.isNaN(price)
                    || Double.isInfinite(price)) {

                resp.sendRedirect(contextPath
                        + "/adminMenus?restaurantId=" + restaurantId
                        + "&error=invalid");
                return;
            }

            MenuDAOImpl menuDAO = new MenuDAOImpl();

            Menu menu = menuDAO.getMenu(menuId);

            if (menu == null || menu.getRestId() != restaurantId) {
                resp.sendRedirect(contextPath
                        + "/adminMenus?restaurantId=" + restaurantId
                        + "&error=notfound");
                return;
            }

            menu.setItemName(itemName.trim());
            menu.setDescription(description);
            menu.setPrice(price);
            menu.setCategory(category.trim());
            menu.setImagePath(imagePath);
            menu.setAvailable(isAvailable);
            menu.setPopular(isPopular);

            menuDAO.updateMenu(menu);

            resp.sendRedirect(contextPath
                    + "/adminMenus?restaurantId=" + restaurantId
                    + "&success=updated");

        } catch (NumberFormatException e) {
            resp.sendRedirect(contextPath + "/adminRestaurants?error=invalid");
        }
    }
}
