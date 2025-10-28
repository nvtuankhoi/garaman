package servlet;

import DAO.SparePartDAO;
import model.SparePart;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

public class SparePartDetailServlet extends HttpServlet {
    private final DAO.SparePartDAO sparePartDAO = new DAO.SparePartDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        if (idStr == null) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing id");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            model.SparePart p = sparePartDAO.findById(id);
            if (p == null) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            req.setAttribute("part", p);
            RequestDispatcher rd = req.getRequestDispatcher("/sparePartDetail.jsp");
            rd.forward(req, resp);
        } catch (NumberFormatException | SQLException e) {
            throw new ServletException(e);
        }
    }
}
