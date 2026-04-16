-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
CustomerID INT PRIMARY KEY auto_increment,
FullName VARCHAR(100),
Email VARCHAR(100),
City VARCHAR(50),
LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
Status VARCHAR(20),-- Trạng thái tài khoản (Active, Locked ... )
Gender VARCHAR(10),
Date0fBirth DATE,
Points INT,
Address VARCHAR(255)

);

-- 2. Dữ liệu mau với các "Bay dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyên Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active' ),
-- Khách tiềm năng (hơn 6 tháng)
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active' ),
-- Mới mua (loại )
(N'Le Van C', NULL, N'Ha Noi', '2025-01-15', 'Active' ),
-- Loi: Không co Email
(N'Phạm Minh D', 'dpm@gmail.com', N'Ha Noi', '2024-12-01', 'Locked' ), 
-- Lôi: Tài khoản bị khóa
(N'Hoang An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active' );
-- Lôi: Sai thành pho
/*
Input: Quét dữ liệu từ bảng CUSTOMERS. Cần lọc dựa trên các cột: City, LastPurchaseDate, Email, và Status.
Output: Chỉ trả ra 2 cột: FullName và Email.
Tại sao SELECT * là sai lầm trong trường hợp này?
Lộ những thông tin bảo mật 
Lãng phí tài nguyên
*/

/*
Vị trí: City phải là 'Hà Nội' hoặc 'Ha Noi' (cần bao quát cả dấu và không dấu nếu dữ liệu không đồng nhất).
Thời gian: LastPurchaseDate <= '2025-10-01' (Trước ngày 01/04/2026 sáu tháng).
Khả dụng: Email không được NULL.
Trạng thái: Status phải là 'Active' (Loại bỏ tài khoản bị khóa)
*/
select FullName, Email
from CUSTOMERS
WHERE ( City = N'Hà Nội' or City = 'Hà Nội')
and LastPurchaseDate <= '2025-10-01' 
and Email is not null
and Status = 'Active';
