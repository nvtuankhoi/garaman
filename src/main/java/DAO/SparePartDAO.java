package DAO;

import model.SparePart;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SparePartDAO extends DAO {

    // Tìm kiếm phụ tùng theo tên
    public List<SparePart> searchByName(String keyword) {
        List<SparePart> spareParts = new ArrayList<>();
        String sql = "SELECT * FROM tblSparePart WHERE name LIKE ? ORDER BY name";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                SparePart sparePart = new SparePart();
                sparePart.setId(rs.getInt("id"));
                sparePart.setName(rs.getString("name"));
                sparePart.setPrice(rs.getBigDecimal("price"));
                sparePart.setDes(rs.getString("des"));
                spareParts.add(sparePart);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return spareParts;
    }

    // Lấy chi tiết phụ tùng theo ID
    public SparePart getById(int id) {
        String sql = "SELECT * FROM tblSparePart WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                SparePart sparePart = new SparePart();
                sparePart.setId(rs.getInt("id"));
                sparePart.setName(rs.getString("name"));
                sparePart.setPrice(rs.getBigDecimal("price"));
                sparePart.setDes(rs.getString("des"));
                return sparePart;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Tính số lượng tồn kho của phụ tùng (số lượng nhập - số lượng xuất)
    public int getAvailableQuantity(int sparePartId) {
        String sql = "SELECT " +
                     "    (SELECT COALESCE(SUM(quantity), 0) FROM tblSparePartReceiptDetail WHERE tblSparePartId = ?) - " +
                     "    (SELECT COALESCE(SUM(quantity), 0) FROM tblSparePartDetail WHERE tblSparePartId = ?) " +
                     "    as available_quantity";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, sparePartId);
            ps.setInt(2, sparePartId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt("available_quantity");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Đếm tổng số phụ tùng theo keyword (cho phân trang)
    public int countByKeyword(String keyword) {
        String sql = "SELECT COUNT(*) FROM tblSparePart WHERE name LIKE ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Tìm kiếm phụ tùng có phân trang
    public List<SparePart> searchByNameWithPaging(String keyword, int page, int pageSize) {
        List<SparePart> spareParts = new ArrayList<>();
        int offset = (page - 1) * pageSize;
        String sql = "SELECT * FROM tblSparePart WHERE name LIKE ? ORDER BY name LIMIT ? OFFSET ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            ps.setInt(2, pageSize);
            ps.setInt(3, offset);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                SparePart sparePart = new SparePart();
                sparePart.setId(rs.getInt("id"));
                sparePart.setName(rs.getString("name"));
                sparePart.setPrice(rs.getBigDecimal("price"));
                sparePart.setDes(rs.getString("des"));
                spareParts.add(sparePart);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return spareParts;
    }
}
