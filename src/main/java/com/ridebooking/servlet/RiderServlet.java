package com.ridebooking.servlet;

import com.ridebooking.dao.RiderDAO;
import com.ridebooking.model.Rider;
import com.ridebooking.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Date;

@WebServlet("/rider/*")
public class RiderServlet extends HttpServlet {
    private RiderDAO riderDAO;
    
    @Override
    public void init() throws ServletException {
        riderDAO = new RiderDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        if (pathInfo == null) {
            pathInfo = "/";
        }
        
        switch (pathInfo) {
            case "/":
            case "/dashboard":
                showDashboard(request, response);
                break;
            case "/login":
                showLoginForm(request, response);
                break;
            case "/register":
                showRegistrationForm(request, response);
                break;
            case "/profile":
                showProfile(request, response);
                break;
            case "/logout":
                logout(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                break;
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        if (pathInfo == null) {
            pathInfo = "/";
        }
        
        switch (pathInfo) {
            case "/login":
                handleLogin(request, response);
                break;
            case "/register":
                handleRegistration(request, response);
                break;
            case "/update-profile":
                updateProfile(request, response);
                break;
            case "/change-password":
                changePassword(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                break;
        }
    }
    
    private void showDashboard(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("riderId") == null) {
                response.sendRedirect(request.getContextPath() + "/rider/login");
                return;
            }
            
            int riderId = (Integer) session.getAttribute("riderId");
            Rider rider = riderDAO.getRiderById(riderId);
            
            if (rider == null) {
                session.invalidate();
                response.sendRedirect(request.getContextPath() + "/rider/login");
                return;
            }
            
            request.setAttribute("rider", rider);
            request.getRequestDispatcher("/WEB-INF/jsp/rider/dashboard.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/rider/login.jsp").forward(request, response);
        }
    }
    
    private void showLoginForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("riderId") != null) {
            response.sendRedirect(request.getContextPath() + "/rider/dashboard");
            return;
        }
        
        request.getRequestDispatcher("/WEB-INF/jsp/rider/login.jsp").forward(request, response);
    }
    
    private void showRegistrationForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("riderId") != null) {
            response.sendRedirect(request.getContextPath() + "/rider/dashboard");
            return;
        }
        
        request.getRequestDispatcher("/WEB-INF/jsp/rider/register.jsp").forward(request, response);
    }
    
    private void showProfile(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("riderId") == null) {
            response.sendRedirect(request.getContextPath() + "/rider/login");
            return;
        }
        
        int riderId = (Integer) session.getAttribute("riderId");
        Rider rider = riderDAO.getRiderById(riderId);
        
        if (rider == null) {
            session.invalidate();
            response.sendRedirect(request.getContextPath() + "/rider/login");
            return;
        }
        
        request.setAttribute("rider", rider);
        request.getRequestDispatcher("/WEB-INF/jsp/rider/profile.jsp").forward(request, response);
    }
    
    private void handleLogin(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        if (email == null || password == null || email.trim().isEmpty() || password.trim().isEmpty()) {
            request.setAttribute("error", "Email and password are required");
            request.getRequestDispatcher("/WEB-INF/jsp/rider/login.jsp").forward(request, response);
            return;
        }
        
        Rider rider = riderDAO.getRiderByEmail(email.trim());
        
        if (rider == null || !PasswordUtil.checkPassword(password, rider.getPassword())) {
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("/WEB-INF/jsp/rider/login.jsp").forward(request, response);
            return;
        }
        
        if (!"ACTIVE".equals(rider.getStatus())) {
            request.setAttribute("error", "Your account is not active. Please contact support.");
            request.getRequestDispatcher("/WEB-INF/jsp/rider/login.jsp").forward(request, response);
            return;
        }
        
        HttpSession session = request.getSession();
        session.setAttribute("riderId", rider.getId());
        session.setAttribute("riderName", rider.getName());
        session.setAttribute("riderEmail", rider.getEmail());
        
        response.sendRedirect(request.getContextPath() + "/rider/dashboard");
    }
    
    private void handleRegistration(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String phoneNumber = request.getParameter("phoneNumber");
        String vehicleNumber = request.getParameter("vehicleNumber");
        String vehicleType = request.getParameter("vehicleType");
        String licenseNumber = request.getParameter("licenseNumber");
        
        // Validation
        if (name == null || email == null || password == null || confirmPassword == null ||
            phoneNumber == null || vehicleNumber == null || vehicleType == null || licenseNumber == null ||
            name.trim().isEmpty() || email.trim().isEmpty() || password.trim().isEmpty() ||
            phoneNumber.trim().isEmpty() || vehicleNumber.trim().isEmpty() || 
            vehicleType.trim().isEmpty() || licenseNumber.trim().isEmpty()) {
            
            request.setAttribute("error", "All fields are required");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.setAttribute("phoneNumber", phoneNumber);
            request.setAttribute("vehicleNumber", vehicleNumber);
            request.setAttribute("vehicleType", vehicleType);
            request.setAttribute("licenseNumber", licenseNumber);
            request.getRequestDispatcher("/WEB-INF/jsp/rider/register.jsp").forward(request, response);
            return;
        }
        
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.setAttribute("phoneNumber", phoneNumber);
            request.setAttribute("vehicleNumber", vehicleNumber);
            request.setAttribute("vehicleType", vehicleType);
            request.setAttribute("licenseNumber", licenseNumber);
            request.getRequestDispatcher("/WEB-INF/jsp/rider/register.jsp").forward(request, response);
            return;
        }
        
        if (password.length() < 6) {
            request.setAttribute("error", "Password must be at least 6 characters long");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.setAttribute("phoneNumber", phoneNumber);
            request.setAttribute("vehicleNumber", vehicleNumber);
            request.setAttribute("vehicleType", vehicleType);
            request.setAttribute("licenseNumber", licenseNumber);
            request.getRequestDispatcher("/WEB-INF/jsp/rider/register.jsp").forward(request, response);
            return;
        }
        
        // Check if email already exists
        if (riderDAO.getRiderByEmail(email.trim()) != null) {
            request.setAttribute("error", "Email already registered");
            request.setAttribute("name", name);
            request.setAttribute("phoneNumber", phoneNumber);
            request.setAttribute("vehicleNumber", vehicleNumber);
            request.setAttribute("vehicleType", vehicleType);
            request.setAttribute("licenseNumber", licenseNumber);
            request.getRequestDispatcher("/WEB-INF/jsp/rider/register.jsp").forward(request, response);
            return;
        }
        
        // Create new rider
        String hashedPassword = PasswordUtil.hashPassword(password);
        Rider newRider = new Rider(name.trim(), email.trim(), hashedPassword, phoneNumber.trim(),
                                  vehicleNumber.trim(), vehicleType.trim(), licenseNumber.trim());
        
        if (riderDAO.createRider(newRider)) {
            request.setAttribute("success", "Registration successful! Please login.");
            request.getRequestDispatcher("/WEB-INF/jsp/rider/login.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Registration failed. Please try again.");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.setAttribute("phoneNumber", phoneNumber);
            request.setAttribute("vehicleNumber", vehicleNumber);
            request.setAttribute("vehicleType", vehicleType);
            request.setAttribute("licenseNumber", licenseNumber);
            request.getRequestDispatcher("/WEB-INF/jsp/rider/register.jsp").forward(request, response);
        }
    }
    
    private void updateProfile(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("riderId") == null) {
            response.sendRedirect(request.getContextPath() + "/rider/login");
            return;
        }
        
        int riderId = (Integer) session.getAttribute("riderId");
        Rider rider = riderDAO.getRiderById(riderId);
        
        if (rider == null) {
            session.invalidate();
            response.sendRedirect(request.getContextPath() + "/rider/login");
            return;
        }
        
        String name = request.getParameter("name");
        String phoneNumber = request.getParameter("phoneNumber");
        String vehicleNumber = request.getParameter("vehicleNumber");
        String vehicleType = request.getParameter("vehicleType");
        String licenseNumber = request.getParameter("licenseNumber");
        
        if (name == null || phoneNumber == null || vehicleNumber == null || 
            vehicleType == null || licenseNumber == null ||
            name.trim().isEmpty() || phoneNumber.trim().isEmpty() || 
            vehicleNumber.trim().isEmpty() || vehicleType.trim().isEmpty() || 
            licenseNumber.trim().isEmpty()) {
            
            request.setAttribute("error", "All fields are required");
            request.setAttribute("rider", rider);
            request.getRequestDispatcher("/WEB-INF/jsp/rider/profile.jsp").forward(request, response);
            return;
        }
        
        rider.setName(name.trim());
        rider.setPhoneNumber(phoneNumber.trim());
        rider.setVehicleNumber(vehicleNumber.trim());
        rider.setVehicleType(vehicleType.trim());
        rider.setLicenseNumber(licenseNumber.trim());
        rider.setUpdatedAt(new Date());
        
        if (riderDAO.updateRider(rider)) {
            request.setAttribute("success", "Profile updated successfully!");
            session.setAttribute("riderName", rider.getName());
        } else {
            request.setAttribute("error", "Failed to update profile. Please try again.");
        }
        
        request.setAttribute("rider", rider);
        request.getRequestDispatcher("/WEB-INF/jsp/rider/profile.jsp").forward(request, response);
    }
    
    private void changePassword(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("riderId") == null) {
            response.sendRedirect(request.getContextPath() + "/rider/login");
            return;
        }
        
        int riderId = (Integer) session.getAttribute("riderId");
        
        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");
        
        if (currentPassword == null || newPassword == null || confirmPassword == null ||
            currentPassword.trim().isEmpty() || newPassword.trim().isEmpty() || confirmPassword.trim().isEmpty()) {
            
            request.setAttribute("error", "All password fields are required");
            request.getRequestDispatcher("/WEB-INF/jsp/rider/profile.jsp").forward(request, response);
            return;
        }
        
        if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("error", "New passwords do not match");
            request.getRequestDispatcher("/WEB-INF/jsp/rider/profile.jsp").forward(request, response);
            return;
        }
        
        if (newPassword.length() < 6) {
            request.setAttribute("error", "New password must be at least 6 characters long");
            request.getRequestDispatcher("/WEB-INF/jsp/rider/profile.jsp").forward(request, response);
            return;
        }
        
        Rider rider = riderDAO.getRiderById(riderId);
        if (rider == null || !PasswordUtil.checkPassword(currentPassword, rider.getPassword())) {
            request.setAttribute("error", "Current password is incorrect");
            request.setAttribute("rider", rider);
            request.getRequestDispatcher("/WEB-INF/jsp/rider/profile.jsp").forward(request, response);
            return;
        }
        
        String hashedNewPassword = PasswordUtil.hashPassword(newPassword);
        if (riderDAO.updateRiderPassword(riderId, hashedNewPassword)) {
            request.setAttribute("success", "Password changed successfully!");
        } else {
            request.setAttribute("error", "Failed to change password. Please try again.");
        }
        
        request.setAttribute("rider", rider);
        request.getRequestDispatcher("/WEB-INF/jsp/rider/profile.jsp").forward(request, response);
    }
    
    private void logout(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        
        response.sendRedirect(request.getContextPath() + "/rider/login");
    }
}
