package com.tourist.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.tourist.util.DBConnection;

@WebServlet("/BookNowServlet")
public class BookNowServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
    	  String action = request.getParameter("action");
          if("proceedPayment".equals(action)) {
              request.getRequestDispatcher("payment.jsp").forward(request, response);
          }

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String packageName = request.getParameter("package");

        try {
            Connection con = DBConnection.getConnect();
            String query = "INSERT INTO bookings (name, email, phone, package_name) VALUES (?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, packageName);

            int result = ps.executeUpdate();

            if (result > 0) {
                out.println("<h2 style='color:green;text-align:center;'>Booking Successful!</h2>");
                out.println("<p style='text-align:center;'><a href='packages.jsp'>Back to Packages</a></p>");
            } else {
                out.println("<h2 style='color:red;text-align:center;'>Booking Failed!</h2>");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h2 style='color:red;text-align:center;'>Error: " + e.getMessage() + "</h2>");
        }
    }
}
