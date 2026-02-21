package com.tourist.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/VerifyOtpServlet")
public class VerifyOtpServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String enteredOtp = request.getParameter("otp");

        HttpSession session = request.getSession();
        Integer generatedOtp = (Integer) session.getAttribute("otp");
        String email = (String) session.getAttribute("email");

        if (generatedOtp != null && enteredOtp.equals(String.valueOf(generatedOtp))) {
            // ✅ OTP matched → login success
            session.setAttribute("userEmail", email); // set user as logged in
            response.sendRedirect("welcome.jsp"); // redirect to welcome/home page
        } else {
            // ❌ OTP mismatch
            response.sendRedirect("verifyotp.jsp?msg=invalid");
        }
    }
}
