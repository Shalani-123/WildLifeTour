<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Registration</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body, html {
            height: 100%;
            font-family: Arial, sans-serif;
        }

        /* Background slider */
        .slider {
            position: fixed;
            width: 100%;
            height: 100%;
            top: 0;
            left: 0;
            overflow: hidden;
            z-index: -1;
        }

        .slider img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            position: absolute;
            opacity: 0;
            transition: opacity 1s ease-in-out;
        }

        .slider img.active {
            opacity: 1;
        }

        /* Centered form */
        .form-container {
            position: relative;
            width: 350px;
            margin: 80px auto;
            padding: 30px;
            background: rgba(0,0,0,0.6);
            border-radius: 10px;
            color: white;
            box-shadow: 0 0 15px rgba(0,0,0,0.8);
        }

        .form-container h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #f7c30f;
        }

        .form-container label {
            font-size: 14px;
            font-weight: bold;
        }

        .form-container input[type="text"],
        .form-container input[type="email"],
        .form-container input[type="password"] {
            width: 100%;
            padding: 10px;
            margin: 8px 0 15px;
            border: none;
            border-radius: 5px;
            outline: none;
        }

        .form-container input[type="submit"] {
            width: 100%;
            padding: 12px;
            background: #f7c30f;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            cursor: pointer;
        }

        .form-container input[type="submit"]:hover {
            background: #fff;
            color: black;
        }

        .form-container p {
            margin-top: 15px;
            text-align: center;
        }

        .form-container a {
            color: #f7c30f;
            text-decoration: none;
        }

        .form-container a:hover {
            text-decoration: underline;
        }

        .error {
            color: red;
            text-align: center;
            margin-top: 10px;
        }
    </style>
</head>
<body>

    <!-- Background Image Slider -->
    <div class="slider">
        <img src="images/temple.jpg" class="active">
        <img src="images/resort.jpg">
        <img src="images/hotel.jpeg">
    </div>

    <!-- Registration Form -->
    <div class="form-container">
        <h2>Create Account</h2>
        <form action="register" method="post">
            <label>Name</label>
            <input type="text" name="name" required>

            <label>Email</label>
            <input type="email" name="email" required>

            <label>Phone</label>
            <input type="text" name="phone" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <input type="submit" value="Register">
        </form>
        <p><a href="Login.jsp">Already have an account? Login</a></p>

        <% if ("1".equals(request.getParameter("error"))) { %>
            <p class="error">Registration failed. Try another email.</p>
        <% } %>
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
