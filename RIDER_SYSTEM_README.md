# Rider System for Ride Booking Service

This document describes the comprehensive rider system implemented for the Ride Booking Service, including rider authentication, dashboard, ride management, and all related functionality.

## 🚗 System Overview

The rider system allows individuals to register as service providers, accept ride requests from users, manage their rides, and complete the entire ride lifecycle from acceptance to completion.

## 🏗️ Architecture

### Backend Components
- **Rider Model** (`Rider.java`): Core entity representing riders
- **RiderDAO** (`RiderDAO.java`): Data access layer for rider operations
- **RiderServlet** (`RiderServlet.java`): Handles rider authentication and profile management
- **RideManagementServlet** (`RideManagementServlet.java`): Manages ride operations for riders

### Frontend Components
- **Rider Login** (`/WEB-INF/jsp/rider/login.jsp`): Rider authentication
- **Rider Registration** (`/WEB-INF/jsp/rider/register.jsp`): New rider signup
- **Rider Dashboard** (`/WEB-INF/jsp/rider/dashboard.jsp`): Main rider interface
- **Available Rides** (`/WEB-INF/jsp/rider/available-rides.jsp`): View and accept pending rides
- **My Rides** (`/WEB-INF/jsp/rider/my-rides.jsp`): Manage accepted rides
- **Rider Profile** (`/WEB-INF/jsp/rider/profile.jsp`): Edit profile and change password

## 🚀 Features

### 1. Rider Authentication
- **Registration**: Complete rider signup with vehicle and license details
- **Login**: Secure authentication system
- **Profile Management**: Update personal and vehicle information
- **Password Management**: Change password functionality

### 2. Rider Dashboard
- **Statistics Overview**: Rating, total rides, vehicle information
- **Quick Actions**: Easy access to main functions
- **Status Management**: Online/offline toggle
- **Navigation**: Sidebar with all major sections

### 3. Ride Management
- **View Available Rides**: See all pending ride requests
- **Accept Rides**: Accept ride requests and become assigned rider
- **Ride Lifecycle Management**:
  - Accept → Confirm → Start → Complete
  - Reject rides (if needed)
  - Cancel rides (if necessary)
- **Ride Status Tracking**: Real-time status updates

### 4. Profile & Settings
- **Personal Information**: Name, phone, email
- **Vehicle Details**: Vehicle number, type, license
- **Performance Metrics**: Rating, total rides completed
- **Availability Status**: Online/offline toggle

## 🗄️ Database Schema

### Riders Table
```sql
CREATE TABLE riders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    vehicle_number VARCHAR(20) NOT NULL,
    vehicle_type ENUM('MOTORCYCLE', 'CAR', 'AUTO', 'BIKE') NOT NULL,
    license_number VARCHAR(50) NOT NULL,
    status ENUM('ACTIVE', 'INACTIVE', 'SUSPENDED') DEFAULT 'ACTIVE',
    rating DECIMAL(3,2) DEFAULT 0.00,
    total_rides INT DEFAULT 0,
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

### Updated Rides Table
```sql
ALTER TABLE rides ADD COLUMN rider_id INT;
ALTER TABLE rides ADD FOREIGN KEY (rider_id) REFERENCES riders(id) ON DELETE SET NULL;
```

## 🔄 Ride Lifecycle

### 1. **PENDING** (Default State)
- Ride is created by user
- Available for riders to accept
- No rider assigned yet

### 2. **CONFIRMED** (After Acceptance)
- Rider accepts the ride
- Rider becomes unavailable for new rides
- Ride details updated with rider information

### 3. **IN_PROGRESS** (Ride Started)
- Rider starts the actual ride
- User is being transported
- Rider remains unavailable

### 4. **COMPLETED** (Ride Finished)
- Ride successfully completed
- Rider becomes available again
- Total rides count incremented
- User can provide review

### 5. **CANCELLED** (If Cancelled)
- Ride cancelled by rider or system
- Rider becomes available again
- No completion credit given

## 🛠️ API Endpoints

### Rider Authentication
- `GET /rider/login` - Show login form
- `POST /rider/login` - Process login
- `GET /rider/register` - Show registration form
- `POST /rider/register` - Process registration
- `GET /rider/logout` - Logout rider

### Rider Dashboard
- `GET /rider/dashboard` - Main dashboard
- `GET /rider/profile` - Profile management
- `POST /rider/update-profile` - Update profile
- `POST /rider/change-password` - Change password

### Ride Management
- `GET /rider/rides/available` - View available rides
- `GET /rider/rides/my-rides` - View accepted rides
- `POST /rider/rides/accept` - Accept a ride
- `POST /rider/rides/reject` - Reject a ride
- `POST /rider/rides/start` - Start a ride
- `POST /rider/rides/complete` - Complete a ride
- `POST /rider/rides/cancel` - Cancel a ride

## 🎨 User Interface Features

### Modern Design
- **Bootstrap 5**: Responsive framework
- **Font Awesome**: Rich iconography
- **Gradient Backgrounds**: Modern visual appeal
- **Card-based Layout**: Clean information organization

### Responsive Design
- **Mobile-First**: Optimized for all devices
- **Flexible Grid**: Adaptive layouts
- **Touch-Friendly**: Mobile-optimized interactions

### Interactive Elements
- **Hover Effects**: Smooth animations
- **Status Indicators**: Clear visual feedback
- **Action Buttons**: Intuitive ride management
- **Real-time Updates**: Dynamic content loading

## 🔒 Security Features

### Authentication
- **Session Management**: Secure login sessions
- **Password Hashing**: BCrypt encryption
- **Input Validation**: Server-side validation
- **Access Control**: Route protection

### Data Protection
- **SQL Injection Prevention**: Prepared statements
- **XSS Protection**: Input sanitization
- **CSRF Protection**: Form token validation

## 📱 Usage Instructions

### For Riders

#### 1. Registration
1. Visit `/rider/register`
2. Fill in personal and vehicle details
3. Create secure password
4. Submit registration

#### 2. Login
1. Visit `/rider/login`
2. Enter email and password
3. Access dashboard

#### 3. Accepting Rides
1. Go to "Available Rides" section
2. Review ride details (pickup, drop, type)
3. Click "Accept Ride" button
4. Ride status changes to "Confirmed"

#### 4. Managing Rides
1. Go to "My Rides" section
2. View all accepted rides
3. Use action buttons based on ride status:
   - **Start Ride**: Begin transportation
   - **Complete Ride**: Finish the journey
   - **Reject/Cancel**: If needed

#### 5. Profile Management
1. Go to "Profile" section
2. Update personal information
3. Modify vehicle details
4. Change password if needed

### For Administrators

#### 1. Database Setup
1. Run the updated `database_setup.sql`
2. Ensure all tables are created
3. Verify foreign key relationships

#### 2. System Configuration
1. Configure database connection
2. Set up email services (if needed)
3. Configure security settings

## 🧪 Testing

### Test Scenarios
1. **Rider Registration**: Complete signup process
2. **Rider Login**: Authentication flow
3. **Ride Acceptance**: Accept pending rides
4. **Ride Management**: Complete ride lifecycle
5. **Profile Updates**: Modify rider information
6. **Password Changes**: Update credentials

### Test Data
Sample riders are included in the database setup:
- **Mike Johnson**: Car driver (NYC-1234)
- **Sarah Wilson**: Motorcycle rider (NYC-5678)
- **Alex Chen**: Auto rickshaw driver (NYC-9999)

## 🚨 Troubleshooting

### Common Issues

#### 1. Database Connection Errors
- Verify database credentials
- Check MySQL service status
- Ensure database exists

#### 2. JSP Compilation Errors
- Verify JSTL dependencies
- Check Java version compatibility
- Ensure proper servlet configuration

#### 3. Session Management Issues
- Check web.xml configuration
- Verify session timeout settings
- Ensure proper logout handling

### Debug Mode
Enable debug logging in the application to troubleshoot issues:
```java
// Add logging statements in servlets
System.out.println("Debug: " + variable);
```

## 🔮 Future Enhancements

### Planned Features
1. **Real-time Notifications**: Push notifications for new rides
2. **GPS Integration**: Location tracking and mapping
3. **Payment Processing**: Integrated payment system
4. **Rating System**: Enhanced feedback mechanism
5. **Analytics Dashboard**: Performance metrics and insights
6. **Mobile App**: Native mobile application

### Technical Improvements
1. **API Documentation**: Swagger/OpenAPI integration
2. **Unit Testing**: Comprehensive test coverage
3. **Performance Optimization**: Database query optimization
4. **Security Hardening**: Additional security measures
5. **Monitoring**: Application performance monitoring

## 📞 Support

For technical support or questions about the rider system:
1. Check this documentation
2. Review the code comments
3. Test with sample data
4. Check server logs for errors

## 📄 License

This rider system is part of the Ride Booking Service project and follows the same licensing terms.

---

**Note**: This system is designed to work alongside the existing user booking system. Ensure both systems are properly configured and tested before deployment.
