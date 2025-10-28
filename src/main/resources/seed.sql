-- Seed data for GaraMan
-- Chạy script này trong MySQL Workbench hoặc command line
-- Lưu ý: Script này chỉ INSERT dữ liệu, bạn cần xóa dữ liệu cũ thủ công trước

USE garage_management;

-- 1. Thêm Members (1 admin/manager, 3 customers)
INSERT INTO tblMember (name, username, password, role, email, phonenumber, address, dob) VALUES
('Nguyễn Văn Quản', 'admin', 'admin123', 'admin', 'admin@garaman.vn', '0901234567', 'Hà Nội', '1985-05-15'),
('Trần Văn A', 'customer1', '123456', 'customer', 'trana@example.com', '0912345678', 'TP.HCM', '1990-03-20'),
('Lê Thị B', 'customer2', '123456', 'customer', 'lethib@example.com', '0923456789', 'Đà Nẵng', '1988-07-10'),
('Phạm Văn C', 'customer3', '123456', 'customer', 'phamvanc@example.com', '0934567890', 'Hải Phòng', '1992-11-25');

-- 2. Thêm Customers (liên kết với Members có role='customer')
INSERT INTO tblCustomer (tblMemberId)
SELECT id FROM tblMember WHERE role='customer';

-- 3. Thêm Staff cho Manager
INSERT INTO tblStaff (tblMemberId, position)
SELECT id, 'Manager' FROM tblMember WHERE role='admin';

INSERT INTO tblManager (tblStafftblMemberId)
SELECT tblMemberId FROM tblStaff WHERE position='Manager';

-- 4. Thêm SalesStaff (tạo thêm 1 staff để làm salesStaff)
INSERT INTO tblMember (name, username, password, role, email, phonenumber, address, dob) VALUES
('Nguyễn Thị Bán Hàng', 'sales1', 'sales123', 'staff', 'sales1@garaman.vn', '0945678901', 'Hà Nội', '1995-08-12');

INSERT INTO tblStaff (tblMemberId, position)
SELECT id, 'Sales Staff' FROM tblMember WHERE username='sales1';

INSERT INTO tblSalesStaff (tblStafftblMemberId)
SELECT tblMemberId FROM tblStaff WHERE position='Sales Staff';

-- 5. Thêm Services (15 dịch vụ để tìm kiếm)
INSERT INTO tblService (name, price, des, time) VALUES
('Thay dầu động cơ', 250000.00, 'Thay dầu động cơ toàn phần, bao gồm lọc dầu mới', '00:30:00'),
('Rửa xe cao cấp', 120000.00, 'Rửa xe toàn bộ ngoại thất và nội thất', '00:45:00'),
('Thay lốp xe', 150000.00, 'Thay lốp xe, không bao gồm giá lốp', '00:40:00'),
('Bảo dưỡng định kỳ', 500000.00, 'Bảo dưỡng định kỳ 10,000 km', '02:00:00'),
('Sửa chữa động cơ', 1500000.00, 'Chẩn đoán và sửa chữa các vấn đề động cơ', '04:00:00'),
('Thay phanh', 400000.00, 'Thay má phanh trước/sau', '01:00:00'),
('Kiểm tra hệ thống điện', 300000.00, 'Kiểm tra và sửa chữa hệ thống điện', '01:30:00'),
('Vệ sinh nội thất', 200000.00, 'Vệ sinh sâu nội thất xe', '01:00:00'),
('Thay nhớt hộp số', 350000.00, 'Thay dầu hộp số tự động/số sàn', '01:00:00'),
('Cân bằng động', 180000.00, 'Cân bằng động 4 bánh xe', '00:30:00'),
('Sơn xe toàn bộ', 8000000.00, 'Sơn toàn bộ xe, bao gồm mài và phủ bóng', '72:00:00'),
('Đánh bóng xe', 600000.00, 'Đánh bóng và phủ ceramic cho xe', '03:00:00'),
('Thay ắc quy', 200000.00, 'Thay ắc quy mới, không bao gồm giá ắc quy', '00:20:00'),
('Kiểm tra phanh ABS', 450000.00, 'Kiểm tra và hiệu chỉnh hệ thống phanh ABS', '01:30:00'),
('Thay dây curoa', 280000.00, 'Thay dây curoa phát điện và điều hòa', '00:50:00');

-- 6. Thêm SpareParts (15 phụ tùng để tìm kiếm)
INSERT INTO tblSparePart (name, price, des) VALUES
('Dầu nhớt Castrol 4L', 650000.00, 'Dầu nhớt động cơ tổng hợp Castrol 10W-40'),
('Lốp Michelin 205/55R16', 2200000.00, 'Lốp xe Michelin cao cấp cho sedan'),
('Ắc quy GS 12V 60Ah', 1600000.00, 'Ắc quy khô GS Nhật Bản'),
('Má phanh Bosch trước', 850000.00, 'Má phanh trước chính hãng Bosch'),
('Má phanh Bosch sau', 750000.00, 'Má phanh sau chính hãng Bosch'),
('Lọc gió động cơ', 180000.00, 'Lọc gió động cơ chính hãng'),
('Lọc gió điều hòa', 150000.00, 'Lọc gió điều hòa khoang lái'),
('Bóng đèn pha LED', 450000.00, 'Bóng đèn pha LED siêu sáng'),
('Gạt mưa Bosch', 320000.00, 'Cặp gạt mưa Bosch 24 inch'),
('Lọc dầu động cơ', 120000.00, 'Lọc dầu động cơ chính hãng'),
('Dây curoa Gates', 380000.00, 'Dây curoa phát điện Gates cao cấp'),
('Bugi NGK', 95000.00, 'Bugi đánh lửa NGK Nhật Bản (1 cái)'),
('Dầu phanh DOT4', 180000.00, 'Dầu phanh DOT4 500ml'),
('Nước làm mát', 120000.00, 'Nước làm mát động cơ 1 lít'),
('Lọc nhiên liệu', 250000.00, 'Lọc nhiên liệu chính hãng');

-- 7. Tạo Orders và Invoices (để có dữ liệu báo cáo)
-- Lấy ID của sales staff
SET @salesId = (SELECT tblStafftblMemberId FROM tblSalesStaff LIMIT 1);

-- Order 1: Customer 1 - Ngày 2025-10-01 (21 ngày trước)
INSERT INTO tblOrder (datetime, status, tblCustomertblMemberId, tblSalesStafftblStafftblMemberId)
SELECT '2025-10-01 10:30:00', 'completed', c.tblMemberId, @salesId
FROM tblCustomer c
JOIN tblMember m ON m.id = c.tblMemberId
WHERE m.username = 'customer1';

SET @order1 = LAST_INSERT_ID();

INSERT INTO tblServiceDetail (tblOrderId, tblServiceId, quantity, price)
SELECT @order1, id, 1, price FROM tblService WHERE name = 'Thay dầu động cơ';

INSERT INTO tblServiceDetail (tblOrderId, tblServiceId, quantity, price)
SELECT @order1, id, 1, price FROM tblService WHERE name = 'Rửa xe cao cấp';

INSERT INTO tblSparePartDetail (tblOrderId, tblSparePartId, quantity, price)
SELECT @order1, id, 1, price FROM tblSparePart WHERE name = 'Dầu nhớt Castrol 4L';

INSERT INTO tblSparePartDetail (tblOrderId, tblSparePartId, quantity, price)
SELECT @order1, id, 1, price FROM tblSparePart WHERE name = 'Lọc dầu động cơ';

INSERT INTO tblInvoice (datetime, status, tblSalesStafftblStafftblMemberId, tblOrderId)
VALUES ('2025-10-01 12:00:00', 'paid', @salesId, @order1);

-- Order 2: Customer 2 - Ngày 2025-10-05
INSERT INTO tblOrder (datetime, status, tblCustomertblMemberId, tblSalesStafftblStafftblMemberId)
SELECT '2025-10-05 14:00:00', 'completed', c.tblMemberId, @salesId
FROM tblCustomer c
JOIN tblMember m ON m.id = c.tblMemberId
WHERE m.username = 'customer2';

SET @order2 = LAST_INSERT_ID();

INSERT INTO tblServiceDetail (tblOrderId, tblServiceId, quantity, price)
SELECT @order2, id, 1, price FROM tblService WHERE name = 'Bảo dưỡng định kỳ';

INSERT INTO tblServiceDetail (tblOrderId, tblServiceId, quantity, price)
SELECT @order2, id, 1, price FROM tblService WHERE name = 'Thay phanh';

INSERT INTO tblSparePartDetail (tblOrderId, tblSparePartId, quantity, price)
SELECT @order2, id, 2, price FROM tblSparePart WHERE name = 'Má phanh Bosch trước';

INSERT INTO tblSparePartDetail (tblOrderId, tblSparePartId, quantity, price)
SELECT @order2, id, 2, price FROM tblSparePart WHERE name = 'Má phanh Bosch sau';

INSERT INTO tblInvoice (datetime, status, tblSalesStafftblStafftblMemberId, tblOrderId)
VALUES ('2025-10-05 16:30:00', 'paid', @salesId, @order2);

-- Order 3: Customer 1 - Ngày 2025-10-10
INSERT INTO tblOrder (datetime, status, tblCustomertblMemberId, tblSalesStafftblStafftblMemberId)
SELECT '2025-10-10 09:15:00', 'completed', c.tblMemberId, @salesId
FROM tblCustomer c
JOIN tblMember m ON m.id = c.tblMemberId
WHERE m.username = 'customer1';

SET @order3 = LAST_INSERT_ID();

INSERT INTO tblServiceDetail (tblOrderId, tblServiceId, quantity, price)
SELECT @order3, id, 1, price FROM tblService WHERE name = 'Thay lốp xe';

INSERT INTO tblSparePartDetail (tblOrderId, tblSparePartId, quantity, price)
SELECT @order3, id, 4, price FROM tblSparePart WHERE name = 'Lốp Michelin 205/55R16';

INSERT INTO tblInvoice (datetime, status, tblSalesStafftblStafftblMemberId, tblOrderId)
VALUES ('2025-10-10 11:45:00', 'paid', @salesId, @order3);

-- Order 4: Customer 3 - Ngày 2025-10-15
INSERT INTO tblOrder (datetime, status, tblCustomertblMemberId, tblSalesStafftblStafftblMemberId)
SELECT '2025-10-15 13:20:00', 'completed', c.tblMemberId, @salesId
FROM tblCustomer c
JOIN tblMember m ON m.id = c.tblMemberId
WHERE m.username = 'customer3';

SET @order4 = LAST_INSERT_ID();

INSERT INTO tblServiceDetail (tblOrderId, tblServiceId, quantity, price)
SELECT @order4, id, 1, price FROM tblService WHERE name = 'Đánh bóng xe';

INSERT INTO tblServiceDetail (tblOrderId, tblServiceId, quantity, price)
SELECT @order4, id, 1, price FROM tblService WHERE name = 'Vệ sinh nội thất';

INSERT INTO tblInvoice (datetime, status, tblSalesStafftblStafftblMemberId, tblOrderId)
VALUES ('2025-10-15 17:00:00', 'paid', @salesId, @order4);

-- Order 5: Customer 1 - Ngày 2025-10-20 (hôm qua)
INSERT INTO tblOrder (datetime, status, tblCustomertblMemberId, tblSalesStafftblStafftblMemberId)
SELECT '2025-10-20 08:00:00', 'completed', c.tblMemberId, @salesId
FROM tblCustomer c
JOIN tblMember m ON m.id = c.tblMemberId
WHERE m.username = 'customer1';

SET @order5 = LAST_INSERT_ID();

INSERT INTO tblServiceDetail (tblOrderId, tblServiceId, quantity, price)
SELECT @order5, id, 1, price FROM tblService WHERE name = 'Kiểm tra hệ thống điện';

INSERT INTO tblServiceDetail (tblOrderId, tblServiceId, quantity, price)
SELECT @order5, id, 1, price FROM tblService WHERE name = 'Thay ắc quy';

INSERT INTO tblSparePartDetail (tblOrderId, tblSparePartId, quantity, price)
SELECT @order5, id, 1, price FROM tblSparePart WHERE name = 'Ắc quy GS 12V 60Ah';

INSERT INTO tblInvoice (datetime, status, tblSalesStafftblStafftblMemberId, tblOrderId)
VALUES ('2025-10-20 10:30:00', 'paid', @salesId, @order5);

-- Xác nhận dữ liệu đã insert
SELECT 'Data seeding completed!' AS Status;
SELECT COUNT(*) AS TotalMembers FROM tblMember;
SELECT COUNT(*) AS TotalCustomers FROM tblCustomer;
SELECT COUNT(*) AS TotalServices FROM tblService;
SELECT COUNT(*) AS TotalSpareParts FROM tblSparePart;
SELECT COUNT(*) AS TotalOrders FROM tblOrder;
SELECT COUNT(*) AS TotalInvoices FROM tblInvoice;
