<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>About Us - Jungle Safari</title>
    <style>
        /* Navbar (same as home/index) */
        nav {
            position: fixed;
            top: 0;
            width: 100%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 50px;
            background: rgba(0, 0, 0, 0.5) !important; 
            color: #fff;
            z-index: 1000;
        }
        nav .logo {
            font-size: 22px;
            font-weight: bold;
        }
        nav ul {
            list-style: none;
            display: flex;
            margin: 0;
            padding: 0;
        }
        nav ul li {
            position: relative;
            margin: 0 15px;
        }
        nav ul li a {
            color: white !important;
            text-decoration: none !important;
            font-size: 16px;
            padding: 8px 12px;
            display: block;
            transition: color 0.3s, background 0.3s;
            background: transparent !important;
        }
        nav ul li a:hover,
        nav ul li a:focus,
        nav ul li a:active {
            color: #f7c30f !important;
            background: transparent !important;
        }
        nav ul li ul {
            position: absolute;
            top: 40px;
            left: 0;
            background: rgba(0, 0, 0, 0.8) !important;
            padding: 10px 0;
            list-style: none;
            display: none;
            min-width: 160px;
            border-radius: 5px;
        }
        nav ul li ul li a {
            padding: 10px 15px;
            font-size: 15px;
            color: white !important;
            background: transparent !important;
        }
        nav ul li ul li a:hover {
            background: #f7c30f !important;
            color: black !important;
            border-radius: 3px;
        }
        nav ul li:hover ul {
            display: block;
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
        

        /* Page Content */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background: url('images/jungle-bg.jpg') no-repeat center center/cover;
            color: #fff;
        }
        .about-container {
            max-width: 900px;
            margin: 120px auto 50px; /* Push below navbar */
            background: rgba(0, 0, 0, 0.6);
            padding: 40px;
            border-radius: 10px;
            text-align: center;
        }
        .about-container h1 {
            font-size: 32px;
            margin-bottom: 20px;
            color: #f7c30f;
        }
        .about-container p {
            font-size: 18px;
            line-height: 1.6;
            margin-bottom: 20px;
        }
        .about-container h2 {
            margin-top: 30px;
            color: #f7c30f;
        }
        .team {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 20px;
        }
        .team-member {
            background: rgba(255, 255, 255, 0.1);
            padding: 15px;
            border-radius: 8px;
            width: 200px;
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


    <!-- Navbar -->
    <nav>
        <div class="logo">🌿 Jungle Safari</div>
        <ul>
            <li><a href="index.jsp">Home</a></li>
            <li><a href="about.jsp">About Us</a></li>
            <li><a href="safari.jsp">National Park & Safari</a></li>
            <li><a href="packages.jsp">Packages</a></li>
            <li><a href="contact.jsp">Contact</a></li>
            <li>
                <a href="#">Book My Safari ▾</a>
                <ul>
                    <li><a href="register.jsp">Registration</a></li>
                    <li><a href="Login.jsp">Login</a></li>
                    <li><a href="LogoutServlet">Logout</a></li>
                </ul>
            </li>
        </ul>
    </nav>

    <!-- About Section -->
    <div class="about-container">
        <h1>About Jungle Safari</h1>
        <p>
            Welcome to <b>Jungle Safari</b>, your one-stop destination for exploring India’s most beautiful wildlife reserves 
            and national parks. Our platform allows nature lovers to easily book safaris, discover packages, and experience 
            the beauty of wildlife up close. 🌳🐅
        </p>
        <p>
            Our mission is to provide an eco-friendly, adventurous, and memorable experience for travelers while promoting 
            wildlife conservation and responsible tourism.
        </p>

        <h2>Our Team</h2>
        <div class="team">
            <div class="team-member">
                <h3>Shalani Kumari</h3>
                <p>Developer</p>
            </div>
            <div class="team-member">
                <h3>Gaurav Kumar</h3>
                <p>Designer</p>
            </div>
        </div>
    </div>

</body>
</html>
