
package com.foody.controllers;

import java.io.IOException;

import com.foody.daoimpl.AddressDAOImpl;
import com.foody.model.Address;
import com.foody.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callCheckOut")
public class CheckOutServlet extends HttpServlet {

    // Display checkout page with customer's selected address
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Verify customer login
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/signin.html");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (!"customer".equalsIgnoreCase(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/callHome");
            return;
        }

        // Retrieve customer's address
        AddressDAOImpl addressDAO = new AddressDAOImpl();

        Integer selectedAddressId =
                (Integer) session.getAttribute("selectedAddressId");

        Address selectedAddress = null;

        // Retrieve currently selected address
        if (selectedAddressId != null) {

            selectedAddress =
                    addressDAO.getAddressById(
                            selectedAddressId, user.getId());

            if (selectedAddress == null) {
                session.removeAttribute("selectedAddressId");
            }
        }

        // Use default address when no address is selected
        if (selectedAddress == null) {

            selectedAddress =
                    addressDAO.getDefaultAddress(user.getId());

            if (selectedAddress != null) {

                session.setAttribute(
                        "selectedAddressId",
                        selectedAddress.getAddressId()
                );
            }
        }

        req.setAttribute("selectedAddress", selectedAddress);

        // Forward to checkout page
        RequestDispatcher rd =
                req.getRequestDispatcher("/checkout.jsp");

        rd.forward(req, resp);
    }


    // Handle payment selection and continue checkout
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/signin.html");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (!"customer".equalsIgnoreCase(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/callHome");
            return;
        }

        String paymentMethod = req.getParameter("payment");

        req.setAttribute("paymentMethod", paymentMethod);

        req.getRequestDispatcher("/payment.jsp").forward(req, resp);
    }
}
