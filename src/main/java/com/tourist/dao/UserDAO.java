package com.tourist.dao;

import com.tourist.model.User;
import com.tourist.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAO {

    public boolean register(User user) {
        String sql = "INSERT INTO users(name, email, phone, password) VALUES(?,?,?,?)";
        try (Connection con = DBConnection.getConnect();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPhone());
            ps.setString(4, user.getPassword());
            return ps.executeUpdate() > 0;

        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean login(String email, String password) {
        String sql = "SELECT id FROM users WHERE email=? AND password=?";
        try (Connection con = DBConnection.getConnect();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }

        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
}
