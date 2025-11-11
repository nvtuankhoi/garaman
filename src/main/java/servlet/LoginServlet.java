package servlet;

import DAO.MemberDAO;
import model.Member;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private MemberDAO memberDAO = new MemberDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Nếu đã đăng nhập, chuyển về trang tương ứng
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            String role = (String) session.getAttribute("role");
            if ("customer".equals(role)) {
                response.sendRedirect(request.getContextPath() + "/customer/home");
            } else if ("staff".equals(role) || "admin".equals(role)) {
                response.sendRedirect(request.getContextPath() + "/manager/home");
            }
            return;
        }
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Validate input
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập đầy đủ thông tin!");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }

        // Xác thực
        Member member = memberDAO.login(username.trim(), password);

        if (member != null) {
            // Tạo session
            HttpSession session = request.getSession();
            session.setAttribute("user", member);
            session.setAttribute("userId", member.getId());
            session.setAttribute("name", member.getName());
            session.setAttribute("role", member.getRole());
            session.setMaxInactiveInterval(3600); // 1 giờ

            // Phân quyền và chuyển hướng
            if ("customer".equals(member.getRole())) {
                response.sendRedirect(request.getContextPath() + "/customer/home");
            } else if ("staff".equals(member.getRole()) || "admin".equals(member.getRole())) {
                response.sendRedirect(request.getContextPath() + "/manager/home");
            } else {
                request.setAttribute("error", "Vai trò không hợp lệ!");
                request.getRequestDispatcher("/index.jsp").forward(request, response);
            }
        } else {
            request.setAttribute("error", "Tên đăng nhập hoặc mật khẩu không đúng!");
            request.setAttribute("username", username);
            request.getRequestDispatcher("/index.jsp").forward(request, response);
        }
    }
}

