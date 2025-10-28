<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Trang chủ - Quản lý</title>
</head>
<body>
<h2>Chào mừng, <%= session.getAttribute("name") %></h2>
<p>Bạn đang đăng nhập với vai trò: <b>Quản lý</b></p>

<h3>Chức năng</h3>
<ul>
    <li><a href="report?view=summary">Báo cáo doanh thu khách hàng</a></li>
</ul>

<p><a href="logout">Đăng xuất</a></p>
</body>
</html>
