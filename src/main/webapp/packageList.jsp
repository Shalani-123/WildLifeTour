<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Wildlife Packages</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="card shadow-lg">
        <div class="card-header bg-success text-white text-center">
            <h3>Wildlife Tour Packages by State</h3>
        </div>
        <div class="card-body">
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection(
                        "jdbc:mysql://127.0.0.1:3307/wildlifetourdb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                        "root", "tiger");  // add password if required
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM packages");
            %>
            <table class="table table-hover table-bordered text-center">
                <thead class="table-dark">
                    <tr>
                        <th>State</th>
                        <th>National Park / Safari</th>
                        <th>Package</th>
                        <th>Days</th>
                        <th>Amount (₹)</th>
                        <th>Description</th>
                        <th>Book</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    while(rs.next()) {
                %>
                    <tr>
                        <td><%= rs.getString("state") %></td>
                        <td><%= rs.getString("park_name") %></td>
                        <td><%= rs.getString("package_name") %></td>
                        <td><%= rs.getInt("days") %></td>
                        <td>₹<%= rs.getDouble("amount") %></td>
                        <td><%= rs.getString("description") %></td>
                        <td>
                            <a href="bookPackage.jsp?id=<%= rs.getInt("id") %>&amount=<%= rs.getDouble("amount") %>" 
   class="btn btn-sm btn-primary">Book Now</a>
                            
                        </td>
                    </tr>
                <%
                    }
                    rs.close();
                    stmt.close();
                    con.close();
                } catch(Exception e) {
                    out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
