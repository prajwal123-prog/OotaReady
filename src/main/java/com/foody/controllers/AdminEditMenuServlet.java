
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

@WebServlet("/adminEditMenu")
public class AdminEditMenuServlet extends HttpServlet {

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
            int menuId = Integer.parseInt(req.getParameter("menuId"));
            int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

            MenuDAOImpl menuDAO = new MenuDAOImpl();
            Menu menu = menuDAO.getMenu(menuId);

            if (menu == null || menu.getRestId() != restaurantId) {
                resp.sendRedirect(req.getContextPath()
                        + "/adminMenus?restaurantId=" + restaurantId
                        + "&error=notfound");
                return;
            }

            req.setAttribute("menu", menu);
            req.setAttribute("restaurantId", restaurantId);

            req.getRequestDispatcher("/WEB-INF/admin/admin-edit-menu.jsp")
               .forward(req, resp);

        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/adminRestaurants?error=invalid");
        }
    }
}
