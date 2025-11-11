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
    <title>Báo cáo doanh thu - GaraMan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .navbar-custom {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
        }
        .report-card {
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            border: none;
            border-radius: 10px;
        }
        .table-hover tbody tr:hover {
            background-color: #f8f9fa;
            cursor: pointer;
        }
        @media print {
            .no-print {
                display: none;
            }
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-dark navbar-custom no-print">
        <div class="container-fluid">
            <a href="<%= request.getContextPath() %>/manager/home" class="navbar-brand">🚗 GaraMan - Quản lý</a>
            <div class="d-flex align-items-center text-white">
                <span class="me-3">Xin chào, <strong>${sessionScope.name}</strong></span>
                <a href="<%= request.getContextPath() %>/logout" class="btn btn-light btn-sm">Đăng xuất</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <nav aria-label="breadcrumb" class="no-print">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/manager/home">Trang chủ</a></li>
                <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/manager/report-menu">Menu báo cáo</a></li>
                <li class="breadcrumb-item active">Báo cáo khách hàng</li>
            </ol>
        </nav>

        <div class="card report-card">
            <div class="card-header bg-success text-white">
                <h5 class="mb-0">📊 Báo cáo khách hàng theo doanh thu</h5>
            </div>
            <div class="card-body">
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show no-print" role="alert">
                        ${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <form method="post" action="<%= request.getContextPath() %>/manager/report" id="reportForm" class="no-print">
                    <div class="row g-3 mb-4">
                        <div class="col-md-4">
                            <label for="startDate" class="form-label">Từ ngày</label>
                            <input type="date" class="form-control" id="startDate" name="startDate"
                                   value="${startDate}" required>
                        </div>
                        <div class="col-md-4">
                            <label for="endDate" class="form-label">Đến ngày</label>
                            <input type="date" class="form-control" id="endDate" name="endDate"
                                   value="${endDate}" required>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">&nbsp;</label>
                            <button type="submit" class="btn btn-primary w-100">Xem báo cáo</button>
                        </div>
                    </div>
                </form>

                <c:if test="${not empty report}">
                    <hr>
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h5>Báo cáo từ ${startDate} đến ${endDate}</h5>
                        <button onclick="window.print()" class="btn btn-outline-primary btn-sm no-print">
                            🖨️ In báo cáo
                        </button>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <p class="text-muted mb-1">Tổng số khách hàng: <strong>${totalRecords}</strong></p>
                        </div>
                        <div class="col-md-6 text-end">
                            <p class="mb-1">
                                <span class="text-muted">Tổng doanh thu: </span>
                                <strong class="text-success fs-5">
                                    <fmt:formatNumber value="${totalRevenue}" pattern="#,###"/> đ
                                </strong>
                            </p>
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead class="table-light">
                                <tr>
                                    <th>STT</th>
                                    <th>Mã KH</th>
                                    <th>Tên khách hàng</th>
                                    <th>Số điện thoại</th>
                                    <th>Email</th>
                                    <th class="text-end">Tổng doanh thu</th>
                                    <th class="text-center">Số lần sử dụng</th>
                                    <th class="text-center no-print">Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="customer" items="${report}" varStatus="status">
                                    <tr>
                                        <td>${(currentPage - 1) * 20 + status.index + 1}</td>
                                        <td><strong>KH<fmt:formatNumber value="${customer.id}" pattern="000" minIntegerDigits="3"/></strong></td>
                                        <td><strong>${customer.name}</strong></td>
                                        <td>${customer.phonenumber}</td>
                                        <td>${customer.email}</td>
                                        <td class="text-end">
                                            <strong class="text-success">
                                                <fmt:formatNumber value="${customer.totalRevenue}" pattern="#,###"/> đ
                                            </strong>
                                        </td>
                                        <td class="text-center">
                                            <span class="badge bg-info">${customer.totalOrders} lần</span>
                                        </td>
                                        <td class="text-center no-print">
                                            <a href="<%= request.getContextPath() %>/manager/customer-detail?id=${customer.id}&startDate=${startDate}&endDate=${endDate}"
                                               class="btn btn-sm btn-primary">Xem chi tiết</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <!-- Phân trang -->
                    <c:if test="${totalPages > 1}">
                        <nav class="no-print">
                            <ul class="pagination justify-content-center">
                                <c:if test="${currentPage > 1}">
                                    <li class="page-item">
                                        <a class="page-link" href="?startDate=${startDate}&endDate=${endDate}&page=${currentPage - 1}">Trước</a>
                                    </li>
                                </c:if>

                                <c:set var="startPage" value="${currentPage - 2 < 1 ? 1 : currentPage - 2}" />
                                <c:set var="endPage" value="${currentPage + 2 > totalPages ? totalPages : currentPage + 2}" />

                                <c:if test="${startPage > 1}">
                                    <li class="page-item"><a class="page-link" href="?startDate=${startDate}&endDate=${endDate}&page=1">1</a></li>
                                    <c:if test="${startPage > 2}">
                                        <li class="page-item disabled"><span class="page-link">...</span></li>
                                    </c:if>
                                </c:if>

                                <c:forEach begin="${startPage}" end="${endPage}" var="i">
                                    <li class="page-item ${currentPage == i ? 'active' : ''}">
                                        <a class="page-link" href="?startDate=${startDate}&endDate=${endDate}&page=${i}">${i}</a>
                                    </li>
                                </c:forEach>

                                <c:if test="${endPage < totalPages}">
                                    <c:if test="${endPage < totalPages - 1}">
                                        <li class="page-item disabled"><span class="page-link">...</span></li>
                                    </c:if>
                                    <li class="page-item"><a class="page-link" href="?startDate=${startDate}&endDate=${endDate}&page=${totalPages}">${totalPages}</a></li>
                                </c:if>

                                <c:if test="${currentPage < totalPages}">
                                    <li class="page-item">
                                        <a class="page-link" href="?startDate=${startDate}&endDate=${endDate}&page=${currentPage + 1}">Sau</a>
                                    </li>
                                </c:if>
                            </ul>
                        </nav>
                    </c:if>
                </c:if>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Validation
        document.getElementById('reportForm').addEventListener('submit', function(e) {
            const startDate = document.getElementById('startDate').value;
            const endDate = document.getElementById('endDate').value;

            if (!startDate || !endDate) {
                e.preventDefault();
                alert('Vui lòng chọn đầy đủ ngày bắt đầu và kết thúc!');
                return false;
            }

            if (new Date(startDate) > new Date(endDate)) {
                e.preventDefault();
                alert('Ngày bắt đầu phải trước ngày kết thúc!');
                return false;
            }
        });
    </script>
</body>
</html>
