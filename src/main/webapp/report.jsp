<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Báo cáo doanh thu khách hàng</title>
</head>
<body>
<h2>Báo cáo doanh thu khách hàng</h2>
<form method="get" action="report">
    Từ ngày: <input type="date" name="start" value="<%= request.getAttribute("start") != null ? request.getAttribute("start") : "" %>" />
    Đến ngày: <input type="date" name="end" value="<%= request.getAttribute("end") != null ? request.getAttribute("end") : "" %>" />
    <input type="hidden" name="view" value="summary" />
    <button type="submit">Xem báo cáo</button>
</form>

<%
    java.util.List revenueList = (java.util.List) request.getAttribute("revenueList");
    java.util.List orders = (java.util.List) request.getAttribute("orders");
    java.util.List orderItems = (java.util.List) request.getAttribute("orderItems");
    String start = (String) request.getAttribute("start");
    String end = (String) request.getAttribute("end");
    Integer customerId = (Integer) request.getAttribute("customerId");
    Integer orderId = (Integer) request.getAttribute("orderId");
    java.math.BigDecimal orderTotal = (java.math.BigDecimal) request.getAttribute("orderTotal");

    if (revenueList != null && !revenueList.isEmpty()) {
%>
        <h3>Tổng hợp theo khách hàng</h3>
        <table border="1" cellpadding="6" cellspacing="0">
            <tr><th>ID</th><th>Tên khách</th><th>Doanh thu</th><th></th></tr>
        <%
            for (Object obj : revenueList) {
                java.util.Map r = (java.util.Map) obj;
        %>
            <tr>
                <td><%= r.get("customerId") %></td>
                <td><%= r.get("customerName") %></td>
                <td><%= r.get("totalRevenue") %></td>
                <td>
                    <a href="report?view=customer&customerId=<%= r.get("customerId") %>&start=<%= start %>&end=<%= end %>">Chi tiết</a>
                </td>
            </tr>
        <%
            }
        %>
        </table>
<%
    } else if (orders != null && !orders.isEmpty()) {
%>
        <h3>Các lần đến sửa xe</h3>
        <table border="1" cellpadding="6" cellspacing="0">
            <tr><th>Mã đơn</th><th>Thời gian</th><th>Tổng</th><th></th></tr>
        <%
            for (Object obj : orders) {
                java.util.Map o = (java.util.Map) obj;
        %>
            <tr>
                <td><%= o.get("orderId") %></td>
                <td><%= o.get("datetime") %></td>
                <td><%= o.get("total") %></td>
                <td>
                    <a href="report?view=order&orderId=<%= o.get("orderId") %>&start=<%= start %>&end=<%= end %>">Hóa đơn</a>
                </td>
            </tr>
        <%
            }
        %>
        </table>
        <p><a href="report?view=summary&start=<%= start %>&end=<%= end %>">Quay lại tổng hợp</a></p>
<%
    } else if (orderItems != null && !orderItems.isEmpty()) {
%>
        <h3>Hóa đơn chi tiết (Đơn #<%= orderId %>)</h3>
        <table border="1" cellpadding="6" cellspacing="0">
            <tr><th>Loại</th><th>Tên</th><th>Số lượng</th><th>Đơn giá</th><th>Thành tiền</th></tr>
        <%
            for (Object obj : orderItems) {
                java.util.Map it = (java.util.Map) obj;
                java.math.BigDecimal price = (java.math.BigDecimal) it.get("price");
                Integer quantity = (Integer) it.get("quantity");
                java.math.BigDecimal subtotal = price.multiply(new java.math.BigDecimal(quantity));
        %>
            <tr>
                <td><%= it.get("type") %></td>
                <td><%= it.get("name") %></td>
                <td><%= quantity %></td>
                <td><%= price %></td>
                <td><%= subtotal %></td>
            </tr>
        <%
            }
        %>
            <tr><td colspan="4" align="right"><b>Tổng cộng</b></td><td><b><%= orderTotal %></b></td></tr>
        </table>
        <p><a href="report?view=summary&start=<%= start %>&end=<%= end %>">Quay lại tổng hợp</a></p>
<%
    }
%>

<p><a href="managerHome.jsp">Về trang chủ</a></p>
</body>
</html>
