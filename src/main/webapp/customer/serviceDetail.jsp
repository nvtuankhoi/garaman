<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết dịch vụ - GaraMan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .navbar-custom {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .detail-card {
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            border: none;
            border-radius: 10px;
        }
        .price-tag {
            font-size: 2rem;
            color: #28a745;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-dark navbar-custom">
        <div class="container-fluid">
            <a href="<%= request.getContextPath() %>/customer/home" class="navbar-brand">🚗 GaraMan</a>
            <div class="d-flex align-items-center text-white">
                <span class="me-3">Xin chào, <strong>${sessionScope.name}</strong></span>
                <a href="<%= request.getContextPath() %>/logout" class="btn btn-light btn-sm">Đăng xuất</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/customer/home">Trang chủ</a></li>
                <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/customer/search">Tìm kiếm</a></li>
                <li class="breadcrumb-item active">Chi tiết dịch vụ</li>
            </ol>
        </nav>

        <c:if test="${not empty service}">
            <div class="card detail-card">
                <div class="card-header bg-success text-white">
                    <h4 class="mb-0">🔧 Chi tiết dịch vụ</h4>
                </div>
                <div class="card-body p-4">
                    <div class="row">
                        <div class="col-md-8">
                            <h2 class="mb-3">${service.name}</h2>

                            <div class="mb-3">
                                <h6 class="text-muted">Mã dịch vụ: <strong>DV<fmt:formatNumber value="${service.id}" pattern="000" minIntegerDigits="3"/></strong></h6>
                            </div>

                            <div class="mb-4">
                                <h5>Mô tả:</h5>
                                <p class="text-muted">
                                    ${service.des != null && !service.des.isEmpty() ? service.des : 'Chưa có mô tả chi tiết'}
                                </p>
                            </div>

                            <div class="mb-3">
                                <h5>Thời gian thực hiện:</h5>
                                <p><strong>${service.time != null ? service.time : 'Liên hệ để biết thêm chi tiết'}</strong></p>
                            </div>
                        </div>

                        <div class="col-md-4 text-center">
                            <div class="border rounded p-4 bg-light">
                                <h5>Giá dịch vụ</h5>
                                <div class="price-tag">
                                    <fmt:formatNumber value="${service.price}" pattern="#,###"/>đ
                                </div>
                                <small class="text-muted">Giá có thể thay đổi tùy thuộc vào tình trạng xe</small>
                            </div>
                        </div>
                    </div>

                    <hr class="my-4">

                    <div class="d-flex gap-2">
                        <a href="<%= request.getContextPath() %>/customer/search" class="btn btn-secondary">
                            ← Quay lại tìm kiếm
                        </a>
                        <a href="<%= request.getContextPath() %>/customer/home" class="btn btn-outline-primary">
                            🏠 Về trang chủ
                        </a>
                    </div>
                </div>
            </div>
        </c:if>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
