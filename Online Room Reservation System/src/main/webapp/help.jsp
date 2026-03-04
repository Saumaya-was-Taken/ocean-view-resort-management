<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Staff Guidelines - Ocean View Resort</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/style.css">
    <style>
        /* Specific styles for help documentation */
        .guideline-card {
            border-left: 5px solid #0056b3;
            background: #f8f9fa;
            padding: 15px;
            margin-bottom: 20px;
        }
        .price-badge {
            background: #e9ecef;
            padding: 2px 8px;
            border-radius: 4px;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="container">
    <header>
        <h2>Staff Operational Guidelines</h2>
        <p>Operational instructions for the Ocean View Resort Management System.</p>
    </header>

    <div class="guideline-card">
        <h3>1. Security & Authentication</h3>
        <p>To comply with data protection standards, always use the <strong>Exit System</strong> link when leaving your terminal. Sessions expire automatically after periods of inactivity.</p>
    </div>

    <div class="guideline-card">
        <h3>2. Booking & Validation</h3>
        <p>The system validates dates automatically. Ensure the <strong>Check-out</strong> date is strictly after the <strong>Check-in</strong> date to avoid processing errors.</p>
    </div>

    <div class="guideline-card">
        <h3>3. Room Rates & Billing</h3>
        <p>Billing is calculated based on the following nightly rates:</p>
        <ul>
            <li>Single Room: <span class="price-badge">$100</span></li>
            <li>Double Room: <span class="price-badge">$150</span></li>
            <li>Suite: <span class="price-badge">$300</span></li>
        </ul>
    </div>

    <div class="note" style="background: #fff3cd; padding: 15px; border-left: 5px solid #ffc107; border-radius: 4px; margin: 20px 0;">
        <strong>Technical Support:</strong> If you encounter system errors (404/500) or database connection issues, please report them to the IT Department with the error code provided by the server.
    </div>

    <nav style="margin-top: 30px;">
        <a href="dashboard.jsp" class="btn btn-primary">Return to Dashboard</a>
    </nav>
</div>

</body>
</html>