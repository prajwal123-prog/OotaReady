
package com.foody.controllers;

import java.io.IOException;
import java.util.List;

import com.foody.dao.MenuDAO;
import com.foody.dao.RestaurentDAO;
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

@WebServlet("/adminMenus")
public class AdminMenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check login
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/signin.html");
            return;
        }

        // Check admin role
        User user = (User) session.getAttribute("user");

        if (!"admin".equalsIgnoreCase(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/callHome");
            return;
        }

        // Get restaurant ID
        try {

            int restaurantId = Integer.parseInt(
                    req.getParameter("restaurantId"));

            // Get selected restaurant
            RestaurentDAO restaurentDAO = new RestDAOImpl();

            Restaurent restaurant =
                    restaurentDAO.getRestaurent(restaurantId);

            if (restaurant == null) {
                resp.sendRedirect(
                        req.getContextPath() + "/adminRestaurants?error=notfound");
                return;
            }

            // Get menu items belonging to this restaurant
            MenuDAO menuDAO = new MenuDAOImpl();

            List<Menu> menus = menuDAO.getAllMenu(restaurantId);

            req.setAttribute("restaurant", restaurant);
            req.setAttribute("menus", menus);

            req.getRequestDispatcher(
                    "/WEB-INF/admin/admin-menus.jsp")
                    .forward(req, resp);

        } catch (NumberFormatException e) {

            resp.sendRedirect(
                    req.getContextPath() + "/adminRestaurants?error=invalid");
        }
    }
}
