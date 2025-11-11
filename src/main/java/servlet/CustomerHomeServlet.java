package servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/customer/home")
public class CustomerHomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Kiểm tra đăng nhập
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Kiểm tra phân quyền
        String role = (String) session.getAttribute("role");
        if (!"customer".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/manager/home");
            return;
        }

        request.getRequestDispatcher("/customer/customerHome.jsp").forward(request, response);
    }
}
