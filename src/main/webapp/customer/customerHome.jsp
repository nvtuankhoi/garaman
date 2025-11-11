<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    String role = (String) session.getAttribute("role");
    if (!"customer".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/manager/home");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang chủ khách hàng - GaraMan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .navbar-custom {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .card-feature {
            transition: transform 0.3s;
            cursor: pointer;
            border: none;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .card-feature:hover {
            transform: translateY(-10px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.2);
        }
        .card-feature.disabled {
            opacity: 0.7;
            cursor: not-allowed;
        }
        .card-feature.disabled:hover {
            transform: none;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .feature-icon {
            font-size: 3rem;
            margin-bottom: 20px;
        }
        .badge-status {
            position: absolute;
            top: 15px;
            right: 15px;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-dark navbar-custom">
        <div class="container-fluid">
            <span class="navbar-brand mb-0 h1">🚗 GaraMan - Khách hàng</span>
            <div class="d-flex align-items-center text-white">
                <span class="me-3">Xin chào, <strong>${sessionScope.name}</strong></span>
                <a href="<%= request.getContextPath() %>/logout" class="btn btn-light btn-sm">Đăng xuất</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <h2 class="text-center mb-5">Chào mừng đến với GaraMan</h2>

        <div class="row g-4">
            <div class="col-md-6 col-lg-3">
                <div class="card card-feature h-100 text-center p-4" onclick="location.href='<%= request.getContextPath() %>/customer/search'">
                    <span class="badge bg-success badge-status">✓ Sẵn sàng</span>
                    <div class="card-body">
                        <div class="feature-icon">🔍</div>
                        <h4>Tìm kiếm dịch vụ/phụ tùng</h4>
                        <p class="text-muted">Tìm kiếm thông tin chi tiết về dịch vụ và phụ tùng</p>
                    </div>
                </div>
            </div>

            <div class="col-md-6 col-lg-3">
                <div class="card card-feature disabled h-100 text-center p-4" onclick="showComingSoon('Đặt lịch hẹn')">
                    <span class="badge bg-warning text-dark badge-status">⚠ Đang phát triển</span>
                    <div class="card-body">
                        <div class="feature-icon">📅</div>
                        <h4>Đặt lịch hẹn</h4>
                        <p class="text-muted">Đặt lịch hẹn sửa chữa, bảo dưỡng xe</p>
                    </div>
                </div>
            </div>

            <div class="col-md-6 col-lg-3">
                <div class="card card-feature disabled h-100 text-center p-4" onclick="showComingSoon('Lịch sử sử dụng')">
                    <span class="badge bg-warning text-dark badge-status">⚠ Đang phát triển</span>
                    <div class="card-body">
                        <div class="feature-icon">📋</div>
                        <h4>Lịch sử sử dụng</h4>
                        <p class="text-muted">Xem lịch sử các lần sử dụng dịch vụ</p>
                    </div>
                </div>
            </div>

            <div class="col-md-6 col-lg-3">
                <div class="card card-feature disabled h-100 text-center p-4" onclick="showComingSoon('Thông tin cá nhân')">
                    <span class="badge bg-warning text-dark badge-status">⚠ Đang phát triển</span>
                    <div class="card-body">
                        <div class="feature-icon">👤</div>
                        <h4>Thông tin cá nhân</h4>
                        <p class="text-muted">Quản lý thông tin tài khoản của bạn</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function showComingSoon(featureName) {
            alert('Chức năng "' + featureName + '" đang được phát triển và sẽ sớm ra mắt!');
        }
    </script>
</body>
</html>
