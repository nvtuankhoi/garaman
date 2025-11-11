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
    <title>Chi tiết hóa đơn - GaraMan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .navbar-custom {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
        }
        .invoice-card {
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            border: none;
            border-radius: 10px;
        }
        .invoice-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            border-radius: 10px 10px 0 0;
        }
        .total-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-top: 20px;
        }
        .grand-total {
            font-size: 1.8rem;
            color: #28a745;
            font-weight: bold;
        }
        @media print {
            .no-print {
                display: none;
            }
            .invoice-card {
                box-shadow: none;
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
                <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/manager/report">Báo cáo</a></li>
                <li class="breadcrumb-item active">Chi tiết hóa đơn</li>
            </ol>
        </nav>

        <c:if test="${not empty invoice}">
            <div class="card invoice-card">
                <div class="invoice-header text-center">
                    <h2>🚗 GARAMAN</h2>
                    <p class="mb-0">Hệ thống quản lý gara ô tô</p>
                    <hr class="bg-white">
                    <h4>HÓA ĐƠN DỊCH VỤ</h4>
                    <h5>Mã: HD<fmt:formatNumber value="${invoice.id}" pattern="000" minIntegerDigits="3"/></h5>
                </div>

                <div class="card-body p-4">
                    <!-- Thông tin hóa đơn -->
                    <div class="row mb-4">
                        <div class="col-md-12">
                            <h6 class="text-muted">THÔNG TIN HÓA ĐƠN</h6>
                            <p><strong>Ngày tạo:</strong> <fmt:formatDate value="${invoice.datetime}" pattern="dd/MM/yyyy HH:mm:ss"/></p>
                            <p><strong>Trạng thái:</strong>
                                <c:choose>
                                    <c:when test="${invoice.status == 'paid'}">
                                        <span class="badge bg-success">Đã thanh toán</span>
                                    </c:when>
                                    <c:when test="${invoice.status == 'unpaid'}">
                                        <span class="badge bg-warning">Chưa thanh toán</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary">${invoice.status}</span>
                                    </c:otherwise>
                                </c:choose>
                            </p>
                            <p><strong>Nhân viên xử lý:</strong> ${staff != null ? staff.name : 'N/A'}</p>
                        </div>
                    </div>

                    <hr>

                    <!-- Chi tiết dịch vụ -->
                    <h5 class="mb-3">📋 Chi tiết dịch vụ</h5>
                    <c:if test="${not empty serviceDetails}">
                        <div class="table-responsive">
                            <table class="table table-bordered">
                                <thead class="table-light">
                                    <tr>
                                        <th width="5%">STT</th>
                                        <th width="10%">Mã DV</th>
                                        <th>Tên dịch vụ</th>
                                        <th width="12%" class="text-center">Số lượng</th>
                                        <th width="18%" class="text-end">Đơn giá</th>
                                        <th width="20%" class="text-end">Thành tiền</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="detail" items="${serviceDetails}" varStatus="status">
                                        <tr>
                                            <td class="text-center">${status.index + 1}</td>
                                            <td><strong>DV<fmt:formatNumber value="${detail.serviceId}" pattern="000" minIntegerDigits="3"/></strong></td>
                                            <td>${detail.name}</td>
                                            <td class="text-center">${detail.quantity}</td>
                                            <td class="text-end"><fmt:formatNumber value="${detail.price}" pattern="#,###"/> đ</td>
                                            <td class="text-end"><strong><fmt:formatNumber value="${detail.total}" pattern="#,###"/> đ</strong></td>
                                        </tr>
                                    </c:forEach>
                                    <tr class="table-info">
                                        <td colspan="5" class="text-end"><strong>Tổng tiền dịch vụ:</strong></td>
                                        <td class="text-end"><strong><fmt:formatNumber value="${serviceTotal}" pattern="#,###"/> đ</strong></td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </c:if>
                    <c:if test="${empty serviceDetails}">
                        <p class="text-muted">Không có dịch vụ nào.</p>
                    </c:if>

                    <!-- Chi tiết phụ tùng -->
                    <h5 class="mb-3 mt-4">🔩 Chi tiết phụ tùng</h5>
                    <c:if test="${not empty sparePartDetails}">
                        <div class="table-responsive">
                            <table class="table table-bordered">
                                <thead class="table-light">
                                    <tr>
                                        <th width="5%">STT</th>
                                        <th width="10%">Mã PT</th>
                                        <th>Tên phụ tùng</th>
                                        <th width="12%" class="text-center">Số lượng</th>
                                        <th width="18%" class="text-end">Đơn giá</th>
                                        <th width="20%" class="text-end">Thành tiền</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="detail" items="${sparePartDetails}" varStatus="status">
                                        <tr>
                                            <td class="text-center">${status.index + 1}</td>
                                            <td><strong>PT<fmt:formatNumber value="${detail.sparePartId}" pattern="000" minIntegerDigits="3"/></strong></td>
                                            <td>${detail.name}</td>
                                            <td class="text-center">${detail.quantity}</td>
                                            <td class="text-end"><fmt:formatNumber value="${detail.price}" pattern="#,###"/> đ</td>
                                            <td class="text-end"><strong><fmt:formatNumber value="${detail.total}" pattern="#,###"/> đ</strong></td>
                                        </tr>
                                    </c:forEach>
                                    <tr class="table-warning">
                                        <td colspan="5" class="text-end"><strong>Tổng tiền phụ tùng:</strong></td>
                                        <td class="text-end"><strong><fmt:formatNumber value="${sparePartTotal}" pattern="#,###"/> đ</strong></td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </c:if>
                    <c:if test="${empty sparePartDetails}">
                        <p class="text-muted">Không có phụ tùng nào.</p>
                    </c:if>

                    <!-- Tổng cộng -->
                    <div class="total-section">
                        <div class="row">
                            <div class="col-md-8">
                                <p class="mb-1"><strong>Tổng tiền dịch vụ:</strong></p>
                                <p class="mb-1"><strong>Tổng tiền phụ tùng:</strong></p>
                                <hr>
                                <h5 class="mb-0"><strong>TỔNG CỘNG:</strong></h5>
                            </div>
                            <div class="col-md-4 text-end">
                                <p class="mb-1"><fmt:formatNumber value="${serviceTotal}" pattern="#,###"/> đ</p>
                                <p class="mb-1"><fmt:formatNumber value="${sparePartTotal}" pattern="#,###"/> đ</p>
                                <hr>
                                <div class="grand-total">
                                    <fmt:formatNumber value="${grandTotal}" pattern="#,###"/> đ
                                </div>
                            </div>
                        </div>
                    </div>

                    <hr class="my-4 no-print">

                    <div class="d-flex gap-2 no-print">
                        <button onclick="history.back()" class="btn btn-secondary">← Quay lại</button>
                        <button onclick="window.print()" class="btn btn-primary">🖨️ In hóa đơn</button>
                    </div>
                </div>
            </div>
        </c:if>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
