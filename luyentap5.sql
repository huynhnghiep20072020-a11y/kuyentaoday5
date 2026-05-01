CREATE DATABASE cinemagic;
USE cinemagic;

CREATE TABLE movies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title NVARCHAR(255) NOT NULL,
    duration_minutes INT,
    --  DEFAULT tự điền 0 nếu bỏ trống, CHECK khóa chặt giá trị chỉ cho phép 0, 13, 16, 18
    age_restriction INT DEFAULT 0 CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name NVARCHAR(50) NOT NULL,
    max_seats INT,
    --  ENUM hoạt động như dropdown list, chỉ cho phép nhập 'active' hoặc 'maintenance'
    status ENUM('active', 'maintenance') DEFAULT 'active'
);

CREATE TABLE showtimes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    room_id INT,
    show_time DATETIME,
    -- CHECK chặn không cho phép nhập giá vé bị âm
    ticket_price DECIMAL(18, 2) CHECK (ticket_price >= 0),
    FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE
);

CREATE TABLE bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    showtime_id INT,
    customer_name NVARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    -- CURRENT_TIMESTAMP tự động chụp lại ngày giờ hiện tại của hệ thống
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id) ON DELETE CASCADE
);

INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
(N'Deadpool & Wolverine', 120, 18),
(N'Dune: Part Two', 166, 13),
(N'Godzilla x Kong', 115, 13);

--  Cố tình không gọi age_restriction để test hệ thống tự điền số 0
INSERT INTO movies (title, duration_minutes) VALUES 
(N'Kung Fu Panda 4', 94);

--  Cố tình không gọi status để test hệ thống tự điền 'active'
INSERT INTO rooms (name, max_seats) VALUES 
('IMAX 01', 200),
('3D 02', 150);

INSERT INTO rooms (name, max_seats, status) VALUES 
('VIP 03', 50, 'maintenance');

--  Cột show_time (DATETIME) phải nhập đúng chuẩn quốc tế: 'YYYY-MM-DD HH:MM:SS'
INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-01 19:00:00', 120000),
(2, 2, '2026-05-01 20:00:00', 150000),
(3, 1, '2026-05-02 18:30:00', 100000),
(4, 2, '2026-05-02 09:00:00', 90000),
(1, 2, '2026-05-03 21:00:00', 120000);

--  Bỏ qua cột id và booking_date để hệ thống tự động tăng ID và tự dán giờ mua vé
INSERT INTO bookings (showtime_id, customer_name, phone) VALUES
(1, N'Huỳnh Nhơn Nguyên Nghiệp', '0901111222'),
(1, N'Nguyễn Văn A', '0902222333'),
(2, N'Trần Thị B', '0903333444'),
(2, N'Lê Văn C', '0904444555'),
(3, N'Phạm Minh D', '0905555666'),
(3, N'Hoàng Tuấn E', '0906666777'),
(4, N'Ngô Thị F', '0907777888'),
(4, N'Đinh Văn G', '0908888999'),
(5, N'Lý Thị H', '0909999000'),
(5, N'Trần Văn K', '0910000111');