package DAO;

import model.Service;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ServiceDAO extends DAO {
    public List<Service> searchByName(String keyword) throws SQLException {
        List<Service> list = new ArrayList<>();
        String sql = "SELECT id, name, price, des, time FROM tblService WHERE name LIKE ? ORDER BY name LIMIT 100";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Time t = rs.getTime("time");
                    Service s = new Service(
                            rs.getInt("id"),
                            rs.getString("name"),
                            rs.getBigDecimal("price"),
                            rs.getString("des"),
                            t != null ? t.toLocalTime() : null
                    );
                    list.add(s);
                }
            }
        }
        return list;
    }

    public Service findById(int id) throws SQLException {
        String sql = "SELECT id, name, price, des, time FROM tblService WHERE id = ?";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Time t = rs.getTime("time");
                    return new Service(
                            rs.getInt("id"),
                            rs.getString("name"),
                            rs.getBigDecimal("price"),
                            rs.getString("des"),
                            t != null ? t.toLocalTime() : null
                    );
                }
            }
        }
        return null;
    }
}
