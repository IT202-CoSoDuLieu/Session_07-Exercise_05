-- 1. Giải pháp kiến trúc: Scalar Subquery trong SELECT
-- Khái niệm
-- Scalar Subquery (Truy vấn lồng đơn trị) là một truy vấn con nằm bên trong mệnh đề SELECT và chỉ trả về duy nhất một giá trị (một hàng và một cột).

-- Tại sao nó giải quyết được bài toán này?
-- Thông thường, khi sử dụng các hàm tổng hợp như AVG(), SQL bắt buộc bạn phải dùng GROUP BY, điều này sẽ gộp dữ liệu lại và làm mất đi chi tiết của từng dòng (tên từng khóa học).

-- Scalar Subquery cho phép chúng ta "nhúng" một giá trị tổng quan (như giá trung bình toàn sàn) vào bên cạnh từng dòng dữ liệu chi tiết. Khi đó, ở mỗi hàng của khóa học, SQL sẽ thực hiện một phép tính độc lập để lấy giá trung bình chung, từ đó giúp ta thực hiện được phép trừ: [Giá của dòng hiện tại] - [Giá trung bình toàn hệ thống] mà không làm mất đi định dạng danh sách chi tiết.

-- 2. Thực thi:

CREATE DATABASE IF NOT EXISTS HomeWork05_Session07_db;
USE HomeWork05_Session07_db;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title NVARCHAR(200),
    price DECIMAL(18, 2)
);

INSERT INTO Courses (course_id, title, price) VALUES 
(1, N'Khóa học SQL Cơ bản', 500000),
(2, N'Khóa học Python', 800000),
(3, N'Khóa học Java', 1200000),
(4, N'Khóa học Excel', 300000);

SELECT 
    title, 
    price, 
    price - (SELECT AVG(price) FROM Courses) AS Price_Difference
FROM Courses;