package servlet;

import DAO.MemberDAO;
import model.Member;
import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

public class LoginServlet extends HttpServlet {
    private final MemberDAO memberDAO = new MemberDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String target = req.getParameter("target"); // optional redirect target

        try {
            Member m = memberDAO.findByUsername(username);
            if (m != null && validatePassword(password, m.getPasswordHash())) {
                HttpSession session = req.getSession(true);
                session.setAttribute("userId", m.getId());
                session.setAttribute("username", m.getUsername());
                session.setAttribute("name", m.getName());
                session.setAttribute("role", m.getRole());
                if (target != null && !target.isEmpty()) {
                    resp.sendRedirect(target);
                } else {
                    // redirect to role-specific home page
                    if ("admin".equals(m.getRole())) {
                        resp.sendRedirect(req.getContextPath() + "/managerHome.jsp");
                    } else {
                        resp.sendRedirect(req.getContextPath() + "/customerHome.jsp");
                    }
                }
                return;
            }
            req.setAttribute("error", "Sai tài khoản hoặc mật khẩu");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private boolean validatePassword(String raw, String stored) {
        if (stored == null) return false;
        try {
            if (stored.startsWith("$2a$") || stored.startsWith("$2b$") || stored.startsWith("$2y$")) {
                return BCrypt.checkpw(raw, stored);
            }
            return stored.equals(raw);
        } catch (Exception e) {
            return false;
        }
    }
}
