<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reservation Bill - Ocean View Resort</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/style.css">
    <style>
        /* Specific Receipt Styling */
        .bill-card {
            max-width: 600px;
            border: 2px solid #333;
            padding: 30px;
            margin: 40px auto;
            background: #fff;
        }
        .bill-header {
            text-align: center;
            border-bottom: 2px double #333;
            margin-bottom: 20px;
            padding-bottom: 10px;
        }
        .bill-row {
            display: flex;
            justify-content: space-between;
            margin: 12px 0;
            border-bottom: 1px dashed #ccc;
        }
        .bill-total {
            margin-top: 20px;
            padding-top: 10px;
            border-top: 2px solid #333;
            font-size: 1.4rem;
            font-weight: bold;
            display: flex;
            justify-content: space-between;
        }
        /* Task B: Printing Requirement - Hide UI elements during print */
        @media print {
            .no-print, .btn, nav { display: none !important; }
            .bill-card { border: none; margin: 0; width: 100%; }
            body { background: white; }
        }
    </style>
</head>
<body>

<div class="container">
    <div class="bill-card">
        <div class="bill-header">
            <h1 style="margin: 0;">Ocean View Resort</h1>
            <p>Galle, Sri Lanka | Guest Invoice</p>
        </div>

        <h2 style="text-align: center; border: none;">Reservation Summary</h2>

        <div class="bill-row">
            <span><strong>Reservation ID:</strong></span>
            <span>#${res.reservationId}</span>
        </div>
        <div class="bill-row">
            <span><strong>Guest Name:</strong></span>
            <span>${res.guestName}</span>
        </div>
        <div class="bill-row">
            <span><strong>Room Category:</strong></span>
            <span>${res.roomType}</span>
        </div>
        <div class="bill-row">
            <span><strong>Check-in Date:</strong></span>
            <span>${res.checkIn}</span>
        </div>
        <div class="bill-row">
            <span><strong>Check-out Date:</strong></span>
            <span>${res.checkOut}</span>
        </div>

        <div class="bill-total">
            <span>Total Stay Bill:</span>
            <span>$${res.totalBill}</span>
        </div>

        <div class="no-print" style="margin-top: 30px; text-align: center; display: flex; justify-content: center; gap: 15px;">
            <button onclick="window.print()" class="btn btn-success">Print Receipt</button>
            <a href="reservation?action=list" class="btn btn-primary">Back to Records</a>
        </div>
    </div>
</div>

</body>
</html>