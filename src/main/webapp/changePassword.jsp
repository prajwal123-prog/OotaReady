
<%@ page import="com.foody.model.User" %>
<%
    String contextPath = request.getContextPath();
    User loggedInUser = (User) session.getAttribute("user");

    if (loggedInUser == null) {
        response.sendRedirect(contextPath + "/signin.html");
        return;
    }

    String errorMessage = (String) request.getAttribute("errorMessage");
    String successMessage = (String) request.getAttribute("successMessage");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Change Password | OotaReady</title>

    <link rel="stylesheet"
          href="<%= contextPath %>/change-password.css">
</head>
<body>

    <div class="password-container">

        <div class="password-header">
            <h2>Change Password</h2>
            <p>Keep your OotaReady account secure.</p>
        </div>

        <% if (errorMessage != null) { %>
            <div class="message error-message">
                <%= errorMessage %>
            </div>
        <% } %>

        <% if (successMessage != null) { %>
            <div class="message success-message">
                <%= successMessage %>
            </div>
        <% } %>

        <form action="<%= contextPath %>/changePassword" method="post">

            <div class="form-group">
                <label for="currentPassword">Current Password</label>
                <input type="password"
                       id="currentPassword"
                       name="currentPassword"
                       placeholder="Enter current password"
                       required>
            </div>

            <div class="form-group">
                <label for="newPassword">New Password</label>
                <input type="password"
                       id="newPassword"
                       name="newPassword"
                       placeholder="Enter new password"
                       minlength="8"
                       required>
            </div>

            <div class="form-group">
                <label for="confirmPassword">Confirm New Password</label>
                <input type="password"
                       id="confirmPassword"
                       name="confirmPassword"
                       placeholder="Confirm new password"
                       minlength="8"
                       required>
            </div>

            <button type="submit" class="change-password-btn">
                Update Password
            </button>

            <a href="<%= contextPath %>/callProfile"
               class="cancel-btn">
                Cancel
            </a>

        </form>

    </div>

</body>
</html>
