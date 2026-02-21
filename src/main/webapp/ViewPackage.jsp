<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Wildlife Packages</title>
    <style>
        .card { border:1px solid #ccc; border-radius:8px; padding:15px; margin:10px; width:250px; float:left; text-align:center; }
        .card img { width:100%; height:150px; border-radius:8px; }
        .btn { background:#28a745; color:white; padding:8px 12px; text-decoration:none; border-radius:5px; }
        .btn:hover { background:#218838; }
    </style>
</head>
<body>
    <h2>Explore the Best Wildlife Safaris</h2>

    <div class="card">
        <img src="images/jeep.jpg" alt="Jeep Safari">
        <h3>Jeep Safari</h3>
        <p>Experience thrilling off-road adventures through the wild.</p>
        <p><b>₹800 / seat</b></p>
        <a href="packageDetails.jsp?id=1" class="btn">View Details</a>
    </div>

    <div class="card">
        <img src="images/elephant.jpg" alt="Elephant Safari">
        <h3>Elephant Safari</h3>
        <p>Ride majestic elephants and observe wildlife from a unique perspective.</p>
        <p><b>₹1000 / seat</b></p>
        <a href="packageDetails.jsp?id=2" class="btn">View Details</a>
    </div>

    <div class="card">
        <img src="images/boat.jpg" alt="Boat Safari">
        <h3>Boat Safari</h3>
        <p>Enjoy a peaceful ride on the water while spotting wildlife.</p>
        <p><b>₹500 / seat</b></p>
        <a href="packageDetails.jsp?id=3" class="btn">View Details</a>
    </div>
</body>
</html>
