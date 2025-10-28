<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head><title>Chi tiết phụ tùng</title></head>
<body>
<h2>Chi tiết phụ tùng</h2>
<%
    model.SparePart part = (model.SparePart) request.getAttribute("part");
    if (part != null) {
%>
    <p><b>Tên:</b> <%= part.getName() %></p>
    <p><b>Giá:</b> <%= part.getPrice() %></p>
    <p><b>Mô tả:</b> <%= part.getDescription() %></p>
<%
    }
%>
<p>
    <a href="search">Quay lại tìm kiếm</a> |
<%
    String role = (String) session.getAttribute("role");
    if ("admin".equals(role)) {
%>
    <a href="managerHome.jsp">Trang chủ</a>
<%
    } else {
%>
    <a href="customerHome.jsp">Trang chủ</a>
<%
    }
%>
</p>
</body>
</html>
