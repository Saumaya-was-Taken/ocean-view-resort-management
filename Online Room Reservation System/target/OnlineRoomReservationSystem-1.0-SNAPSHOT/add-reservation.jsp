<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>New Reservation - Ocean View Resort</title>
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/style.css">
</head>
<body>

<div class="container">
  <header>
    <h2>Register New Guest</h2>
  </header>

  <c:if test="${not empty errorMessage}">
    <div class="error-msg" style="color: #dc3545; font-weight: bold; margin-bottom: 15px;">
        ${errorMessage}
    </div>
  </c:if>

  <form action="${pageContext.request.contextPath}/addReservation" method="post">

    <div class="form-group">
      <label>Guest Name:</label>
      <input type="text" name="guestName" required placeholder="Full Name">
    </div>

    <div class="form-group">
      <label>Address:</label>
      <input type="text" name="address" required placeholder="Guest Address">
    </div>

    <div class="form-group">
      <label>Contact Number:</label>
      <input type="text" name="contactNumber" required placeholder="e.g. +94 77 123 4567">
    </div>

    <div class="form-group">
      <label>Room Type:</label>
      <select name="roomType">
        <option value="Single">Single ($100/night)</option>
        <option value="Double">Double ($150/night)</option>
        <option value="Suite">Suite ($300/night)</option>
      </select>
    </div>

    <div class="form-group">
      <label>Check-in Date:</label>
      <input type="date" name="checkIn" id="checkIn" required>
    </div>

    <div class="form-group">
      <label>Check-out Date:</label>
      <input type="date" name="checkOut" id="checkOut" required>
    </div>

    <button type="submit" class="btn btn-success">Save Reservation</button>
  </form>

  <br>
  <nav>
    <a href="${pageContext.request.contextPath}/dashboard.jsp" class="btn btn-primary">Back to Menu</a>
  </nav>
</div>

</body>
</html>