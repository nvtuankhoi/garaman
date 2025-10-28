package DAO;

import model.Member;

import java.sql.*;

public class MemberDAO extends DAO {
    public Member findByUsername(String username) throws SQLException {
        String sql = "SELECT id, name, username, password, role FROM tblMember WHERE username = ?";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Member m = new Member();
                    m.setId(rs.getInt("id"));
                    m.setName(rs.getString("name"));
                    m.setUsername(rs.getString("username"));
                    m.setPasswordHash(rs.getString("password"));
                    m.setRole(rs.getString("role"));
                    return m;
                }
            }
        }
        return null;
    }
}
