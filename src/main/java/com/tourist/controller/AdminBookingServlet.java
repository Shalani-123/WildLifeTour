package com.tourist.controller;

import com.tourist.dao.BookingDAO;
import com.tourist.model.Booking;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/AdminBookingServlet")
public class AdminBookingServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        BookingDAO dao = new BookingDAO();
        List<Booking> bookings = dao.getAllBookings();

        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("AdminDashboard.jsp").forward(request, response);
    }
}
