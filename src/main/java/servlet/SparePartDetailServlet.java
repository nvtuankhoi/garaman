package servlet;

import DAO.SparePartDAO;
import model.SparePart;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/customer/sparepart-detail")
public class SparePartDetailServlet extends HttpServlet {
    private SparePartDAO sparePartDAO = new SparePartDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Kiểm tra đăng nhập
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/customer/search");
            return;
        }

        try {
            int id = Integer.parseInt(idStr);
            SparePart sparePart = sparePartDAO.getById(id);

            if (sparePart != null) {
                // Lấy số lượng tồn kho
                int availableQuantity = sparePartDAO.getAvailableQuantity(id);

                request.setAttribute("sparePart", sparePart);
                request.setAttribute("availableQuantity", availableQuantity);
                request.getRequestDispatcher("/customer/sparePartDetail.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Không tìm thấy phụ tùng!");
                response.sendRedirect(request.getContextPath() + "/customer/search");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/customer/search");
        }
    }
}
