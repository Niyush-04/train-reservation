<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.trainreservation.model.Train" %>
<%@ page import="com.trainreservation.model.Ticket" %>
<%@ page import="com.trainreservation.dao.TicketDAO" %>
<%@ page import="com.trainreservation.util.Greeting" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TrainGo - Dashboard</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<%
    HttpSession session1 = request.getSession(false);
    if (session1 == null || session1.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String username = (String) session1.getAttribute("username");
    String email = (String) session1.getAttribute("email");
    String greeting = Greeting.getGreeting();
%>

    <div class="header">
        <div class="logo">TrainGo</div>
        <div class="user-section">
            <span class="user-email"><%= email %></span>
            <form action="logout.jsp" method="POST" style="margin:0;">
                <button type="submit" class="btn btn-outline">Logout</button>
            </form>
        </div>
    </div>

    <div class="container">
        <div class="greeting">
            <h1><%= greeting %>, <%= username %> &#128075;</h1>
            <p>Search trains and manage your bookings</p>
        </div>

        <div class="card" style="margin-bottom: 2.5rem;">
            <form action="dashboard" method="post">
                <div class="form-row">
                    <div class="form-group">
                        <label for="fromStation">From</label>
                        <input type="text" class="form-input" id="fromStation" name="fromStation" list="stations" placeholder="Departure station" required>
                    </div>
                    <div class="form-group">
                        <label for="toStation">To</label>
                        <input type="text" class="form-input" id="toStation" name="toStation" list="stations" placeholder="Arrival station" required>
                    </div>
                    <div class="form-group">
                        <label for="journeyDate">Date</label>
                        <input type="date" class="form-input" id="journeyDate" name="journeyDate" required>
                    </div>
                </div>
                <datalist id="stations">
                    <option value="Agra"><option value="Banaras"><option value="Bangalore">
                    <option value="Chennai"><option value="Delhi"><option value="Gwalior">
                    <option value="Jhansi"><option value="Lucknow"><option value="Mumbai"><option value="Sithouli">
                </datalist>
                <button type="submit" class="btn btn-primary btn-full btn-lg" style="margin-top: 1rem;">Search Trains</button>
            </form>
        </div>

        <%
        String fromStation = (String) request.getAttribute("fromStation");
        String toStation = (String) request.getAttribute("toStation");
        String journeyDate = (String) request.getAttribute("journeyDate");
        List<Train> trains = (List<Train>) request.getAttribute("trains");
        %>

        <% if (trains != null && !trains.isEmpty()) { %>
        <div class="results-section">
            <h3>Trains from <%= fromStation %> to <%= toStation %> on <%= journeyDate %></h3>
            <div class="train-list">
                <% for (Train train : trains) { %>
                <div class="train-item">
                    <div class="train-info">
                        <div class="train-name"><%= train.getTrainName() %></div>
                        <div class="train-no">#<%= train.getTrainNo() %></div>
                    </div>
                    <div class="train-schedule">
                        <div><div class="label">Departs</div><div class="time"><%= train.getDepartureTime() %></div></div>
                        <div class="connector"></div>
                        <div><div class="label">Arrives</div><div class="time"><%= train.getArrivalTime() %></div></div>
                    </div>
                    <div class="train-meta">
                        <div class="fare">&#8377;<%= train.getFare() %></div>
                        <div class="seats"><%= train.getSeatsAvailable() %> seats</div>
                        <form action="booking" method="POST" style="margin:0;">
                            <input type="hidden" name="trainNo" value="<%= train.getTrainNo() %>">
                            <input type="hidden" name="trainName" value="<%= train.getTrainName() %>">
                            <input type="hidden" name="journeyDate" value="<%= journeyDate %>">
                            <input type="hidden" name="availableSeats" value="<%= train.getSeatsAvailable() %>">
                            <input type="hidden" name="fare" value="<%= train.getFare() %>">
                            <input type="hidden" name="source" value="<%= fromStation %>">
                            <input type="hidden" name="destination" value="<%= toStation %>">
                            <button type="submit" class="btn btn-primary">Book Now</button>
                        </form>
                    </div>
                </div>
                <% } %>
            </div>
        </div>
        <% } else if (trains != null) { %>
        <div class="no-results"><p>No trains found for this route on the selected date.</p></div>
        <% } %>

        <%
        TicketDAO ticketDAO = new TicketDAO();
        List<Ticket> tickets = ticketDAO.getTicketsByUser(username);
        %>

        <div class="tickets-section">
            <h3>Your Bookings</h3>
            <% if (tickets != null && !tickets.isEmpty()) { %>
                <% for (Ticket ticket : tickets) { %>
                <div class="ticket-item">
                    <div>
                        <div class="ticket-route"><%= ticket.getSource() %> &rarr; <%= ticket.getDestination() %></div>
                        <div class="ticket-pnr">PNR: <%= ticket.getPnr() %> &bull; Train #<%= ticket.getTrainNo() %></div>
                    </div>
                    <div class="ticket-details">
                        <span><%= ticket.getDate() %></span>
                        <span><%= ticket.getTotalSeats() %> seat(s)</span>
                        <span>&#8377;<%= ticket.getTotalFare() %></span>
                    </div>
                </div>
                <% } %>
            <% } else { %>
                <div class="no-results"><p>No bookings yet. Search for a train to get started!</p></div>
            <% } %>
        </div>
    </div>
</body>
</html>
