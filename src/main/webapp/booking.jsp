<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TrainGo - Book Ticket</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<%
    HttpSession bookingSession = request.getSession(false);
    if (bookingSession == null || bookingSession.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String username = (String) bookingSession.getAttribute("username");
    String trainNo = request.getParameter("trainNo");
    String trainName = request.getParameter("trainName");
    String journeyDate = request.getParameter("journeyDate");
    String availableSeats = request.getParameter("availableSeats");
    String fare = request.getParameter("fare");
    String source = request.getParameter("source");
    String destination = request.getParameter("destination");
%>

    <div class="header">
        <div class="logo">TrainGo</div>
        <nav><a href="dashboard.jsp">&larr; Back to Dashboard</a></nav>
    </div>

    <div class="container">
        <div class="card booking-card">
            <h2 style="margin-bottom: 1.75rem;">Complete Your Booking</h2>

            <div class="booking-summary">
                <div><div class="item-label">Train</div><div class="item-value"><%= trainName %></div></div>
                <div><div class="item-label">Train No</div><div class="item-value">#<%= trainNo %></div></div>
                <div><div class="item-label">Route</div><div class="item-value"><%= source %> &rarr; <%= destination %></div></div>
                <div><div class="item-label">Date</div><div class="item-value"><%= journeyDate %></div></div>
                <div><div class="item-label">Available</div><div class="item-value"><%= availableSeats %> seats</div></div>
                <div><div class="item-label">Fare / Person</div><div class="item-value">&#8377;<span id="baseFare"><%= fare %></span></div></div>
            </div>

            <form action="confirmbooking" method="post">
                <input type="hidden" name="username" value="<%= username %>">
                <input type="hidden" name="trainNo" value="<%= trainNo %>">
                <input type="hidden" name="journeyDate" value="<%= journeyDate %>">
                <input type="hidden" name="totalFare" value="<%= fare %>" id="totalFareInput">
                <input type="hidden" name="source" value="<%= source %>">
                <input type="hidden" name="destination" value="<%= destination %>">

                <h3 style="margin-bottom: 1.25rem; font-size: 1rem; font-weight: 700;">Passenger Details</h3>

                <div class="passenger-group">
                    <h4>Passenger 1 (Required)</h4>
                    <div class="passenger-fields">
                        <input type="text" class="form-input" id="passenger1Name" name="passenger1Name" placeholder="Full name" required>
                        <input type="number" class="form-input" name="passenger1Age" placeholder="Age" required>
                        <select class="form-input" name="passenger1Gender" required>
                            <option value="Male">Male</option>
                            <option value="Female">Female</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>
                </div>

                <div class="passenger-group">
                    <h4>Passenger 2 (Optional)</h4>
                    <div class="passenger-fields">
                        <input type="text" class="form-input" id="passenger2Name" name="passenger2Name" placeholder="Full name">
                        <input type="number" class="form-input" name="passenger2Age" placeholder="Age">
                        <select class="form-input" name="passenger2Gender">
                            <option value="Male">Male</option>
                            <option value="Female">Female</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>
                </div>

                <div class="passenger-group">
                    <h4>Passenger 3 (Optional)</h4>
                    <div class="passenger-fields">
                        <input type="text" class="form-input" id="passenger3Name" name="passenger3Name" placeholder="Full name">
                        <input type="number" class="form-input" name="passenger3Age" placeholder="Age">
                        <select class="form-input" name="passenger3Gender">
                            <option value="Male">Male</option>
                            <option value="Female">Female</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>
                </div>

                <div class="total-fare-display">Total: &#8377;<span id="totalFare"><%= fare %></span></div>

                <button type="submit" class="btn btn-success btn-full btn-lg">Confirm & Pay</button>
            </form>
        </div>
    </div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    const baseFare = parseFloat(document.getElementById('baseFare').textContent);
    const totalFareEl = document.getElementById('totalFare');
    const totalFareInput = document.getElementById('totalFareInput');
    const fields = [document.getElementById('passenger1Name'), document.getElementById('passenger2Name'), document.getElementById('passenger3Name')];

    function update() {
        let count = fields.filter(f => f.value.trim() !== '').length;
        count = Math.max(1, count);
        const total = (baseFare * count).toFixed(2);
        totalFareEl.textContent = total;
        totalFareInput.value = total;
    }

    fields.forEach(f => f.addEventListener('input', update));
    update();
});
</script>
</body>
</html>
