<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ride Booking Service - Home</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .hero-section {
            text-align: center;
            padding: 100px 20px;
            color: white;
        }
        .hero-title {
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 20px;
        }
        .hero-subtitle {
            font-size: 1.3rem;
            margin-bottom: 40px;
            opacity: 0.9;
        }
        .action-buttons {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
        }
        .btn-hero {
            padding: 15px 40px;
            border-radius: 30px;
            font-weight: 600;
            font-size: 1.1rem;
            text-decoration: none;
            transition: all 0.3s ease;
            border: 2px solid transparent;
        }
        .btn-user {
            background: white;
            color: #667eea;
        }
        .btn-user:hover {
            background: transparent;
            color: white;
            border-color: white;
            transform: translateY(-3px);
        }
        .btn-rider {
            background: transparent;
            color: white;
            border-color: white;
        }
        .btn-rider:hover {
            background: white;
            color: #667eea;
            transform: translateY(-3px);
        }
        .features-section {
            background: white;
            padding: 80px 0;
        }
        .feature-card {
            text-align: center;
            padding: 40px 20px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
            transition: transform 0.3s ease;
        }
        .feature-card:hover {
            transform: translateY(-10px);
        }
        .feature-icon {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 2rem;
            color: white;
        }
        .footer {
            background: #343a40;
            color: white;
            text-align: center;
            padding: 40px 0;
        }
        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.5rem;
            }
            .action-buttons {
                flex-direction: column;
                align-items: center;
            }
            .btn-hero {
                width: 250px;
            }
        }
    </style>
</head>
<body>
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <h1 class="hero-title">
                <i class="fas fa-motorcycle me-3"></i>Ride Booking Service
            </h1>
            <p class="hero-subtitle">
                Connect with reliable riders for safe and convenient transportation
            </p>
            <div class="action-buttons">
                <a href="login.jsp" class="btn btn-hero btn-user">
                    <i class="fas fa-user me-2"></i>Book a Ride
                </a>
                <a href="rider/login" class="btn btn-hero btn-rider">
                    <i class="fas fa-motorcycle me-2"></i>Join as Rider
                </a>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features-section">
        <div class="container">
            <div class="row">
                <div class="col-12 text-center mb-5">
                    <h2 class="display-4">Why Choose Us?</h2>
                    <p class="lead text-muted">Experience the best in ride booking services</p>
                </div>
            </div>
            
            <div class="row">
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-shield-alt"></i>
                        </div>
                        <h4>Safe & Secure</h4>
                        <p class="text-muted">All our riders are verified and background-checked for your safety.</p>
                    </div>
                </div>
                
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-clock"></i>
                        </div>
                        <h4>Quick & Reliable</h4>
                        <p class="text-muted">Get rides within minutes with our efficient matching system.</p>
                    </div>
                </div>
                
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-star"></i>
                        </div>
                        <h4>Quality Service</h4>
                        <p class="text-muted">Rate your experience and help us maintain high service standards.</p>
                    </div>
                </div>
                
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-mobile-alt"></i>
                        </div>
                        <h4>Easy Booking</h4>
                        <p class="text-muted">Simple and intuitive interface for hassle-free ride booking.</p>
                    </div>
                </div>
                
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-route"></i>
                        </div>
                        <h4>Multiple Options</h4>
                        <p class="text-muted">Choose from various vehicle types and ride categories.</p>
                    </div>
                </div>
                
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-handshake"></i>
                        </div>
                        <h4>Trusted Partners</h4>
                        <p class="text-muted">Join our network of professional and reliable riders.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="row">
                <div class="col-md-6">
                    <h5><i class="fas fa-motorcycle me-2"></i>Ride Booking Service</h5>
                    <p class="mb-0">Connecting passengers with reliable riders for safe transportation.</p>
                </div>
                <div class="col-md-6 text-md-end">
                    <h6>Quick Links</h6>
                    <div class="d-flex flex-column">
                        <a href="login.jsp" class="text-white text-decoration-none mb-1">
                            <i class="fas fa-user me-1"></i>Book a Ride
                        </a>
                        <a href="rider/login" class="text-white text-decoration-none mb-1">
                            <i class="fas fa-motorcycle me-1"></i>Join as Rider
                        </a>
                        <a href="rider/register" class="text-white text-decoration-none">
                            <i class="fas fa-user-plus me-1"></i>Rider Registration
                        </a>
                    </div>
                </div>
            </div>
            <hr class="my-4">
            <div class="text-center">
                <p class="mb-0">&copy; 2024 Ride Booking Service. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
