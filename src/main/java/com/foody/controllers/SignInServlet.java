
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

@WebServlet("/callSignIn")
public class SignInServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("Email");
        String password = req.getParameter("password");

        DAOImpl userDao = new DAOImpl();
        User user = userDao.getUserByEmail(email);

        if (user != null && password != null
                && BCrypt.checkpw(password, user.getPassword())) {

            HttpSession session = req.getSession();
            session.setAttribute("user", user);

            if ("admin".equalsIgnoreCase(user.getRole())) {

                resp.sendRedirect(req.getContextPath() + "/adminDashboard");
                return;

            } else {

                resp.sendRedirect(req.getContextPath() + "/callHome");
                return;
            }

        } else {

            RequestDispatcher rd =
                    req.getRequestDispatcher("signin.html");

            rd.forward(req, resp);
            return;
        }
    }
}
