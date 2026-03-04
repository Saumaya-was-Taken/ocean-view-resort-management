<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Staff Login - Ocean View Resort</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/style.css">
    <style>
        body {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            margin: 0;
            background-color: #e9ecef;
        }
        .login-card {
            width: 100%;
            max-width: 400px;
        }
        .resort-logo {
            text-align: center;
            margin-bottom: 20px;
            color: #0056b3;
        }
    </style>
</head>
<body>

<div class="container login-card">
    <div class="resort-logo">
        <h1 style="margin: 0;">Ocean View</h1>
        <p style="margin: 0; font-style: italic;">Resort Management System</p>
    </div>

    <header>
        <h2 style="color: white; border: none; padding: 0;">Staff Login</h2>
    </header>

    <c:if test="${not empty errorMessage}">
        <p style="color: #dc3545; text-align: center; font-weight: bold;">${errorMessage}</p>
    </c:if>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <div class="form-group">
            <label>Username</label>
            <input type="text" name="username" placeholder="Enter your username" required autofocus>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="Enter your password" required>
        </div>

        <button type="submit" class="btn btn-primary" style="width: 100%; font-size: 1.1rem;">Login</button>
    </form>

    <footer style="text-align: center; margin-top: 20px; font-size: 0.9rem; color: #666;">
        <p>Authorized Personnel Only</p>
    </footer> </div>

</body>
</html>