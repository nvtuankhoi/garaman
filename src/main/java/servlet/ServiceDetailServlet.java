package servlet;

import DAO.ServiceDAO;
import model.Service;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/customer/service-detail")
public class ServiceDetailServlet extends HttpServlet {
    private ServiceDAO serviceDAO = new ServiceDAO();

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
            Service service = serviceDAO.getById(id);

            if (service != null) {
                request.setAttribute("service", service);
                request.getRequestDispatcher("/customer/serviceDetail.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Không tìm thấy dịch vụ!");
                response.sendRedirect(request.getContextPath() + "/customer/search");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/customer/search");
        }
    }
}
