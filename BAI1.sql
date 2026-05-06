CREATE DATABASE IF NOT EXISTS books_db;

USE books_db;

DROP TABLE IF EXISTS Bookings;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(50),
    total_price INT,
    status VARCHAR(20)
);

INSERT INTO Bookings (city, total_price, status) VALUES
('Đà Nẵng', 5000000, 'COMPLETED'),
('Đà Nẵng', 3000000, 'COMPLETED'),
('Đà Nẵng', -2000000, 'COMPLETED'),

('Nha Trang', 2000000, 'COMPLETED'),
('Nha Trang', 1000000, 'COMPLETED'),

('Hà Nội', 4000000, 'PENDING'),
('Hà Nội', 2400000, 'COMPLETED'),

('HCM', 1500000, 'COMPLETED'),
('HCM', 450000, 'COMPLETED'),
('HCM', -500000, 'COMPLETED');

SELECT 
    city,
    SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
  AND total_price > 0
GROUP BY city
HAVING SUM(total_price) > 0
ORDER BY revenue DESC;