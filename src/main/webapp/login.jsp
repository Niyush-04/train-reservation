<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TrainGo - Sign In</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
    <div class="page-center">
        <div class="card auth-card">
            <h2>Welcome back</h2>
            <p class="auth-subtitle">Sign in to your TrainGo account</p>

            <% if(request.getAttribute("errorMessage") != null) { %>
            <div class="msg-error"><%= request.getAttribute("errorMessage") %></div>
            <% } %>
            <% if(request.getAttribute("successMessage") != null) { %>
            <div class="msg-success"><%= request.getAttribute("successMessage") %></div>
            <% } %>

            <form action="login" method="post">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" class="form-input" id="username" name="username" placeholder="Enter your username" required>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" class="form-input" id="password" name="password" placeholder="Enter your password" required>
                </div>
                <button type="submit" class="btn btn-primary btn-full btn-lg">Sign In</button>
                <div class="form-footer">
                    <p>Don't have an account? <a href="signup.jsp">Create one</a></p>
                    <p><a href="index.jsp">&larr; Back to Home</a></p>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
