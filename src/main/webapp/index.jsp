<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String userEmail = (session != null) ? (String) session.getAttribute("userEmail") : null;
   
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Home</title>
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

        /* Fullscreen background slider */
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

        /* Centered content */
        .content {
            position: relative;
            top: 40%;
            text-align: center;
            color: white;
        }

        .content h1 {
            font-size: 45px;
            margin-bottom: 20px;
            text-shadow: 2px 2px 8px #000;
        }

        .content p {
            font-size: 20px;
            margin-bottom: 20px;
        }

        .content a {
            display: inline-block;
            padding: 12px 25px;
            background: #f7c30f;
            color: black;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }

        .content a:hover {
            background: #fff;
            color: black;
        }
    </style>
</head>
<body>

    <!-- Transparent Navbar -->
    <jsp:include page="Navbar.jsp"/>

    <!-- Background Image Slider -->
    <div class="slider">
         <img src="images/beach.jpeg" class="active">
        <img src="images/coimbatore.jpg">
        <img src="images/goa.jpeg">
        <img src="images/kerala.jpeg">
    </div>

    <!-- Content Section -->
    <div class="content">
         <h1>Welcome to Wildlife Tour 🌍</h1>
    <p>Explore packages, register, or login to continue.</p>
        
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

        setInterval(changeSlide, 4000); // 4 seconds per image
    </script>

</body>
</html>
