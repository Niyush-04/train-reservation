<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.trainreservation.model.Train" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TrainGo - Book Train Tickets Online</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
    <div class="header">
        <div class="logo">TrainGo</div>
        <nav>
            <a href="index.jsp">Home</a>
            <a href="login.jsp" class="btn btn-outline">Sign In</a>
            <a href="signup.jsp" class="btn btn-primary">Get Started</a>
        </nav>
    </div>

    <div class="hero" id="hero">
        <div class="hero-content">
            <div class="hero-badge">&#127754; Trusted by thousands of travelers</div>
            <h1>Your Journey<br>Starts Here</h1>
            <p>Search, compare, and book train tickets across India in seconds</p>
            <div class="search-box">
                <form action="index" method="post">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="fromStation">From</label>
                            <input type="text" class="form-input" id="fromStation" name="fromStation" list="stations" placeholder="Departure station" required>
                        </div>
                        <div class="form-group">
                            <label for="toStation">To</label>
                            <input type="text" class="form-input" id="toStation" name="toStation" list="stations" placeholder="Arrival station" required>
                        </div>
                    </div>
                    <div class="form-row-bottom">
                        <div class="form-group">
                            <label for="journeyDate">Date</label>
                            <input type="date" class="form-input" id="journeyDate" name="journeyDate" required>
                        </div>
                        <div class="form-group">
                            <button type="submit" class="btn btn-primary btn-lg">Search Trains</button>
                        </div>
                    </div>
                    <datalist id="stations">
                        <option value="Agra"><option value="Banaras"><option value="Bangalore">
                        <option value="Chennai"><option value="Delhi"><option value="Gwalior">
                        <option value="Jhansi"><option value="Lucknow"><option value="Mumbai"><option value="Sithouli">
                    </datalist>
                </form>
            </div>
        </div>
        <div class="hero-image">
            <img src="${pageContext.request.contextPath}/res/background1.jpg" alt="Train journey" class="active">
            <img src="${pageContext.request.contextPath}/res/background2.jpg" alt="Train journey">
            <img src="${pageContext.request.contextPath}/res/background3.jpg" alt="Train journey">
            <img src="${pageContext.request.contextPath}/res/background111.jpg" alt="Train journey">
            <img src="${pageContext.request.contextPath}/res/background23443.jpg" alt="Train journey">
        </div>
    </div>

    <div class="stats">
        <div class="stat-card animate-in">
            <div class="stat-number">50+</div>
            <div class="stat-label">Active Trains</div>
        </div>
        <div class="stat-card animate-in">
            <div class="stat-number">10K+</div>
            <div class="stat-label">Happy Travelers</div>
        </div>
        <div class="stat-card animate-in">
            <div class="stat-number">25+</div>
            <div class="stat-label">Cities Connected</div>
        </div>
        <div class="stat-card animate-in">
            <div class="stat-number">99%</div>
            <div class="stat-label">On-time Rate</div>
        </div>
    </div>

    <%
    String fromStation = (String) request.getAttribute("fromStation");
    String toStation = (String) request.getAttribute("toStation");
    String journeyDate = (String) request.getAttribute("journeyDate");
    List<Train> trains = (List<Train>) request.getAttribute("trains");
    %>

    <div class="container">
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
                        <div class="seats"><%= train.getSeatsAvailable() %> seats available</div>
                        <button class="btn btn-primary" onclick="alert('Please sign in to book tickets')">Book Now</button>
                    </div>
                </div>
                <% } %>
            </div>
        </div>
        <% } else if (trains != null) { %>
        <div class="no-results"><p>No trains found for this route on the selected date.</p></div>
        <% } %>
    </div>

    <div class="features">
        <h2>Why Choose TrainGo?</h2>
        <p class="features-subtitle">Everything you need for a seamless booking experience</p>
        <div class="features-grid">
            <div class="feature-item animate-in">
                <div class="icon">
                    <img src="${pageContext.request.contextPath}/res/accurate_predictions.png" alt="Accurate Predictions">
                </div>
                <h4>Accurate Predictions</h4>
                <p>Real-time seat availability and accurate schedule information</p>
            </div>
            <div class="feature-item animate-in">
                <div class="icon">
                    <img src="${pageContext.request.contextPath}/res/no_payment_gateway_fee.png" alt="No Gateway Fee">
                </div>
                <h4>Zero Gateway Fees</h4>
                <p>No extra charges on payments. What you see is what you pay</p>
            </div>
            <div class="feature-item animate-in">
                <div class="icon">
                    <img src="${pageContext.request.contextPath}/res/free_cancellation.png" alt="Free Cancellation">
                </div>
                <h4>Free Cancellation</h4>
                <p>Cancel your tickets hassle-free with full refund support</p>
            </div>
            <div class="feature-item animate-in">
                <div class="icon">
                    <img src="${pageContext.request.contextPath}/res/expert_customer_suport.png" alt="Customer Support">
                </div>
                <h4>24/7 Support</h4>
                <p>Expert customer support available round the clock</p>
            </div>
        </div>
    </div>

    <div class="footer">
        <div class="footer-brand">TrainGo</div>
        <p>&copy; 2025 TrainGo | ITM College, Gwalior | Final Year Project</p>
        <p style="margin-top: 0.75rem; font-size: 0.75rem;">Built with &#10084; for seamless train travel</p>
    </div>

<script>
const images = document.querySelectorAll('.hero-image img');
let current = 0;
setInterval(() => {
    images[current].classList.remove('active');
    current = (current + 1) % images.length;
    images[current].classList.add('active');
}, 5000);

// Animate elements on scroll
const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.style.opacity = '1';
            entry.target.style.transform = 'translateY(0)';
        }
    });
}, { threshold: 0.1 });

document.querySelectorAll('.animate-in').forEach(el => observer.observe(el));
</script>
</body>
</html>
