package DAO;

import model.SparePart;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SparePartDAO extends DAO {
    public List<SparePart> searchByName(String keyword) throws SQLException {
        List<SparePart> list = new ArrayList<>();
        String sql = "SELECT id, name, price, des FROM tblSparePart WHERE name LIKE ? ORDER BY name LIMIT 100";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    SparePart s = new SparePart();
                    s.setId(rs.getInt("id"));
                    s.setName(rs.getString("name"));
                    s.setPrice(rs.getBigDecimal("price"));
                    s.setDescription(rs.getString("des"));
                    list.add(s);
                }
            }
        }
        return list;
    }

    public SparePart findById(int id) throws SQLException {
        String sql = "SELECT id, name, price, des FROM tblSparePart WHERE id = ?";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    SparePart s = new SparePart();
                    s.setId(rs.getInt("id"));
                    s.setName(rs.getString("name"));
                    s.setPrice(rs.getBigDecimal("price"));
                    s.setDescription(rs.getString("des"));
                    return s;
                }
            }
        }
        return null;
    }
}
