<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<body>
<h2>GaraMan</h2>
<c:choose>
  <c:when test="${not empty sessionScope.username}">
    <p>Xin chào, <b>${sessionScope.name}</b> (${sessionScope.role}) | <a href="logout">Đăng xuất</a></p>
  </c:when>
  <c:otherwise>
    <p><a href="login">Đăng nhập</a></p>
  </c:otherwise>
</c:choose>

<ul>
  <c:if test="${sessionScope.role == 'customer' || sessionScope.role == 'admin'}">
    <li><a href="search">Tìm kiếm dịch vụ / phụ tùng</a></li>
  </c:if>
  <c:if test="${sessionScope.role == 'admin'}">
    <li><a href="report?view=summary">Báo cáo doanh thu khách hàng</a></li>
  </c:if>
</ul>
</body>
</html>
