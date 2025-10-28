package servlet;

import DAO.ServiceDAO;
import DAO.SparePartDAO;
import model.Service;
import model.SparePart;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Collections;

public class SearchServlet extends HttpServlet {
    private final ServiceDAO serviceDAO = new ServiceDAO();
    private final SparePartDAO sparePartDAO = new SparePartDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String q = req.getParameter("q");
        String type = req.getParameter("type"); // service | sparepart | all
        if (q == null || q.trim().isEmpty()) {
            req.setAttribute("services", Collections.emptyList());
            req.setAttribute("parts", Collections.emptyList());
        } else {
            try {
                if (type == null || type.equals("all")) {
                    req.setAttribute("services", serviceDAO.searchByName(q.trim()));
                    req.setAttribute("parts", sparePartDAO.searchByName(q.trim()));
                } else if ("service".equals(type)) {
                    req.setAttribute("services", serviceDAO.searchByName(q.trim()));
                    req.setAttribute("parts", Collections.emptyList());
                } else {
                    req.setAttribute("services", Collections.emptyList());
                    req.setAttribute("parts", sparePartDAO.searchByName(q.trim()));
                }
            } catch (SQLException e) {
                throw new ServletException(e);
            }
        }
        RequestDispatcher rd = req.getRequestDispatcher("/search.jsp");
        rd.forward(req, resp);
    }
}
