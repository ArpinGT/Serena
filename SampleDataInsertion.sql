-- =========================================
-- DUMMY DATA FOR SERENA DATABASE
-- =========================================

-- =========================
-- 1. INSERT USERS
-- =========================
INSERT INTO Users (FullName, Email, PasswordHash, Phone, Address, Role, IsActive)
VALUES
('Admin User', 'admin@serena.com', 'dummyhash', '9800000001', 'Kathmandu, Nepal', 'Admin', 1),
('Arpin Tamang', 'arpin@serena.com', 'dummyhash', '9800000002', 'Bhaktapur, Nepal', 'Member', 1),
('John Smith', 'john@serena.com', 'dummyhash', '9800000003', 'Lalitpur, Nepal', 'Member', 1),
('Emma Wilson', 'emma@serena.com', 'dummyhash', '9800000004', 'Pokhara, Nepal', 'Member', 1),
('Sophie Brown', 'sophie@serena.com', 'dummyhash', '9800000005', 'Chitwan, Nepal', 'Member', 1);


-- =========================
-- 2. INSERT PRODUCTS
-- =========================
INSERT INTO Products (ProductName, Description, Price, Stock, ImageURL, IsActive)
VALUES
('Wooden Turtle', 'Handcrafted wooden turtle souvenir.', 19.00, 50, 'wooden-turtle.jpg', 1),
('Beaded Necklace', 'Traditional handmade beaded necklace.', 15.00, 40, 'beaded-necklace.jpg', 1),
('Mini Prayer Wheel', 'Decorative prayer wheel souvenir.', 20.50, 30, 'prayer-wheel.jpg', 1),
('Ceramic Mug', 'Custom Serena souvenir mug.', 15.00, 25, 'ceramic-mug.jpg', 1),
('Keychain Set', 'Colorful souvenir keychain pack.', 11.00, 100, 'keychain-set.jpg', 1),
('Handmade Bracelet', 'Stylish handmade bracelet.', 12.50, 60, 'bracelet.jpg', 1),
('Decorative Mask', 'Traditional decorative wall mask.', 35.00, 15, 'mask.jpg', 1),
('Souvenir Magnet', 'Fridge magnet souvenir set.', 8.00, 120, 'magnet.jpg', 1);


-- =========================
-- 3. INSERT CART ITEMS
-- =========================
INSERT INTO Cart (UserID, ProductID, Quantity)
VALUES
(2, 1, 1),
(2, 3, 2),
(3, 2, 1),
(4, 5, 3),
(5, 4, 1);


-- =========================
-- 4. INSERT ORDERS
-- =========================
INSERT INTO Orders (UserID, OrderDate, TotalAmount, PaymentMethod, OrderStatus, DeliveryAddress)
VALUES
(2, '2026-03-15 10:30:00', 49.00, 'Cash on Delivery', 'Delivered', 'Kathmandu, Nepal'),
(2, '2026-03-20 14:10:00', 35.50, 'Credit Card', 'Shipped', 'Kathmandu, Nepal'),
(2, '2026-03-25 09:20:00', 22.00, 'Cash on Delivery', 'Pending', 'Bhaktapur, Nepal'),
(3, '2026-03-12 11:00:00', 60.00, 'Credit Card', 'Delivered', 'Lalitpur, Nepal'),
(3, '2026-03-28 17:45:00', 18.00, 'Cash on Delivery', 'Processing', 'Pokhara, Nepal'),
(4, '2026-03-22 13:15:00', 47.50, 'Credit Card', 'Delivered', 'Pokhara, Nepal'),
(5, '2026-03-29 16:30:00', 23.00, 'Cash on Delivery', 'Pending', 'Chitwan, Nepal');


-- =========================
-- 5. INSERT ORDER ITEMS
-- =========================
INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice, SubTotal)
VALUES
-- Order 1
(1, 1, 1, 19.00, 19.00),
(1, 2, 2, 15.00, 30.00),

-- Order 2
(2, 3, 1, 20.50, 20.50),
(2, 4, 1, 15.00, 15.00),

-- Order 3
(3, 5, 2, 11.00, 22.00),

-- Order 4
(4, 1, 2, 19.00, 38.00),
(4, 3, 1, 22.00, 22.00),

-- Order 5
(5, 2, 1, 15.00, 15.00),
(5, 5, 1, 3.00, 3.00),

-- Order 6
(6, 6, 1, 12.50, 12.50),
(6, 7, 1, 35.00, 35.00),

-- Order 7
(7, 4, 1, 15.00, 15.00),
(7, 8, 1, 8.00, 8.00);


-- =========================
-- 6. INSERT FEEDBACK
-- =========================
INSERT INTO Feedback (UserID, Name, Email, Message)
VALUES
(2, 'Arpin Tamang', 'arpin@serena.com', 'Loved the wooden souvenirs. Great quality and fast delivery!'),
(3, 'John Smith', 'john@serena.com', 'Very nice products and packaging. Highly recommended.'),
(4, 'Emma Wilson', 'emma@serena.com', 'The decorative mask was beautiful and arrived on time.'),
(NULL, 'Guest User', 'guest@example.com', 'Amazing collection of souvenirs.'),
(5, 'Sophie Brown', 'sophie@serena.com', 'Good customer service and unique products.');