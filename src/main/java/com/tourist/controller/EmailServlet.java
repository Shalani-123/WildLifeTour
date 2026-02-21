package com.tourist.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.tourist.util.EmailUtil;

@WebServlet("/sendEmail")   // URL mapping
public class EmailServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Call your EmailUtil to send email with attachment
            EmailUtil.sendEmailWithAttachment(
                "shalani1202feb@gmail.com",              // receiver email
                "Test Payment Receipt",            // subject
                "Your payment was successful.",    // body
                "C:/temp/PaymentReceipt.pdf"       // path of PDF file
            );

            response.setContentType("text/html");
            response.getWriter().println("<h2>Email sent successfully with PDF!</h2>");
        } catch (Exception e) {
            response.getWriter().println("<h2>Error sending email: " + e.getMessage() + "</h2>");
            e.printStackTrace();
        }
    }
}
