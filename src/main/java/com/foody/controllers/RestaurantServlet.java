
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

@WebServlet("/callHome")
public class RestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Fetch only active restaurants for customers
        RestDAOImpl restdaoimpl = new RestDAOImpl();

        List<Restaurent> allrestaurents =
                restdaoimpl.getActiveRestaurent();

        req.setAttribute("allrestaurents", allrestaurents);


        // Fetch popular items
        MenuDAOImpl menudao = new MenuDAOImpl();

        List<Menu> menus = menudao.getPopularItems();

        req.setAttribute("menus", menus);


        // =====================================
        // FETCH CUSTOMER DELIVERY ADDRESS
        // =====================================

        HttpSession session = req.getSession(false);

        Address deliveryAddress = null;

        // Check whether customer is logged in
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

                    // Remove selection if address no longer exists
                    if (deliveryAddress == null) {
                        session.removeAttribute("selectedAddressId");
                    }
                }

                // Use default address if no valid address is selected
                if (deliveryAddress == null) {

                    deliveryAddress =
                            addressDAO.getDefaultAddress(user.getId());

                    // Store default address in session
                    if (deliveryAddress != null) {

                        session.setAttribute(
                                "selectedAddressId",
                                deliveryAddress.getAddressId());
                    }
                }
            }
        }

        // Pass address to home JSP
        req.setAttribute("deliveryAddress", deliveryAddress);


        // Forward to home page
        RequestDispatcher rd =
                req.getRequestDispatcher("restaurent.jsp");

        rd.forward(req, resp);
    }
}
