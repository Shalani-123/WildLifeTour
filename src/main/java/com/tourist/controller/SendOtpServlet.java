package com.tourist.controller;

import java.io.IOException;
import java.util.Random;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.tourist.util.OtpEmailUtil;
import jakarta.mail.MessagingException;

@WebServlet("/SendOtpServlet")
public class SendOtpServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password"); // Optional: validate with DB

        // Generate 6-digit OTP
        int otp = new Random().nextInt(900000) + 100000;

        // Save OTP, email, and timestamp in session
        HttpSession session = request.getSession();
        session.setAttribute("otp", otp);
        session.setAttribute("email", email);
        session.setAttribute("otpTime", System.currentTimeMillis());

        // Send OTP email
        try {
            OtpEmailUtil.sendOtpEmail(email, String.valueOf(otp));
        } catch (MessagingException e) {
            e.printStackTrace(); // Check console for detailed error
            response.sendRedirect("login.jsp?msg=otpsenderror");
            return;
        }

        // Redirect to OTP verification page
        response.sendRedirect("verifyotp.jsp?msg=otpsent");
    }
}
