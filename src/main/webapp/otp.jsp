<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>OTP Verification</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f6f7fb; }
        .form-container { width: 350px; margin: 100px auto; padding: 30px; background: #fff; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.3); text-align: center; }
        h2 { color: #333; margin-bottom: 20px; }
        input[type="text"], input[type="submit"] { width: 80%; padding: 10px; margin: 10px 0; border-radius: 5px; border: 1px solid #ccc; }
        input[type="submit"] { background-color: #007bff; color: #fff; font-weight: bold; cursor: pointer; }
        input[type="submit"]:hover { background-color: #0056b3; }
        .error { color: red; margin-top: 10px; }
    </style>
</head>
<body>

<%
    // Use the built-in session object
    if (session.getAttribute("otp") == null) {
        // No OTP in session → redirect to login page
        response.sendRedirect("Login.jsp");
        return; // stop further processing
    }

    // Check if there is an error parameter (wrong OTP)
    String error = request.getParameter("error");
%>

<div class="form-container">
    <h2>OTP Verification</h2>

    <form action="OTPVerifyServlet" method="post">
        <input type="text" name="otpInput" placeholder="Enter 6-digit OTP" required>
        <br>
        <input type="submit" value="Verify OTP">
    </form>

    <% if ("1".equals(error)) { %>
        <p class="error">Invalid OTP. Please try again.</p>
    <% } %>
</div>

</body>
</html>
