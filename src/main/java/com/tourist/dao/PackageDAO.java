package com.tourist.dao;

import java.sql.*;
import java.util.*;
import com.tourist.model.Package;
import com.tourist.util.DBConnection;

public class PackageDAO {
    
    public boolean addPackage(Package pkg) {
        boolean status = false;
        try {
            Connection con = DBConnection.getConnect();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO packages(name, description, days, price) VALUES(?, ?, ?, ?)"
            );
            ps.setString(1, pkg.getName());
            ps.setString(2, pkg.getDescription());
            ps.setInt(3, pkg.getDays());
            ps.setDouble(4, pkg.getPrice());
            
            status = ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
    
    public List<Package> getAllPackages() {
        List<Package> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnect();
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM packages");
            while (rs.next()) {
                Package pkg = new Package();
                pkg.setId(rs.getInt("id"));
                pkg.setName(rs.getString("name"));
                pkg.setDescription(rs.getString("description"));
                pkg.setDays(rs.getInt("days"));
                pkg.setPrice(rs.getDouble("price"));
                list.add(pkg);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
