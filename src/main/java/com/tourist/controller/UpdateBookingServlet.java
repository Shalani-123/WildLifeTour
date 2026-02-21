package com.tourist.controller;

import com.tourist.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/UpdateBookingServlet")
public class UpdateBookingServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int bookingId = Integer.parseInt(request.getParameter("id"));

        try (Connection con = DBConnection.getConnect()) {
            PreparedStatement ps = con.prepareStatement("SELECT * FROM bookings WHERE id=?");
            ps.setInt(1, bookingId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                request.setAttribute("bookingId", rs.getInt("id"));
                request.setAttribute("username", rs.getString("username"));
                request.setAttribute("email", rs.getString("email"));
                request.setAttribute("phone", rs.getString("phone"));
                request.setAttribute("packageName", rs.getString("package_name"));
                request.setAttribute("days", rs.getInt("days"));
                request.setAttribute("amount", rs.getDouble("amount"));
                request.setAttribute("description", rs.getString("description"));
                request.setAttribute("status", rs.getString("status"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Forward to JSP form for editing
        request.getRequestDispatcher("updateBooking.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int bookingId = Integer.parseInt(request.getParameter("id"));
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String packageName = request.getParameter("packageName");
        int days = Integer.parseInt(request.getParameter("days"));
        double amount = Double.parseDouble(request.getParameter("amount"));
        String description = request.getParameter("description");
        String status = request.getParameter("status");

        try (Connection con = DBConnection.getConnect()) {
            PreparedStatement ps = con.prepareStatement(
                "UPDATE bookings SET username=?, email=?, phone=?, package_name=?, days=?, amount=?, description=?, status=? WHERE id=?"
            );
            ps.setString(1, username);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, packageName);
            ps.setInt(5, days);
            ps.setDouble(6, amount);
            ps.setString(7, description);
            ps.setString(8, status);
            ps.setInt(9, bookingId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Redirect back to dashboard
        response.sendRedirect("adminDashboard.jsp");
    }
}
