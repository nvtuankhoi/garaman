package servlet;

import DAO.ServiceDAO;
import DAO.SparePartDAO;
import model.Service;
import model.SparePart;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/customer/search")
public class SearchServlet extends HttpServlet {
    private ServiceDAO serviceDAO = new ServiceDAO();
    private SparePartDAO sparePartDAO = new SparePartDAO();
    private static final int PAGE_SIZE = 20;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Kiểm tra đăng nhập
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        request.getRequestDispatcher("/customer/search.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // Kiểm tra đăng nhập
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String type = request.getParameter("type"); // "service" hoặc "sparepart"
        String keyword = request.getParameter("keyword");
        String pageStr = request.getParameter("page");

        int currentPage = 1;
        if (pageStr != null && !pageStr.isEmpty()) {
            try {
                currentPage = Integer.parseInt(pageStr);
            } catch (NumberFormatException e) {
                currentPage = 1;
            }
        }

        if (keyword == null || keyword.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập từ khóa tìm kiếm!");
            request.getRequestDispatcher("/customer/search.jsp").forward(request, response);
            return;
        }

        keyword = keyword.trim();

        if ("service".equals(type)) {
            // Tìm kiếm dịch vụ
            List<Service> services = serviceDAO.searchByNameWithPaging(keyword, currentPage, PAGE_SIZE);
            int totalRecords = serviceDAO.countByKeyword(keyword);
            int totalPages = (int) Math.ceil((double) totalRecords / PAGE_SIZE);

            request.setAttribute("type", "service");
            request.setAttribute("services", services);
            request.setAttribute("keyword", keyword);
            request.setAttribute("currentPage", currentPage);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("totalRecords", totalRecords);
        } else if ("sparepart".equals(type)) {
            // Tìm kiếm phụ tùng
            List<SparePart> spareParts = sparePartDAO.searchByNameWithPaging(keyword, currentPage, PAGE_SIZE);
            int totalRecords = sparePartDAO.countByKeyword(keyword);
            int totalPages = (int) Math.ceil((double) totalRecords / PAGE_SIZE);

            request.setAttribute("type", "sparepart");
            request.setAttribute("spareParts", spareParts);
            request.setAttribute("keyword", keyword);
            request.setAttribute("currentPage", currentPage);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("totalRecords", totalRecords);
        } else {
            request.setAttribute("error", "Loại tìm kiếm không hợp lệ!");
        }

        request.getRequestDispatcher("/customer/search.jsp").forward(request, response);
    }
}
