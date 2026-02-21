package com.tourist.controller;

import java.io.IOException;
import java.io.File;
import java.util.UUID;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.tourist.util.PaymentReceiptPDF;
import com.tourist.util.EmailUtil;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // ✅ Get customer + payment details from form
            String customerName = request.getParameter("name");
            String userEmail = request.getParameter("email");  // dynamic email
            String amount = request.getParameter("amount");
            String paymentMode = request.getParameter("paymentMode");
            String bookingId = UUID.randomUUID().toString().substring(0, 8); // short random ID

            // ✅ Get receipts folder inside project root
            String receiptsDir = getServletContext().getRealPath("/receipts");

            // Ensure folder exists
            File dir = new File(receiptsDir);
            if (!dir.exists()) {
                dir.mkdirs();
            }

            // ✅ Define receipt file path
            String filePath = receiptsDir + File.separator + "Receipt_" + bookingId + ".pdf";

            // ✅ Generate PDF receipt
            PaymentReceiptPDF.generateReceipt(filePath, bookingId, amount, paymentMode);

            // ✅ Send email with PDF to entered email
            String subject = "Payment Receipt - Booking " + bookingId;
            String body = "Dear " + customerName + ",\n\nYour payment of ₹" + amount + " via " + paymentMode
                        + " was successful.\n\nBooking ID: " + bookingId
                        + "\n\nPlease find your receipt attached.\n\nThank you for booking with us!";

            EmailUtil.sendEmailWithAttachment(userEmail, subject, body, filePath);

            // ✅ Show success message in browser
            response.setContentType("text/html");
            response.getWriter().println("<h2>✅ Payment Successful!</h2>");
            response.getWriter().println("<p>Booking ID: " + bookingId + "</p>");
            response.getWriter().println("<p>Amount: ₹" + amount + "</p>");
            response.getWriter().println("<p>Payment Mode: " + paymentMode + "</p>");
            response.getWriter().println("<p>📧 Receipt sent to: <b>" + userEmail + "</b></p>");

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html");
            response.getWriter().println("<h2>❌ Payment Failed</h2>");
            response.getWriter().println("<p>Error: " + e.getMessage() + "</p>");
        }
    }
}
