<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  // Security check: Fulfills Requirement 1 (User Authentication)
  if (session.getAttribute("user") == null) {
    response.sendRedirect("login.jsp");
  }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Ocean View Resort - Dashboard</title>
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/style.css">
</head>
<body>

<div class="container">
  <header>
    <h1>Welcome, ${user}!</h1>
    <p>Ocean View Resort Management System</p>
  </header>

  <div class="menu-grid" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-top: 30px;">
    <a href="add-reservation.jsp" class="btn btn-primary" style="text-align: center; padding: 40px 20px;">
      Add New Reservation
    </a>

    <a href="${pageContext.request.contextPath}/reservation?action=list" class="btn btn-primary" style="text-align: center; padding: 40px 20px;">
      View All Reservations
    </a>

    <a href="help.jsp" class="btn btn-primary" style="text-align: center; padding: 40px 20px;">
      Help & Guidelines
    </a>

    <a href="logout" class="btn btn-danger" style="text-align: center; padding: 40px 20px;">
      Exit System
    </a>
  </div>

  <footer style="margin-top: 50px; text-align: center; font-size: 10pt; color: #666;">
    &copy; 2026 Ocean View Resort Management. All Rights Reserved.
  </footer>
</div>

</body>
</html>