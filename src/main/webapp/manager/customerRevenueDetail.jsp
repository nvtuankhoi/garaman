<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    String role = (String) session.getAttribute("role");
    if (!"staff".equals(role) && !"admin".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/customer/home");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết khách hàng - GaraMan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .navbar-custom {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
        }
        .detail-card {
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            border: none;
            border-radius: 10px;
        }
        .info-box {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
        }
        .stat-card {
            text-align: center;
            padding: 15px;
            border-radius: 8px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .stat-value {
            font-size: 1.8rem;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-dark navbar-custom">
        <div class="container-fluid">
            <a href="<%= request.getContextPath() %>/manager/home" class="navbar-brand">🚗 GaraMan - Quản lý</a>
            <div class="d-flex align-items-center text-white">
                <span class="me-3">Xin chào, <strong>${sessionScope.name}</strong></span>
                <a href="<%= request.getContextPath() %>/logout" class="btn btn-light btn-sm">Đăng xuất</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/manager/home">Trang chủ</a></li>
                <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/manager/report">Báo cáo</a></li>
                <li class="breadcrumb-item active">Chi tiết khách hàng</li>
            </ol>
        </nav>

        <c:if test="${not empty customer}">
            <div class="card detail-card">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">👤 Chi tiết khách hàng</h5>
                </div>
                <div class="card-body">
                    <!-- Thông tin khách hàng -->
                    <div class="info-box">
                        <h5 class="mb-3">Thông tin cá nhân</h5>
                        <div class="row">
                            <div class="col-md-6">
                                <p><strong>Họ tên:</strong> ${customer.name}</p>
                                <p><strong>Số điện thoại:</strong> ${customer.phonenumber}</p>
                            </div>
                            <div class="col-md-6">
                                <p><strong>Email:</strong> ${customer.email}</p>
                                <p><strong>Địa chỉ:</strong> ${customer.address != null ? customer.address : 'Chưa cập nhật'}</p>
                            </div>
                        </div>
                    </div>

                    <!-- Thống kê -->
                    <div class="row g-3 mb-4">
                        <div class="col-md-4">
                            <div class="stat-card">
                                <div class="stat-label">Tổng doanh thu</div>
                                <div class="stat-value">
                                    <fmt:formatNumber value="${totalRevenue}" pattern="#,###"/>đ
                                </div>
                                <small>Từ ${startDate} đến ${endDate}</small>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="stat-card">
                                <div class="stat-label">Số lần sử dụng dịch vụ</div>
                                <div class="stat-value">${totalOrders}</div>
                                <small>lần</small>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="stat-card">
                                <div class="stat-label">Doanh thu trung bình/lần</div>
                                <div class="stat-value">
                                    <fmt:formatNumber value="${totalOrders > 0 ? totalRevenue / totalOrders : 0}" pattern="#,###"/>đ
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Danh sách hóa đơn -->
                    <h5 class="mb-3">Danh sách hóa đơn</h5>
                    <c:if test="${not empty orders}">
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead class="table-light">
                                    <tr>
                                        <th>STT</th>
                                        <th>Mã hóa đơn</th>
                                        <th>Ngày</th>
                                        <th>Trạng thái</th>
                                        <th class="text-end">Tổng tiền</th>
                                        <th class="text-center">Hành động</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="order" items="${orders}" varStatus="status">
                                        <tr>
                                            <td>${status.index + 1}</td>
                                             <td><strong>HD<fmt:formatNumber value="${order.invoiceId}" pattern="000" minIntegerDigits="3"/></strong></td>
                                            <td><fmt:formatDate value="${order.datetime}" pattern="dd/MM/yyyy HH:mm"/></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${order.status == 'paid'}">
                                                        <span class="badge bg-success">Đã thanh toán</span>
                                                    </c:when>
                                                    <c:when test="${order.status == 'unpaid'}">
                                                        <span class="badge bg-warning">Chưa thanh toán</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-secondary">${order.status}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-end">
                                                <strong><fmt:formatNumber value="${order.totalAmount}" pattern="#,###"/> đ</strong>
                                            </td>
                                            <td class="text-center">
                                                <a href="<%= request.getContextPath() %>/manager/invoice-detail?id=${order.invoiceId}"
                                                   class="btn btn-sm btn-info">Xem chi tiết</a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:if>

                    <c:if test="${empty orders}">
                        <div class="alert alert-info">Không có hóa đơn nào trong khoảng thời gian này.</div>
                    </c:if>

                    <hr class="my-4">

                    <div class="d-flex gap-2">
                        <a href="<%= request.getContextPath() %>/manager/report?startDate=${startDate}&endDate=${endDate}"
                           class="btn btn-secondary">← Quay lại báo cáo</a>
                        <button onclick="window.print()" class="btn btn-outline-primary">🖨️ In báo cáo</button>
                    </div>
                </div>
            </div>
        </c:if>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
