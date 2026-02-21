package com.tourist.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/OtpServlet")
public class OtpServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("email");
        Integer otp = (Integer) session.getAttribute("otp");

        String otpInput = request.getParameter("otpInput");

        if (otp != null && otpInput.equals(String.valueOf(otp))) {
            // OTP correct
            session.removeAttribute("otp"); // remove OTP after verification
            session.setAttribute("userEmail", email); // store user login info
            response.sendRedirect("Home.jsp"); // redirect to home page
        } else {
            // OTP incorrect
            response.sendRedirect("otp.jsp?error=1");
        }
    }
}
