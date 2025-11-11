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
    <title>Chi tiết phụ tùng - GaraMan</title>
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
            color: #ff6b6b;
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
                <li class="breadcrumb-item active">Chi tiết phụ tùng</li>
            </ol>
        </nav>

        <c:if test="${not empty sparePart}">
            <div class="card detail-card">
                <div class="card-header bg-warning text-dark">
                    <h4 class="mb-0">🔩 Chi tiết phụ tùng</h4>
                </div>
                <div class="card-body p-4">
                    <div class="row">
                        <div class="col-md-8">
                            <h2 class="mb-3">${sparePart.name}</h2>

                            <div class="mb-3">
                                <h6 class="text-muted">Mã phụ tùng: <strong>PT<fmt:formatNumber value="${sparePart.id}" pattern="000" minIntegerDigits="3"/></strong></h6>
                            </div>

                            <div class="mb-4">
                                <h5>Mô tả:</h5>
                                <p class="text-muted">
                                    ${sparePart.des != null && !sparePart.des.isEmpty() ? sparePart.des : 'Chưa có mô tả chi tiết'}
                                </p>
                            </div>


                        </div>

                        <div class="col-md-4 text-center">
                            <div class="border rounded p-4 bg-light">
                                <h5>Giá phụ tùng</h5>
                                <div class="price-tag">
                                    <fmt:formatNumber value="${sparePart.price}" pattern="#,###"/>đ
                                </div>
                                <small class="text-muted">Giá đã bao gồm VAT</small>

                                <hr class="my-3">

                                <h6>Tình trạng kho</h6>
                                <c:choose>
                                    <c:when test="${availableQuantity > 10}">
                                        <div class="alert alert-success mb-0 mt-2">
                                            <strong><i class="bi bi-check-circle"></i> Còn hàng</strong><br>
                                            <span class="fs-5">${availableQuantity}</span> sản phẩm
                                        </div>
                                    </c:when>
                                    <c:when test="${availableQuantity > 0 && availableQuantity <= 10}">
                                        <div class="alert alert-warning mb-0 mt-2">
                                            <strong><i class="bi bi-exclamation-triangle"></i> Sắp hết</strong><br>
                                            <span class="fs-5">${availableQuantity}</span> sản phẩm
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="alert alert-danger mb-0 mt-2">
                                            <strong><i class="bi bi-x-circle"></i> Hết hàng</strong><br>
                                            Vui lòng liên hệ
                                        </div>
                                    </c:otherwise>
                                </c:choose>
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
