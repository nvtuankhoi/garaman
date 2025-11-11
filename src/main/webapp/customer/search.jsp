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
    <title>Tìm kiếm - GaraMan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .navbar-custom {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .search-card {
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            border: none;
            border-radius: 10px;
        }
        .table-hover tbody tr:hover {
            background-color: #f8f9fa;
            cursor: pointer;
        }
        .pagination {
            margin-top: 20px;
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
        <div class="card search-card">
            <div class="card-header bg-primary text-white">
                <h5 class="mb-0">🔍 Tìm kiếm dịch vụ / phụ tùng</h5>
            </div>
            <div class="card-body">
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        ${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <form method="post" action="<%= request.getContextPath() %>/customer/search" id="searchForm">
                    <div class="row g-3">
                        <div class="col-md-3">
                            <label class="form-label">Loại tìm kiếm</label>
                            <div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="type" id="typeService"
                                           value="service" ${type == 'service' ? 'checked' : ''} required>
                                    <label class="form-check-label" for="typeService">Dịch vụ</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="type" id="typeSparepart"
                                           value="sparepart" ${type == 'sparepart' ? 'checked' : ''} required>
                                    <label class="form-check-label" for="typeSparepart">Phụ tùng</label>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-7">
                            <label for="keyword" class="form-label">Từ khóa tìm kiếm</label>
                            <input type="text" class="form-control" id="keyword" name="keyword"
                                   value="${keyword}" placeholder="Nhập tên dịch vụ hoặc phụ tùng..." required>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label">&nbsp;</label>
                            <button type="submit" class="btn btn-primary w-100">Tìm kiếm</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>

        <!-- Kết quả tìm kiếm dịch vụ -->
        <c:if test="${not empty services}">
            <div class="card search-card mt-4">
                <div class="card-header bg-success text-white">
                    <h5 class="mb-0">Kết quả tìm kiếm dịch vụ: "${keyword}" (${totalRecords} kết quả)</h5>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead class="table-light">
                                <tr>
                                    <th>STT</th>
                                    <th>Mã DV</th>
                                    <th>Tên dịch vụ</th>
                                    <th>Giá</th>
                                    <th>Thời gian</th>
                                    <th>Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="service" items="${services}" varStatus="status">
                                    <tr>
                                        <td>${(currentPage - 1) * 20 + status.index + 1}</td>
                                        <td><strong>DV${service.id}</strong></td>
                                        <td><strong>${service.name}</strong></td>
                                        <td><fmt:formatNumber value="${service.price}" pattern="#,###"/> đ</td>
                                        <td>${service.time != null ? service.time : 'N/A'}</td>
                                        <td>
                                            <a href="<%= request.getContextPath() %>/customer/service-detail?id=${service.id}"
                                               class="btn btn-sm btn-info">Xem chi tiết</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <!-- Phân trang -->
                    <c:if test="${totalPages > 1}">
                        <nav>
                            <ul class="pagination justify-content-center">
                                <c:if test="${currentPage > 1}">
                                    <li class="page-item">
                                        <a class="page-link" href="?type=service&keyword=${keyword}&page=${currentPage - 1}">Trước</a>
                                    </li>
                                </c:if>

                                <c:forEach begin="1" end="${totalPages}" var="i">
                                    <li class="page-item ${currentPage == i ? 'active' : ''}">
                                        <a class="page-link" href="?type=service&keyword=${keyword}&page=${i}">${i}</a>
                                    </li>
                                </c:forEach>

                                <c:if test="${currentPage < totalPages}">
                                    <li class="page-item">
                                        <a class="page-link" href="?type=service&keyword=${keyword}&page=${currentPage + 1}">Sau</a>
                                    </li>
                                </c:if>
                            </ul>
                        </nav>
                    </c:if>
                </div>
            </div>
        </c:if>

        <!-- Kết quả tìm kiếm phụ tùng -->
        <c:if test="${not empty spareParts}">
            <div class="card search-card mt-4">
                <div class="card-header bg-warning text-dark">
                    <h5 class="mb-0">Kết quả tìm kiếm phụ tùng: "${keyword}" (${totalRecords} kết quả)</h5>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead class="table-light">
                                <tr>
                                    <th>STT</th>
                                    <th>Mã PT</th>
                                    <th>Tên phụ tùng</th>
                                    <th>Giá</th>
                                    <th>Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="sparePart" items="${spareParts}" varStatus="status">
                                    <tr>
                                        <td>${(currentPage - 1) * 20 + status.index + 1}</td>
                                        <td><strong>PT<fmt:formatNumber value="${sparePart.id}" pattern="000" minIntegerDigits="3"/></strong></td>
                                        <td><strong>${sparePart.name}</strong></td>
                                        <td><fmt:formatNumber value="${sparePart.price}" pattern="#,###"/> đ</td>
                                        <td>
                                            <a href="<%= request.getContextPath() %>/customer/sparepart-detail?id=${sparePart.id}"
                                               class="btn btn-sm btn-info">Xem chi tiết</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <!-- Phân trang -->
                    <c:if test="${totalPages > 1}">
                        <nav>
                            <ul class="pagination justify-content-center">
                                <c:if test="${currentPage > 1}">
                                    <li class="page-item">
                                        <a class="page-link" href="?type=sparepart&keyword=${keyword}&page=${currentPage - 1}">Trước</a>
                                    </li>
                                </c:if>

                                <c:forEach begin="1" end="${totalPages}" var="i">
                                    <li class="page-item ${currentPage == i ? 'active' : ''}">
                                        <a class="page-link" href="?type=sparepart&keyword=${keyword}&page=${i}">${i}</a>
                                    </li>
                                </c:forEach>

                                <c:if test="${currentPage < totalPages}">
                                    <li class="page-item">
                                        <a class="page-link" href="?type=sparepart&keyword=${keyword}&page=${currentPage + 1}">Sau</a>
                                    </li>
                                </c:if>
                            </ul>
                        </nav>
                    </c:if>
                </div>
            </div>
        </c:if>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Validation
        document.getElementById('searchForm').addEventListener('submit', function(e) {
            const keyword = document.getElementById('keyword').value.trim();
            const typeChecked = document.querySelector('input[name="type"]:checked');

            if (!keyword) {
                e.preventDefault();
                alert('Vui lòng nhập từ khóa tìm kiếm!');
                return false;
            }

            if (!typeChecked) {
                e.preventDefault();
                alert('Vui lòng chọn loại tìm kiếm!');
                return false;
            }
        });
    </script>
</body>
</html>
