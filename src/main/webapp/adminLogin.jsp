<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login</title>
    <style>
        body {font-family: Arial, sans-serif; background: #f6f7fb;}
        .container {width: 400px; margin: 100px auto; background: #fff; padding: 20px; border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);}
        h2 {text-align: center; margin-bottom: 20px;}
        input {width: 100%; padding: 12px; margin: 8px 0; border: 1px solid #ccc; border-radius: 6px;}
        button {width: 100%; padding: 12px; background: #007bff; border: none; border-radius: 6px; color: #fff;}
        button:hover {background: #0056b3;}
    </style>
</head>
<body>
    <div class="container">
        <h2>Admin Login</h2>
        <form action="AdminLoginServlet" method="post">
            <input type="text" name="username" placeholder="Enter Username" required>
            <input type="password" name="password" placeholder="Enter Password" required>
            <a href="adminDashbord.jsp">Login</a>
           <!--   <button type="submit">Login</button>--> 
        </form>
    </div>
</body>
</html>
