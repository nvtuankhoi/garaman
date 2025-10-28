<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head><title>Chi tiết dịch vụ</title></head>
<body>
<h2>Chi tiết dịch vụ</h2>
<%
    model.Service service = (model.Service) request.getAttribute("service");
    if (service != null) {
%>
    <p><b>Tên:</b> <%= service.getName() %></p>
    <p><b>Giá:</b> <%= service.getPrice() %></p>
    <p><b>Mô tả:</b> <%= service.getDescription() %></p>
    <p><b>Thời gian:</b> <%= service.getTime() %></p>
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
