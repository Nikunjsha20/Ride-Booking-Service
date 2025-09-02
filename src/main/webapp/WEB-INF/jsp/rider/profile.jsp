<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rider Profile - Ride Booking Service</title>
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
        .profile-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            border: none;
            margin-bottom: 30px;
        }
        .profile-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #f8f9fa;
        }
        .profile-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 2.5rem;
            color: white;
        }
        .form-floating {
            margin-bottom: 20px;
        }
        .btn-update {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            color: white;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }
        .btn-change-password {
            background: #28a745;
            border: none;
            color: white;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-change-password:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.3);
        }
        .stats-row {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
        }
        .stat-item {
            flex: 1;
            text-align: center;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 10px;
        }
        .stat-number {
            font-size: 2rem;
            font-weight: 700;
            color: #667eea;
            margin-bottom: 5px;
        }
        .stat-label {
            color: #6c757d;
            font-weight: 500;
        }
        .alert {
            border-radius: 10px;
            border: none;
        }
        .form-row {
            display: flex;
            gap: 15px;
        }
        .form-row .form-floating {
            flex: 1;
        }
        @media (max-width: 768px) {
            .form-row {
                flex-direction: column;
                gap: 0;
            }
            .stats-row {
                flex-direction: column;
                gap: 15px;
            }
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
                            <a class="nav-link" href="${pageContext.request.contextPath}/rider/rides/my-rides">
                                <i class="fas fa-route"></i>My Rides
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active" href="${pageContext.request.contextPath}/rider/profile">
                                <i class="fas fa-user-edit"></i>Edit Profile
                            </a>
                        </li>
                    </ul>
                </div>
            </nav>

            <!-- Main Content -->
            <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 main-content">
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                    <h1 class="h2"><i class="fas fa-user-edit me-2"></i>Rider Profile</h1>
                    <div class="btn-toolbar mb-2 mb-md-0">
                        <a href="${pageContext.request.contextPath}/rider/dashboard" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
                        </a>
                    </div>
                </div>

                <!-- Profile Overview -->
                <div class="profile-card">
                    <div class="profile-header">
                        <div class="profile-avatar">
                            <i class="fas fa-motorcycle"></i>
                        </div>
                        <h3>${rider.name}</h3>
                        <p class="text-muted mb-0">${rider.vehicleType} Rider</p>
                    </div>

                    <div class="stats-row">
                        <div class="stat-item">
                            <div class="stat-number">${rider.rating}</div>
                            <div class="stat-label">Average Rating</div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-number">${rider.totalRides}</div>
                            <div class="stat-label">Total Rides</div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-number">
                                <span class="badge ${rider.available ? 'bg-success' : 'bg-danger'}">
                                    ${rider.available ? 'Online' : 'Offline'}
                                </span>
                            </div>
                            <div class="stat-label">Status</div>
                        </div>
                    </div>
                </div>

                <!-- Edit Profile Form -->
                <div class="profile-card">
                    <h4 class="mb-4"><i class="fas fa-edit me-2"></i>Edit Profile Information</h4>
                    
                    <c:if test="${not empty success}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            <i class="fas fa-check-circle me-2"></i>${success}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>
                    
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="fas fa-exclamation-circle me-2"></i>${error}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/rider/update-profile" method="post">
                        <div class="form-floating">
                            <input type="text" class="form-control" id="name" name="name" 
                                   value="${rider.name}" placeholder="Full Name" required>
                            <label for="name"><i class="fas fa-user me-2"></i>Full Name</label>
                        </div>
                        
                        <div class="form-floating">
                            <input type="email" class="form-control" id="email" name="email" 
                                   value="${rider.email}" placeholder="Email" readonly>
                            <label for="email"><i class="fas fa-envelope me-2"></i>Email (Read-only)</label>
                        </div>
                        
                        <div class="form-floating">
                            <input type="tel" class="form-control" id="phoneNumber" name="phoneNumber" 
                                   value="${rider.phoneNumber}" placeholder="Phone Number" required>
                            <label for="phoneNumber"><i class="fas fa-phone me-2"></i>Phone Number</label>
                        </div>
                        
                        <div class="form-row">
                            <div class="form-floating">
                                <input type="text" class="form-control" id="vehicleNumber" name="vehicleNumber" 
                                       value="${rider.vehicleNumber}" placeholder="Vehicle Number" required>
                                <label for="vehicleNumber"><i class="fas fa-car me-2"></i>Vehicle Number</label>
                            </div>
                            
                            <div class="form-floating">
                                <select class="form-control" id="vehicleType" name="vehicleType" required>
                                    <option value="MOTORCYCLE" ${rider.vehicleType == 'MOTORCYCLE' ? 'selected' : ''}>Motorcycle</option>
                                    <option value="CAR" ${rider.vehicleType == 'CAR' ? 'selected' : ''}>Car</option>
                                    <option value="AUTO" ${rider.vehicleType == 'AUTO' ? 'selected' : ''}>Auto Rickshaw</option>
                                    <option value="BIKE" ${rider.vehicleType == 'BIKE' ? 'selected' : ''}>Bicycle</option>
                                </select>
                                <label for="vehicleType"><i class="fas fa-vehicle me-2"></i>Vehicle Type</label>
                            </div>
                        </div>
                        
                        <div class="form-floating">
                            <input type="text" class="form-control" id="licenseNumber" name="licenseNumber" 
                                   value="${rider.licenseNumber}" placeholder="License Number" required>
                            <label for="licenseNumber"><i class="fas fa-id-card me-2"></i>License Number</label>
                        </div>
                        
                        <div class="text-center">
                            <button type="submit" class="btn btn-update">
                                <i class="fas fa-save me-2"></i>Update Profile
                            </button>
                        </div>
                    </form>
                </div>

                <!-- Change Password Form -->
                <div class="profile-card">
                    <h4 class="mb-4"><i class="fas fa-key me-2"></i>Change Password</h4>
                    
                    <form action="${pageContext.request.contextPath}/rider/change-password" method="post">
                        <div class="form-floating">
                            <input type="password" class="form-control" id="currentPassword" name="currentPassword" 
                                   placeholder="Current Password" required>
                            <label for="currentPassword"><i class="fas fa-lock me-2"></i>Current Password</label>
                        </div>
                        
                        <div class="form-row">
                            <div class="form-floating">
                                <input type="password" class="form-control" id="newPassword" name="newPassword" 
                                       placeholder="New Password" required minlength="6">
                                <label for="newPassword"><i class="fas fa-lock me-2"></i>New Password</label>
                            </div>
                            
                            <div class="form-floating">
                                <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" 
                                       placeholder="Confirm New Password" required minlength="6">
                                <label for="confirmPassword"><i class="fas fa-lock me-2"></i>Confirm New Password</label>
                            </div>
                        </div>
                        
                        <div class="text-center">
                            <button type="submit" class="btn btn-change-password">
                                <i class="fas fa-key me-2"></i>Change Password
                            </button>
                        </div>
                    </form>
                </div>
            </main>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Password confirmation validation
        document.querySelector('form[action*="change-password"]').addEventListener('submit', function(e) {
            const newPassword = document.getElementById('newPassword').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            
            if (newPassword !== confirmPassword) {
                e.preventDefault();
                alert('New passwords do not match!');
                return false;
            }
            
            if (newPassword.length < 6) {
                e.preventDefault();
                alert('New password must be at least 6 characters long!');
                return false;
            }
        });
    </script>
</body>
</html>
