<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Login - Wildlife Tour</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body, html { height: 100%; font-family: Arial, sans-serif; }

        /* Background slider */
        .slider { position: fixed; width: 100%; height: 100%; top: 0; left: 0; overflow: hidden; z-index: -1; }
        .slider img { width: 100%; height: 100%; object-fit: cover; position: absolute; opacity: 0; transition: opacity 1s ease-in-out; }
        .slider img.active { opacity: 1; }

        /* Login form */
        .form-container {
            position: relative;
            width: 350px;
            margin: 100px auto;
            padding: 30px;
            background: rgba(0,0,0,0.6);
            border-radius: 10px;
            color: white;
            box-shadow: 0 0 15px rgba(0,0,0,0.8);
        }
        .form-container h2 { text-align: center; margin-bottom: 20px; color: #f7c30f; }
        .form-container label { font-size: 14px; font-weight: bold; }
        .form-container input[type="email"],
        .form-container input[type="password"] { width: 100%; padding: 10px; margin: 8px 0 15px; border: none; border-radius: 5px; outline: none; }
        .form-container input[type="submit"] {
            width: 100%; padding: 12px; background: #f7c30f; border: none; border-radius: 5px; font-weight: bold; cursor: pointer;
        }
        .form-container input[type="submit"]:hover { background: #fff; color: black; }
        .form-container p { margin-top: 15px; text-align: center; }
        .form-container a { color: #f7c30f; text-decoration: none; }
        .form-container a:hover { text-decoration: underline; }
        .error { color: red; text-align: center; margin-top: 10px; }
        .success { color: limegreen; text-align: center; margin-top: 10px; }
    </style>
</head>
<body>
<jsp:include page="Navbar.jsp"/>

<!-- Background Image Slider -->
<div class="slider">
    <img src="images/beach.jpeg" class="active">
    <img src="images/kerala.jpeg">
    <img src="images/resort.jpg">
</div>

<!-- Login Form -->
<div class="form-container">
    <h2>Login</h2>

    <!-- Step 1: User enters email/password, OTP will be sent -->
    <form action="SendOtpServlet" method="post">
        <label>Email</label>
        <input type="email" name="email" required>

        <label>Password</label>
        <input type="password" name="password" required>

        <input type="submit" value="Login with OTP">
    </form>

    <p><a href="register.jsp">Create a new account</a></p>

    <!-- Status messages -->
    <%
        String msg = request.getParameter("msg");
        String error = request.getParameter("error");

        if ("otpsent".equals(msg)) {
    %>
        <p class="success">OTP sent to your email. Please check inbox.</p>
    <%
        } else if ("otpexpired".equals(msg)) {
    %>
        <p class="error">OTP expired. Please try again.</p>
    <%
        } else if ("invalid".equals(msg)) {
    %>
        <p class="error">Invalid OTP. Please try again.</p>
    <%
        } else if ("1".equals(error)) {
    %>
        <p class="error">Invalid credentials.</p>
    <%
        } else if ("registered".equals(msg)) {
    %>
        <p class="success">Registration successful. Please login.</p>
    <%
        } else if ("logout".equals(msg)) {
    %>
        <p class="success">Logged out successfully.</p>
    <%
        }
    %>
</div>

<!-- Slider Script -->
<script>
    let current = 0;
    const slides = document.querySelectorAll(".slider img");
    function changeSlide() {
        slides[current].classList.remove("active");
        current = (current + 1) % slides.length;
        slides[current].classList.add("active");
    }
    setInterval(changeSlide, 4000); // 4 sec per image
</script>
</body>
</html>
