
package com.foody.controllers;

import java.io.IOException;
import java.sql.SQLException;

import com.foody.daoimpl.MenuDAOImpl;
import com.foody.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminDeleteMenu")
public class AdminDeleteMenuServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check admin login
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
            int menuId = Integer.parseInt(req.getParameter("menuId"));
            int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

            MenuDAOImpl menuDAO = new MenuDAOImpl();

            menuDAO.deleteMenu(menuId);

            resp.sendRedirect(req.getContextPath()
                    + "/adminMenus?restaurantId=" + restaurantId
                    + "&success=deleted");

        } catch (NumberFormatException e) {

            resp.sendRedirect(req.getContextPath()
                    + "/adminRestaurants?error=invalid");

        }
    }
}
