<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Use implicit 'session' object, do NOT declare a new variable
    String userEmail = null;

    if (session != null) {
        userEmail = (String) session.getAttribute("userEmail");
    }

    if (userEmail == null) {
        response.sendRedirect("login.jsp?msg=loginrequired");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome - Wildlife Tour</title>
    <style>
        body, html { height: 100%; margin: 0; font-family: Arial, sans-serif; }
        .slider { position: fixed; width: 100%; height: 100%; top: 0; left: 0; overflow: hidden; z-index: -1; }
        .slider img { width: 100%; height: 100%; object-fit: cover; position: absolute; opacity: 0; transition: opacity 1s ease-in-out; }
        .slider img.active { opacity: 1; }
        .welcome-container {
            position: relative;
            width: 400px;
            margin: 150px auto;
            padding: 30px;
            background: rgba(0,0,0,0.6);
            border-radius: 10px;
            color: white;
            text-align: center;
            box-shadow: 0 0 15px rgba(0,0,0,0.8);
        }
        .welcome-container h2 { color: #f7c30f; margin-bottom: 20px; }
        .welcome-container a {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background: #f7c30f;
            color: black;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }
        .welcome-container a:hover { background: #fff; color: black; }
    </style>
</head>
<body>
<jsp:include page="Navbar.jsp"/>

<!-- Background Slider -->
<div class="slider">
    <img src="images/beach.jpeg" class="active">
    <img src="images/kerala.jpeg">
    <img src="images/resort.jpg">
</div>

<div class="welcome-container">
    <h2>Welcome to Wildlife Tour!</h2>
    <p>Hello, <b><%= userEmail %></b></p>
    <p>You have successfully logged in using OTP.</p>
    <a href="LogoutServlet">Logout</a>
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
    setInterval(changeSlide, 4000);
</script>

</body>
</html>
