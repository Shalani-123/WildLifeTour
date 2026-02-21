package com.tourist.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.tourist.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ContactServlet")
public class ContactServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String message = request.getParameter("message");

        try (Connection con = DBConnection.getConnect()) {
            String sql = "INSERT INTO contact(name, email, phone, message) VALUES(?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, message);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("contact.jsp?msg=success");
            } else {
                response.sendRedirect("contact.jsp?msg=error");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("contact.jsp?msg=error");
        }
    }
}
