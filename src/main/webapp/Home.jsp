<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Get user email from session
    String userEmail = (session != null) ? (String) session.getAttribute("userEmail") : null;

    // If user is not logged in, redirect to Login page
    if (userEmail == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Home</title>
    <style>
        body, html {
            height: 100%;
            margin: 0;
            font-family: Arial, sans-serif;
        }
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

        /* Center content vertically + horizontally */
       
        .center-content {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: rgba(0, 0, 0, 0.5); /* White with transparency */
            padding: 30px 50px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.3);
            width: 400px;
        }
         .center-content h1 {
            font-size: 24px;
            margin-bottom: 15px;
            color: white;
        }

        .center-content p {
            font-size: 18px;
            margin-bottom: 20px;
            color: white;
        }

        .center-content a {
            display: inline-block;
            padding: 10px 20px;
            background: #f7c30f;
            color: black;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }

        .center-content a:hover {
            background: #333;
            color: white;
        }
    

        h1 {
            font-size: 36px;
            color: #333;
            margin-bottom: 15px;
        }

        p {
            font-size: 18px;
            margin-bottom: 20px;
            color: #555;
        }

        a {
            display: inline-block;
            padding: 10px 20px;
            text-decoration: none;
            background: #007bff;
            color: white;
            border-radius: 5px;
        }
        a:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>

    <!-- ✅ Navbar (same as index.jsp) -->
    <jsp:include page="Navbar.jsp"/>
    <div class="slider">
         <img src="images/beach.jpeg" class="active">
        <img src="images/coimbatore.jpg">
        <img src="images/goa.jpeg">
        <img src="images/kerala.jpeg">
    </div>

    <!-- ✅ Centered Welcome Message -->
    <div class="center-content">
        <h1>Welcome, <%= userEmail %> 🎉</h1>
        <p>You have successfully logged in to the Tourism Website.</p>
        <a href="LogoutServlet">Logout</a>
    </div>

</body>
</html>
