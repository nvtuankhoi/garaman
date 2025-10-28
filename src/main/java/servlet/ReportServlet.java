package servlet;

import DAO.ReportDAO;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import java.util.Map;

public class ReportServlet extends HttpServlet {
    private final ReportDAO reportDAO = new ReportDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String view = req.getParameter("view"); // null|summary|customer|order

        LocalDate today = LocalDate.now();
        LocalDateTime defaultStart = today.atStartOfDay();
        LocalDateTime defaultEnd = today.atTime(LocalTime.MAX).withNano(0);

        LocalDateTime start = parseDate(req.getParameter("start"), defaultStart);
        LocalDateTime end = parseDate(req.getParameter("end"), defaultEnd);

        try {
            if (view == null || view.equals("summary")) {
                List<Map<String, Object>> list = reportDAO.getCustomerRevenue(start, end);
                req.setAttribute("revenueList", list);
            } else if (view.equals("customer")) {
                int customerId = Integer.parseInt(req.getParameter("customerId"));
                List<Map<String, Object>> orders = reportDAO.getCustomerOrders(customerId, start, end);
                req.setAttribute("orders", orders);
                req.setAttribute("customerId", customerId);
            } else if (view.equals("order")) {
                int orderId = Integer.parseInt(req.getParameter("orderId"));
                List<Map<String, Object>> items = reportDAO.getOrderLineItems(orderId);
                BigDecimal total = BigDecimal.ZERO;
                for (Map<String, Object> item : items) {
                    BigDecimal price = (BigDecimal) item.get("price");
                    Integer quantity = (Integer) item.get("quantity");
                    total = total.add(price.multiply(new BigDecimal(quantity)));
                }
                req.setAttribute("orderItems", items);
                req.setAttribute("orderTotal", total);
                req.setAttribute("orderId", orderId);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        req.setAttribute("start", start.toLocalDate().toString());
        req.setAttribute("end", end.toLocalDate().toString());
        RequestDispatcher rd = req.getRequestDispatcher("/report.jsp");
        rd.forward(req, resp);
    }

    private LocalDateTime parseDate(String dateStr, LocalDateTime defaultVal) {
        try {
            if (dateStr == null || dateStr.isEmpty()) return defaultVal;
            LocalDate d = LocalDate.parse(dateStr);
            if (defaultVal.toLocalTime().equals(LocalTime.MAX.withNano(0))) {
                return d.atTime(23, 59, 59);
            }
            return d.atStartOfDay();
        } catch (Exception e) {
            return defaultVal;
        }
    }
}
