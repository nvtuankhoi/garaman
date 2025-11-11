package DAO;

import model.Member;
import java.sql.*;

public class MemberDAO extends DAO {

    // Đăng nhập
    public Member login(String username, String password) {
        String sql = "SELECT * FROM tblMember WHERE username = ? AND password = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Member member = new Member();
                member.setId(rs.getInt("id"));
                member.setName(rs.getString("name"));
                member.setUsername(rs.getString("username"));
                member.setPassword(rs.getString("password"));
                member.setDob(rs.getDate("dob"));
                member.setAddress(rs.getString("address"));
                member.setEmail(rs.getString("email"));
                member.setPhonenumber(rs.getString("phonenumber"));
                member.setRole(rs.getString("role"));
                return member;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Lấy thông tin member theo ID
    public Member getMemberById(int id) {
        String sql = "SELECT * FROM tblMember WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Member member = new Member();
                member.setId(rs.getInt("id"));
                member.setName(rs.getString("name"));
                member.setUsername(rs.getString("username"));
                member.setPassword(rs.getString("password"));
                member.setDob(rs.getDate("dob"));
                member.setAddress(rs.getString("address"));
                member.setEmail(rs.getString("email"));
                member.setPhonenumber(rs.getString("phonenumber"));
                member.setRole(rs.getString("role"));
                return member;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}

