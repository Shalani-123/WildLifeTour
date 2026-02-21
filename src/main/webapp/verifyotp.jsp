<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Verify OTP</title>
</head>
<body>
    <h2>Verify Your OTP</h2>

    <!-- ✅ Display status message -->
    <%
        String msg = request.getParameter("msg");
        if ("otpsent".equals(msg)) {
    %>
        <p style="color:green;">OTP has been sent to your registered email.</p>
    <%
        } else if ("invalid".equals(msg)) {
    %>
        <p style="color:red;">Invalid OTP! Please try again.</p>
    <%
        }
    %>

    <!-- ✅ OTP Input Form -->
    <form action="VerifyOtpServlet" method="post">
        Enter OTP: <input type="text" name="otp" required>
        <button type="submit">Verify OTP</button>
    </form>
</body>
</html>
