CREATE DATABASE FoodDelivery;
USE FoodDelivery;

CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    district VARCHAR(50),
    rating DECIMAL(2,1)
);

INSERT INTO Restaurants (restaurant_name, address, district, rating) VALUES
('Quán A', '123 Đường A', 'Quận 1', 2.5),
('Quán B', '456 Đường B', 'Quận 1', 4.5),
('Quán C', '789 Đường C', 'Quận 3', 4.2),
('Quán D', '111 Đường D', 'Quận 3', 3.0),
('Quán E', '222 Đường E', 'Quận 5', 4.8);

-- Query đúng (đã fix)
SELECT restaurant_name, address, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3')
AND rating > 4.0;

-- Dùng dấu ngoặc () để buộc hệ thống lọc theo khu vực trước, sau đó mới áp dụng điều kiện rating > 4.0 cho cả hai quận.