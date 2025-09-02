<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Rides - Rider Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .navbar-brand {
            font-weight: 700;
            font-size: 1.5rem;
        }
        .sidebar {
            min-height: calc(100vh - 56px);
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .sidebar .nav-link {
            color: rgba(255, 255, 255, 0.8);
            padding: 12px 20px;
            border-radius: 8px;
            margin: 5px 10px;
            transition: all 0.3s ease;
        }
        .sidebar .nav-link:hover,
        .sidebar .nav-link.active {
            color: white;
            background-color: rgba(255, 255, 255, 0.1);
            transform: translateX(5px);
        }
        .sidebar .nav-link i {
            width: 20px;
            margin-right: 10px;
        }
        .main-content {
            padding: 30px;
        }
        .ride-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            border: none;
            margin-bottom: 20px;
            transition: transform 0.3s ease;
        }
        .ride-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }
        .ride-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .ride-type-badge {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.9rem;
        }
        .status-badge {
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.9rem;
        }
        .status-confirmed { background: #17a2b8; color: white; }
        .status-progress { background: #ffc107; color: black; }
        .status-completed { background: #28a745; color: white; }
        .status-cancelled { background: #dc3545; color: white; }
        
        .ride-route {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 20px;
            margin: 20px 0;
        }
        .route-point {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }
        .route-point:last-child {
            margin-bottom: 0;
        }
        .route-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            font-size: 18px;
        }
        .pickup-icon {
            background: #28a745;
            color: white;
        }
        .drop-icon {
            background: #dc3545;
            color: white;
        }
        .ride-details {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #e9ecef;
        }
        .ride-info {
            display: flex;
            gap: 30px;
        }
        .info-item {
            text-align: center;
        }
        .info-label {
            font-size: 0.9rem;
            color: #6c757d;
            margin-bottom: 5px;
        }
        .info-value {
            font-weight: 600;
            color: #495057;
        }
        .ride-actions {
            display: flex;
            gap: 10px;
        }
        .btn-action {
            padding: 8px 20px;
            border-radius: 20px;
            font-weight: 600;
            border: none;
            transition: all 0.3s ease;
        }
        .btn-start {
            background: #28a745;
            color: white;
        }
        .btn-complete {
            background: #17a2b8;
            color: white;
        }
        .btn-cancel {
            background: #dc3545;
            color: white;
        }
        .btn-reject {
            background: #6c757d;
            color: white;
        }
        .btn-action:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        .no-rides {
            text-align: center;
            padding: 60px 20px;
            color: #6c757d;
        }
        .no-rides i {
            font-size: 4rem;
            margin-bottom: 20px;
            opacity: 0.3;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">
                <i class="fas fa-motorcycle me-2"></i>Ride Booking Service
            </a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    <i class="fas fa-user me-2"></i>Welcome, ${rider.name}
                </span>
                <a class="nav-link" href="${pageContext.request.contextPath}/rider/profile">
                    <i class="fas fa-user-cog me-1"></i>Profile
                </a>
                <a class="nav-link" href="${pageContext.request.contextPath}/rider/logout">
                    <i class="fas fa-sign-out-alt me-1"></i>Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <nav class="col-md-3 col-lg-2 d-md-block sidebar collapse">
                <div class="position-sticky pt-3">
                    <ul class="nav flex-column">
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/rider/dashboard">
                                <i class="fas fa-tachometer-alt"></i>Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/rider/rides/available">
                                <i class="fas fa-list"></i>Available Rides
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active" href="${pageContext.request.contextPath}/rider/rides/my-rides">
                                <i class="fas fa-route"></i>My Rides
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/rider/profile">
                                <i class="fas fa-user-edit"></i>Edit Profile
                            </a>
                        </li>
                    </ul>
                </div>
            </nav>

            <!-- Main Content -->
            <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 main-content">
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                    <h1 class="h2"><i class="fas fa-route me-2"></i>My Rides</h1>
                    <div class="btn-toolbar mb-2 mb-md-0">
                        <a href="${pageContext.request.contextPath}/rider/dashboard" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
                        </a>
                    </div>
                </div>

                <c:if test="${empty myRides}">
                    <div class="no-rides">
                        <i class="fas fa-route"></i>
                        <h4>No Rides Yet</h4>
                        <p>You haven't accepted any rides yet. Check the available rides to get started!</p>
                        <a href="${pageContext.request.contextPath}/rider/rides/available" class="btn btn-primary">
                            <i class="fas fa-search me-2"></i>Find Available Rides
                        </a>
                    </div>
                </c:if>

                <c:forEach var="ride" items="${myRides}">
                    <div class="ride-card">
                        <div class="ride-header">
                            <h5 class="mb-0">
                                <i class="fas fa-route me-2"></i>Ride #${ride.id}
                            </h5>
                            <div class="d-flex align-items-center gap-2">
                                <span class="ride-type-badge">${ride.rideType}</span>
                                <span class="status-badge status-${ride.status.toLowerCase()}">${ride.status}</span>
                            </div>
                        </div>
                        
                        <div class="ride-route">
                            <div class="route-point">
                                <div class="route-icon pickup-icon">
                                    <i class="fas fa-map-marker-alt"></i>
                                </div>
                                <div>
                                    <strong>Pickup:</strong> ${ride.pickup}
                                </div>
                            </div>
                            <div class="route-point">
                                <div class="route-icon drop-icon">
                                    <i class="fas fa-map-marker-alt"></i>
                                </div>
                                <div>
                                    <strong>Drop:</strong> ${ride.drop}
                                </div>
                            </div>
                        </div>
                        
                        <div class="ride-details">
                            <div class="ride-info">
                                <div class="info-item">
                                    <div class="info-label">Ride Date</div>
                                    <div class="info-value">
                                        <fmt:formatDate value="${ride.rideDate}" pattern="MMM dd, yyyy HH:mm"/>
                                    </div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Accepted At</div>
                                    <div class="info-value">
                                        <fmt:formatDate value="${ride.updatedAt}" pattern="MMM dd, HH:mm"/>
                                    </div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Vehicle</div>
                                    <div class="info-value">${ride.vehicleNumber}</div>
                                </div>
                            </div>
                            
                            <div class="ride-actions">
                                <c:choose>
                                    <c:when test="${ride.status == 'CONFIRMED'}">
                                        <button class="btn btn-action btn-start" onclick="startRide(${ride.id})">
                                            <i class="fas fa-play me-2"></i>Start Ride
                                        </button>
                                        <button class="btn btn-action btn-reject" onclick="rejectRide(${ride.id})">
                                            <i class="fas fa-times me-2"></i>Reject
                                        </button>
                                    </c:when>
                                    <c:when test="${ride.status == 'IN_PROGRESS'}">
                                        <button class="btn btn-action btn-complete" onclick="completeRide(${ride.id})">
                                            <i class="fas fa-check me-2"></i>Complete Ride
                                        </button>
                                        <button class="btn btn-action btn-cancel" onclick="cancelRide(${ride.id})">
                                            <i class="fas fa-ban me-2"></i>Cancel
                                        </button>
                                    </c:when>
                                    <c:when test="${ride.status == 'COMPLETED'}">
                                        <span class="text-success fw-bold">
                                            <i class="fas fa-check-circle me-2"></i>Ride Completed
                                        </span>
                                    </c:when>
                                    <c:when test="${ride.status == 'CANCELLED'}">
                                        <span class="text-danger fw-bold">
                                            <i class="fas fa-times-circle me-2"></i>Ride Cancelled
                                        </span>
                                    </c:when>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </main>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function startRide(rideId) {
            if (confirm('Are you sure you want to start this ride?')) {
                fetch('${pageContext.request.contextPath}/rider/rides/start', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: 'rideId=' + rideId
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert(data.message);
                        location.reload();
                    } else {
                        alert('Error: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('An error occurred while starting the ride.');
                });
            }
        }

        function completeRide(rideId) {
            if (confirm('Are you sure you want to complete this ride?')) {
                fetch('${pageContext.request.contextPath}/rider/rides/complete', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: 'rideId=' + rideId
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert(data.message);
                        location.reload();
                    } else {
                        alert('Error: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('An error occurred while completing the ride.');
                });
            }
        }

        function rejectRide(rideId) {
            if (confirm('Are you sure you want to reject this ride?')) {
                fetch('${pageContext.request.contextPath}/rider/rides/reject', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: 'rideId=' + rideId
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert(data.message);
                        location.reload();
                    } else {
                        alert('Error: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('An error occurred while rejecting the ride.');
                });
            }
        }

        function cancelRide(rideId) {
            if (confirm('Are you sure you want to cancel this ride?')) {
                fetch('${pageContext.request.contextPath}/rider/rides/cancel', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: 'rideId=' + rideId
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert(data.message);
                        location.reload();
                    } else {
                        alert('Error: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('An error occurred while cancelling the ride.');
                });
            }
        }
    </script>
</body>
</html>
