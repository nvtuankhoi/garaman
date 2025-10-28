<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Trang chủ - Khách hàng</title>
</head>
<body>
<h2>Chào mừng, <%= session.getAttribute("name") %></h2>
<p>Bạn đang đăng nhập với vai trò: <b>Khách hàng</b></p>

<h3>Chức năng</h3>
<ul>
    <li><a href="search">Tìm kiếm dịch vụ / phụ tùng</a></li>
</ul>

<p><a href="logout">Đăng xuất</a></p>
</body>
</html>

