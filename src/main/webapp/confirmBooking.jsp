<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TrainGo - Booking Confirmed</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
    <div class="page-center">
        <div class="card confirm-card">
            <div class="check-icon">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M20 6L9 17l-5-5"/>
                </svg>
            </div>
            <h1>Booking Confirmed!</h1>
            <p style="color: var(--text-muted); margin-bottom: 0.5rem;">Your reservation has been successfully booked.</p>
            <p style="font-size: 0.8rem; color: var(--text-muted);">Save this PNR for future reference</p>
            <div class="pnr-box"><%= request.getAttribute("pnr") %></div>
            <a href="dashboard.jsp" class="btn btn-primary btn-full btn-lg">Go to Dashboard</a>
        </div>
    </div>
</body>
</html>
