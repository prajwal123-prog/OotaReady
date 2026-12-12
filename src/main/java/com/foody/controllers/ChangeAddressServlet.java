
package com.foody.controllers;

import java.io.IOException;
import java.net.URI;
import java.util.List;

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

@WebServlet("/changeAddress")
public class ChangeAddressServlet extends HttpServlet {

    private AddressDAOImpl addressDAO = new AddressDAOImpl();

    // Display saved addresses
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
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

        // Remember the page from which Change Address was opened
        String referer = req.getHeader("Referer");

        if (referer != null) {
            try {
                URI uri = URI.create(referer);

                String path = uri.getRawPath();
                String contextPath = req.getContextPath();

                if (path != null
                        && path.startsWith(contextPath + "/")
                        && !path.equals(contextPath + "/changeAddress")) {

                    String returnUrl = path.substring(contextPath.length());

                    // Preserve query parameters, such as restaurantId
                    if (uri.getRawQuery() != null) {
                        returnUrl += "?" + uri.getRawQuery();
                    }

                    // Prevent unsafe redirects
                    if (returnUrl.startsWith("/")
                            && !returnUrl.startsWith("//")
                            && !returnUrl.contains("\\")) {

                        session.setAttribute("addressReturnUrl", returnUrl);
                    }
                }

            } catch (IllegalArgumentException e) {
                // Ignore an invalid Referer
            }
        }

        int userId = user.getId();

        List<Address> addresses =
                addressDAO.getAddressesByUserId(userId);

        req.setAttribute("addresses", addresses);

        // Get currently selected address
        Integer selectedAddressId =
                (Integer) session.getAttribute("selectedAddressId");

        if (selectedAddressId != null
                && addressDAO.getAddressById(selectedAddressId, userId) == null) {

            session.removeAttribute("selectedAddressId");
            selectedAddressId = null;
        }

        // Use default address when no address is selected
        if (selectedAddressId == null) {

            Address defaultAddress =
                    addressDAO.getDefaultAddress(userId);

            if (defaultAddress != null) {
                selectedAddressId = defaultAddress.getAddressId();
            }
        }

        req.setAttribute("selectedAddressId", selectedAddressId);

        // Load address details when editing
        String editId = req.getParameter("editId");

        if (editId != null) {

            try {

                int addressId = Integer.parseInt(editId);

                Address editAddress =
                        addressDAO.getAddressById(addressId, userId);

                if (editAddress != null) {
                    req.setAttribute("editAddress", editAddress);
                }

            } catch (NumberFormatException e) {

                resp.sendRedirect(req.getContextPath()
                        + "/changeAddress?error=invalid");
                return;
            }
        }

        RequestDispatcher rd =
                req.getRequestDispatcher("/changeAddress.jsp");

        rd.forward(req, resp);
    }


    // Add, update, select default or delete addresses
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

        int userId = user.getId();

        String action = req.getParameter("action");

        try {

            // ADD NEW ADDRESS
            if ("add".equals(action)) {

                if (!isValidAddress(req)) {
                    redirectWithError(req, resp, "invalid");
                    return;
                }

                Address address = createAddress(req, userId);

                address.setDefault(
                        "on".equals(req.getParameter("isDefault"))
                );

                int addressId = addressDAO.addAddress(address);

                if (addressId > 0) {

                    session.setAttribute("selectedAddressId", addressId);

                    resp.sendRedirect(req.getContextPath()
                            + "/changeAddress?success=added");

                } else {

                    redirectWithError(req, resp, "failed");
                }

                return;
            }


            // UPDATE EXISTING ADDRESS
            if ("update".equals(action)) {

                int addressId = Integer.parseInt(
                        req.getParameter("addressId"));

                Address existingAddress =
                        addressDAO.getAddressById(addressId, userId);

                if (existingAddress == null || !isValidAddress(req)) {
                    redirectWithError(req, resp, "invalid");
                    return;
                }

                Address updatedAddress = createAddress(req, userId);

                updatedAddress.setAddressId(addressId);

                addressDAO.updateAddress(updatedAddress);

                resp.sendRedirect(req.getContextPath()
                        + "/changeAddress?success=updated");

                return;
            }


            // SELECT ADDRESS AND RETURN TO THE PREVIOUS PAGE
            if ("select".equals(action)) {

                int addressId = Integer.parseInt(
                        req.getParameter("addressId"));

                Address address =
                        addressDAO.getAddressById(addressId, userId);

                if (address == null) {
                    redirectWithError(req, resp, "invalid");
                    return;
                }

                session.setAttribute("selectedAddressId", addressId);

                // Retrieve the page from which Change Address was opened
                String returnUrl =
                        (String) session.getAttribute("addressReturnUrl");

                // Clear the stored URL after retrieving it
                session.removeAttribute("addressReturnUrl");

                // Fallback to checkout if no previous page was recorded
                if (returnUrl == null || returnUrl.trim().isEmpty()
                        || !returnUrl.startsWith("/")
                        || returnUrl.startsWith("//")
                        || returnUrl.contains("\\")) {

                    returnUrl = "/callCheckOut";
                }

                resp.sendRedirect(req.getContextPath() + returnUrl);

                return;
            }


            // SET DEFAULT ADDRESS
            if ("default".equals(action)) {

                int addressId = Integer.parseInt(
                        req.getParameter("addressId"));

                boolean updated =
                        addressDAO.setDefaultAddress(addressId, userId);

                if (updated) {

                    session.setAttribute("selectedAddressId", addressId);

                    resp.sendRedirect(req.getContextPath()
                            + "/changeAddress?success=default");

                } else {

                    redirectWithError(req, resp, "invalid");
                }

                return;
            }


            // DELETE ADDRESS
            if ("delete".equals(action)) {

                int addressId = Integer.parseInt(
                        req.getParameter("addressId"));

                boolean deleted =
                        addressDAO.deleteAddress(addressId, userId);

                if (deleted) {

                    Integer selectedAddressId =
                            (Integer) session.getAttribute("selectedAddressId");

                    if (selectedAddressId != null
                            && selectedAddressId == addressId) {

                        session.removeAttribute("selectedAddressId");
                    }

                    resp.sendRedirect(req.getContextPath()
                            + "/changeAddress?success=deleted");

                } else {

                    redirectWithError(req, resp, "invalid");
                }

                return;
            }


            redirectWithError(req, resp, "invalid");

        } catch (NumberFormatException e) {

            redirectWithError(req, resp, "invalid");
        }
    }


    // Create Address model from submitted form
    private Address createAddress(HttpServletRequest req, int userId) {

        Address address = new Address();

        address.setUserId(userId);

        address.setFullName(req.getParameter("fullName").trim());
        address.setMobile(req.getParameter("mobile").trim());

        address.setHouse(req.getParameter("house").trim());
        address.setStreet(req.getParameter("street").trim());
        address.setLandmark(trimOptional(req.getParameter("landmark")));

        address.setCity(req.getParameter("city").trim());
        address.setState(req.getParameter("state").trim());
        address.setPincode(req.getParameter("pincode").trim());

        address.setAddressType(req.getParameter("addressType"));

        address.setInstructions(
                trimOptional(req.getParameter("instructions"))
        );

        return address;
    }


    // Basic server-side address validation
    private boolean isValidAddress(HttpServletRequest req) {

        String fullName = req.getParameter("fullName");
        String mobile = req.getParameter("mobile");
        String house = req.getParameter("house");
        String street = req.getParameter("street");
        String city = req.getParameter("city");
        String state = req.getParameter("state");
        String pincode = req.getParameter("pincode");
        String addressType = req.getParameter("addressType");

        if (isBlank(fullName) || isBlank(mobile)
                || isBlank(house) || isBlank(street)
                || isBlank(city) || isBlank(state)
                || isBlank(pincode) || isBlank(addressType)) {

            return false;
        }

        if (!mobile.trim().matches("[0-9]{10}")) {
            return false;
        }

        if (!pincode.trim().matches("[0-9]{6}")) {
            return false;
        }

        return "HOME".equals(addressType)
                || "WORK".equals(addressType)
                || "OTHER".equals(addressType);
    }


    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }


    private String trimOptional(String value) {

        if (value == null || value.trim().isEmpty()) {
            return null;
        }

        return value.trim();
    }


    private void redirectWithError(HttpServletRequest req,
            HttpServletResponse resp, String error) throws IOException {

        resp.sendRedirect(req.getContextPath()
                + "/changeAddress?error=" + error);
    }
}
