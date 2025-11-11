<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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
    <title>Menu Báo cáo - GaraMan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .navbar-custom {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
        }
        .card-report {
            transition: transform 0.3s;
            cursor: pointer;
            border: none;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            height: 100%;
        }
        .card-report:hover {
            transform: translateY(-10px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.2);
        }
        .card-report.active {
            border: 2px solid #28a745;
            background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
        }
        .card-report.disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }
        .card-report.disabled:hover {
            transform: none;
        }
        .report-icon {
            font-size: 3.5rem;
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
                <li class="breadcrumb-item active">Menu báo cáo</li>
            </ol>
        </nav>

        <div class="text-center mb-5">
            <h2>📊 Chọn loại báo cáo thống kê</h2>
            <p class="text-muted">Vui lòng chọn loại báo cáo bạn muốn xem</p>
        </div>

        <div class="row g-4">
            <!-- Báo cáo Khách hàng theo Doanh thu - ĐÃ TRIỂN KHAI -->
            <div class="col-md-6 col-lg-4">
                <div class="card card-report active" onclick="location.href='<%= request.getContextPath() %>/manager/report'">

                    <div class="card-body text-center p-4">
                        <div class="report-icon">👥</div>
                        <h4 class="card-title">Khách hàng theo Doanh thu</h4>
                        <p class="text-muted mb-3">
                            Thống kê doanh thu từ khách hàng theo khoảng thời gian
                        </p>

                        <button class="btn btn-success mt-3">Xem báo cáo →</button>
                    </div>
                </div>
            </div>

            <!-- Báo cáo Dịch vụ theo Doanh thu - ĐANG PHÁT TRIỂN -->
            <div class="col-md-6 col-lg-4">
                <div class="card card-report disabled">
                    <span class="badge bg-warning text-dark badge-status">⚠ Đang phát triển</span>
                    <div class="card-body text-center p-4">
                        <div class="report-icon">🔧</div>
                        <h4 class="card-title">Dịch vụ theo Doanh thu</h4>
                        <p class="text-muted mb-3">
                            Thống kê doanh thu từ các dịch vụ theo khoảng thời gian
                        </p>
                        <ul class="list-unstyled text-start small text-muted">
                            <li>○ Tổng doanh thu theo dịch vụ</li>
                            <li>○ Số lần sử dụng dịch vụ</li>
                            <li>○ Dịch vụ phổ biến nhất</li>
                            <li>○ So sánh theo thời gian</li>
                        </ul>
                        <button class="btn btn-secondary mt-3" disabled>Sắp ra mắt</button>
                    </div>
                </div>
            </div>

            <!-- Báo cáo Phụ tùng theo Doanh thu - ĐANG PHÁT TRIỂN -->
            <div class="col-md-6 col-lg-4">
                <div class="card card-report disabled">
                    <span class="badge bg-warning text-dark badge-status">⚠ Đang phát triển</span>
                    <div class="card-body text-center p-4">
                        <div class="report-icon">🔩</div>
                        <h4 class="card-title">Phụ tùng theo Doanh thu</h4>
                        <p class="text-muted mb-3">
                            Thống kê doanh thu từ phụ tùng theo khoảng thời gian
                        </p>
                        <ul class="list-unstyled text-start small text-muted">
                            <li>○ Tổng doanh thu theo phụ tùng</li>
                            <li>○ Số lượng phụ tùng đã bán</li>
                            <li>○ Phụ tùng bán chạy nhất</li>
                            <li>○ Tồn kho hiện tại</li>
                        </ul>
                        <button class="btn btn-secondary mt-3" disabled>Sắp ra mắt</button>
                    </div>
                </div>
            </div>

            <!-- Báo cáo Nhà cung cấp theo Doanh thu - ĐANG PHÁT TRIỂN -->
            <div class="col-md-6 col-lg-4">
                <div class="card card-report disabled">
                    <span class="badge bg-warning text-dark badge-status">⚠ Đang phát triển</span>
                    <div class="card-body text-center p-4">
                        <div class="report-icon">🏭</div>
                        <h4 class="card-title">Nhà cung cấp theo Doanh thu</h4>
                        <p class="text-muted mb-3">
                            Thống kê chi phí nhập hàng theo nhà cung cấp
                        </p>
                        <ul class="list-unstyled text-start small text-muted">
                            <li>○ Tổng chi phí theo NCC</li>
                            <li>○ Số lượng đơn nhập hàng</li>
                            <li>○ NCC cung cấp nhiều nhất</li>
                            <li>○ Đánh giá chất lượng</li>
                        </ul>
                        <button class="btn btn-secondary mt-3" disabled>Sắp ra mắt</button>
                    </div>
                </div>
            </div>
        </div>

        <div class="text-center mt-5">
            <a href="<%= request.getContextPath() %>/manager/home" class="btn btn-outline-secondary btn-lg">
                ← Quay lại trang chủ
            </a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Prevent click on disabled cards
        document.querySelectorAll('.card-report.disabled').forEach(card => {
            card.onclick = function(e) {
                e.stopPropagation();
                alert('Chức năng này đang được phát triển và sẽ sớm ra mắt!');
            };
        });
    </script>
</body>
</html>

