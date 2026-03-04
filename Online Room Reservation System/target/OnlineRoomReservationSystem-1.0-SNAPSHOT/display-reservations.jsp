<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>All Reservations - Ocean View Resort</title>
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/style.css">
</head>
<body>

<div class="container">
  <header>
    <h2>Guest Reservation Records</h2>
    <p>A comprehensive list of all resort bookings.</p>
  </header>

  <c:if test="${param.status == 'success'}">
    <p style="color: #28a745; font-weight: bold; background: #e8f5e9; padding: 10px; border-radius: 5px;">
      Reservation saved successfully!
    </p>
  </c:if>

  <table>
    <thead>
    <tr>
      <th>ID</th>
      <th>Guest Name</th>
      <th>Room Type</th>
      <th>Total Bill</th>
      <th>Actions</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="res" items="${reservations}">
      <tr>
        <td><strong>#${res.reservationId}</strong></td>
        <td>${res.guestName}</td>
        <td>${res.roomType}</td>
        <td>$${res.totalBill}</td>
        <td>
          <a href="${pageContext.request.contextPath}/reservation?action=view&id=${res.reservationId}" class="btn btn-primary" style="font-size: 0.9rem; padding: 5px 10px;">
            View Details
          </a>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>

  <br>
  <nav style="margin-top: 20px; display: flex; gap: 15px;">
    <a href="add-reservation.jsp" class="btn btn-success">Add New Guest</a>
    <a href="dashboard.jsp" class="btn btn-primary">Back to Dashboard</a>
  </nav>
</div>

</body>
</html>