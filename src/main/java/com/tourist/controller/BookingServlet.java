package com.tourist.controller;

import com.tourist.dao.BookingDAO;
import com.tourist.model.Booking;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        BookingDAO dao = new BookingDAO();
        List<Booking> bookings = dao.getAllBookings();

        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
    }
}
