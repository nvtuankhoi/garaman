<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Tìm kiếm dịch vụ/phụ tùng</title>
</head>
<body>
<h2>Tìm kiếm dịch vụ / phụ tùng</h2>
<form method="get" action="search">
    <input type="text" name="q" placeholder="Nhập tên..." value="<%= request.getParameter("q") != null ? request.getParameter("q") : "" %>" />
    <select name="type">
        <option value="all" <%= "all".equals(request.getParameter("type")) ? "selected" : "" %>>Tất cả</option>
        <option value="service" <%= "service".equals(request.getParameter("type")) ? "selected" : "" %>>Dịch vụ</option>
        <option value="sparepart" <%= "sparepart".equals(request.getParameter("type")) ? "selected" : "" %>>Phụ tùng</option>
    </select>
    <button type="submit">Tìm</button>
</form>

<%
    java.util.List services = (java.util.List) request.getAttribute("services");
    java.util.List parts = (java.util.List) request.getAttribute("parts");
    if (services != null && !services.isEmpty()) {
%>
    <h3>Kết quả Dịch vụ</h3>
    <ul>
    <%
        for (Object obj : services) {
            model.Service s = (model.Service) obj;
    %>
        <li>
            <a href="service?id=<%= s.getId() %>"><%= s.getName() %></a> - <%= s.getPrice() %>
        </li>
    <%
        }
    %>
    </ul>
<%
    }
    if (parts != null && !parts.isEmpty()) {
%>
    <h3>Kết quả Phụ tùng</h3>
    <ul>
    <%
        for (Object obj : parts) {
            model.SparePart p = (model.SparePart) obj;
    %>
        <li>
            <a href="sparepart?id=<%= p.getId() %>"><%= p.getName() %></a> - <%= p.getPrice() %>
        </li>
    <%
        }
    %>
    </ul>
<%
    }
%>

<p>
<%
    String role = (String) session.getAttribute("role");
    if ("admin".equals(role)) {
%>
    <a href="managerHome.jsp">Về trang chủ</a> | <a href="logout">Đăng xuất</a>
<%
    } else {
%>
    <a href="customerHome.jsp">Về trang chủ</a> | <a href="logout">Đăng xuất</a>
<%
    }
%>
</p>
</body>
</html>
