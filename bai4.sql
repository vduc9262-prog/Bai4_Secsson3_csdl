CREATE DATABASE orders_management;
USE orders_management;

-- 1. Cấu trúc bảng đơn hàng hiện tại
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
    -- Giải pháp Soft Delete thường yêu cầu thêm cột này:
    IsDeleted BIT DEFAULT 0
);

-- 2. Dữ liệu thực tế: Hỗn hợp đơn hàng thành công và đơn hàng bị hủy
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) 
VALUES('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), -- "Rác" cần xử lý
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),           -- "Rác" cần xử lý
('Lê Văn C', '2024-01-05', 850000, 'Completed');

-- 3. Vấn đề truy vấn chậm:
-- Mỗi khi tìm đơn hàng "Sống", hệ thống vẫn phải quét qua đống đơn "Hủy"
UPDATE ORDERS 
set isDeleted = 1
where Status = 'Canceled';

SELECT * FROM ORDERS WHERE isDeleted = 0;
SELECT * FROM ORDERS WHERE Status = 'Canceled';

--  : Xóa trực tiếp dữ liệu 
--  : Xóa mềm dữ liệu 
-- : giải phóng dung lượng thì cách 1 ổn hơn cách 2 nhưng mà tính toàn vẹn dữ liệu thì cách 1 sẽ mất hoàn toàn dữ liệu còn cách 2 lấy lại được dữ liệu