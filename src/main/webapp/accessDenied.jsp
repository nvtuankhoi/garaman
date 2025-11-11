<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Truy cập bị từ chối - GaraMan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .error-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.3);
            padding: 50px;
            text-align: center;
            max-width: 600px;
        }
        .error-icon {
            font-size: 100px;
            margin-bottom: 30px;
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-icon">🚫</div>
        <h1 class="mb-4">Truy cập bị từ chối</h1>
        <p class="lead text-muted mb-4">Bạn không có quyền truy cập chức năng này.</p>

        <%
            String role = (String) session.getAttribute("role");
            String homeUrl = request.getContextPath() + "/";
            String homeText = "Về trang đăng nhập";

            if ("admin".equals(role) || "staff".equals(role)) {
                homeUrl = request.getContextPath() + "/manager/home";
                homeText = "Về trang quản lý";
            } else if ("customer".equals(role)) {
                homeUrl = request.getContextPath() + "/customer/home";
                homeText = "Về trang khách hàng";
            }
        %>

        <a href="<%= homeUrl %>" class="btn btn-primary btn-lg">
            <i class="bi bi-house-door"></i> <%= homeText %>
        </a>

        <div class="mt-4">
            <a href="<%= request.getContextPath() %>/logout" class="text-muted">Đăng xuất</a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
