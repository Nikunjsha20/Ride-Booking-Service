# Ride Booking Service

A complete web application for booking rides built with Java EE technologies (Servlets, JSP, JDBC) without Spring Boot.

## 🚀 Technology Stack

- **Backend**: Java (JDK 8+), Servlets, JSP
- **Database**: MySQL with JDBC
- **Connection Pooling**: HikariCP
- **Build Tool**: Maven
- **Server**: Apache Tomcat
- **Password Security**: jBCrypt
- **Frontend**: HTML, CSS, JavaScript, JSTL

## ✨ Features

- **User Management**: Login, Signup with password encryption
- **Ride Booking**: Book rides with pickup/drop locations and ride types
- **Ride History**: View past and active rides
- **Review System**: Rate and review completed rides
- **Booking Management**: Cancel pending rides
- **Responsive UI**: Clean, user-friendly interface

## 🏗️ Project Structure

```
src/
├── main/
│   ├── java/
│   │   └── com/ridebooking/
│   │       ├── dao/           # Data Access Objects
│   │       ├── model/         # POJO classes
│   │       ├── servlet/       # Controllers
│   │       └── util/          # Utility classes
│   └── webapp/
│       ├── WEB-INF/
│       │   └── web.xml       # Web application configuration
│       ├── css/
│       │   └── style.css     # Stylesheets
│       └── *.jsp             # JSP pages
├── test/                     # Test files
├── pom.xml                   # Maven configuration
├── database_setup.sql        # Database schema
└── README.md                 # This file
```

## 🚀 Quick Start

### Prerequisites

1. **Java Development Kit (JDK) 8 or above**
2. **MySQL Database Server**
3. **Apache Tomcat 8.5 or above**
4. **Maven 3.6 or above**

### 1. Database Setup

1. Create a MySQL database:
   ```sql
   CREATE DATABASE ride_booking_service;
   USE ride_booking_service;
   ```

2. Run the database setup script:
   ```bash
   mysql -u your_username -p ride_booking_service < database_setup.sql
   ```

3. Update database connection in `src/main/java/com/ridebooking/util/DatabaseConnection.java`:
   ```java
   private static final String DB_URL = "jdbc:mysql://localhost:3306/ride_booking_service";
   private static final String DB_USER = "your_username";
   private static final String DB_PASSWORD = "your_password";
   ```

### 2. Build and Deploy

1. **Build the project**:
   ```bash
   mvn clean package
   ```

2. **Deploy to Tomcat**:
   - Copy the generated `target/ride-booking-service-1.0.war` to Tomcat's `webapps/` directory
   - Or use Maven Tomcat plugin:
     ```bash
     mvn tomcat7:run
     ```

3. **Access the application**:
   - If using Tomcat plugin: `http://localhost:8080/ride-booking-service`
   - If deployed to Tomcat: `http://localhost:8080/ride-booking-service`

### 3. Test Accounts

The database setup includes sample accounts:
- **Email**: `john@example.com`, **Password**: `password123`
- **Email**: `jane@example.com`, **Password**: `password123`

## 🔧 Configuration

### Database Configuration

Edit `DatabaseConnection.java` to modify:
- Database URL
- Username and password
- Connection pool settings (max pool size, timeout, etc.)

### Web Application Configuration

Edit `src/main/webapp/WEB-INF/web.xml` to modify:
- Servlet mappings
- Security constraints
- Error page configurations

## 📱 Application Flow

1. **User Registration/Login**: Users create accounts or log in
2. **Dashboard**: Main interface with navigation options
3. **Book a Ride**: Select pickup/drop locations and ride type
4. **Ride History**: View all rides (active and completed)
5. **Reviews**: Rate and comment on completed rides
6. **Cancel Booking**: Cancel pending rides

## 🛡️ Security Features

- **Password Hashing**: Uses jBCrypt for secure password storage
- **Session Management**: Secure user sessions with proper validation
- **Input Validation**: Server-side and client-side validation
- **SQL Injection Prevention**: Prepared statements in all database operations

## 🧪 Testing

Run tests with Maven:
```bash
mvn test
```

## 📦 Dependencies

Key dependencies include:
- **Servlet API**: Web application framework
- **JSP API**: Server-side view technology
- **JSTL**: JSP Standard Tag Library
- **MySQL Connector**: Database connectivity
- **HikariCP**: Connection pooling
- **jBCrypt**: Password hashing
- **Jackson**: JSON processing
- **JUnit**: Testing framework

## 🚨 Troubleshooting

### Common Issues

1. **Database Connection Error**:
   - Verify MySQL is running
   - Check database credentials in `DatabaseConnection.java`
   - Ensure database exists and tables are created

2. **Tomcat Deployment Issues**:
   - Check Tomcat logs in `logs/catalina.out`
   - Verify WAR file is properly generated
   - Check Tomcat version compatibility

3. **JSP Compilation Errors**:
   - Ensure JDK is properly installed
   - Check Maven dependencies are resolved
   - Verify JSTL library is included

### Logs

- **Application Logs**: Check Tomcat's `logs/` directory
- **Database Logs**: Check MySQL error logs
- **Maven Build Logs**: Check console output during build

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 📞 Support

For support and questions:
- Create an issue in the repository
- Check the troubleshooting section above
- Review the code comments for implementation details

---

**Happy Coding! 🚗💨**
