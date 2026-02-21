<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Contact Us</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: url('images/jungle-bg.jpg') no-repeat center center fixed;
            background-size: cover;
            margin: 0;
            padding: 0;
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

        .contact-container {
            max-width: 600px;
            margin: 120px auto;
            background: rgba(255, 255, 255, 0.9);
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.3);
        }

        h2 {
            text-align: center;
            color: #2e7d32;
        }

        form label {
            display: block;
            margin-top: 12px;
            font-weight: bold;
        }

        form input, form textarea {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        form button {
            margin-top: 15px;
            background: #2e7d32;
            color: white;
            padding: 12px;
            width: 100%;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
        }

        form button:hover {
            background: #1b5e20;
        }

        .success {
            color: green;
            text-align: center;
            font-weight: bold;
            margin-top: 10px;
        }

        .error {
            color: red;
            text-align: center;
            font-weight: bold;
            margin-top: 10px;
        }
    </style>
</head>
<body>
<div class="slider">
         <img src="images/beach.jpeg" class="active">
        <img src="images/coimbatore.jpg">
        <img src="images/goa.jpeg">
        <img src="images/kerala.jpeg">
    </div>

    <jsp:include page="Navbar.jsp"/>

    <div class="contact-container">
        <h2>📩 Contact Us</h2>
        <form action="ContactServlet" method="post">
            <label for="name">Full Name:</label>
            <input type="text" name="name" required>

            <label for="email">Email Address:</label>
            <input type="email" name="email" required>

            <label for="phone">Phone Number:</label>
            <input type="text" name="phone" required>

            <label for="message">Your Message:</label>
            <textarea name="message" rows="5" required></textarea>

            <button type="submit">Send Message</button>
        </form>

        <% 
            String msg = request.getParameter("msg");
            if ("success".equals(msg)) { 
        %>
            <p class="success">✅ Your message has been sent successfully!</p>
        <% } else if ("error".equals(msg)) { %>
            <p class="error">❌ Something went wrong. Please try again.</p>
        <% } %>
    </div>

</body>
</html>
