package com.tourist.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.Random;

// Servlet to handle login and send OTP
@WebServlet("/Login")  // form action will point here
public class UserLoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // ✅ For demonstration, using hardcoded validation.
        // In real apps, validate against database
        if (email != null && !email.isEmpty() && password != null && !password.isEmpty()) {
            // Valid input, continue with OTP

            // Generate 6-digit OTP
            Random rand = new Random();
            int otp = 100000 + rand.nextInt(900000);

            // Store OTP and email in session
            HttpSession session = request.getSession();
            session.setAttribute("otp", otp);
            session.setAttribute("email", email);

            // Send OTP via email (optional: implement EmailUtil.sendOTP)
            // EmailUtil.sendOTP(email, otp);

            // Redirect to OTP verification page
            response.sendRedirect("otp.jsp");

        } else {
            // Invalid credentials
            response.sendRedirect("Login.jsp?error=1");
        }
    }
}
