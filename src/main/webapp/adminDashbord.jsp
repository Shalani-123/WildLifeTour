<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-lg border-0 rounded-3">
        <div class="card-header bg-dark text-white text-center">
            <h2>Admin Dashboard - Booking Management</h2>
        </div>
        <div class="card-body">
            <%
                Connection con = null;
                Statement stmt = null;
                ResultSet rs = null;
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3307/wildlifetourdb", "root", "tiger");
                    stmt = con.createStatement();
                    rs = stmt.executeQuery("SELECT * FROM booking");
            %>
            <div class="table-responsive">
                <table class="table table-striped table-hover table-bordered text-center align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>User Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Package</th>
                            <th>Days</th>
                            <th>Amount (₹)</th>
                            <th>Description</th>
                            <th>Status</th>
                            <th>Booking Date</th>
                            
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        while(rs.next()) {
                    %>
                        <tr>
                            <td><%= rs.getInt("id") %></td>
                            <td><%= rs.getString("username") %></td>
                            <td><%= rs.getString("email") %></td>
                            <td><%= rs.getString("phone") %></td>
                            <td><%= rs.getString("package_name") %></td>
                            <td><%= rs.getInt("days") %></td>
                            <td>₹<%= rs.getDouble("amount") %></td>
                            <td><%= rs.getString("description") %></td>
                            <td>
                                <% String status = rs.getString("status"); %>
                                <span class="badge 
                                    <%= status.equals("Confirmed") ? "bg-success" : 
                                        status.equals("Cancelled") ? "bg-danger" : "bg-warning text-dark" %>">
                                    <%= status %>
                                </span>
                            </td>
                            <td><%= rs.getTimestamp("booking_date") %></td>
                            
                        </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>
            <%
                } catch(Exception e) {
                    out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                } finally {
                    if(rs != null) rs.close();
                    if(stmt != null) stmt.close();
                    if(con != null) con.close();
                }
            %>
        </div>
        <div class="card-footer text-center">
            <a href="index.jsp" class="btn btn-secondary">Logout</a>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
