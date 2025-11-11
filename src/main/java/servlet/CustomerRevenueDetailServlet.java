package servlet;

import DAO.MemberDAO;
import DAO.ReportDAO;
import model.Member;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.util.List;
import java.util.Map;
import java.math.BigDecimal;

@WebServlet("/manager/customer-detail")
public class CustomerRevenueDetailServlet extends HttpServlet {
    private MemberDAO memberDAO = new MemberDAO();
    private ReportDAO reportDAO = new ReportDAO();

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

        String idStr = request.getParameter("id");
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");

        if (idStr == null || startDateStr == null || endDateStr == null) {
            response.sendRedirect(request.getContextPath() + "/manager/report");
            return;
        }

        try {
            int customerId = Integer.parseInt(idStr);
            Date startDate = Date.valueOf(startDateStr);
            Date endDate = Date.valueOf(endDateStr);

            // Lấy thông tin khách hàng
            Member customer = memberDAO.getMemberById(customerId);

            if (customer == null) {
                request.setAttribute("error", "Không tìm thấy khách hàng!");
                response.sendRedirect(request.getContextPath() + "/manager/report");
                return;
            }

            // Lấy danh sách hóa đơn
            List<Map<String, Object>> orders = reportDAO.getCustomerOrders(customerId, startDate, endDate);

            // Tính tổng doanh thu
            BigDecimal totalRevenue = reportDAO.getCustomerTotalRevenue(customerId, startDate, endDate);

            request.setAttribute("customer", customer);
            request.setAttribute("orders", orders);
            request.setAttribute("totalRevenue", totalRevenue);
            request.setAttribute("startDate", startDateStr);
            request.setAttribute("endDate", endDateStr);
            request.setAttribute("totalOrders", orders.size());

            request.getRequestDispatcher("/manager/customerRevenueDetail.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/manager/report");
        }
    }
}
