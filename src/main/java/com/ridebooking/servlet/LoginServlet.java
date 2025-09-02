package com.ridebooking.servlet;

import com.ridebooking.dao.UserDAO;
import com.ridebooking.dao.RiderDAO;
import com.ridebooking.model.User;
import com.ridebooking.model.Rider;
import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
    private UserDAO userDAO;
    private RiderDAO riderDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
        riderDAO = new RiderDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Check if user is already logged in
        HttpSession session = request.getSession(false);
        if (session != null) {
            if (session.getAttribute("user") != null) {
                response.sendRedirect("dashboard.jsp");
                return;
            } else if (session.getAttribute("rider") != null) {
                response.sendRedirect("rider/dashboard.jsp");
                return;
            }
        }
        
        // Forward to login page
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String userType = request.getParameter("userType");
        
        // Validate input
        if (email == null || email.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Email and password are required");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        
        try {
            if ("rider".equals(userType)) {
                // Handle rider login
                Rider rider = riderDAO.getRiderByEmail(email.trim());
                
                if (rider != null && BCrypt.checkpw(password, rider.getPassword())) {
                    // Rider login successful
                    HttpSession session = request.getSession();
                    session.setAttribute("rider", rider);
                    session.setAttribute("riderId", rider.getId());
                    session.setAttribute("riderName", rider.getName());
                    session.setAttribute("userType", "rider");
                    
                    // Redirect to rider dashboard
                    response.sendRedirect("rider/dashboard");
                } else {
                    // Rider login failed
                    request.setAttribute("error", "Invalid rider email or password");
                    request.setAttribute("email", email);
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                }
            } else {
                // Handle user login (default)
                User user = userDAO.getUserByEmail(email.trim());
                
                if (user != null && BCrypt.checkpw(password, user.getPassword())) {
                    // User login successful
                    HttpSession session = request.getSession();
                    session.setAttribute("user", user);
                    session.setAttribute("userId", user.getId());
                    session.setAttribute("userName", user.getName());
                    session.setAttribute("userType", "user");
                    
                    // Redirect to user dashboard
                    response.sendRedirect("dashboard.jsp");
                } else {
                    // User login failed
                    request.setAttribute("error", "Invalid email or password");
                    request.setAttribute("email", email);
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                }
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred during login. Please try again.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
