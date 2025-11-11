package servlet;

import DAO.ReportDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.text.SimpleDateFormat;
import java.util.List;
import java.util.Map;

@WebServlet("/manager/report")
public class ReportServlet extends HttpServlet {
    private ReportDAO reportDAO = new ReportDAO();
    private static final int PAGE_SIZE = 20;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Kiểm tra đăng nhập và phân quyền
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String role = (String) session.getAttribute("role");
        if (!"staff".equals(role) && !"admin".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/customer/home");
            return;
        }

        request.getRequestDispatcher("/manager/report.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");



        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");
        String pageStr = request.getParameter("page");

        int currentPage = 1;
        if (pageStr != null && !pageStr.isEmpty()) {
            try {
                currentPage = Integer.parseInt(pageStr);
            } catch (NumberFormatException e) {
                currentPage = 1;
            }
        }

        // Validate dates
        if (startDateStr == null || startDateStr.isEmpty() ||
            endDateStr == null || endDateStr.isEmpty()) {
            request.setAttribute("error", "Vui lòng chọn ngày bắt đầu và kết thúc!");
            request.getRequestDispatcher("/manager/report.jsp").forward(request, response);
            return;
        }

        try {
            Date startDate = Date.valueOf(startDateStr);
            Date endDate = Date.valueOf(endDateStr);

            if (startDate.after(endDate)) {
                request.setAttribute("error", "Ngày bắt đầu phải trước ngày kết thúc!");
                request.getRequestDispatcher("/manager/report.jsp").forward(request, response);
                return;
            }

            // Lấy báo cáo
            List<Map<String, Object>> report = reportDAO.getCustomerRevenue(startDate, endDate, currentPage, PAGE_SIZE);
            int totalRecords = reportDAO.countCustomersByDateRange(startDate, endDate);
            int totalPages = (int) Math.ceil((double) totalRecords / PAGE_SIZE);

            // Lấy tổng doanh thu
            java.math.BigDecimal totalRevenue = reportDAO.getTotalRevenue(startDate, endDate);

            request.setAttribute("report", report);
            request.setAttribute("startDate", startDateStr);
            request.setAttribute("endDate", endDateStr);
            request.setAttribute("currentPage", currentPage);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("totalRecords", totalRecords);
            request.setAttribute("totalRevenue", totalRevenue);

        } catch (IllegalArgumentException e) {
            request.setAttribute("error", "Định dạng ngày không hợp lệ!");
        }

        request.getRequestDispatcher("/manager/report.jsp").forward(request, response);
    }
}
