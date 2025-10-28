package DAO;

import java.math.BigDecimal;
import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ReportDAO extends DAO {
    public List<Map<String, Object>> getCustomerRevenue(LocalDateTime start, LocalDateTime end) throws SQLException {
        String sql = "SELECT m.id AS customerId, m.name, " +
                " SUM( (SELECT COALESCE(SUM(sd.quantity*sd.price),0) FROM tblServiceDetail sd WHERE sd.tblOrderId = o.id) + " +
                "     (SELECT COALESCE(SUM(spd.quantity*spd.price),0) FROM tblSparePartDetail spd WHERE spd.tblOrderId = o.id) " +
                " ) AS totalRevenue " +
                "FROM tblInvoice i " +
                "JOIN tblOrder o ON o.id = i.tblOrderId " +
                "JOIN tblCustomer c ON c.tblMemberId = o.tblCustomertblMemberId " +
                "JOIN tblMember m ON m.id = c.tblMemberId " +
                "WHERE i.datetime BETWEEN ? AND ? AND i.status <> 'cancelled' " +
                "GROUP BY m.id, m.name " +
                "ORDER BY totalRevenue DESC";
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setTimestamp(1, Timestamp.valueOf(start));
            ps.setTimestamp(2, Timestamp.valueOf(end));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("customerId", rs.getInt("customerId"));
                    row.put("customerName", rs.getString("name"));
                    BigDecimal total = rs.getBigDecimal("totalRevenue");
                    row.put("totalRevenue", total != null ? total : BigDecimal.ZERO);
                    list.add(row);
                }
            }
        }
        return list;
    }

    public List<Map<String, Object>> getCustomerOrders(int customerId, LocalDateTime start, LocalDateTime end) throws SQLException {
        String sql = "SELECT o.id, o.datetime, " +
                " (SELECT COALESCE(SUM(sd.quantity*sd.price),0) FROM tblServiceDetail sd WHERE sd.tblOrderId = o.id) + " +
                " (SELECT COALESCE(SUM(spd.quantity*spd.price),0) FROM tblSparePartDetail spd WHERE spd.tblOrderId = o.id) AS total " +
                "FROM tblInvoice i " +
                "JOIN tblOrder o ON o.id = i.tblOrderId " +
                "WHERE o.tblCustomertblMemberId = ? AND i.datetime BETWEEN ? AND ? AND i.status <> 'cancelled' " +
                "ORDER BY o.datetime DESC";
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            ps.setTimestamp(2, Timestamp.valueOf(start));
            ps.setTimestamp(3, Timestamp.valueOf(end));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("orderId", rs.getInt("id"));
                    Timestamp ts = rs.getTimestamp("datetime");
                    row.put("datetime", ts != null ? ts.toLocalDateTime() : null);
                    BigDecimal total = rs.getBigDecimal("total");
                    row.put("total", total != null ? total : BigDecimal.ZERO);
                    list.add(row);
                }
            }
        }
        return list;
    }

    public List<Map<String, Object>> getOrderLineItems(int orderId) throws SQLException {
        List<Map<String, Object>> items = new ArrayList<>();
        String sqlService = "SELECT s.name, d.quantity, d.price FROM tblServiceDetail d JOIN tblService s ON s.id = d.tblServiceId WHERE d.tblOrderId = ?";
        String sqlPart = "SELECT p.name, d.quantity, d.price FROM tblSparePartDetail d JOIN tblSparePart p ON p.id = d.tblSparePartId WHERE d.tblOrderId = ?";
        try (Connection con = getConnection()) {
            try (PreparedStatement ps = con.prepareStatement(sqlService)) {
                ps.setInt(1, orderId);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        Map<String, Object> row = new HashMap<>();
                        row.put("type", "service");
                        row.put("name", rs.getString(1));
                        row.put("quantity", rs.getInt(2));
                        row.put("price", rs.getBigDecimal(3));
                        items.add(row);
                    }
                }
            }
            try (PreparedStatement ps = con.prepareStatement(sqlPart)) {
                ps.setInt(1, orderId);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        Map<String, Object> row = new HashMap<>();
                        row.put("type", "sparepart");
                        row.put("name", rs.getString(1));
                        row.put("quantity", rs.getInt(2));
                        row.put("price", rs.getBigDecimal(3));
                        items.add(row);
                    }
                }
            }
        }
        return items;
    }

    public Integer getInvoiceIdByOrder(int orderId) throws SQLException {
        String sql = "SELECT id FROM tblInvoice WHERE tblOrderId = ? ORDER BY datetime DESC LIMIT 1";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        }
        return null;
    }
}
