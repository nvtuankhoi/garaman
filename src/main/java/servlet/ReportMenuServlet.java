package servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/manager/report-menu")
public class ReportMenuServlet extends HttpServlet {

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
        if (!"staff".equals(role) && !"admin".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/customer/home");
            return;
        }

        request.getRequestDispatcher("/manager/reportMenu.jsp").forward(request, response);
    }
}

