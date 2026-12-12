
package com.foody.controllers;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.foody.daoimpl.DAOImpl;
import com.foody.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/forgotPassword")
public class ForgotPasswordServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.getRequestDispatcher("/forgotPassword.jsp")
           .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmPassword");

        // Check empty fields
        if (email == null || newPassword == null || confirmPassword == null
                || email.trim().isEmpty()
                || newPassword.isEmpty()
                || confirmPassword.isEmpty()) {

            req.setAttribute("errorMessage",
                    "Please fill in all the fields.");

            req.getRequestDispatcher("/forgotPassword.jsp")
               .forward(req, resp);
            return;
        }

        // Validate password length
        if (newPassword.length() < 8) {

            req.setAttribute("errorMessage",
                    "Password must contain at least 8 characters.");

            req.getRequestDispatcher("/forgotPassword.jsp")
               .forward(req, resp);
            return;
        }

        // Check password confirmation
        if (!newPassword.equals(confirmPassword)) {

            req.setAttribute("errorMessage",
                    "New password and confirm password do not match.");

            req.getRequestDispatcher("/forgotPassword.jsp")
               .forward(req, resp);
            return;
        }

        DAOImpl userDao = new DAOImpl();

        // Check whether the email exists
        User user = userDao.getUserByEmail(email.trim());

        if (user == null) {

            req.setAttribute("errorMessage",
                    "No account found with this email address.");

            req.getRequestDispatcher("/forgotPassword.jsp")
               .forward(req, resp);
            return;
        }

        // Prevent resetting to the same password
        if (user.getPassword() != null
                && BCrypt.checkpw(newPassword, user.getPassword())) {

            req.setAttribute("errorMessage",
                    "New password must be different from the current password.");

            req.getRequestDispatcher("/forgotPassword.jsp")
               .forward(req, resp);
            return;
        }

        // Hash the new password
        String hashedPassword = BCrypt.hashpw(
                newPassword, BCrypt.gensalt(12));

        // Update password in database
        boolean updated = userDao.updatePassword(
                user.getId(), hashedPassword);

        if (updated) {

            // Redirect to sign-in page after successful reset
            resp.sendRedirect(
                    req.getContextPath() + "/signin.html?reset=success");

            return;

        } else {

            req.setAttribute("errorMessage",
                    "Unable to reset password. Please try again.");

            req.getRequestDispatcher("/forgotPassword.jsp")
               .forward(req, resp);
        }
    }
}
