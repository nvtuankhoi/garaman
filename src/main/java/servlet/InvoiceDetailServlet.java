package servlet;

import DAO.InvoiceDAO;
import DAO.MemberDAO;
import model.Invoice;
import model.Member;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.math.BigDecimal;

@WebServlet("/manager/invoice-detail")
public class InvoiceDetailServlet extends HttpServlet {
    private InvoiceDAO invoiceDAO = new InvoiceDAO();
    private MemberDAO memberDAO = new MemberDAO();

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
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/manager/report");
            return;
        }

        try {
            int invoiceId = Integer.parseInt(idStr);

            // Lấy thông tin hóa đơn
            Invoice invoice = invoiceDAO.getById(invoiceId);

            if (invoice == null) {
                request.setAttribute("error", "Không tìm thấy hóa đơn!");
                response.sendRedirect(request.getContextPath() + "/manager/report");
                return;
            }

            // Lấy chi tiết dịch vụ và phụ tùng
            List<Map<String, Object>> serviceDetails = invoiceDAO.getServiceDetails(invoice.getTblOrderId());
            List<Map<String, Object>> sparePartDetails = invoiceDAO.getSparePartDetails(invoice.getTblOrderId());

            // Tính tổng tiền
            BigDecimal serviceTotal = BigDecimal.ZERO;
            for (Map<String, Object> detail : serviceDetails) {
                serviceTotal = serviceTotal.add((BigDecimal) detail.get("total"));
            }

            BigDecimal sparePartTotal = BigDecimal.ZERO;
            for (Map<String, Object> detail : sparePartDetails) {
                sparePartTotal = sparePartTotal.add((BigDecimal) detail.get("total"));
            }

            BigDecimal grandTotal = serviceTotal.add(sparePartTotal);

            // Lấy thông tin nhân viên
            Member staff = memberDAO.getMemberById(invoice.getTblSalesStafftblStafftblMemberId());

            request.setAttribute("invoice", invoice);
            request.setAttribute("serviceDetails", serviceDetails);
            request.setAttribute("sparePartDetails", sparePartDetails);
            request.setAttribute("serviceTotal", serviceTotal);
            request.setAttribute("sparePartTotal", sparePartTotal);
            request.setAttribute("grandTotal", grandTotal);
            request.setAttribute("staff", staff);

            request.getRequestDispatcher("/manager/invoiceDetail.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/manager/report");
        }
    }
}
