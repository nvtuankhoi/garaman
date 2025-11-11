package DAO;

import model.Service;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ServiceDAO extends DAO {

    // Tìm kiếm dịch vụ theo tên
    public List<Service> searchByName(String keyword) {
        List<Service> services = new ArrayList<>();
        String sql = "SELECT * FROM tblService WHERE name LIKE ? ORDER BY name";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Service service = new Service();
                service.setId(rs.getInt("id"));
                service.setName(rs.getString("name"));
                service.setPrice(rs.getBigDecimal("price"));
                service.setDes(rs.getString("des"));
                service.setTime(rs.getTime("time"));
                services.add(service);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return services;
    }

    // Lấy chi tiết dịch vụ theo ID
    public Service getById(int id) {
        String sql = "SELECT * FROM tblService WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Service service = new Service();
                service.setId(rs.getInt("id"));
                service.setName(rs.getString("name"));
                service.setPrice(rs.getBigDecimal("price"));
                service.setDes(rs.getString("des"));
                service.setTime(rs.getTime("time"));
                return service;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Đếm tổng số dịch vụ theo keyword (cho phân trang)
    public int countByKeyword(String keyword) {
        String sql = "SELECT COUNT(*) FROM tblService WHERE name LIKE ?";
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

    // Tìm kiếm dịch vụ có phân trang
    public List<Service> searchByNameWithPaging(String keyword, int page, int pageSize) {
        List<Service> services = new ArrayList<>();
        int offset = (page - 1) * pageSize;
        String sql = "SELECT * FROM tblService WHERE name LIKE ? ORDER BY name LIMIT ? OFFSET ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            ps.setInt(2, pageSize);
            ps.setInt(3, offset);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Service service = new Service();
                service.setId(rs.getInt("id"));
                service.setName(rs.getString("name"));
                service.setPrice(rs.getBigDecimal("price"));
                service.setDes(rs.getString("des"));
                service.setTime(rs.getTime("time"));
                services.add(service);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return services;
    }
}

