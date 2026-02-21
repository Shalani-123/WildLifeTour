<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment Success</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f6f7fb; text-align: center; padding: 50px; }
        .box { background: #fff; padding: 30px; border-radius: 10px; display: inline-block;
               box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        h2 { color: green; }
        p { font-size: 16px; }
    </style>
</head>
<body>
    <div class="box">
        <h2>Payment Successful!</h2>
        <p>Amount Paid: ₹<%= request.getAttribute("amount") %></p>
        <p>Transaction ID: <%= request.getAttribute("txnId") %></p>
        <p>Booking ID: <%= request.getAttribute("bookingId") %></p>
        <p>Payment Mode: <%= request.getAttribute("paymentMode") %></p>
    </div>
</body>
</html>
