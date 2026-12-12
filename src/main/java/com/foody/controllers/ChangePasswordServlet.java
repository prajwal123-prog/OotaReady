
package com.foody.controllers;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.foody.daoimpl.DAOImpl;
import com.foody.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/changePassword")
public class ChangePasswordServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/signin.html");
            return;
        }

        RequestDispatcher rd =
                req.getRequestDispatcher("/changePassword.jsp");

        rd.forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/signin.html");
            return;
        }

        User sessionUser = (User) session.getAttribute("user");

        String currentPassword = req.getParameter("currentPassword");
        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmPassword");

        if (currentPassword == null || newPassword == null
                || confirmPassword == null
                || currentPassword.isEmpty()
                || newPassword.isEmpty()
                || confirmPassword.isEmpty()) {

            req.setAttribute("errorMessage", "Please fill in all password fields.");
            req.getRequestDispatcher("/changePassword.jsp").forward(req, resp);
            return;
        }

        if (newPassword.length() < 8) {

            req.setAttribute("errorMessage",
                    "New password must contain at least 8 characters.");

            req.getRequestDispatcher("/changePassword.jsp").forward(req, resp);
            return;
        }

        if (!newPassword.equals(confirmPassword)) {

            req.setAttribute("errorMessage",
                    "New password and confirmation password do not match.");

            req.getRequestDispatcher("/changePassword.jsp").forward(req, resp);
            return;
        }

        DAOImpl userDao = new DAOImpl();

        // Fetch the latest user details from the database
        User dbUser = userDao.getUser(sessionUser.getId());

        if (dbUser == null || dbUser.getPassword() == null
                || !BCrypt.checkpw(currentPassword, dbUser.getPassword())) {

            req.setAttribute("errorMessage", "Current password is incorrect.");
            req.getRequestDispatcher("/changePassword.jsp").forward(req, resp);
            return;
        }

        if (BCrypt.checkpw(newPassword, dbUser.getPassword())) {

            req.setAttribute("errorMessage",
                    "New password must be different from your current password.");

            req.getRequestDispatcher("/changePassword.jsp").forward(req, resp);
            return;
        }

        // Hash the new password before saving it
        String hashedPassword = BCrypt.hashpw(
                newPassword, BCrypt.gensalt(12));

        boolean updated = userDao.updatePassword(
                sessionUser.getId(), hashedPassword);

        if (updated) {

            // Refresh the user object stored in the session
            User updatedUser = userDao.getUser(sessionUser.getId());
            session.setAttribute("user", updatedUser);

            req.setAttribute("successMessage",
                    "Your password has been changed successfully!");

        } else {

            req.setAttribute("errorMessage",
                    "Unable to update your password. Please try again.");
        }

        req.getRequestDispatcher("/changePassword.jsp").forward(req, resp);
    }
}
