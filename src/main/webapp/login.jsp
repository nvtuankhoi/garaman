<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head><title>Đăng nhập</title></head>
<body>
<h2>Đăng nhập</h2>
<c:if test="${not empty error}"><p style="color:red">${error}</p></c:if>
<form method="post" action="login">
    <% if (request.getParameter("target") != null) { %>
        <input type="hidden" name="target" value="<%= request.getParameter("target") %>" />
    <% } %>
    <div>Tên đăng nhập: <input type="text" name="username" required /></div>
    <div>Mật khẩu: <input type="password" name="password" required /></div>
    <div><button type="submit">Đăng nhập</button></div>
</form>
<p><a href="index.jsp">Trang chủ</a></p>
</body>
</html>
