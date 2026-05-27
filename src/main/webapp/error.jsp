<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TrainGo - Error</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
    <div class="page-center">
        <div class="card error-card">
            <div style="font-size: 3rem; margin-bottom: 1rem;">&#9888;&#65039;</div>
            <h1>Something Went Wrong</h1>
            <p style="color: var(--text-muted); margin: 1rem 0 2rem;">An unexpected error occurred. Please try again.</p>
            <a href="dashboard.jsp" class="btn btn-primary btn-lg">Back to Dashboard</a>
        </div>
    </div>
</body>
</html>
