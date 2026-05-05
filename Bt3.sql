-- ý tưởng : Thay vì kéo toàn bộ dữ liệu về rồi dùng vòng lặp để đếm gây tốn tài nguyên ,ta sẽ sử dụng sức mạnh tính toán của database 
-- Gom nhóm : Sử dụng group by user_id để đưa toàn bộ lịch sử đặt phòng của từng khách hàng về một dòng diuy nhất 
-- Kỹ thuật đếm có điều kiện : Để giải quyết dữ liệu . ta lồng cấu trúc case when vào trong sum 
-- Nếu status ='CANCELLED' ,ta gán giá trị 1 
-- Ngược lại,ta gán giá trị 0 
-- Hàm sum() sẽ cộng tất cả các số 1 này lại , kết quả chính là số đơn bị hủy của riêng user đó 
-- Bộ lọc sau khi gom nhóm : Dùng having để lọc ra những dòng tho mãn đồng thời cả 2 điều kiện về tổng đơn và số đơn hủy .

 CREATE DATABASE BT3;
 USE BT3;
 -- Tạo bảng lịch sử đặt phòng 
 CREATE TABLE IF NOT EXISTS Products (
ProductID INT Primary Key,
ProductName VARCHAR(100),
Category VarChar(50),
Price DECIMAL(15,2)
 );
 -- Tạo bảng khách hàng 
 CREATE TABLE IF NOT EXISTS Customer (
 CustomerID INT Primary key,
 CustomerName VARCHAR(100),
 phone_number VARCHAR(15)
 );
 -- Tạo thêm cái phòng RoomBookings 
 CREATE TABLE IF NOT EXISTS RoomBookings (
 booking_id INT primary key,
 user_id INT,
 hotel_name VARCHAR(100),
 Status VARChar(25)
 );
 
 -- Chèn dữ liệu mẫu 
INSERT INTO RoomBookings (booking_id, user_id, hotel_name, status)
VALUES 
(1, 101, 'Rex Hotel', 'COMPLETED'), (2, 101, 'Rex Hotel', 'COMPLETED'),
(3, 102, 'Vinpearl', 'CANCELLED'), (4, 102, 'Vinpearl', 'CANCELLED'),
(5, 102, 'Vinpearl', 'CANCELLED'), (6, 102, 'Vinpearl', 'CANCELLED'),
(7, 102, 'Vinpearl', 'CANCELLED'), (8, 102, 'Vinpearl', 'CANCELLED'),
(9, 102, 'Vinpearl', 'CANCELLED'), (10, 102, 'Vinpearl', 'COMPLETED'),
(11, 102, 'Vinpearl', 'COMPLETED'), (12, 102, 'Vinpearl', 'COMPLETED'),
(13, 102, 'Vinpearl', 'COMPLETED'),
(14, 103, 'Hilton', 'CANCELLED'), (15, 103, 'Hilton', 'CANCELLED'),
(16, 103, 'Hilton', 'CANCELLED'), (17, 103, 'Hilton', 'COMPLETED'),
(18, 103, 'Hilton', 'COMPLETED'), (19, 103, 'Hilton', 'COMPLETED'),
(20, 103, 'Hilton', 'COMPLETED'), (21, 103, 'Hilton', 'COMPLETED'),
(22, 103, 'Hilton', 'COMPLETED'), (23, 103, 'Hilton', 'COMPLETED');
-- 
SELECT 
    user_id,
    COUNT(*) AS total_bookings, -- Đếm tổng tất cả các đơn
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings -- Đếm riêng đơn bị hủy
FROM 
    RoomBookings
GROUP BY 
    user_id
HAVING 
    COUNT(*) >= 10 -- Điều kiện 1: Có ít nhất 10 đơn
    AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5; -- Điều kiện 2: Hủy nhiều hơn 5 đơn