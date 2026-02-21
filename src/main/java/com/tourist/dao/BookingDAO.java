package com.tourist.dao;

import com.tourist.model.Booking;
import com.tourist.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    // Fetch all bookings
    public List<Booking> getAllBookings() {
        List<Booking> list = new ArrayList<>();
        String sql = "SELECT b.id AS booking_id, u.name AS user_name, u.email, u.phone, " +
                     "p.name AS package_name, p.days, p.amount, p.description, " +
                     "b.status, b.booking_date " +
                     "FROM booking b " +
                     "JOIN users u ON b.user_id = u.id " +
                     "JOIN packages p ON b.package_id = p.id";

        try (Connection con = DBConnection.getConnect();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Booking b = new Booking();
                b.setBookingId(rs.getInt("booking_id"));
                b.setUserName(rs.getString("user_name"));
                b.setUserEmail(rs.getString("email"));
                b.setPhone(rs.getString("phone"));
                b.setPackageName(rs.getString("package_name"));
                b.setDays(rs.getInt("days"));
                b.setAmount(rs.getDouble("amount"));
                b.setDescription(rs.getString("description"));
                b.setStatus(rs.getString("status"));
                b.setBookingDate(rs.getTimestamp("booking_date"));
                list.add(b);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Update booking status
    public void updateBookingStatus(int id, String status) {
        String sql = "UPDATE booking SET status=? WHERE id=?";
        try (Connection con = DBConnection.getConnect();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Delete booking
    public void deleteBooking(int id) {
        String sql = "DELETE FROM booking WHERE id=?";
        try (Connection con = DBConnection.getConnect();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
