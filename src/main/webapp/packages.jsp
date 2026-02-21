<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>

     <title>Tourist Packages - Jungle Safari</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f8f9fa;
            margin: 0;
            padding: 0;
        }

        /* Navbar */
        .navbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: #4CAF50;
            padding: 10px 40px;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            z-index: 1000;
        }
        .navbar .logo {
            font-size: 22px;
            font-weight: bold;
            color: white;
        }
        .navbar ul {
            list-style: none;
            display: flex;
            gap: 20px;
            margin: 0;
            padding: 0;
        }
        .navbar ul li {
            display: inline;
        }
        .navbar ul li a {
            text-decoration: none;
            color: white;
            font-weight: bold;
            padding: 8px 12px;
            border-radius: 5px;
        }
        .navbar ul li a:hover {
            background: #388E3C;
        }
         /* Page Title */
        h2 {
            text-align: center;
            margin-top: 90px; /* extra margin for navbar */
            font-size: 28px;
            color: #333;
        }

       
    <title>Tourist Packages</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f8f9fa; }
        h2 { text-align: center; }
        .package-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            margin-top: 20px;
        }
        .package-card {
            border: 1px solid #ddd;
            border-radius: 10px;
            width: 300px;
            margin: 15px;
            padding: 15px;
            background: white;
            box-shadow: 0px 4px 6px rgba(0,0,0,0.1);
            text-align: center;
        }
        .package-card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            border-radius: 8px;
        }
        .btn {
            display: inline-block;
            padding: 10px 15px;
            margin-top: 10px;
            background: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .btn:hover { background: #0056b3; }
    </style>
</head>
<body>
 <jsp:include page="Navbar.jsp"/>

    <h2>Available Tourist Packages</h2>

    <div class="package-container">
        <div class="package-card">
            <img src="https://images.unsplash.com/photo-1507525428034-b723cf961d3e" alt="Goa Beach">
            <h3>Goa Beach Tour</h3>
            <p>Enjoy 5 days in Goa with beaches, parties, and water sports.</p>
            <p><b>Price:</b> ₹12,000</p>
            <a href="BookNow.jsp" class="btn">Book Now</a>
        </div>

        <div class="package-card">
            <img src="https://images.unsplash.com/photo-1519681393784-d120267933ba" alt="Manali">
            <h3>Manali Adventure</h3>
            <p>7 days of adventure in Himachal Pradesh with trekking & skiing.</p>
            <p><b>Price:</b> ₹18,500</p>
            <a href="BookNow.jsp" class="btn">Book Now</a>
        </div>

        <div class="package-card">
            <img src="images/kerala.jpeg" alt="Kerala">
            <h3>Kerala Backwaters</h3>
            <p>6 days exploring the backwaters, houseboats, and tea plantations.</p>
            <p><b>Price:</b> ₹20,000</p>
            <a href="BookNow.jsp" class="btn">Book Now</a>
        </div>
    </div>

</body>
</html>
