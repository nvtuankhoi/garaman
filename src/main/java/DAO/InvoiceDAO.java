package DAO;

import model.Invoice;
import model.Order;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.HashMap;
import java.util.Map;

public class InvoiceDAO extends DAO {

    // Lấy thông tin hóa đơn theo ID
    public Invoice getById(int id) {
        String sql = "SELECT * FROM tblInvoice WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Invoice invoice = new Invoice();
                invoice.setId(rs.getInt("id"));
                invoice.setDatetime(rs.getTimestamp("datetime"));
                invoice.setStatus(rs.getString("status"));
                invoice.setTblSalesStafftblStafftblMemberId(rs.getInt("tblSalesStafftblStafftblMemberId"));
                invoice.setTblOrderId(rs.getInt("tblOrderId"));
                return invoice;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Lấy danh sách hóa đơn theo customer ID và khoảng thời gian
    public List<Invoice> getByCustomerAndDateRange(int customerId, Date startDate, Date endDate) {
        List<Invoice> invoices = new ArrayList<>();
        String sql = "SELECT i.* FROM tblInvoice i " +
                     "JOIN tblOrder o ON i.tblOrderId = o.id " +
                     "WHERE o.tblCustomertblMemberId = ? " +
                     "AND i.datetime BETWEEN ? AND ? " +
                     "ORDER BY i.datetime DESC";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            ps.setDate(2, startDate);
            ps.setDate(3, endDate);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Invoice invoice = new Invoice();
                invoice.setId(rs.getInt("id"));
                invoice.setDatetime(rs.getTimestamp("datetime"));
                invoice.setStatus(rs.getString("status"));
                invoice.setTblSalesStafftblStafftblMemberId(rs.getInt("tblSalesStafftblStafftblMemberId"));
                invoice.setTblOrderId(rs.getInt("tblOrderId"));
                invoices.add(invoice);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return invoices;
    }

    // Lấy chi tiết dịch vụ trong hóa đơn
    public List<Map<String, Object>> getServiceDetails(int orderId) {
        List<Map<String, Object>> details = new ArrayList<>();
        String sql = "SELECT s.id, s.name, sd.quantity, sd.price, (sd.quantity * sd.price) as total " +
                     "FROM tblServiceDetail sd " +
                     "JOIN tblService s ON sd.tblServiceId = s.id " +
                     "WHERE sd.tblOrderId = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> detail = new HashMap<>();
                detail.put("serviceId", rs.getInt("id"));
                detail.put("name", rs.getString("name"));
                detail.put("quantity", rs.getInt("quantity"));
                detail.put("price", rs.getBigDecimal("price"));
                detail.put("total", rs.getBigDecimal("total"));
                details.add(detail);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return details;
    }

    // Lấy chi tiết phụ tùng trong hóa đơn
    public List<Map<String, Object>> getSparePartDetails(int orderId) {
        List<Map<String, Object>> details = new ArrayList<>();
        String sql = "SELECT sp.id, sp.name, spd.quantity, spd.price, (spd.quantity * spd.price) as total " +
                     "FROM tblSparePartDetail spd " +
                     "JOIN tblSparePart sp ON spd.tblSparePartId = sp.id " +
                     "WHERE spd.tblOrderId = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> detail = new HashMap<>();
                detail.put("sparePartId", rs.getInt("id"));
                detail.put("name", rs.getString("name"));
                detail.put("quantity", rs.getInt("quantity"));
                detail.put("price", rs.getBigDecimal("price"));
                detail.put("total", rs.getBigDecimal("total"));
                details.add(detail);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return details;
    }
}
