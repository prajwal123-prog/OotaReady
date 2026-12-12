
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="com.foody.model.User" %>

<%
    String contextPath = request.getContextPath();

    String errorMessage = (String) request.getAttribute("errorMessage");
    String successMessage = (String) request.getAttribute("successMessage");
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Forgot Password | OotaReady</title>

    <link rel="stylesheet"
          href="<%= contextPath %>/forgot-password.css">

</head>

<body>

    <div class="forgot-container">

        <!-- HEADER -->
        <div class="forgot-header">

            <h2>Forgot Password?</h2>

            <p>
                Don't worry! Enter your registered email
                and create a new password.
            </p>

        </div>

        <!-- ERROR MESSAGE -->
        <% if (errorMessage != null) { %>

            <div class="message error-message">
                <%= errorMessage %>
            </div>

        <% } %>

        <!-- SUCCESS MESSAGE -->
        <% if (successMessage != null) { %>

            <div class="message success-message">
                <%= successMessage %>
            </div>

        <% } %>

        <!-- RESET PASSWORD FORM -->
        <form action="<%= contextPath %>/forgotPassword"
              method="post">

            <!-- EMAIL -->
            <div class="form-group">

                <label for="email">
                    Registered Email
                </label>

                <input type="email"
                       id="email"
                       name="email"
                       placeholder="Enter your registered email"
                       autocomplete="email"
                       required>

            </div>

            <!-- NEW PASSWORD -->
            <div class="form-group">

                <label for="newPassword">
                    New Password
                </label>

                <input type="password"
                       id="newPassword"
                       name="newPassword"
                       placeholder="Enter new password"
                       minlength="8"
                       autocomplete="new-password"
                       required>

            </div>

            <!-- CONFIRM PASSWORD -->
            <div class="form-group">

                <label for="confirmPassword">
                    Confirm New Password
                </label>

                <input type="password"
                       id="confirmPassword"
                       name="confirmPassword"
                       placeholder="Confirm new password"
                       minlength="8"
                       autocomplete="new-password"
                       required>

            </div>

            <!-- RESET BUTTON -->
            <button type="submit" class="reset-btn">
                Reset Password
            </button>

            <!-- BACK TO SIGN IN -->
            <a href="<%= contextPath %>/signin.html"
               class="back-link">

                ← Back to Sign In

            </a>

        </form>

    </div>

</body>

</html>
