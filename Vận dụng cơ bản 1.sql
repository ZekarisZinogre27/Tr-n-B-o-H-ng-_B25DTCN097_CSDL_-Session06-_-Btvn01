DROP DATABASE IF EXISTS Vdcb1;
CREATE DATABASE Vdcb1;
USE Vdcb1;

CREATE TABLE Bookings (
    id INT PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    total_price DECIMAL(12, 2),
    status VARCHAR(100) NOT NULL
);

INSERT INTO Bookings (id, city, total_price, status)
VALUES 
	(1, 'Đà Lạt', 2500000000, 'COMPLETED'),
	(2, 'Đà Nẵng', 5000000000, 'COMPLETED'),
	(3, 'Nha Trang', 3000000000, 'COMPLETED'),
	(4, 'Khánh Hòa', 1500000000, 'COMPLETED'),
	(5, 'Hà Nội', 870000000, 'CANCELLED');

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;