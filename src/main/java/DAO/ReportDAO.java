package DAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.math.BigDecimal;

public class ReportDAO extends DAO {

    // Lấy báo cáo doanh thu khách hàng theo khoảng thời gian
    public List<Map<String, Object>> getCustomerRevenue(Date startDate, Date endDate, int page, int pageSize) {
        List<Map<String, Object>> report = new ArrayList<>();
        int offset = (page - 1) * pageSize;

        String sql = "SELECT " +
                     "    m.id, " +
                     "    m.name, " +
                     "    m.phonenumber, " +
                     "    m.email, " +
                     "    COUNT(DISTINCT o.id) as total_orders, " +
                     "    COALESCE(SUM((SELECT SUM(sd.quantity * sd.price) FROM tblServiceDetail sd WHERE sd.tblOrderId = o.id)), 0) + " +
                     "    COALESCE(SUM((SELECT SUM(spd.quantity * spd.price) FROM tblSparePartDetail spd WHERE spd.tblOrderId = o.id)), 0) as total_revenue " +
                     "FROM tblMember m " +
                     "JOIN tblCustomer c ON m.id = c.tblMemberId " +
                     "JOIN tblOrder o ON c.tblMemberId = o.tblCustomertblMemberId " +
                     "JOIN tblInvoice inv ON o.id = inv.tblOrderId " +
                     "WHERE inv.datetime BETWEEN ? AND ? AND inv.status = 'paid' " +
                     "GROUP BY m.id, m.name, m.phonenumber, m.email " +
                     "ORDER BY total_revenue DESC " +
                     "LIMIT ? OFFSET ?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDate(1, startDate);
            ps.setDate(2, endDate);
            ps.setInt(3, pageSize);
            ps.setInt(4, offset);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> customer = new HashMap<>();
                customer.put("id", rs.getInt("id"));
                customer.put("name", rs.getString("name"));
                customer.put("phonenumber", rs.getString("phonenumber"));
                customer.put("email", rs.getString("email"));
                customer.put("totalOrders", rs.getInt("total_orders"));
                customer.put("totalRevenue", rs.getBigDecimal("total_revenue"));
                report.add(customer);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return report;
    }

    // Đếm tổng số khách hàng trong khoảng thời gian
    public int countCustomersByDateRange(Date startDate, Date endDate) {
        String sql = "SELECT COUNT(DISTINCT m.id) " +
                     "FROM tblMember m " +
                     "JOIN tblCustomer c ON m.id = c.tblMemberId " +
                     "JOIN tblOrder o ON c.tblMemberId = o.tblCustomertblMemberId " +
                     "JOIN tblInvoice inv ON o.id = inv.tblOrderId " +
                     "WHERE inv.datetime BETWEEN ? AND ? AND inv.status = 'paid'";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDate(1, startDate);
            ps.setDate(2, endDate);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Lấy tổng doanh thu trong khoảng thời gian
    public BigDecimal getTotalRevenue(Date startDate, Date endDate) {
        String sql = "SELECT " +
                     "    COALESCE(SUM((SELECT SUM(sd.quantity * sd.price) FROM tblServiceDetail sd WHERE sd.tblOrderId = o.id)), 0) + " +
                     "    COALESCE(SUM((SELECT SUM(spd.quantity * spd.price) FROM tblSparePartDetail spd WHERE spd.tblOrderId = o.id)), 0) as total_revenue " +
                     "FROM tblOrder o " +
                     "JOIN tblInvoice inv ON o.id = inv.tblOrderId " +
                     "WHERE inv.datetime BETWEEN ? AND ? AND inv.status = 'paid'";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDate(1, startDate);
            ps.setDate(2, endDate);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                BigDecimal total = rs.getBigDecimal("total_revenue");
                return total != null ? total : BigDecimal.ZERO;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return BigDecimal.ZERO;
    }

    // Lấy chi tiết đơn hàng của khách hàng theo khoảng thời gian
    public List<Map<String, Object>> getCustomerOrders(int customerId, Date startDate, Date endDate) {
        List<Map<String, Object>> orders = new ArrayList<>();
        String sql = "SELECT " +
                     "    inv.id as invoice_id, " +
                     "    inv.datetime, " +
                     "    inv.status, " +
                     "    o.id as order_id, " +
                     "    (COALESCE((SELECT SUM(sd.quantity * sd.price) FROM tblServiceDetail sd WHERE sd.tblOrderId = o.id), 0) + " +
                     "     COALESCE((SELECT SUM(spd.quantity * spd.price) FROM tblSparePartDetail spd WHERE spd.tblOrderId = o.id), 0)) as total_amount " +
                     "FROM tblInvoice inv " +
                     "JOIN tblOrder o ON inv.tblOrderId = o.id " +
                     "WHERE o.tblCustomertblMemberId = ? " +
                     "AND inv.datetime BETWEEN ? AND ? " +
                     "ORDER BY inv.datetime DESC";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            ps.setDate(2, startDate);
            ps.setDate(3, endDate);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> order = new HashMap<>();
                order.put("invoiceId", rs.getInt("invoice_id"));
                order.put("datetime", rs.getTimestamp("datetime"));
                order.put("status", rs.getString("status"));
                order.put("orderId", rs.getInt("order_id"));
                order.put("totalAmount", rs.getBigDecimal("total_amount"));
                orders.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    // Tính tổng doanh thu của 1 khách hàng
    public BigDecimal getCustomerTotalRevenue(int customerId, Date startDate, Date endDate) {
        String sql = "SELECT " +
                     "    COALESCE(SUM((SELECT SUM(sd.quantity * sd.price) FROM tblServiceDetail sd WHERE sd.tblOrderId = o.id)), 0) + " +
                     "    COALESCE(SUM((SELECT SUM(spd.quantity * spd.price) FROM tblSparePartDetail spd WHERE spd.tblOrderId = o.id)), 0) as total " +
                     "FROM tblInvoice inv " +
                     "JOIN tblOrder o ON inv.tblOrderId = o.id " +
                     "WHERE o.tblCustomertblMemberId = ? " +
                     "AND inv.datetime BETWEEN ? AND ? " +
                     "AND inv.status = 'paid'";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            ps.setDate(2, startDate);
            ps.setDate(3, endDate);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getBigDecimal("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return BigDecimal.ZERO;
    }
}
