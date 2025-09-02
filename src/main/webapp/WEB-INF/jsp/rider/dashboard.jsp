<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rider Dashboard - Ride Booking Service</title>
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
        .stats-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            border: none;
            transition: transform 0.3s ease;
        }
        .stats-card:hover {
            transform: translateY(-5px);
        }
        .stats-icon {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            margin-bottom: 15px;
        }
        .stats-number {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 5px;
        }
        .stats-label {
            color: #6c757d;
            font-weight: 500;
        }
        .welcome-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
        }
        .status-toggle {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: white;
            padding: 10px 20px;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .status-toggle:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: scale(1.05);
        }
        .status-toggle.offline {
            background: rgba(220, 53, 69, 0.8);
        }
        .status-toggle.offline:hover {
            background: rgba(220, 53, 69, 1);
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
                            <a class="nav-link active" href="${pageContext.request.contextPath}/rider/dashboard">
                                <i class="fas fa-tachometer-alt"></i>Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/rider/rides/available">
                                <i class="fas fa-list"></i>Available Rides
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/rider/rides/my-rides">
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
                <!-- Welcome Section -->
                <div class="welcome-section">
                    <div class="row align-items-center">
                        <div class="col-md-8">
                            <h2><i class="fas fa-motorcycle me-2"></i>Welcome back, ${rider.name}!</h2>
                            <p class="mb-0">Manage your rides and stay connected with passengers</p>
                        </div>
                        <div class="col-md-4 text-end">
                            <button class="status-toggle ${rider.available ? 'online' : 'offline'}" 
                                    onclick="toggleAvailability()" id="statusToggle">
                                <i class="fas ${rider.available ? 'fa-toggle-on' : 'fa-toggle-off'} me-2"></i>
                                ${rider.available ? 'Online' : 'Offline'}
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Stats Cards -->
                <div class="row mb-4">
                    <div class="col-xl-3 col-md-6 mb-4">
                        <div class="stats-card">
                            <div class="stats-icon bg-primary text-white">
                                <i class="fas fa-star"></i>
                            </div>
                            <div class="stats-number">${rider.rating}</div>
                            <div class="stats-label">Average Rating</div>
                        </div>
                    </div>
                    
                    <div class="col-xl-3 col-md-6 mb-4">
                        <div class="stats-card">
                            <div class="stats-icon bg-success text-white">
                                <i class="fas fa-route"></i>
                            </div>
                            <div class="stats-number">${rider.totalRides}</div>
                            <div class="stats-label">Total Rides</div>
                        </div>
                    </div>
                    
                    <div class="col-xl-3 col-md-6 mb-4">
                        <div class="stats-card">
                            <div class="stats-icon bg-info text-white">
                                <i class="fas fa-vehicle"></i>
                            </div>
                            <div class="stats-label">${rider.vehicleType}</div>
                            <div class="stats-label">Vehicle Type</div>
                        </div>
                    </div>
                    
                    <div class="col-xl-3 col-md-6 mb-4">
                        <div class="stats-card">
                            <div class="stats-icon bg-warning text-white">
                                <i class="fas fa-id-card"></i>
                            </div>
                            <div class="stats-label">${rider.licenseNumber}</div>
                            <div class="stats-label">License Number</div>
                        </div>
                    </div>
                </div>

                <!-- Quick Actions -->
                <div class="row">
                    <div class="col-12">
                        <div class="stats-card">
                            <h5 class="mb-3"><i class="fas fa-bolt me-2"></i>Quick Actions</h5>
                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <a href="${pageContext.request.contextPath}/rider/rides/available" 
                                       class="btn btn-primary w-100">
                                        <i class="fas fa-search me-2"></i>Find Rides
                                    </a>
                                </div>
                                <div class="col-md-4 mb-3">
                                    <a href="${pageContext.request.contextPath}/rider/rides/my-rides" 
                                       class="btn btn-success w-100">
                                        <i class="fas fa-list me-2"></i>View My Rides
                                    </a>
                                </div>
                                <div class="col-md-4 mb-3">
                                    <a href="${pageContext.request.contextPath}/rider/profile" 
                                       class="btn btn-info w-100">
                                        <i class="fas fa-user-edit me-2"></i>Edit Profile
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Recent Activity -->
                <div class="row mt-4">
                    <div class="col-12">
                        <div class="stats-card">
                            <h5 class="mb-3"><i class="fas fa-history me-2"></i>Recent Activity</h5>
                            <div class="alert alert-info">
                                <i class="fas fa-info-circle me-2"></i>
                                Welcome to your rider dashboard! Start by checking for available rides or managing your profile.
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function toggleAvailability() {
            const statusToggle = document.getElementById('statusToggle');
            const isOnline = statusToggle.classList.contains('online');
            
            // Toggle the status
            if (isOnline) {
                statusToggle.classList.remove('online');
                statusToggle.classList.add('offline');
                statusToggle.innerHTML = '<i class="fas fa-toggle-off me-2"></i>Offline';
            } else {
                statusToggle.classList.remove('offline');
                statusToggle.classList.add('online');
                statusToggle.innerHTML = '<i class="fas fa-toggle-on me-2"></i>Online';
            }
            
            // Here you would typically make an AJAX call to update the server
            // For now, we'll just show a message
            const message = isOnline ? 'You are now offline' : 'You are now online';
            alert(message);
        }
    </script>
</body>
</html>
