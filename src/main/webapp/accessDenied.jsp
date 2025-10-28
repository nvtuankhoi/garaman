<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head><title>Không có quyền</title></head>
<body>
<h2>Bạn không có quyền truy cập chức năng này.</h2>
<p>
<%
    String role = (String) session.getAttribute("role");
    if ("admin".equals(role)) {
%>
    <a href="managerHome.jsp">Về trang chủ</a>
<%
    } else if ("customer".equals(role)) {
%>
    <a href="customerHome.jsp">Về trang chủ</a>
<%
    } else {
%>
    <a href="index.jsp">Về trang chủ</a>
<%
    }
%>
</p>
</body>
</html>
