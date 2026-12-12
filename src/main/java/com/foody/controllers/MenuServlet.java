
package com.foody.controllers;

import java.io.IOException;
import java.util.List;

import com.foody.daoimpl.AddressDAOImpl;
import com.foody.daoimpl.MenuDAOImpl;
import com.foody.daoimpl.RestDAOImpl;

import com.foody.model.Address;
import com.foody.model.Menu;
import com.foody.model.Restaurent;
import com.foody.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int restaurantId;

        try {
            restaurantId = Integer.parseInt(req.getParameter("restaurentId"));
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/callHome");
            return;
        }

        // Verify that the restaurant exists and is active
        RestDAOImpl restDAO = new RestDAOImpl();

        Restaurent restaurant = restDAO.getRestaurent(restaurantId);

        if (restaurant == null || !restaurant.isActive()) {
            resp.sendRedirect(req.getContextPath() + "/callHome");
            return;
        }

        // Fetch menu items belonging to this restaurant
        MenuDAOImpl menuDAO = new MenuDAOImpl();

        List<Menu> menus = menuDAO.getAllMenu(restaurantId);

        // Hide unavailable items from customers
        menus.removeIf(menu -> !menu.getIsAvailable());

        req.setAttribute("allMenus", menus);


        // =====================================
        // FETCH CUSTOMER DELIVERY ADDRESS
        // =====================================

        HttpSession session = req.getSession(false);

        Address deliveryAddress = null;

        if (session != null && session.getAttribute("user") != null) {

            User user = (User) session.getAttribute("user");

            if ("customer".equalsIgnoreCase(user.getRole())) {

                AddressDAOImpl addressDAO = new AddressDAOImpl();

                // Get selected address ID from session
                Integer selectedAddressId =
                        (Integer) session.getAttribute("selectedAddressId");

                // Retrieve selected address
                if (selectedAddressId != null) {

                    deliveryAddress = addressDAO.getAddressById(
                            selectedAddressId, user.getId());

                    // Remove invalid address selection
                    if (deliveryAddress == null) {
                        session.removeAttribute("selectedAddressId");
                    }
                }

                // Get default address if no address is selected
                if (deliveryAddress == null) {

                    deliveryAddress =
                            addressDAO.getDefaultAddress(user.getId());

                    if (deliveryAddress != null) {

                        session.setAttribute(
                                "selectedAddressId",
                                deliveryAddress.getAddressId());
                    }
                }
            }
        }

        // Pass delivery address to menu.jsp
        req.setAttribute("deliveryAddress", deliveryAddress);


        RequestDispatcher rd =
                req.getRequestDispatcher("/menu.jsp");

        rd.forward(req, resp);
    }
}
