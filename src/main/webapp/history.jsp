<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ride History - Ride Booking Service</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>🚗 Ride Booking Service</h1>
            <p>Your ride history and current bookings</p>
        </div>
    </div>

    <nav class="nav">
        <div class="container">
            <ul>
                <li><a href="dashboard.jsp">Dashboard</a></li>
                <li><a href="bookRide.jsp">Book a Ride</a></li>
                <li><a href="history" class="active">Ride History</a></li>
                <li><a href="logout">Logout</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <!-- Success Message -->
        <c:if test="${not empty success}">
            <div class="alert alert-success">
                ${success}
            </div>
        </c:if>

        <!-- Error Message -->
        <c:if test="${not empty error}">
            <div class="alert alert-error">
                ${error}
            </div>
        </c:if>

        <!-- Active Rides Section -->
        <div class="table-container">
            <h2>Active Rides</h2>
            <c:choose>
                <c:when test="${not empty activeRides}">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>Booking ID</th>
                                <th>Pickup</th>
                                <th>Drop</th>
                                <th>Ride Type</th>
                                <th>Status</th>
                                <th>Ride Date</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="ride" items="${activeRides}">
                                <tr>
                                    <td>#${ride.id}</td>
                                    <td>${ride.pickup}</td>
                                    <td>${ride.drop}</td>
                                    <td>${ride.rideType}</td>
                                    <td>
                                        <span class="status status-${ride.status.toLowerCase()}">
                                            ${ride.status}
                                        </span>
                                    </td>
                                    <td>
                                        <fmt:formatDate value="${ride.rideDate}" pattern="MMM dd, yyyy 'at' HH:mm"/>
                                    </td>
                                    <td>
                                        <c:if test="${ride.status == 'PENDING'}">
                                            <form action="cancel" method="post" style="display: inline;">
                                                <input type="hidden" name="rideId" value="${ride.id}">
                                                <button type="submit" class="btn btn-danger" 
                                                        onclick="return confirm('Are you sure you want to cancel this ride?')">
                                                    Cancel
                                                </button>
                                            </form>
                                        </c:if>
                                        <c:if test="${ride.status == 'CONFIRMED'}">
                                            <span class="btn btn-success" style="cursor: default;">
                                                Confirmed
                                            </span>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <p class="text-center" style="padding: 2rem; color: #666;">
                        No active rides found. <a href="bookRide.jsp">Book a new ride</a> to get started!
                    </p>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Ride History Section -->
        <div class="table-container">
            <h2>Ride History</h2>
            <c:choose>
                <c:when test="${not empty rideHistory}">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>Booking ID</th>
                                <th>Pickup</th>
                                <th>Drop</th>
                                <th>Ride Type</th>
                                <th>Status</th>
                                <th>Ride Date</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="ride" items="${rideHistory}">
                                <tr>
                                    <td>#${ride.id}</td>
                                    <td>${ride.pickup}</td>
                                    <td>${ride.drop}</td>
                                    <td>${ride.rideType}</td>
                                    <td>
                                        <span class="status status-${ride.status.toLowerCase()}">
                                            ${ride.status}
                                        </span>
                                    </td>
                                    <td>
                                        <fmt:formatDate value="${ride.rideDate}" pattern="MMM dd, yyyy 'at' HH:mm"/>
                                    </td>
                                    <td>
                                        <c:if test="${ride.status == 'COMPLETED'}">
                                            <a href="review?rideId=${ride.id}" class="btn btn-success">
                                                Review
                                            </a>
                                        </c:if>
                                        <c:if test="${ride.status == 'CANCELLED'}">
                                            <span class="btn btn-secondary" style="cursor: default;">
                                                Cancelled
                                            </span>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <p class="text-center" style="padding: 2rem; color: #666;">
                        No ride history found. Your completed and cancelled rides will appear here.
                    </p>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="text-center mt-3">
            <a href="dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
            <a href="bookRide.jsp" class="btn">Book New Ride</a>
        </div>
    </div>

    <script>
        // Auto-hide success/error messages after 5 seconds
        setTimeout(function() {
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(alert => {
                alert.style.opacity = '0';
                alert.style.transition = 'opacity 0.5s ease';
                setTimeout(() => alert.remove(), 500);
            });
        }, 5000);
    </script>
</body>
</html>
