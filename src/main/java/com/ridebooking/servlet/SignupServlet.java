package com.ridebooking.servlet;

import com.ridebooking.dao.UserDAO;
import com.ridebooking.model.User;
import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Date;

public class SignupServlet extends HttpServlet {
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Forward to signup page
        request.getRequestDispatcher("signup.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        
        // Validate input
        if (name == null || name.trim().isEmpty()) {
            request.setAttribute("error", "Name is required");
            request.setAttribute("email", email);
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }
        
        if (email == null || email.trim().isEmpty()) {
            request.setAttribute("error", "Email is required");
            request.setAttribute("name", name);
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }
        
        if (password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Password is required");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }
        
        if (password.length() < 6) {
            request.setAttribute("error", "Password must be at least 6 characters long");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }
        
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }
        
        try {
            // Check if email already exists
            if (userDAO.emailExists(email.trim())) {
                request.setAttribute("error", "Email already exists. Please use a different email or login.");
                request.setAttribute("name", name);
                request.getRequestDispatcher("signup.jsp").forward(request, response);
                return;
            }
            
            // Hash password
            String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
            
            // Create user
            User user = new User(name.trim(), email.trim(), hashedPassword);
            
            if (userDAO.createUser(user)) {
                // Registration successful
                request.setAttribute("success", "Registration successful! Please login with your credentials.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            } else {
                // Registration failed
                request.setAttribute("error", "Registration failed. Please try again.");
                request.setAttribute("name", name);
                request.setAttribute("email", email);
                request.getRequestDispatcher("signup.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred during registration. Please try again.");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        }
    }
}
